#import "@tola/source:0.0.0": tola-meta
#import "/components/demo.typ": live-demo

#tola-meta((
  title: "Set and Show Rules",
  summary: "Set rules fill what a call site left unset, show rules can replace elements with arbitrary views, and both end with their scope, as in Typst.",
  layout: "docs",
))

= Set and Show Rules

Fynix styles a tree the way
#link("https://typst.app")[Typst] styles a document. A rule targets a
view type and applies to every view of that type built after it, until
its scope ends.

#live-demo(
  "rules-demo",
  "/js/demos/rules.js",
  caption: [The show rule gives the matching label a background.],
)

== Set Rules

A set rule assigns props on every view of one type built after it,
like Typst's `#set text(size: 12pt)`. It only fills props the call site
left unset.

```rust
fn main() {
    let mut ui = Ui::new(Warm);
    let (body, title) = ui.build(|cx| {
        cx.set::<Text>(|t, _| t.size(12.0));
        (
            cx.build(text("Body")),
            cx.build(text("Title").size(20.0)),
        )
    });
    assert_eq!(ui.size(body), 12.0);
    assert_eq!(ui.size(title), 20.0);
}
```

`Title` sets its size at the call site, so the rule does not apply
to it.

== Show Rules

A show rule, like Typst’s `#show`, replaces a matching element with any
view. The replacement receives the original element with its set rules
applied. `call_mask` identifies which props the call site set.

Use `show_where` to match on props. Here it adds a marker next to
larger text:

```rust
fn main() {
    let mut ui = Ui::new(Warm);
    let (title, body) = ui.build(|cx| {
        cx.set::<Text>(|t, _| t.size(20.0));
        // Every text of 20 or more gets a mark before it.
        cx.show_where::<Text>(
            |it| matches!(it.size, Prop::Value(size) if size >= 20.0),
            |it, _| {
                AnyView::new(move |cx| {
                    let frame = cx.spawn();
                    cx.under(frame, |cx| {
                        cx.build(text("#").size(12.0));
                        cx.build(it);
                    });
                    frame
                })
            },
        );
        (cx.build(text("Title")), cx.build(text("Body").size(14.0)))
    });
    let children = &ui.world.nodes[title].children;
    assert_eq!(ui.world.nodes[children[0]].text, "#");
    assert_eq!(ui.size(children[1]), 20.0);
    assert_eq!(ui.world.nodes[body].text, "Body");
}
```

Building the matched element inside its replacement skips the rule that
just matched it. A newly constructed element can match the rule again.
Here the marker’s smaller size keeps it outside the predicate.

Use `cx.show_set::<E, W>(..)` to apply a set rule for `W` inside each
matching `E`, including its replacement and descendants. Declare show
rules outside state rules.

== Scopes

A rule ends with the scope it is declared in.

```rust
fn main() {
    let mut ui = Ui::new(Warm);
    let (inside, after) = ui.build(|cx| {
        let inside = cx.scope(|cx| {
            cx.set::<Text>(|t, _| t.size(12.0));
            cx.build(text("Inside"))
        });
        (inside, cx.build(text("After")))
    });
    assert_eq!(ui.size(inside), 12.0);
    assert_eq!(ui.size(after), 14.0);
}
```

`After` is built outside the scope, so its size is the theme's
`body_size`.

== Rules on a View

`.rules(..)` applies a rule bundle, a function over `Cx`, in a scope
around one view. Bevy Fynix's button styles, such as `ghost` and
`primary`, are rule bundles. See
#link("/docs/concepts/styling/")[Styling] for precedence.
