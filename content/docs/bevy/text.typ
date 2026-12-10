#import "@tola/source:0.0.0": tola-meta
#import "/components/demo.typ": shot

#tola-meta((
  title: "Text and icons · Bevy Fynix",
  summary: "Label, rich text, editable rich text, and icons in Bevy Fynix.",
  layout: "docs",
))

= Text and icons

== Label and rich

`label` is one style of text. `rich` mixes several.

#shot("text", "Body text, a large bold label, a dim label, and one line of mixed styles", 249)

#table(
  columns: 2,
  table.header([`label` prop], [When unset]),
  [`size`], [The theme's `body_size()`],
  [`tone`], [`Tone::Body`],
  [`bold`], [`false`],
  [`wrap`], [`true`],
)

== Rich field

`rich_field` edits text that can hold atoms: views inside a line, such
as a file or a mention.

#shot("rich_field", "A text field reading: Have a look at main.rs first, with main.rs in the accent colour", 298)

The field owns its content. Read and edit it through the `RichField`
component on its root, with `plain()`, `insert_atom(..)` and
`set_content(..)`.

== Icons

An icon is an image drawn in a tone. `CHEVRON`, `CLOSE` and `PLUS` ship
with Bevy Fynix.

#shot("icons", "A plus, a red cross, and a large chevron", 78)

Use your own with `icon(handle)`, or draw one from lines with
`icons::line_icon`.
