# Provenance — NodeBB (`v4.16.9-CE-ubuntu24.04-r1`)

Every item below is copied from a record in this archive; the record is named in brackets.

## Source

- Upstream repository: https://github.com/NodeBB/NodeBB
- Revision built: `v4.16.9` (commit `9df08d2c0987fdce6047992e4274cb2cbfd1948d`)
- Source tree: `6a6d1348fa2fafd76dea0c49bbb9f18ead2fcfc5b36ff252b7b653afd6a45d98` over 5803 files [`docs/provenance/SOURCE_TREE_HASH.json`]
- Community Edition only: enterprise code is removed or refused before the build (CE audit at acquire).

## Build

- Method: `source-rebuild-node`; base image `ubuntu:24.04`
- Built with `--network=none` from vendored source, dependencies and base images; BuildKit pinned to `moby/buildkit:v0.31.2` (shipped in `toolchain/`).
- SOURCE_DATE_EPOCH: `1795543257` [`SOURCE_DATE_EPOCH.txt`]
- Frozen inputs: [`docs/provenance/FREEZE_MANIFEST.json`], build recipe: [`docs/provenance/BUILD_RECIPE.json`].

## Output

- Published image: `readystack/nodebb:v4.16.9-CE-ubuntu24.04-r1` — index digest `sha256:cf9055675c48b6e9d562d15edbc0dcb744cb5d49abd3ea59db8cc66dcb8dd85a` [`docs/provenance/LOCKED_DIGEST.txt`]
- linux/amd64 image digest `sha256:2bb1fb0de15d2d38e0d789a232436310e7cece49ed7fac0f293cb414d8110e50` — reproduced from this archive before publishing [`docs/provenance/REPRO_VERIFICATION.json`].

## Attestations and signature

- SBOM + SLSA provenance attached to the image: attached: an SPDX SBOM and SLSA v1 provenance [`docs/provenance/SCOUT_VERDICT.json`]
- cosign signature by the ReadyStack release key: verified before publishing. Check it: `cosign verify --key https://readystack.dev/keys/cosign.pub readystack/nodebb:v4.16.9-CE-ubuntu24.04-r1`

## Pinned inputs, and why

- 15 pinned inputs, each with where it came from, why this one, how it was checked and when it was decided: `docs/PINS.md` [`docs/provenance/PINS.json`] (upstream source 2, base and build images 2, image digests 1, language runtimes and toolchains 1, dependency versions readystack sets 2, pins in the kit's dockerfiles 3, readystack's build engine 1, dependencies upstream chose 2, services the release checks run beside 1).

## Build trail

- How this release passed through the ReadyStack harness, record by record (every chain, drive, stage, review round, defect and check, each naming the record it is copied from): `ReadyStack-nodebb-v4.16.9-CE-ubuntu24.04-r1.trail.json`, published beside this archive and signed with the release key (`ReadyStack-nodebb-v4.16.9-CE-ubuntu24.04-r1.trail.json.sigstore`), and readable at https://readystack.dev/products/nodebb/trail/v4.16.9-CE-ubuntu24.04-r1.

