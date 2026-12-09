#import "@tola/source:0.0.0": tola-meta
#import "/components/demo.typ": live-demo

#tola-meta((
  title: "State Rules",
  summary: "A state rule applies only while its view is in a state, such as hovered or pressed, and its rules apply to every view built under it.",
  layout: "docs",
))

= State Rules

A state rule applies only while its view is in a state, such as
hovered. The rules declared inside it apply to every view built under
that view.

#live-demo(
  "states-demo",
  "/js/demos/states.js",
  caption: [Hover and press the buttons.],
)

```rust
fn main() {
    let mut ui = Ui::new(Warm);
    let node = ui.build(|cx| {
        text("Save")
            .when_in::<Hovered, _>(|cx: &mut Cx<Toy, Warm>| {
                cx.set::<Text>(|t, _| t.size(20.0));
            })
            .build(cx)
    });
    assert_eq!(ui.size(node), 14.0);

    ui.world.nodes[node].hovered = true;
    ui.mounted.mark_dirty(node);
    ui.frame();
    assert_eq!(ui.size(node), 20.0);
}
```

Nothing is rebuilt when the state changes. The backend reports the
node to `mark_dirty`, and the next frame writes the props the rule
changed.

== States

A state is a type that implements `Condition`: whether the state holds
on a node, and a request to the backend to report the node whenever
that changes.

```rust
struct Hovered;

impl Condition<Toy> for Hovered {
    fn holds(world: &World, node: usize) -> bool {
        world.nodes[node].hovered
    }

    fn watch(_: &mut World, _: usize) {
        // A real backend hooks its hover events up to `mark_dirty`.
    }
}
```

== States in Bevy

Bevy Fynix's states are components: `Hovered`, `Pressed`, `Focused`,
`Dragging`, `Entering` and `Leaving`. Any `Component` type can be used
as a state. `.when::<S, _>(..)` applies while the view's root entity
has the component `S`.

```rust
button(label("Save"))
    // Every label in the button turns accent on hover.
    .when::<Hovered, _>(|cx: &mut Cx<Bevy, MyTheme>| {
        cx.set::<Label>(|l, _| l.tone(Tone::Accent));
    })
    .transition(MyTheme::interact)
```

On the root node, a state rule overrides the call site. On
descendants, it only fills props their call sites left unset.

== Entering and Leaving

`.appear(away)` applies the rule bundle `away` while the view has
`Entering` or `Leaving`. Bevy Fynix's `hidden` bundle sets every
element's opacity to 0 and keeps its size.

`appear` needs a transition to animate. A view only animates out when
the enclosing `keyed` or `each` has `.presence(..)`. Without it, the
view is despawned immediately.

```rust
line(name).appear(hidden).transition(MyTheme::expand)
```

See #link("/docs/concepts/views/")[Views] for `keyed`, `each` and
`.presence(..)`.
