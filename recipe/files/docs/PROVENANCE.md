# Provenance — NodeBB (`v4.16.8-CE-ubuntu24.04-r2`)

Every item below is copied from a record in this archive; the record is named in brackets.

## Source

- Upstream repository: https://github.com/NodeBB/NodeBB
- Revision built: `v4.16.8` (commit `f7ee36d64fee09a39229836dbabad79044f18172`)
- Source tree: `6a6d1348fa2fafd76dea0c49bbb9f18ead2fcfc5b36ff252b7b653afd6a45d98` over 5803 files [`docs/provenance/SOURCE_TREE_HASH.json`]
- Community Edition only: enterprise code is removed or refused before the build (CE audit at acquire).

## Build

- Method: `source-rebuild-node`; base image `ubuntu:24.04`
- Built with `--network=none` from vendored source, dependencies and base images; BuildKit pinned to `moby/buildkit:v0.31.2` (shipped in `toolchain/`).
- SOURCE_DATE_EPOCH: `1795161162` [`SOURCE_DATE_EPOCH.txt`]
- Frozen inputs: [`docs/provenance/FREEZE_MANIFEST.json`], build recipe: [`docs/provenance/BUILD_RECIPE.json`].

## Output

- Published image: `readystack/nodebb:v4.16.8-CE-ubuntu24.04-r2` — index digest `sha256:5f9856be6e6d8be57d10db1a072905063bf747ac1699b8982c470d837cbf5d6f` [`docs/provenance/LOCKED_DIGEST.txt`]
- linux/amd64 image digest `sha256:b167955e187714eceb41175041922276b0fedfa7e58f953a472abb720738a96c` — reproduced from this archive before publishing [`docs/provenance/REPRO_VERIFICATION.json`].

## Attestations and signature

- SBOM + SLSA provenance attached to the image: attached: an SPDX SBOM and SLSA v1 provenance [`docs/provenance/SCOUT_VERDICT.json`]
- cosign signature by the ReadyStack release key: verified before publishing. Check it: `cosign verify --key https://readystack.dev/keys/cosign.pub readystack/nodebb:v4.16.8-CE-ubuntu24.04-r2`

## Pinned inputs, and why

- 15 pinned inputs, each with where it came from, why this one, how it was checked and when it was decided: `docs/PINS.md` [`docs/provenance/PINS.json`] (upstream source 2, base and build images 2, image digests 1, language runtimes and toolchains 1, dependency versions readystack sets 2, pins in the kit's dockerfiles 3, readystack's build engine 1, dependencies upstream chose 2, services the release checks run beside 1).

## Build trail

- How this release passed through the ReadyStack harness, record by record (every chain, drive, stage, review round, defect and check, each naming the record it is copied from): `ReadyStack-nodebb-v4.16.8-CE-ubuntu24.04-r2.trail.json`, published beside this archive and signed with the release key (`ReadyStack-nodebb-v4.16.8-CE-ubuntu24.04-r2.trail.json.sigstore`), and readable at https://readystack.dev/products/nodebb/trail/v4.16.8-CE-ubuntu24.04-r2.

