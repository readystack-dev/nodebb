# NodeBB v4.16.9 — ReadyStack release `v4.16.9-CE-ubuntu24.04-r10`

Generated 2026-12-17 from this release's build records and strategy. Statements that come from a single record name it in brackets; the others come from this release's strategy and build log.

## Release

- **Image:** `readystack/nodebb:v4.16.9-CE-ubuntu24.04-r10` (linux/amd64). Index digest `sha256:b81b1715d8cd11a38675fc85d8c0e8dc7f32ace42ad4b9fc2b9cb1979435eb69` [`docs/provenance/LOCKED_DIGEST.txt`].
- **Image manifest digest:** `sha256:4a1b7d3a21825e5e23be000f32e86d628e45a75b17573300c1b2116db16033c5` [`TARGET_DIGEST.txt`].
- **Upstream:** NodeBB v4.16.9 built from source at `v4.16.9` of https://github.com/NodeBB/NodeBB — upstream notes: https://github.com/NodeBB/NodeBB/releases/tag/v4.16.9 [`docs/provenance/BUILD_RECIPE.json`].
- **Base image:** `ubuntu:24.04`; runtime user `nodebb`.
- **Build:** `source-rebuild-node`, built offline with `--network=none`.
- **Supersedes:** ReadyStack release `v4.16.9-CE-ubuntu24.04-r9`.

## What changed in this release

- Upstream version unchanged (v4.16.9); ReadyStack rebuild.
- Minimum dependency versions ReadyStack enforces on top of upstream (raised only where upstream's own version was lower); shipped versions from the SBOM [`docs/sbom/SBOM.json`]:
  - `fflate` at least `0.7.5` (shipped: `0.7.5`)
  - `cross-spawn` at least `7.1.1` (shipped: `7.1.1`)
  - `ws` at least `8.23.0` (shipped: `8.23.0`)
  - `mongodb` at least `7.8.0` (shipped: `7.8.0`)
- NodeBB v4.16.9 is unchanged from the release this supersedes (v4.16.9-CE-ubuntu24.04-r9); this release rebuilds it. Changes: login moves from 1:4.13+dfsg1-4ubuntu3.2 to 1:4.13+dfsg1-4ubuntu3.4 (USN-9867-1); passwd moves from 1:4.13+dfsg1-4ubuntu3.2 to 1:4.13+dfsg1-4ubuntu3.4 (USN-9867-1). Settings, ports and data volumes are those of v4.16.9-CE-ubuntu24.04-r9: replace the container with this image on the same volumes.

## Security status at release (measured 2026-12-17)

- **Docker Scout:** 0 fixable critical/high vulnerabilities; runs as `nodebb` (non-root); SBOM + provenance attestations present (SPDX SBOM + SLSA v1) [`docs/provenance/SCOUT_VERDICT.json`].
- **OSV cross-check:** no fixable critical/high vulnerability beyond Docker Scout's findings.
- **Signature:** cosign signature verified by ReadyStack's release gate before publishing; check it yourself with `cosign verify --key https://readystack.dev/keys/cosign.pub readystack/nodebb:v4.16.9-CE-ubuntu24.04-r10` (signatures are recorded in the public Sigstore transparency log).
- **ReadyStack release check at release:** passed (ReadyStack's own test, not a Docker Scout grade). Vulnerabilities are disclosed every day and the image never changes, so it is re-checked daily, beside Docker Scout's own dated grade, at https://readystack.dev/queue.

## Reproducibility

Rebuilds offline from this archive to the identical image digest `sha256:4a1b7d3a21825e5e23be000f32e86d628e45a75b17573300c1b2116db16033c5`: run `./BUILD_OFFLINE.sh`, then `./VERIFY_OFFLINE.sh` (add `--online` to confirm the Docker Hub tag holds the same digest). Before publishing, ReadyStack rebuilt the kit with `./BUILD_OFFLINE.sh` and compared the result with the published digest [`docs/provenance/REPRO_VERIFICATION.json`], then ran `./BUILD_OFFLINE.sh` and `./VERIFY_OFFLINE.sh` from this archive (without `--online`).

## Validation

- 5 of 5 use cases passed (5 authored) against the running image [`docs/validation/test-results.json`].

## Known issues

- **low** (ReadyStack package): The image refuses to start without NODEBB_ADMIN_PASSWORD, although NodeBB uses it only when it creates the administrator on an empty database [`RSD-nodebb-f4ce8edd89`] (carried from `v4.16.3-CE-ubuntu24.04-r1`, recorded there as `RSD-nodebb-82ea397569`)
- **low** (upstream): NodeBB's asset build writes language files in a run-dependent key order (concurrent mutation in src/meta/languages.js) [`RSD-nodebb-5b666d5e58`] (carried from `v4.16.0-CE-bookworm-r2`, recorded there as `RSD-nodebb-69ef4ce66c`)

## Verify this archive

```
sha256sum -c CHECKSUMS.sha256
./BUILD_OFFLINE.sh && ./VERIFY_OFFLINE.sh --online
cosign verify --key https://readystack.dev/keys/cosign.pub readystack/nodebb:v4.16.9-CE-ubuntu24.04-r10
```

ReadyStack records every signature in the public Sigstore transparency log (Rekor), so the command needs no extra flags.

