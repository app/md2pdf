# md2pdf (typst-cmarker)

[![Build](https://github.com/app/md2pdf/actions/workflows/docker-image.yml/badge.svg?branch=main)](https://github.com/app/md2pdf/actions/workflows/docker-image.yml)
[![Last build](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2Fapp%2Fmd2pdf%2Fstatus%2Fstatus.json)](https://github.com/app/md2pdf/actions/workflows/docker-image.yml)

Container-based Markdown → PDF converter using Typst and cmarker.

## Quick Start

Create a test file:

```bash
echo '# Hello PDF' > hello.md
```

Convert with Podman:

```bash
podman run --rm -v "$PWD:/work" ghcr.io/app/md2pdf:latest hello.md
```

Or with Docker:

```bash
docker run --rm --user "$(id -u):$(id -g)" -v "$PWD:/work" ghcr.io/app/md2pdf:latest hello.md
```

`hello.pdf` is created next to the source file.

## Notes

**File ownership.** Rootless Podman (the default) creates the PDF as you
automatically. Docker runs containers as root by default, so the `--user`
flag keeps the PDF yours.

**The image.** Multi-arch (`linux/amd64`, `linux/arm64` — Apple Silicon,
the right variant is pulled automatically). Downloads as ~32 MB of
compressed layers and unpacks to ~70 MB on disk. Embeds Noto Sans
(SIL Open Font License 1.0).

**Raw Typst.** Override the entrypoint (`--entrypoint typst`) to pass
normal Typst arguments.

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

## Automated updates

A scheduled GitHub Actions workflow (`Update dependencies`, every Monday)
checks for new Typst and cmarker releases and pushes version bumps to `main`,
which rebuilds the image automatically. Manual trigger:
**Actions → Update dependencies → Run workflow**.

## Requirements

- Podman or Docker
- Bash (only for the helper script)
