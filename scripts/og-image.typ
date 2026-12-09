// Social preview card (Open Graph / Twitter), 1200x630 at 1pt = 1px:
// what Discord, X and others show for a link to the site.
// Regenerate after editing:
//   typst compile --root . --ppi 72 scripts/og-image.typ assets/images/og.png
// then bump `og-image`'s `v` in project.typ, so caches fetch it again.
//
// Fynix's name on the left; on the right, Hamlet's chat and a
// permission card, Fynix views in an app built with it
// (scripts/og/hamlet-panel.jpg), fading into the page.

// The page takes the frame's own background, so it fades in without a
// seam.
#let bg = rgb("#0f0806")
#set page(width: 1200pt, height: 630pt, margin: 0pt, fill: bg)
#set text(font: "Helvetica Neue", fill: rgb("#fcfcfa"))

#let accent = rgb("#fc9867")
#let muted = rgb("#939293")

#place(right + horizon, image("og/hamlet-panel.jpg", width: 700pt))
#place(top + left, dx: 500pt, rect(
  width: 260pt,
  height: 630pt,
  fill: gradient.linear(bg, bg.transparentize(100%)),
))
#place(top + left, rect(width: 502pt, height: 630pt, fill: bg))

#place(left + horizon, dx: 72pt, dy: -24pt, stack(
  dir: ttb,
  text(size: 130pt, weight: "bold", tracking: -4pt)[Fy#text(fill: accent)[nix]],
  44pt,
  text(size: 31pt, fill: rgb("#c1c0c0"))[A reactive view tree,],
  16pt,
  text(size: 31pt, fill: rgb("#c1c0c0"))[styled like a Typst document.],
  34pt,
  text(size: 23pt, fill: accent)[Free and open-source forever · Rust],
))

#place(bottom + left, dx: 72pt, dy: -48pt)[
  #text(size: 22pt, fill: muted)[fynix.voxell.dev]
]
