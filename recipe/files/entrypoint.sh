#!/bin/sh
# NodeBB's OWN entrypoint runs `npm install` on every container start — that single fact
# is the whole reason it is thought to need a registry at boot. This one never does.
#
# config.json was deliberately deleted after the image build, because the copy setup wrote
# there points at the build-stage redis. Regenerate it against the real database the first
# time the container starts, then just run. --skip-build because the assets were compiled
# into build/ at image build time and the plugin/theme set has not changed since.
set -e
cd /app

if [ ! -f config.json ]; then
  # SECURITY BOOTSTRAP — NOT OPTIONAL.
  #
  # src/install.js:checkSetupFlagEnv() needs admin:username, admin:password and admin:email
  # (it derives admin:password:confirm from the password itself). Without them it logs
  # "required values are missing", exits the setup process — and NodeBB then falls through to
  # "Launching web installer on port 4567". That installer is unauthenticated by design: the
  # first visitor to reach it creates the administrator account. A container started with no
  # NODEBB_ADMIN_PASSWORD therefore comes up looking healthy while handing admin to whoever
  # connects first. Refuse that outright rather than ship a forum anyone can claim.
  if [ -z "${NODEBB_ADMIN_PASSWORD:-}" ]; then
    echo "nodebb: NODEBB_ADMIN_PASSWORD is not set." >&2
    echo "nodebb: refusing to start, because NodeBB would fall back to its UNAUTHENTICATED" >&2
    echo "nodebb: web installer on port ${NODEBB_PORT:-4567} and grant admin to the first visitor." >&2
    echo "nodebb: set NODEBB_ADMIN_PASSWORD (and optionally NODEBB_ADMIN_USERNAME /" >&2
    echo "nodebb: NODEBB_ADMIN_EMAIL) and start again." >&2
    exit 1
  fi
  # Defaults only for the non-secret half, so a password is the single required input.
  export NODEBB_ADMIN_USERNAME="${NODEBB_ADMIN_USERNAME:-admin}"
  export NODEBB_ADMIN_EMAIL="${NODEBB_ADMIN_EMAIL:-admin@example.com}"

  # NodeBB's own check (install.js -> User.isPasswordValid: 6..512 characters, zxcvbn score >= 1) rejects
  # 'abc', 'aaaaaaaa' or 'changeme' by re-prompting on a terminal this container does not have: setup then
  # waits forever with config.json already written, and a restart serves a forum with no administrator
  # (runtime-tested 2026-09-27). Apply the same check first and fail fast.
  if ! node -e 'const p = process.env.NODEBB_ADMIN_PASSWORD || ""; process.exit(p.length >= 6 && p.length <= 512 && require("zxcvbn")(p).score >= 1 ? 0 : 1)'; then
    echo "nodebb: NODEBB_ADMIN_PASSWORD is too short or too easy to guess for NodeBB" >&2
    echo "nodebb: (it needs 6 or more characters and must not be a common word such as changeme or password)." >&2
    exit 1
  fi

  echo "nodebb: first boot, configuring against ${NODEBB_DB_HOST:-db} as '${NODEBB_ADMIN_USERNAME}'"
  # A failed setup must not leave config.json behind: the next start would skip setup and run without an admin.
  node app --setup --skip-build < /dev/null || { rm -f config.json; exit 1; }
fi
exec node app
