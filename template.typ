#import "@preview/cmarker:0.1.10"
#let filename = sys.inputs.at("mdfile", default: none)

// Page
#set page(margin: (x: 2.5cm, y: 2.5cm))

// Font: clean sans-serif, better readability for business documents.
// If none of these are available (e.g. no host fonts mounted), Typst
// falls back to its embedded fonts automatically.
#set text(
  font: ("Noto Sans", "Liberation Sans", "DejaVu Sans"),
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

// Headings — small spacing above and below
#show heading: it => {
  v(0.6em, weak: true)
  it
  v(0.6em, weak: true)
}

#if filename != none {
  cmarker.render(read("/work/" + filename))
}
