#import "@tola/source:0.0.0": tola-meta
#import "/components/demo.typ": region
#import "/components/visuals.typ": flow

#tola-meta((
  title: "Elements · Fynix core",
  summary: "Define an element: a struct of props, each with a Patch that writes it to a node.",
  layout: "docs",
))

= Elements

An element is a struct of props that maps to one node. Write one for
each kind of node your backend draws. In a Bevy app, write one when no
built-in element draws what you need.

#flow((
  ([Prop], [Set at the call site, by a rule, or by the theme]),
  ([Resolve], [Pick the strongest value]),
  ([`Patch`], [Write it, if it changed]),
  ([Node], [An entity, or whatever the backend uses]),
))

== Define an element

#region("/examples/src/bin/core.rs", "element")

`#[element]` generates the rest: `Text::unset()`, a builder method per
prop, and updates for bound props. `theme = TextTokens` is the trait
bound on the theme. On Bevy, write `backend = Bevy`.

The generated code uses two crates, so depend on both. `unset` needs
`fynix::Styled` in scope.

```bash
cargo add fynix@0.0.4 lenz@0.1
```

== Write its patches

A `Patch` writes one prop to a node.

#region("/examples/src/bin/core.rs", "patches")

== Attributes

#table(
  columns: 2,
  table.header([`#[elem(..)]`], [Does]),
  [`patch = P`], [Writes the prop with `P`.],
  [`default = expr`], [The value when unset. `theme` is in scope.],
  [`blend = f`], [Lets a transition animate it.],
  [`shown = T`, `with = f`], [Converts the prop with the theme before it is written, such as a tone to a colour.],
)

`prepare = f` on `#[element]` runs once, when the node is spawned.
