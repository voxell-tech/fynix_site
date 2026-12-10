#import "@tola/source:0.0.0": tola-meta
#import "/components/demo.typ": example

#tola-meta((
  title: "Set and show rules · Bevy Fynix",
  summary: "Set rules fill props a call site left unset. Show rules replace an element with another view.",
  layout: "docs",
))

= Set and show rules

A rule restyles every element of one type inside a scope. The model is
#link("https://typst.app/docs/reference/styling/")[Typst's].

== Set rules

A set rule fills props that the call site left unset.

#example("set_rule")

Put rules in a function and apply it with `.rules(..)`. This is a rule
bundle. Its rules reach the view and everything under it.

== Show rules

A show rule replaces an element with another view. This one puts every
`Tone::Critical` label in a box.

#example("show_rule")

The closure gets the element with set rules already applied. Building
it inside its own replacement does not match the rule again.

#table(
  columns: 2,
  table.header([Rule], [Applies to]),
  [`cx.set::<E>(rule)`], [Every `E`],
  [`cx.show::<E>(rule)`], [Every `E`],
  [`cx.show_where::<E>(test, rule)`], [Each `E` that passes `test`],
  [`cx.show_set::<E, W>(rule)`], [Each `W` inside an `E`],
)

== Scopes

Rules end with their scope. `.rules(..)` is one. Inside a `Cx`,
`cx.scope(..)` opens another:

```rust
cx.scope(|cx| {
    cx.set::<Label>(|label, _| label.size(12.0));
    cx.build(label("12px"));
});
cx.build(label("The theme's size"));
```

`cx.root(..)` limits a rule to the root node of the view it is set on.
Use it to style a button's frame and leave frames inside it alone.
