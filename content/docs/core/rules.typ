#import "@tola/source:0.0.0": tola-meta
#import "/components/demo.typ": region
#import "/components/visuals.typ": ladder

#tola-meta((
  title: "Rules and states · Fynix core",
  summary: "How Fynix resolves rules, how composites set defaults, and how to add states for state rules.",
  layout: "docs",
))

= Rules and states

Rules live in the `Cx` and apply to elements built after them, until
the scope ends. Bevy Fynix's pages show how to use
#link("/docs/bevy/rules/")[set and show rules] and
#link("/docs/bevy/state-rules/")[state rules]. This page is about
supporting them.

== When rules apply

Set and show rules apply once, when an element is built. State rules
stay with the element and apply as its state changes.

`keyed` and `each` keep the rules they were built under. What they
build later gets the same ones.

== Defaults

A composite styles its own parts with `cx.defaults`. Any rule of the
app's is stronger.

#region("/examples/src/bin/core.rs", "defaults")

Use `cx.scope` as well, so the rules end with the composite. A rule in
`cx.root` reaches only the next node spawned, the composite's root.

== Precedence

#ladder((
  ([Theme], [`default = theme.body_size()`]),
  ([Defaults], [`cx.defaults(..)`]),
  ([Set rule, outer then inner], [`cx.set::<Text>(..)`]),
  ([State rule on an ancestor], [`cx.when::<Hovered>(..)`]),
  ([Call site], [`text("x").size(20.0)`]),
  ([State rule on the node itself], [`.when_in::<Hovered, _>(..)`]),
))

== Add a state

A state is a type that implements `Condition`.

#region("/examples/src/bin/core.rs", "state")

- `holds` says whether the node is in the state.
- `watch` runs when a rule first needs the state on a node.

Nothing polls `holds`. The rule takes effect only after you pass the
node to `Mounted::mark_dirty`.

== Limits

- A show rule cannot wait on a state.
- A show rule that always builds a new element of the type it matches
  panics, after 64 replacements. Filter it with `show_where`.
