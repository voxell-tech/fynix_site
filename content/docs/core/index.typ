#import "@tola/source:0.0.0": tola-meta
#import "/components/visuals.typ": flow

#tola-meta((
  title: "Overview · Fynix core",
  summary: "The fynix crate is the part of Fynix with no engine in it. What it does, what a backend adds, and how a view runs.",
  layout: "docs",
))

= Overview

`fynix` is the part of Fynix with no engine in it. Read this section to
bring Fynix to an engine. To build an app with Bevy, read
#link("/docs/bevy/")[Bevy Fynix].

```bash
cargo add fynix@0.0.4
```

It is `no_std`, and needs `alloc`.

== What a backend adds

#table(
  columns: 2,
  table.header([Fynix core has], [A backend adds]),
  [`View`, `Cx`], [A world, and nodes in it],
  [`Prop`, `Signal`], [Signals that read its world],
  [`set` and `show` rules], [Elements for them to match],
  [State rules], [States, such as hovered],
  [Transitions], [Frame times],
  [`keyed` and `each`], [Ways to add, remove and order nodes],
)

It has no elements of its own, so no text and no buttons.

== How a view runs

#flow((
  ([Build], [A view spawns its nodes, once]),
  ([Resolve], [Rules and the theme fill unset props]),
  ([Mount], [`Mounted` keeps each element]),
  ([Update], [Each frame writes what changed]),
))

Building consumes the view. After that, `Mounted` holds each element
with its bound props and state rules, until its node is unmounted.

== Main types

#table(
  columns: 2,
  table.header([Type], [Is]),
  [`Backend`], [Your engine: its world, its nodes.],
  [`View`], [Anything that builds nodes.],
  [`Element`], [A view that is one node, made by `#[element]`.],
  [`Cx`], [What a view builds with: the world, the theme, and the rules in force.],
  [`Mounted`], [Everything built, and how to update it.],
)

The examples in this section run on a toy backend whose nodes hold
text. It is
#link("https://github.com/voxell-tech/fynix_site/blob/main/examples/src/bin/core.rs")[one file].
