#import "@tola/source:0.0.0": tola-meta
#import "/components/demo.typ": example, region
#import "/components/visuals.typ": tree

#tola-meta((
  title: "Views · Bevy Fynix",
  summary: "A view is a value that builds nodes. Elements, composites and wrappers, and how to write your own.",
  layout: "docs",
))

= Views

A view is a value that builds nodes. Write one as a function that
returns `impl View<Bevy, MyTheme>`, and call it like any other
function.

#example("stats")

`row` and `column` take a tuple or a `Vec` of views.

== Kinds of view

#table(
  columns: 3,
  table.header([Kind], [Builds], [Examples]),
  [Element], [One node], [`Label`, `Frame`, `Icon`],
  [Composite], [Other views], [`row`, `button`, `foldable`],
  [Wrapper], [The view it wraps], [`.rules(..)`, `.when::<S, _>(..)`],
)

`button(label("Save"))` is a composite. It builds two elements, so two
nodes:

#tree((
  (0, [button(..)], "view", [composite]),
  (1, [Frame], "node", [element, the button's surface]),
  (2, [Label], "node", [element, the text]),
))

Rules match elements, so a rule for `Label` also restyles the label
inside a button.

== Props

Set props with builder methods. A prop you leave unset falls back to a
rule, then to the theme.

```rust
label("Title").size(20.0).bold(true)
```

Composites pass on the props of their root `Frame`, so
`column(..).gap(8.0)` and `button(..).padding(..)` work. To let callers
pass a value or a #link("/docs/bevy/state/")[bound prop], take
`impl Into<Prop<T>>`:

#region("/examples/src/extras.rs", "prop")

== Read the theme

`AnyView::new` gives a view its `Cx`, which holds the theme and the
world:

#region("/examples/src/extras.rs", "anyview")

`.boxed()` turns any view into an `AnyView`, for match arms that return
different types.
