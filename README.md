# NodeBB: ReadyStack build kit

The offline build kit for the Docker image `readystack/nodebb:v4.16.8-CE-ubuntu24.04-r2`. It holds what the image is built from (upstream source, base images, toolchain, pinned dependencies) and the documents, so the image can be rebuilt with no network access (`docker build --network=none`).

- Release: [v4.16.8-CE-ubuntu24.04-r2](https://github.com/readystack-dev/nodebb/releases/tag/v4.16.8-CE-ubuntu24.04-r2)
- Image: [`docker.io/readystack/nodebb:v4.16.8-CE-ubuntu24.04-r2`](https://hub.docker.com/r/readystack/nodebb/tags), manifest digest `sha256:b167955e187714eceb41175041922276b0fedfa7e58f953a472abb720738a96c`
- Product page: https://readystack.dev/products/nodebb
- Defects: this repository's Issues (defects recorded from 25 November 2026 on) and https://readystack.dev/defects.html?product=nodebb

NodeBB is distributed under its upstream licence (GPL-3.0-only); the kit contains upstream's source under that licence, and each vendored component under its own.

## Download

From the [v4.16.8-CE-ubuntu24.04-r2 release](https://github.com/readystack-dev/nodebb/releases/tag/v4.16.8-CE-ubuntu24.04-r2): `ReadyStack-nodebb-v4.16.8-CE-ubuntu24.04-r2.tar.gz` (395.0 MB), SHA-256 `e96f456a95d114a7b91e724fe26dd1231a91a9892c3704c7b5e5aeed57760e7c`.

```sh
sha256sum --check --ignore-missing SHA256SUMS
```

## Verify and rebuild

The rebuild statement is signed with the ReadyStack release key. Check the signature before you rely on it:

```sh
cosign verify-blob --key https://readystack.dev/keys/cosign.pub \
  --bundle ReadyStack-nodebb-v4.16.8-CE-ubuntu24.04-r2.rebuild.json.sigstore ReadyStack-nodebb-v4.16.8-CE-ubuntu24.04-r2.rebuild.json
```

Unpack with `-p` so file modes are kept, then follow the kit's own README.md and docs/REBUILD.md:

```sh
tar -xpzf ReadyStack-nodebb-v4.16.8-CE-ubuntu24.04-r2.tar.gz
cd v4.16.8-CE-ubuntu24.04-r2
less README.md docs/REBUILD.md
```

The build trail (`ReadyStack-nodebb-v4.16.8-CE-ubuntu24.04-r2.trail.json`, signed the same way, and its Markdown copy) records how this release was built and checked.

## This repository

`recipe/` holds the kit's recipe files (Dockerfiles, build scripts, pins) as published at https://readystack.dev/products/nodebb/recipe. The complete kit is the release download. Each release is a tag here.
