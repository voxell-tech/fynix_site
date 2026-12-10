#import "@tola/source:0.0.0": tola-meta
#import "/components/visuals.typ": flow

#tola-meta((
  title: "Elements",
  summary: "Define an element: a struct of props, each with a Patch that writes it to a node.",
  layout: "docs",
))

= Elements

An element is a struct of props that maps to one node. Write one when
no built-in element draws what you need.

#flow((
  ([Prop], [Set at the call site, by a rule, or by the theme]),
  ([Resolve], [Pick the strongest value]),
  ([`Patch`], [Write it, if it changed]),
  ([Node], [An entity, or whatever the backend uses]),
))

These examples use a
#link("https://github.com/voxell-tech/fynix/blob/v0.0.4/crates/fynix/docs/toy.rs")[toy backend]
whose nodes hold text. On Bevy, write `backend = Bevy`, and a node is
an `Entity`.

== Define an element

```rust
trait TextTokens {
    fn body_size(&self) -> f32;
}

#[element(backend = Toy, theme = TextTokens)]
pub struct Text {
    #[elem(patch = WriteText)]
    text: Prop<World, String>,
    // Unset, the size comes from the theme.
    #[elem(default = theme.body_size(), patch = WriteSize)]
    size: Prop<World, f32>,
}

fn text(text: impl Into<Prop<World, String>>) -> Text {
    Text {
        text: text.into(),
        ..Text::unset()
    }
}
```

`#[element]` generates `Text::unset()`, a builder method per prop, and
updates for bound props. `theme = TextTokens` is the trait bound on the
theme.

== Write its patches

A `Patch` writes one prop to a node.

```rust
pub struct WriteText;

impl Patch<Toy, String> for WriteText {
    fn patch(world: &mut World, node: usize, text: &String) {
        world.nodes[node].text.clone_from(text);
    }
}

pub struct WriteSize;

impl Patch<Toy, f32> for WriteSize {
    fn patch(world: &mut World, node: usize, size: &f32) {
        world.nodes[node].size = *size;
    }
}
```

== Use it

```rust
struct Warm;

impl TextTokens for Warm {
    fn body_size(&self) -> f32 {
        14.0
    }
}

fn main() {
    let mut ui = Ui::new(Warm);
    let node = ui.build(|cx| cx.build(text("Hello")));
    assert_eq!(ui.world.nodes[node].text, "Hello");
    assert_eq!(ui.size(node), 14.0);
}
```

== Prop attributes

#table(
  columns: 2,
  table.header([`#[elem(..)]`], [Does]),
  [`patch = P`], [Writes the prop with `P`.],
  [`default = expr`], [The value when unset. `theme` is in scope.],
  [`blend = f`], [Lets a transition animate it.],
  [`shown = T`, `with = f`], [Converts the prop with the theme before it is written, such as `Tone` to `Color`.],
)

`prepare = f` on `#[element]` runs once when the node is spawned.
