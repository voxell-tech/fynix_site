#import "@tola/source:0.0.0": tola-meta
#import "/components/demo.typ": example, region

#tola-meta((
  title: "State · Bevy Fynix",
  summary: "Bind props to resources and components. A bound prop is read again only when its source changes.",
  layout: "docs",
))

= State

Application state lives in Bevy, as resources and components. A prop
bound to it is read again only when its source changes.

#example("meter")

Any prop can be bound. Here the `Volume` resource drives a label's
text and a frame's width.

== Sources

#table(
  columns: 2,
  table.header([Source], [Read again when]),
  [`resource::<R, _>(read)`], [`R` changes. It must exist.],
  [`component::<C, _>(entity, read)`], [`C` changes, or is added or removed.],
  [`derived(read).when(check)`], [`check` returns true.],
)

A component may be missing, so `read` gets an `Option`:

#region("/examples/src/extras.rs", "component")

Use `derived` for anything else. `every_frame()` is a check that always
passes:

#region("/examples/src/extras.rs", "derived")

== Change it

`on_activate` gives its handler the `World`. Systems can also write the
resource. Views update either way.

Controls such as `checkbox` and `slider` follow the same loop: they
show a bound value and call a handler to change it. See
#link("/docs/bevy/controls/")[Controls].
