#import "@tola/source:0.0.0": tola-meta
#import "/components/demo.typ": live-demo

#tola-meta((
  title: "Views",
  summary: "Elements, composites and wrappers, keyed and each for dynamic structure, and transitions.",
  layout: "docs",
))

= Views

A view is a struct that owns its props. There are three kinds:

- *Elements* map to one node each, and the backend writes their props:
  `Label`, `Frame`, `Icon`.
- *Composites* are built from other views: `row`, `column`, `button`,
  `foldable`. Their parts are ordinary views, so rules apply to them.
- *Wrappers* add behaviour to any view: `.when(..)`,
  `.transition(..)`, `.rules(..)`, `.on_activate(..)`.

A set rule for `Label` therefore applies to the label inside a
`button` the same way it applies to a standalone label.

== Dynamic Structure

Most of a tree is fixed, and only its props change. `keyed` and `each`
build and drop subtrees as the world changes, and keep every view whose
key is unchanged.

`keyed` rebuilds its view when the key changes:

```rust
keyed(resource::<Screen, _>(|screen| *screen), |screen| {
    match screen {
        Screen::Overview => label("Overview").boxed(),
        Screen::Details => label("Details").boxed(),
    }
})
.within(column(()))
```

`each` builds one view per item. The second argument returns each
item's key:

```rust
each(
    resource::<Rows, _>(|rows| rows.ids.clone()),
    |id| *id,
    |id| {
        label(format!("Row {id}"))
            .appear(hidden)
            .transition(MyTheme::expand)
            .boxed()
    },
)
.presence(MyTheme::expand)
.within(column(()).gap(4.0))
```

A row whose key is unchanged keeps its node, so a transition in
progress on it continues across a reorder.

#live-demo(
  "each-demo",
  "/js/demos/each.js",
  caption: [Add, remove and reverse the rows.],
)

== Transitions

`.transition(..)` interpolates a view's prop changes over a `Curve`
from the theme's `MotionTokens`.

By default, `keyed` and `each` swap views immediately.
`.presence(..)` animates the space their children occupy. With
children that use `.appear(hidden)` and a transition, a removed view
fades out before its space collapses, and an added view's space
expands before it fades in.

== Reduced Motion

`Tick::reduced_motion` disables animation: transitions complete
immediately, and views enter and leave without fading or resizing. In Bevy Fynix,
the `ReducedMotion` resource sets it.
