FROM debian:bookworm-slim

ARG PDPROBE_VERSION=0.3.3
ARG PDPROBE_LINUX_SHA256=51d26ff12107d38ad1b6235ae63b9145d3d8b993a8dda2d6fe5d271f2e16b205

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates curl \
    && curl -fsSL "https://github.com/raydeoliveira/pdprobe/releases/download/v${PDPROBE_VERSION}/pdprobe-${PDPROBE_VERSION}-linux-x86_64.tar.gz" -o /tmp/pdprobe.tar.gz \
    && echo "${PDPROBE_LINUX_SHA256}  /tmp/pdprobe.tar.gz" | sha256sum -c - \
    && tar -xzf /tmp/pdprobe.tar.gz -C /tmp \
    && install -m 0755 "/tmp/pdprobe-${PDPROBE_VERSION}-linux-x86_64/pdprobe" /usr/local/bin/pdprobe \
    && ln -sf pdprobe /usr/local/bin/pdctl \
    && rm -rf /tmp/pdprobe.tar.gz "/tmp/pdprobe-${PDPROBE_VERSION}-linux-x86_64" /var/lib/apt/lists/*

USER nobody
ENTRYPOINT ["pdprobe", "mcp"]
