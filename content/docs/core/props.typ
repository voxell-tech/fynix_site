#import "@tola/source:0.0.0": tola-meta
#import "/components/demo.typ": region
#import "/components/visuals.typ": flow

#tola-meta((
  title: "Props and signals · Fynix core",
  summary: "A prop is unset, a value, or bound to a signal. Write signals that read your engine's world.",
  layout: "docs",
))

= Props and signals

A `Prop<W, T>` is one of three things. `W` is the backend's world.

#table(
  columns: 2,
  table.header([Prop], [Its value comes from]),
  [`Unset`], [A set rule, or else the theme],
  [`Value(T)`], [The call site],
  [`Bound(Signal)`], [The world, read again when it changes],
)

A value or a signal converts to a prop, so take `impl Into<Prop<W, T>>`
in functions that make elements.

== Write a signal

A `Signal` is two closures. One reads the world, and one says whether
the read may have changed since the last check.

#flow((
  ([Check], [Every update]),
  ([Read], [If the check returns true]),
  ([Patch], [Write the new value to the node]),
))

#region("/examples/src/bin/core.rs", "signal")

Give your users signals for your engine's world, so they need not
write their own. Bevy Fynix's `resource` and `component` use Bevy's
change ticks for the check.

- `signal.map(f)` converts what a signal reads.
- `derived(read).when(changed)` makes a signal from the two closures,
  for one-off use.

== Effects

Patches write an element's props. For a composite's own props, use
`cx.effect`. It runs now, and again whenever the value changes:

#region("/examples/src/bin/core.rs", "effect")

The effect ends when its node is unmounted.
