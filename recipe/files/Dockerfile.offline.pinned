# GENERATED L-009 hermetic Node build (--network=none, SBOM+SLSA-attestation-producing).
# Pinned base from BASE_IMAGE_DIGESTS.lock; vendored resolved /app tree + debs from Dockerfile.vendor.
# NO install verb offline — the fully-resolved, prod-pruned node_modules is COPYd verbatim.
FROM ubuntu:24.04@sha256:71ce974fca8456629225ce15108a7d8907a5a24da3afc1d45936d043dbf0d8eb AS nodedist
COPY vendored/node/ /nodedist/
RUN cd /nodedist && echo 'dde10a3a9dc4b3a942ecd0aef322dd9ed3ad869eebe7988cfba8101efd6ea937  node-v24.24.0-linux-x64.tar.gz' | sha256sum -c - && \
    mkdir -p /opt/node && tar -xzf node-v24.24.0-linux-x64.tar.gz -C /opt/node --strip-components=1 --no-same-owner && \
    mkdir -p /opt/node/share/doc/nodejs && mv /opt/node/LICENSE /opt/node/share/doc/nodejs/LICENSE && \
    rm -rf /opt/node/CHANGELOG.md /opt/node/README.md /opt/node/lib/node_modules/npm /opt/node/lib/node_modules/corepack /opt/node/bin/npm /opt/node/bin/npx /opt/node/bin/corepack
FROM ubuntu:24.04@sha256:71ce974fca8456629225ce15108a7d8907a5a24da3afc1d45936d043dbf0d8eb
ENV DEBIAN_FRONTEND=noninteractive NODE_ENV=production NODEBB_URL=http://localhost:4567 NODEBB_DB=redis NODEBB_PORT=4567
RUN --mount=type=bind,source=vendored/debs,target=/tmp/debs \
    set --; for f in /tmp/debs/*.deb; do [ -e "$f" ] && set -- "$@" "$f"; done; \
    for pass in 1 2 3 4 5; do [ $# -eq 0 ] || dpkg -i --skip-same-version "$@" >/dev/null 2>&1 && break; done; \
    dpkg --configure -a && bad= && for d in "$@"; do p=$(dpkg-deb -f "$d" Package) v=$(dpkg-deb -f "$d" Version); \
      case "$(dpkg-query -W -f='${Version} ${db:Status-Abbrev}' "$p" 2>/dev/null)" in "$v ii"*) ;; *) bad="$bad $p=$v" ;; esac; done && \
    { [ -z "$bad" ] || { echo "vendored debs not installed at their vendored version:$bad" >&2; false; }; } && \
    rm -rf /var/lib/apt/lists/* \
           /var/log/dpkg.log /var/log/alternatives.log /var/log/apt /var/cache/ldconfig/aux-cache /var/cache/fontconfig
COPY --from=nodedist /opt/node/ /usr/local/
ARG SOURCE_DATE_EPOCH=1798106743
RUN node --version && groupadd -r -g 1001 nodebb && useradd -r -u 1001 -g nodebb -d /app -m nodebb && \
    : "${SOURCE_DATE_EPOCH:?SOURCE_DATE_EPOCH must be set for a reproducible build}" && \
    sed -ri "s/^([^:]*:[^:]*):[0-9]*:/\1:$((SOURCE_DATE_EPOCH/86400)):/" /etc/shadow && \
    rm -f /etc/passwd- /etc/shadow- /etc/group- /etc/gshadow-
COPY --chown=nodebb:nodebb vendored/nodebb-src/ /app/
RUN mkdir -p /app /app/public/uploads /app/logs && chown -R nodebb:nodebb /app /app/public/uploads /app/logs
COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chown nodebb:nodebb /usr/local/bin/entrypoint.sh; chmod 0755 /usr/local/bin/entrypoint.sh
LABEL org.opencontainers.image.title="NodeBB"
LABEL org.opencontainers.image.version="v4.16.9-CE-ubuntu24.04-r14"
LABEL org.opencontainers.image.licenses="GPL-3.0-only"
LABEL org.opencontainers.image.source="https://github.com/readystack-dev/nodebb"
LABEL org.opencontainers.image.description="Self-hosted community forum platform"
LABEL org.opencontainers.image.vendor="ReadyStack.dev"
LABEL readystack.product="nodebb"
LABEL readystack.edition="CE"
LABEL readystack.build_method="source-rebuild-node"
LABEL readystack.license.notice="GPL-3.0-only; corresponding source is provided in the shipped archive"
LABEL org.opencontainers.image.revision="9df08d2c0987fdce6047992e4274cb2cbfd1948d"
LABEL readystack.upstream.source="https://github.com/NodeBB/NodeBB"
LABEL org.opencontainers.image.url="https://readystack.dev/products/nodebb"
LABEL org.opencontainers.image.documentation="https://github.com/readystack-dev/nodebb#readme"
LABEL org.opencontainers.image.authors="ReadyStack <contact@readystack.dev>"
HEALTHCHECK --interval=5s --timeout=30s --start-period=90s \
  CMD curl -fsS -o /dev/null http://127.0.0.1:4567/api/v3/ping || exit 1
USER nodebb
WORKDIR /app
EXPOSE 4567
ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
