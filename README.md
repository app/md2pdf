# md2pdf (typst-cmarker)

[![Build](https://github.com/app/md2pdf/actions/workflows/docker-image.yml/badge.svg?branch=main)](https://github.com/app/md2pdf/actions/workflows/docker-image.yml)
[![Last build](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2Fapp%2Fmd2pdf%2Fstatus%2Fstatus.json)](https://github.com/app/md2pdf/actions/workflows/docker-image.yml)

Container-based Markdown → PDF converter using Typst and cmarker.

## Quick Start

No installation needed — the image is self-contained. Convert any
Markdown file in your current directory:

```bash
echo '# Hello PDF' > hello.md

podman run --rm -v "$PWD:/work" ghcr.io/app/md2pdf:latest hello.md
```

(or `docker run` instead of `podman run`). Result: `hello.pdf` next to
the source file. That's it — no templates or output names to specify.
Download size: ~31 MB.

**File ownership.** With rootless Podman (the default) the PDF is
created as you automatically. Docker runs containers as root by
default, so pass `--user` to keep the PDF yours:

```bash
docker run --rm --user "$(id -u):$(id -g)" -v "$PWD:/work" \
  ghcr.io/app/md2pdf:latest hello.md
```

Need raw Typst? Override the entrypoint with `--entrypoint typst` and
pass normal Typst arguments.

The image is multi-arch (`linux/amd64`, `linux/arm64` — Apple Silicon);
the right variant is pulled automatically. It embeds the **Noto Sans**
font (SIL Open Font License 1.0), so no font installation is needed.

## Helper script

Clone the repo to use `md2pdf.sh`, a thin wrapper that mounts a local
`template.typ` (if present) and runs the same conversion:

```bash
git clone https://github.com/app/md2pdf && cd md2pdf
podman pull ghcr.io/app/md2pdf:latest
./md2pdf.sh hello.md
```

## Build from source

```bash
podman build -t ghcr.io/app/md2pdf .
```

Or use the image built by GitHub Actions on every push to `main`
(`ghcr.io/app/md2pdf:latest`, plus a `sha-<commit>` tag).

Multi-arch: `linux/amd64` and `linux/arm64` (matches the upstream
Typst image, which does not publish 32-bit ARM binaries).

## Automated updates

A scheduled GitHub Actions workflow (`Update dependencies`, every Monday)
checks for new Typst and cmarker releases and pushes version bumps to `main`,
which rebuilds the image automatically. Manual trigger:
**Actions → Update dependencies → Run workflow**.

## Requirements

- Podman or Docker
- Bash (only for the helper script)
