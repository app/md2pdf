#!/bin/sh
# md2pdf: convert a Markdown file to PDF next to the source.
#
# Usage: md2pdf file.md   (paths are relative to /work, the mount point)
set -eu

if [ $# -ne 1 ]; then
  echo "Usage: md2pdf file.md" >&2
  echo "Converts a Markdown file to PDF next to the source." >&2
  echo "Tip: mount your directory at /work:" >&2
  echo "  podman run --rm -v \"\$PWD:/work\" ghcr.io/app/md2pdf:latest file.md" >&2
  exit 1
fi

src=$1

if [ ! -f "/work/$src" ]; then
  echo "Error: /work/$src not found. Mount your directory at /work." >&2
  exit 1
fi

exec typst compile --input mdfile="$src" /template.typ "${src%.*}.pdf"
