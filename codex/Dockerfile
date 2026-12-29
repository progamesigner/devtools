# syntax=docker/dockerfile:1

ARG ALPINE_VERSION=3.24.0
ARG BUN_VERSION=latest
ARG GH_VERSION=latest
ARG JQ_VERSION=latest
ARG TINI_VERSION=latest
ARG UBUNTU_VERSION=latest
ARG UV_VERSION=latest

FROM ghcr.io/astral-sh/uv:${UV_VERSION} AS uv
FROM ghcr.io/jqlang/jq:${JQ_VERSION} AS jq
FROM oven/bun:${BUN_VERSION} AS bun

FROM alpine:${ALPINE_VERSION} AS downloader

ARG GH_VERSION
ARG TINI_VERSION

RUN apk add --no-cache curl tar \
 && arch=$(uname -m) \
 && if [ "$arch" = "x86_64" ]; then GH_ARCH="amd64"; \
    elif [ "$arch" = "aarch64" ]; then GH_ARCH="arm64"; \
    else GH_ARCH="$arch"; fi \
 && curl -fsSL https://github.com/cli/cli/releases/download/v${GH_VERSION}/gh_${GH_VERSION}_linux_${GH_ARCH}.tar.gz -o gh.tar.gz \
 && tar xzf gh.tar.gz \
 && mv gh_${GH_VERSION}_linux_${GH_ARCH}/bin/gh /gh \
 && if [ "$arch" = "x86_64" ]; then TINI_ARCH="amd64"; \
    elif [ "$arch" = "aarch64" ]; then TINI_ARCH="arm64"; \
    else TINI_ARCH="$arch"; fi \
 && curl -fsSL https://github.com/krallin/tini/releases/download/v${TINI_VERSION}/tini-static-${TINI_ARCH} -o /tini \
 && chmod +x /tini

FROM ubuntu:${UBUNTU_VERSION} AS app

ARG DEBIAN_FRONTEND=noninteractive

RUN apt-get update \
 && apt-get install --yes --no-install-recommends \
        bubblewrap \
        build-essential \
        ca-certificates \
        curl \
        git \
        pipx \
        python3 \
        python3-pip \
        sudo \
 && rm -rf /var/lib/apt/lists/*

COPY --chmod=0755 --chown=ubuntu:ubuntu docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh
COPY --from=bun /usr/local/bin/bun /usr/local/bin/
COPY --from=downloader /gh /usr/local/bin/gh
COPY --from=downloader /tini /usr/bin/tini
COPY --from=jq /jq /usr/local/bin/jq
COPY --from=uv /uv /uvx /usr/local/bin/

ARG BUN_VERSION
ARG GH_VERSION
ARG JQ_VERSION
ARG TINI_VERSION
ARG UV_VERSION

RUN mkdir -p /licenses/bun /licenses/gh /licenses/jq /licenses/tini /licenses/uv

ADD --chmod=0644 https://raw.githubusercontent.com/oven-sh/bun/bun-v${BUN_VERSION}/LICENSE.md /licenses/bun/LICENSE.md
ADD --chmod=0644 https://raw.githubusercontent.com/spdx/license-list-data/v3.28.0/text/MIT.txt https://raw.githubusercontent.com/spdx/license-list-data/v3.28.0/text/LGPL-2.0-only.txt https://raw.githubusercontent.com/spdx/license-list-data/v3.28.0/text/LGPL-2.1-only.txt /licenses/bun/
ADD --chmod=0644 https://raw.githubusercontent.com/cli/cli/v${GH_VERSION}/LICENSE /licenses/gh/LICENSE
ADD --chmod=0644 https://raw.githubusercontent.com/jqlang/jq/jq-${JQ_VERSION}/COPYING /licenses/jq/COPYING
ADD --chmod=0644 https://raw.githubusercontent.com/krallin/tini/v${TINI_VERSION}/LICENSE /licenses/tini/LICENSE
ADD --chmod=0644 https://raw.githubusercontent.com/astral-sh/uv/${UV_VERSION}/LICENSE-MIT https://raw.githubusercontent.com/astral-sh/uv/${UV_VERSION}/LICENSE-APACHE /licenses/uv/

RUN mkdir -p /home/ubuntu/.codex \
 && chown -R ubuntu:ubuntu /home/ubuntu/.codex

ENV PATH=/home/ubuntu/.local/bin:${PATH}

USER ubuntu

WORKDIR /workspace

VOLUME ["/workspace", "/home/ubuntu/.codex"]

ENTRYPOINT ["/usr/bin/tini", "-g", "--", "/usr/local/bin/docker-entrypoint.sh"]
