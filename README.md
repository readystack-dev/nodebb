[![ReadyStack](https://readystack.dev/logo.svg)](https://readystack.dev)

**Stable, Open-source Releases, Automated** · [readystack.dev](https://readystack.dev)

[![Docker Hub](https://img.shields.io/badge/Docker%20Hub-readystack%2Fnodebb-2496ED?logo=docker&logoColor=white)](https://hub.docker.com/r/readystack/nodebb) [![Docker pulls](https://img.shields.io/docker/pulls/readystack/nodebb)](https://hub.docker.com/r/readystack/nodebb) [![Grade at release](https://img.shields.io/badge/grade%20at%20release-A%20%2894%25%29-2ea44f)](https://readystack.dev/products/nodebb) [![Signed: cosign](https://img.shields.io/badge/signed-cosign-2ea44f)](https://readystack.dev/keys/cosign.pub) ![SBOM: SPDX](https://img.shields.io/badge/SBOM-SPDX-2ea44f) ![Provenance: SLSA v1](https://img.shields.io/badge/provenance-SLSA%20v1-2ea44f) ![Offline rebuild: verified](https://img.shields.io/badge/offline%20rebuild-verified-2ea44f)

# NodeBB: ReadyStack build kit

The offline build kit for the Docker image `readystack/nodebb:v4.16.9-CE-ubuntu24.04-r10`. It holds what the image is built from (upstream source, base images, toolchain, pinned dependencies) and the documents, so the image can be rebuilt with no network access (`docker build --network=none`).

- Release: [v4.16.9-CE-ubuntu24.04-r10](https://github.com/readystack-dev/nodebb/releases/tag/v4.16.9-CE-ubuntu24.04-r10)
- Image: [`docker.io/readystack/nodebb:v4.16.9-CE-ubuntu24.04-r10`](https://hub.docker.com/r/readystack/nodebb/tags), manifest digest `sha256:4a1b7d3a21825e5e23be000f32e86d628e45a75b17573300c1b2116db16033c5`
- Product page: https://readystack.dev/products/nodebb
- Source and build recipe: https://readystack.dev/products/nodebb/recipe
- Build trail: https://readystack.dev/products/nodebb/trail/v4.16.9-CE-ubuntu24.04-r10
- Defects: this repository's Issues (defects recorded from 25 November 2026 on) and https://readystack.dev/defects.html?product=nodebb

## The image

Single container running the NodeBB forum in the foreground against an EXTERNAL database (Valkey in this release's tested setup; NodeBB can also use Redis, MongoDB or PostgreSQL, untested here). Node.js application; the image contains no database.

## Who uses NodeBB and why

Communities and organisations that want a modern discussion forum they host themselves.

NodeBB is forum software with real-time discussions and notifications, categories, user accounts and messaging, a read and write REST API, and plugins and themes for extra features.

A typical use: An open-source project runs its support forum on NodeBB. Questions sit in categories, new replies and notifications appear without reloading the page, the forum works on phones as well as desktops, and plugins add the integrations the project needs.

From the upstream project's own description: https://github.com/NodeBB/NodeBB.

## This release

- Docker Scout policy grade at release: **A** (94%), graded 2026-12-17 with `docker scout policy` (CLI 1.26.0, docker-default configuration).
  - Docker Scout counts 102 packages with copyleft licences (GPL, LGPL, MPL), 96 of them operating-system packages (it counts only packages whose licence it can read; the SBOM lists every component).
- Signed with ReadyStack's release key (fingerprint `04daa92344a52dbc`): https://readystack.dev/keys/cosign.pub.
- Runs as a non-root user (`nodebb`).
- Attestations on the image: an SPDX SBOM and SLSA provenance v1.
- Rebuilt from this kit with network egress blocked on 2026-12-17; the rebuilt image digest is the published one.
- Base: Ubuntu 24.04.

The current grade, measured again every day, is on https://readystack.dev/products/nodebb.

NodeBB is distributed under its upstream licence (GPL-3.0-only); the kit contains upstream's source under that licence, and each vendored component under its own.

## Download

From the [v4.16.9-CE-ubuntu24.04-r10 release](https://github.com/readystack-dev/nodebb/releases/tag/v4.16.9-CE-ubuntu24.04-r10): `ReadyStack-nodebb-v4.16.9-CE-ubuntu24.04-r10.tar.gz` (394.5 MB), SHA-256 `523798d77c68c110b6f26555b02609f9959565162a9775669b6de650f33bd6de`.

```sh
sha256sum --check --ignore-missing SHA256SUMS
```

## Verify and rebuild

The rebuild statement is signed with the ReadyStack release key. Check the signature before you rely on it:

```sh
cosign verify-blob --key https://readystack.dev/keys/cosign.pub \
  --bundle ReadyStack-nodebb-v4.16.9-CE-ubuntu24.04-r10.rebuild.json.sigstore ReadyStack-nodebb-v4.16.9-CE-ubuntu24.04-r10.rebuild.json
```

Unpack with `-p` so file modes are kept, then follow the kit's own README.md and docs/REBUILD.md:

```sh
tar -xpzf ReadyStack-nodebb-v4.16.9-CE-ubuntu24.04-r10.tar.gz
cd v4.16.9-CE-ubuntu24.04-r10
less README.md docs/REBUILD.md
```

The build trail (`ReadyStack-nodebb-v4.16.9-CE-ubuntu24.04-r10.trail.json`, signed the same way, and its Markdown copy) records how this release was built and checked.

## This repository

`recipe/` holds the kit's recipe files (Dockerfiles, build scripts, pins) as published at https://readystack.dev/products/nodebb/recipe. The complete kit is the release download. Each release is a tag here. How to report a vulnerability: [SECURITY.md](SECURITY.md).

## About ReadyStack

**Stable, Open-source Releases, Automated.** ReadyStack releases popular open-source apps every week with every available critical and high security fix applied, plus full documentation, reference data, tests and a build recipe that recreates each release bit-for-bit. Each release is rebuilt from its pinned inputs with the network off, checked against its published digest, signed, and scanned and graded again every day. The images and build kits are free, and ReadyStack is soon to be a nonprofit.

[readystack.dev](https://readystack.dev) · [All products](https://readystack.dev/products.html) · [Build kits on GitHub](https://github.com/readystack-dev) · [Defect log](https://readystack.dev/defects.html) · contact@readystack.dev

— ReadyStack · https://readystack.dev
