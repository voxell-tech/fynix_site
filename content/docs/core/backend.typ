#import "@tola/source:0.0.0": tola-meta
#import "/components/demo.typ": region
#import "/components/visuals.typ": pieces, timeline

#tola-meta((
  title: "Build a backend · Fynix core",
  summary: "Run Fynix on another engine: implement Backend, mount a view, and update it every frame.",
  layout: "docs",
))

= Build a backend

To use Fynix on your engine, provide five things:

#pieces((
  ([Backend], [What a world and a node are.], none),
  ([Elements], [How each prop is written.], "/docs/core/elements/"),
  ([Signals], [How a prop reads the world.], "/docs/core/props/"),
  ([States], [When a state rule holds.], "/docs/core/rules/"),
  ([Frame loop], [Mount views, then update them.], none),
))

Two backends to read: Bevy Fynix, and the one for the DOM that runs the
live examples here, in
#link("https://github.com/voxell-tech/fynix_site/blob/main/js_fynix/src/backend.rs")[about 600 lines].

== Implement Backend

Three methods are required.

#region("/examples/src/bin/core.rs", "backend")

== Mount a view

Build it with a `Cx`. With no parent, its node is a root.

#region("/examples/src/bin/core.rs", "mount")

== Update every frame

+ `unmount` the nodes that are gone.
+ `mark_dirty` the nodes whose state changed.
+ `run_effects`.
+ `update_structure`, where `keyed` and `each` add and drop views.
+ `update_elements`, which writes the props that changed.

#region("/examples/src/bin/core.rs", "frame")

Put together, with the `Text` from #link("/docs/core/elements/")[Elements]
and the state from #link("/docs/core/rules/")[Rules and states]:

#region("/examples/src/bin/core.rs", "main")

== Presence

The other methods of `Backend` animate views that come and go. They do
nothing unless you implement them.

#table(
  columns: 2,
  table.header([Method], [Should]),
  [`leave`], [Stop a dropped view taking input.],
  [`hold`], [Keep a new view out of the layout, but measurable.],
  [`collapse`], [Set the space a view takes. 0 is all of it, 1 is none.],
  [`release`], [Put a held view back.],
)

#timeline((
  ([Enter], ((0, 18, [`hold`]), (18, 80, [`collapse` 1 to 0]), (80, 100, [`release`]))),
  ([Leave], ((0, 18, [`leave`]), (18, 80, [`collapse` 0 to 1]), (80, 100, [`despawn`]))),
))

`on_mount` runs for each element's node. Use it to find out when the
node goes away, to call `Mounted::unmount`.
