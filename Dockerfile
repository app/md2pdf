# syntax=docker/dockerfile:1

# Pinned Typst release provides the statically linked (musl) binary
FROM ghcr.io/typst/typst:0.15.1 AS typst

FROM alpine:3.23

# Typst binary only — no build tools, no extra packages needed
COPY --from=typst /bin/typst /bin/typst

# cmarker package ships prebuilt WASM; download with busybox wget so no
# curl/tar packages are required and everything stays in one layer.
# Installed under a world-readable path (not /root) and pointed at via
# XDG_DATA_HOME so the image also works when run with --user <non-root>.
ARG CMARKER_VERSION=0.1.10
ENV XDG_DATA_HOME=/usr/local/share
RUN set -eux; \
    pkg_dir="${XDG_DATA_HOME}/typst/packages/preview/cmarker/${CMARKER_VERSION}"; \
    mkdir -p "$pkg_dir"; \
    wget -qO- "https://packages.typst.org/preview/cmarker-${CMARKER_VERSION}.tar.gz" \
      | tar -xz -C "$pkg_dir"; \
    chmod -R a+rX "${XDG_DATA_HOME}/typst"

# Noto Sans variable fonts (normal + italic), SIL Open Font License 1.0.
# Pinned to a google/fonts commit for reproducibility. Placed in
# /usr/share/fonts so typst discovers them automatically (no fontconfig
# needed; typst falls back to scanning standard font directories).
ARG GFONTS_SHA=8b0a1d0f5983c89bc2b93f1b5fb55f9e252744b5
RUN set -eux; \
    font_dir="/usr/share/fonts/md2pdf"; \
    mkdir -p "$font_dir"; \
    base="https://raw.githubusercontent.com/google/fonts/${GFONTS_SHA}/ofl/notosans"; \
    wget -qO "$font_dir/NotoSans.ttf" "$base/NotoSans%5Bwdth,wght%5D.ttf"; \
    wget -qO "$font_dir/NotoSans-Italic.ttf" "$base/NotoSans-Italic%5Bwdth,wght%5D.ttf"; \
    wget -qO "$font_dir/OFL.txt" "$base/OFL.txt"

# Baked-in template so the image is self-contained
COPY template.typ /template.typ

# Friendly entrypoint: takes just the Markdown file name and writes
# the PDF next to it. For raw typst use --entrypoint typst.
COPY entrypoint.sh /usr/local/bin/md2pdf
RUN chmod +x /usr/local/bin/md2pdf

LABEL org.opencontainers.image.title="md2pdf" \
      org.opencontainers.image.description="Markdown to PDF converter (Typst + cmarker)" \
      org.opencontainers.image.source="https://github.com/app/md2pdf" \
      org.opencontainers.image.licenses="MIT"

WORKDIR /work
ENTRYPOINT ["/usr/local/bin/md2pdf"]
