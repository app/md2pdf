# syntax=docker/dockerfile:1

# Pinned Typst release provides the statically linked (musl) binary
FROM ghcr.io/typst/typst:0.15.1 AS typst

FROM alpine:3.23

# Typst binary only — no build tools, no extra packages needed
COPY --from=typst /bin/typst /bin/typst

# cmarker package ships prebuilt WASM; download with busybox wget so no
# curl/tar packages are required and everything stays in one layer
ARG CMARKER_VERSION=0.1.10
RUN set -eux; \
    pkg_dir="/root/.local/share/typst/packages/preview/cmarker/${CMARKER_VERSION}"; \
    mkdir -p "$pkg_dir"; \
    wget -qO- "https://packages.typst.org/preview/cmarker-${CMARKER_VERSION}.tar.gz" \
      | tar -xz -C "$pkg_dir"

# Baked-in template so the image is self-contained:
# podman run --rm -v "$PWD:/work" ghcr.io/app/md2pdf:latest \
#   compile --input mdfile=file.md /template.typ file.pdf
COPY template.typ /template.typ

LABEL org.opencontainers.image.title="md2pdf" \
      org.opencontainers.image.description="Markdown to PDF converter (Typst + cmarker)" \
      org.opencontainers.image.source="https://github.com/app/md2pdf" \
      org.opencontainers.image.licenses="MIT"

WORKDIR /work
ENTRYPOINT ["typst"]
