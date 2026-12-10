#import "@tola/source:0.0.0": tola-meta
#import "/components/demo.typ": example, region
#import "/components/visuals.typ": ladder

#tola-meta((
  title: "Styles · Bevy Fynix",
  summary: "Reusable looks with Style, the built-in button styles, and the order styling layers apply in.",
  layout: "docs",
))

= Styles

A style is a rule bundle that gives a view a look. Apply one with
`.rules(..)`.

== Button styles

#example("looks", caption: [Hover and press them.])

#table(
  columns: 2,
  table.header([Bundle], [Look]),
  [`ghost`], [No fill until hovered.],
  [`tint`], [No fill. Content turns accent on hover.],
  [`primary`], [Accent fill.],
  [`danger`], [Critical content on the usual fills.],
  [`icon_button`], [A square `tint` button for one icon.],
  [`menu_bar`], [Full height, square corners, no fill at rest.],
  [`segment(active)`], [One option in a row.],
)

== Custom styles

`style::<T>()` builds a bundle without writing `cx.set` closures.

#example("chunky")

#table(
  columns: 2,
  table.header([Method], [Reaches]),
  [`fill`, `frame`], [The root `Frame`],
  [`tone`], [Every `Label`, `Rich` and `Icon`],
  [`label`, `icon`], [Every `Label`, or every `Icon`],
  [`hovered`, `pressed`, `when::<S>`], [A nested style for that state],
)

Without `pressed`, the hovered look stays while pressed. Write
`pressed` after `hovered`.

== Combine styles

`with` adds a bundle and `then` adds a style. Later steps win.

#region("/examples/src/extras.rs", "compose")

Avoid chaining `.rules(a).rules(b)`. It nests the bundles: `a` wins at
rest, and `b` wins for states.

== Precedence

Each layer overrides the ones above it.

#ladder((
  ([Theme token], [`theme.body_size()`]),
  ([Composite default], [`cx.defaults(..)`]),
  ([Set rule, outer then inner], [`cx.set::<Label>(..)`]),
  ([State rule on an ancestor], [`row(..).when::<Hovered, _>(..)`]),
  ([Call site], [`label("x").size(20.0)`]),
  ([State rule on the node itself], [`label("x").when::<Hovered, _>(..)`]),
))

Show rules run last. When several state rules on one node set the same
prop, the outer scope wins.
