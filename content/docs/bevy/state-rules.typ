#import "@tola/source:0.0.0": tola-meta
#import "/components/demo.typ": example, region

#tola-meta((
  title: "State rules · Bevy Fynix",
  summary: "Rules that apply while a view is hovered, pressed, focused, or has any component you choose.",
  layout: "docs",
))

= State rules

A state rule applies while its view is in a state, such as hovered.

#example("hover", caption: [Hover, then press.])

"Ctrl+S" stays dim because its call site sets `tone`. The rule fills
only what is unset.

== States

A state is a component on the view's root entity.

#table(
  columns: 2,
  table.header([State], [Holds while]),
  [`Hovered`], [The pointer is over the view or its children.],
  [`Pressed`], [A pointer button is down on it.],
  [`Focused`], [It or a child has input focus.],
  [`Dragging`], [Your drag handler has inserted it.],
  [`Entering`, `Leaving`], [A #link("/docs/bevy/motion/")[presence] animates it.],
)

Any component works. Insert `Selected` on the button's entity and the
rule applies:

#region("/examples/src/extras.rs", "own_state")

== Precedence

On the view's own root node, a state rule beats the call site. On nodes
below it, the call site wins. With two states at once, the later
`.when` wins, so write `Pressed` after `Hovered`.

A state change does not rebuild the view. It rewrites the props that
the rule touches.
