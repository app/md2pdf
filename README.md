# md2pdf (typst-cmarker)

Container-based Markdown → PDF converter using Typst and cmarker.

## Quick Start

No installation needed — the image is self-contained. Convert any
Markdown file in your current directory:

```bash
echo '# Hello PDF' > hello.md

podman run --rm -v "$PWD:/work" ghcr.io/app/md2pdf:latest \
  compile --input mdfile=hello.md /template.typ hello.pdf
```

(or `docker run` instead of `podman run`). Result: `hello.pdf` next to
the source file.

The image is multi-arch (`linux/amd64`, `linux/arm64` — Apple Silicon);
the right variant is pulled automatically. Without host fonts it uses
Typst's embedded fonts; with the helper script below it picks up your
system fonts.

## Helper script (host fonts)

Clone the repo to use `md2pdf.sh`, which automatically mounts your
system fonts (via fontconfig) for nicer typography:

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
