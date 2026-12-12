# md2pdf (typst-cmarker)

Container-based Markdown → PDF converter using Typst and cmarker.

## Quick Start

For someone who has never used this project — from zero to a PDF:

```bash
# 1. Get the repo (it contains the md2pdf.sh helper script)
git clone https://github.com/app/md2pdf && cd md2pdf

# 2. Pull the prebuilt image (no local build needed)
podman pull ghcr.io/app/md2pdf:latest    # or: docker pull ghcr.io/app/md2pdf:latest

# 3. Convert your first file
echo '# Hello PDF' > hello.md
./md2pdf.sh hello.md
```

Result: `hello.pdf` next to the source file. Host fonts are picked up
automatically via fontconfig.

The image is multi-arch (`linux/amd64`, `linux/arm64` — Apple Silicon);
the right variant is pulled automatically.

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
- Bash
