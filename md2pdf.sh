#!/bin/bash

# ---------------------------------------------------------------------------
# Helper functions
# ---------------------------------------------------------------------------

usage() {
  echo "Usage: $0 file.md"
  exit 1
}

# Directory of this script; template.typ lives next to it
SCRIPT_DIR=$(cd "$(dirname "$0")" && pwd)

# ---------------------------------------------------------------------------
# Main
# ---------------------------------------------------------------------------

# Container engine: prefer podman, fall back to docker
CONTAINER_ENGINE=$(command -v podman || command -v docker)
if [ -z "$CONTAINER_ENGINE" ]; then
  echo "Error: neither podman nor docker found in PATH" >&2
  exit 1
fi

[ -z "$1" ] && usage

MD_INPUT=$(realpath "$1")
MD_DIR=$(dirname "$MD_INPUT")
MD_FILE=$(basename "$MD_INPUT")
PDF_OUTPUT="${MD_FILE%.*}.pdf"

RUN_ARGS=(run --rm -v "$MD_DIR:/work" -w /work)

# Docker runs containers as root by default, which would leave the PDF
# owned by root on the host. Run as the invoking user instead. (Rootless
# Podman already maps the container user to the host user, so no flag
# is needed there.)
case "$CONTAINER_ENGINE" in
  *docker) RUN_ARGS+=(--user "$(id -u):$(id -g)") ;;
esac

# Prefer the repo-local template (single source of truth with the image);
# the image also ships an identical one at /template.typ as a fallback
if [ -f "$SCRIPT_DIR/template.typ" ]; then
  RUN_ARGS+=(-v "$SCRIPT_DIR/template.typ:/template.typ:ro")
fi

echo "Compiling $MD_FILE -> $PDF_OUTPUT..."

"$CONTAINER_ENGINE" "${RUN_ARGS[@]}" ghcr.io/app/md2pdf "$MD_FILE"

echo "PDF created: $MD_DIR/$PDF_OUTPUT"
