# NodeBB: ReadyStack build kit

The offline build kit for the Docker image `readystack/nodebb:v4.16.9-CE-ubuntu24.04-r1`. It holds what the image is built from (upstream source, base images, toolchain, pinned dependencies) and the documents, so the image can be rebuilt with no network access (`docker build --network=none`).

- Release: [v4.16.9-CE-ubuntu24.04-r1](https://github.com/readystack-dev/nodebb/releases/tag/v4.16.9-CE-ubuntu24.04-r1)
- Image: [`docker.io/readystack/nodebb:v4.16.9-CE-ubuntu24.04-r1`](https://hub.docker.com/r/readystack/nodebb/tags), manifest digest `sha256:2bb1fb0de15d2d38e0d789a232436310e7cece49ed7fac0f293cb414d8110e50`
- Product page: https://readystack.dev/products/nodebb
- Source and build recipe: https://readystack.dev/products/nodebb/recipe
- Build trail: https://readystack.dev/products/nodebb/trail/v4.16.9-CE-ubuntu24.04-r1
- Defects: this repository's Issues (defects recorded from 25 November 2026 on) and https://readystack.dev/defects.html?product=nodebb

## The image

Single container running the NodeBB forum in the foreground against an EXTERNAL database (Valkey in this release's tested setup; NodeBB can also use Redis, MongoDB or PostgreSQL, untested here). Node.js application; the image contains no database.

## Who uses NodeBB and why

Communities and organisations that want a modern discussion forum they host themselves.

NodeBB is forum software with real-time discussions and notifications, categories, user accounts and messaging, a read and write REST API, and plugins and themes for extra features.

A typical use: An open-source project runs its support forum on NodeBB. Questions sit in categories, new replies and notifications appear without reloading the page, the forum works on phones as well as desktops, and plugins add the integrations the project needs.

From the upstream project's own description: https://github.com/NodeBB/NodeBB.

## This release

- Docker Scout policy grade at release: **A** (94%), graded 2026-11-25 with `docker scout policy` (CLI 1.26.0, docker-default configuration).
  - Docker Scout counts 102 packages with copyleft licences (GPL, LGPL, MPL), 96 of them operating-system packages (it counts only packages whose licence it can read; the SBOM lists every component).
- Signed with ReadyStack's release key (fingerprint `04daa92344a52dbc`): https://readystack.dev/keys/cosign.pub.
- Runs as a non-root user (`nodebb`).
- Attestations on the image: an SPDX SBOM and SLSA provenance v1.
- Rebuilt from this kit with network egress blocked on 2026-11-25; the rebuilt image digest is the published one.
- Base: Ubuntu 24.04.

The current grade, measured again every day, is on https://readystack.dev/products/nodebb.

NodeBB is distributed under its upstream licence (GPL-3.0-only); the kit contains upstream's source under that licence, and each vendored component under its own.

## Download

From the [v4.16.9-CE-ubuntu24.04-r1 release](https://github.com/readystack-dev/nodebb/releases/tag/v4.16.9-CE-ubuntu24.04-r1): `ReadyStack-nodebb-v4.16.9-CE-ubuntu24.04-r1.tar.gz` (394.6 MB), SHA-256 `fe447f2d7d73fd46c56bbcac93fde48fe03079d68feeb049ec7b798555f0f219`.

```sh
sha256sum --check --ignore-missing SHA256SUMS
```

## Verify and rebuild

The rebuild statement is signed with the ReadyStack release key. Check the signature before you rely on it:

```sh
cosign verify-blob --key https://readystack.dev/keys/cosign.pub \
  --bundle ReadyStack-nodebb-v4.16.9-CE-ubuntu24.04-r1.rebuild.json.sigstore ReadyStack-nodebb-v4.16.9-CE-ubuntu24.04-r1.rebuild.json
```

Unpack with `-p` so file modes are kept, then follow the kit's own README.md and docs/REBUILD.md:

```sh
tar -xpzf ReadyStack-nodebb-v4.16.9-CE-ubuntu24.04-r1.tar.gz
cd v4.16.9-CE-ubuntu24.04-r1
less README.md docs/REBUILD.md
```

The build trail (`ReadyStack-nodebb-v4.16.9-CE-ubuntu24.04-r1.trail.json`, signed the same way, and its Markdown copy) records how this release was built and checked.

## This repository

`recipe/` holds the kit's recipe files (Dockerfiles, build scripts, pins) as published at https://readystack.dev/products/nodebb/recipe. The complete kit is the release download. Each release is a tag here.

— ReadyStack · https://readystack.dev
