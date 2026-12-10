#import "@tola/source:0.0.0": tola-meta
#import "/components/demo.typ": example

#tola-meta((
  title: "Layout · Bevy Fynix",
  summary: "Rows, columns, and the Frame props that size, space and align them.",
  layout: "docs",
))

= Layout

Layout is flexbox. `row` and `column` are a `Frame` with children, and
every `Frame` prop works on them.

== Grow

`grow` takes a share of the free space.

#example("toolbar")

== Justify and align

`justify` places children along the direction, and `align` across it.

#example("justify")

== Padding, fill and border

`padding` is inside the fill and `margin` is outside it. `border` needs
a `border_color` to show.

#example("notice")

== Frame props

#table(
  columns: 2,
  table.header([Prop], [Sets]),
  [`gap`], [Space between children. The theme's `gap()` when unset.],
  [`padding`, `margin`], [Space inside and outside the frame.],
  [`width`, `height`], [Size. Also `min_` and `max_` forms.],
  [`grow`, `shrink`], [Share of the free or missing space.],
  [`justify`, `align`], [Placement of children.],
  [`position`, `inset`], [Absolute placement against the parent.],
  [`overflow`], [Clipping.],
  [`fill`, `radius`, `border`], [The surface.],
  [`opacity`, `scale`], [Applied after layout.],
  [`z`], [Stacking order in the window.],
)

== Scroll and overlay

`scroll(..)` is a column that scrolls what does not fit. Give it a
height, or a parent that has one.

`overlay(..)` fills its parent without taking space in its layout. The
pointer passes through it.

== Views without a frame

For a view with no frame props, such as a wrapper, use `.padded(..)`,
`.wide(..)`, `.tall(..)` and `.grown(..)`.
