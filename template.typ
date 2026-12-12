#import "@preview/cmarker:0.1.10"
#let filename = sys.inputs.at("mdfile", default: none)

// Page
#set page(margin: (x: 2.5cm, y: 2.5cm))

// Font: clean sans-serif, better readability for business documents.
// Noto Sans (variable, OFL-1.0) is embedded in the image at
// /usr/share/fonts/md2pdf and discovered automatically.
#set text(
  font: "Noto Sans",
  size: 10.5pt,
  lang: "ru",
)

// Line height and paragraph spacing
#set par(
  leading: 0.75em,
  spacing: 1.4em,
  justify: false,
)

// Horizontal rules — thin and light
#show line: _ => block(
  width: 100%,
  height: 1pt,
  fill: luma(200),
)

// Headings use Typst's built-in styling (bold, 1.4em/1.2em by level) and
// built-in spacing (block above/below, sticky). Do not add a custom
// `#show heading` rule: weak spacers around the heading collapse the
// built-in above/below spacing and glue headings to the surrounding text.

// Typst cannot fetch remote images (no network access when compiling),
// so an image with an http(s) URL would abort the whole build. Override
// cmarker's image handler: render remote images as their alt text, which
// also keeps an enclosing link intact (e.g. a badge still links to its
// target). Local images are passed through to Typst unchanged.
#let image-safe(src, alt: none, ..args) = {
  if src.starts-with("http://") or src.starts-with("https://") {
    if alt != none { [#alt] } else { [] }
  } else {
    image(src, alt: alt, ..args)
  }
}

#if filename != none {
  cmarker.render(
    read("/work/" + filename),
    scope: (image: image-safe),
  )
}
