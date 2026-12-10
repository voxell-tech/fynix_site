#import "@tola/source:0.0.0": tola-meta
#import "/components/demo.typ": example

#tola-meta((
  title: "Keyed and each · Bevy Fynix",
  summary: "Swap a view with keyed, and build one view per item with each.",
  layout: "docs",
))

= Keyed and each

Bound props change a node. `keyed` and `each` add and remove nodes.

== Keyed

`keyed` rebuilds its view when its key changes. Here the key is the
`Screen` resource.

#example("screens")

== Each

`each` builds one view per item. The second argument gives the item's
key.

#example("rows", caption: [Add, remove and reverse. Rows keep their nodes.])

A row whose key stays keeps its node, so its hover, focus and running
transitions survive a reorder. Use a stable id as the key. An index
changes meaning when the list is reordered.

== Where children go

`.within(parent)` builds the children under `parent`, which can be any
`row` or `column`. `.presence(curve)` animates the space they take. See
#link("/docs/bevy/motion/")[Motion].

For thousands of rows, use a
#link("/docs/bevy/lists/")[virtual list].
