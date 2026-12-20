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
// built-in block spacing (above/below, sticky). The built-in spacing below
// a heading (0.75em of the body font, at every level) is too tight, so
// widen it with a show-set rule — the official way to adjust heading
// spacing; it keeps `above` and `sticky` intact. Note that `em` here
// resolves against the heading's own font size (1.4x/1.2x/1.0x the body
// size), so 0.75em yields ~1.05/0.9/0.75em of the body font for levels
// 1/2/3+: less than the spacing above (1.8em/1.44em), but clearly visible.
// Do not use show-function rules with weak v() spacers around headings:
// weak spacers collapse the built-in spacing and glue headings to text.
#show heading: set block(below: 0.75em)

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
