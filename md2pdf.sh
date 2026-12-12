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

# Populates FONT_VOLS and FONT_PATH_ARGS with font directories
# discovered via fontconfig (distro-agnostic)
collect_fonts() {
  FONT_VOLS=()
  FONT_PATH_ARGS=()
  command -v fc-list &>/dev/null || return
  while IFS= read -r dir; do
    FONT_VOLS+=("-v" "$dir:$dir:ro")
    FONT_PATH_ARGS+=("--font-path" "$dir")
  done < <(fc-list : file | sed 's|/[^/]*:[[:space:]]*$||' | sort -u)
}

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

# Prefer the repo-local template (single source of truth with the image);
# the image also ships an identical one at /template.typ as a fallback
if [ -f "$SCRIPT_DIR/template.typ" ]; then
  RUN_ARGS+=(-v "$SCRIPT_DIR/template.typ:/template.typ:ro")
fi

collect_fonts
RUN_ARGS+=("${FONT_VOLS[@]}")

echo "Compiling $MD_FILE -> $PDF_OUTPUT..."

"$CONTAINER_ENGINE" "${RUN_ARGS[@]}" \
  ghcr.io/app/md2pdf \
  compile "${FONT_PATH_ARGS[@]}" --input mdfile="$MD_FILE" /template.typ "$PDF_OUTPUT"

echo "PDF created: $MD_DIR/$PDF_OUTPUT"
