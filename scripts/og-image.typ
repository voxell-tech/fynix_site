// Social preview card (Open Graph / Twitter), 1200x630 at 1pt = 1px:
// what Discord, X and others show for a link to the site.
// Regenerate after editing:
//   typst compile --root . --ppi 72 scripts/og-image.typ assets/images/og.png
// then bump `og-image`'s `v` in project.typ, so caches fetch it again.
//
// Fynix's logo and name on the left; on the right, two parts of
// Hamlet's history page, in an app built with Fynix: its commit graph
// and a diff (scripts/og/hamlet-graph.png, hamlet-diff.png).

// The app's own background, so its parts sit on the page unframed.
#let bg = rgb("#0f0905")
#set page(width: 1200pt, height: 630pt, margin: 0pt, fill: bg)
#set text(font: "Helvetica Neue", fill: rgb("#fcfcfa"))

#let accent = rgb("#fc9867")
#let muted = rgb("#939293")

// Both at one scale, points to an app pixel.
#let scale = 0.8pt
#place(top + right, dx: -40pt, dy: 30pt, image("og/hamlet-graph.png", width: 782 * scale))
#place(bottom + right, dx: -40pt, dy: -32pt, image("og/hamlet-diff.png", width: 648 * scale))

#place(top + left, dx: 72pt, dy: 64pt, stack(
  dir: ttb,
  image("/assets/images/logo.svg", height: 112pt),
  38pt,
  text(size: 120pt, weight: "bold", tracking: -3.5pt)[Fy#text(fill: accent)[nix]],
  42pt,
  text(size: 31pt, fill: rgb("#c1c0c0"))[A reactive view tree,],
  16pt,
  text(size: 31pt, fill: rgb("#c1c0c0"))[styled like a Typst document.],
  34pt,
  text(size: 23pt, fill: accent)[Free and open-source forever · Rust],
))

#place(bottom + left, dx: 72pt, dy: -48pt)[
  #text(size: 22pt, fill: muted)[fynix.voxell.dev]
]
