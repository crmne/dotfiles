# The image Takt runs this repository's tests in:
#   python3 -m unittest discover -s tests
# bubblewrap is left out: it can't create namespaces in an unprivileged
# container, so the sandboxed apply tests skip here and run on a desktop.
FROM python:3.13-slim-trixie AS ci

# renovate: datasource=github-releases depName=twpayne/chezmoi
ARG CHEZMOI_VERSION=2.74.2
ARG TARGETARCH

RUN apt-get update \
 && apt-get install -y --no-install-recommends ca-certificates curl fontconfig git \
 && curl -fsSL -o /tmp/chezmoi.deb \
      "https://github.com/twpayne/chezmoi/releases/download/v${CHEZMOI_VERSION}/chezmoi_${CHEZMOI_VERSION}_linux_${TARGETARCH:-amd64}.deb" \
 && apt-get install -y /tmp/chezmoi.deb \
 && rm -rf /tmp/chezmoi.deb /var/lib/apt/lists/*

WORKDIR /src
