# NodeBB v4.16.9 — ReadyStack release `v4.16.9-CE-ubuntu24.04-r6`

Generated 2026-12-05 from this release's build records and strategy. Statements that come from a single record name it in brackets; the others come from this release's strategy and build log.

## Release

- **Image:** `readystack/nodebb:v4.16.9-CE-ubuntu24.04-r6` (linux/amd64). Index digest `sha256:34c064085cd2f5758aad5663d24af6e641bea528de8d52ed6078bdab987a1b25` [`docs/provenance/LOCKED_DIGEST.txt`].
- **Image manifest digest:** `sha256:3e2061eb65665fed70261569f777b84744baf156104e92341358a9c64772e5ac` [`TARGET_DIGEST.txt`].
- **Upstream:** NodeBB v4.16.9 built from source at `v4.16.9` of https://github.com/NodeBB/NodeBB — upstream notes: https://github.com/NodeBB/NodeBB/releases/tag/v4.16.9 [`docs/provenance/BUILD_RECIPE.json`].
- **Base image:** `ubuntu:24.04`; runtime user `nodebb`.
- **Build:** `source-rebuild-node`, built offline with `--network=none`.
- **Supersedes:** ReadyStack release `v4.16.9-CE-ubuntu24.04-r5`.

## What changed in this release

- Upstream version unchanged (v4.16.9); ReadyStack rebuild.
- Minimum dependency versions ReadyStack enforces on top of upstream (raised only where upstream's own version was lower); shipped versions from the SBOM [`docs/sbom/SBOM.json`]:
  - `fflate` at least `0.7.5` (shipped: `0.7.5`)
  - `cross-spawn` at least `7.1.1` (shipped: `7.1.1`)
  - `ws` at least `8.23.0` (shipped: `8.23.0`)
- NodeBB v4.16.9 is unchanged from the release this supersedes (v4.16.9-CE-ubuntu24.04-r5); this release rebuilds it. Changes: cross-spawn moves from 7.1.0 to 7.1.1 (GHSA-w3gc-668g-rf8f). Settings, ports and data volumes are those of v4.16.9-CE-ubuntu24.04-r5: replace the container with this image on the same volumes.

## Security status at release (measured 2026-12-05)

- **Docker Scout:** 0 fixable critical/high vulnerabilities; runs as `nodebb` (non-root); SBOM + provenance attestations present (SPDX SBOM + SLSA v1) [`docs/provenance/SCOUT_VERDICT.json`].
- **OSV cross-check:** no fixable critical/high vulnerability beyond Docker Scout's findings.
- **Signature:** cosign signature verified by ReadyStack's release gate before publishing; check it yourself with `cosign verify --key https://readystack.dev/keys/cosign.pub readystack/nodebb:v4.16.9-CE-ubuntu24.04-r6` (signatures are recorded in the public Sigstore transparency log).
- **ReadyStack release check at release:** passed (ReadyStack's own test, not a Docker Scout grade). Vulnerabilities are disclosed every day and the image never changes, so it is re-checked daily, beside Docker Scout's own dated grade, at https://readystack.dev/queue.

## Reproducibility

Rebuilds offline from this archive to the identical image digest `sha256:3e2061eb65665fed70261569f777b84744baf156104e92341358a9c64772e5ac`: run `./BUILD_OFFLINE.sh`, then `./VERIFY_OFFLINE.sh` (add `--online` to confirm the Docker Hub tag holds the same digest). Before publishing, ReadyStack rebuilt the kit with `./BUILD_OFFLINE.sh` and compared the result with the published digest [`docs/provenance/REPRO_VERIFICATION.json`], then ran `./BUILD_OFFLINE.sh` and `./VERIFY_OFFLINE.sh` from this archive (without `--online`).

## Validation

- 5 of 5 use cases passed (5 authored) against the running image [`docs/validation/test-results.json`].

## Known issues

- **low** (ReadyStack package): The image refuses to start without NODEBB_ADMIN_PASSWORD, although NodeBB uses it only when it creates the administrator on an empty database [`RSD-nodebb-1b572925aa`] (carried from `v4.16.3-CE-ubuntu24.04-r1`, recorded there as `RSD-nodebb-82ea397569`)
- **low** (upstream): NodeBB's asset build writes language files in a run-dependent key order (concurrent mutation in src/meta/languages.js) [`RSD-nodebb-89bb3b5e6f`] (carried from `v4.16.0-CE-bookworm-r2`, recorded there as `RSD-nodebb-69ef4ce66c`)

## Verify this archive

```
sha256sum -c CHECKSUMS.sha256
./BUILD_OFFLINE.sh && ./VERIFY_OFFLINE.sh --online
cosign verify --key https://readystack.dev/keys/cosign.pub readystack/nodebb:v4.16.9-CE-ubuntu24.04-r6
```

ReadyStack records every signature in the public Sigstore transparency log (Rekor), so the command needs no extra flags.

