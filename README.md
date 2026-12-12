# md2pdf (typst-cmarker)

Container-based Markdown → PDF converter using Typst and cmarker.

## Quick Start

Use the prebuilt image — no local build required. Multi-arch
(`linux/amd64`, `linux/arm64` — Apple Silicon), the right variant is
pulled automatically:

```bash
podman pull ghcr.io/app/md2pdf:latest    # or: docker pull ghcr.io/app/md2pdf:latest
./md2pdf.sh file.md
```

The PDF is created next to the source file. Host fonts are picked up
automatically via fontconfig.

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
