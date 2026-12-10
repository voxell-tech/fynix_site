#import "@tola/source:0.0.0": tola-meta
#import "/components/visuals.typ": flow, pieces, timeline

#tola-meta((
  title: "Build a backend",
  summary: "Run Fynix on another engine: a backend, elements, token traits, states, and a mount.",
  layout: "docs",
))

= Build a backend

Fynix does not depend on an engine. To use it on yours, provide five
things:

#pieces((
  ([Backend], [What a world and a node are.], none),
  ([Elements], [How each prop is written.], "/docs/concepts/elements/"),
  ([Token traits], [What a theme must answer.], "/docs/concepts/themes/"),
  ([States], [When a state rule holds.], "/docs/concepts/states/"),
  ([Mount], [Build at the root, then run frames.], none),
))

#link("/docs/bevy/")[Bevy Fynix] is the reference. The demos on this
site run on a second one, for the DOM, in
#link("https://github.com/voxell-tech/fynix_site/blob/main/js_fynix/src/backend.rs")[about 600 lines].

== Backend

Implement three methods of `Backend`: `spawn`, `despawn` and `reorder`.
The rest have empty defaults, and presence animations use them:

#table(
  columns: 2,
  table.header([Method], [Should]),
  [`on_mount`], [Track the node, to call `Mounted::unmount` when it is gone.],
  [`leave`], [Stop a dropped view taking input.],
  [`hold`], [Keep a new view out of the layout, but measurable.],
  [`collapse`], [Set the space a view takes. 0 is all of it, 1 is none.],
  [`release`], [Put a held view back.],
)

#timeline((
  ([Enter], ((0, 18, [`hold`]), (18, 80, [`collapse` 1 to 0]), (80, 100, [`release`]))),
  ([Leave], ((0, 18, [`leave`]), (18, 80, [`collapse` 0 to 1]), (80, 100, [`despawn`]))),
))

== Frame loop

Once per frame:

#flow((
  ([`mark_dirty`], [Nodes whose state changed]),
  ([`update_structure`], [`keyed` and `each` add and drop views]),
  ([`update_elements`], [Changed props are written]),
))

== States

A state implements `Condition`: whether it holds on a node, and a hook
that asks the backend to call `mark_dirty` when that changes.

== All of it in one file

`#[element]` looks for the names it uses at the root of the crate, so a
framework re-exports them there.

```rust
use core::any::TypeId;
use core::time::Duration;

// `#[element]` finds these at the root of the crate it is used in,
// so a framework re-exports them from its own root.
use fynix::{
    Backend, Condition, Curve, Cx, Element, Mounted, Patch, Prop,
    ScopedExt, Slot, Styled, Tick, View, ViewExt, element, styled,
};

// 1. A backend.
#[derive(Default)]
pub struct World {
    nodes: Vec<Node>,
}

#[derive(Default)]
struct Node {
    parent: Option<usize>,
    children: Vec<usize>,
    text: String,
    size: f32,
    hovered: bool,
}

struct Toy;

impl Backend for Toy {
    type World = World;
    type Node = usize;

    fn spawn(
        world: &mut World,
        parent: Option<usize>,
        _kind: Option<TypeId>,
    ) -> usize {
        let node = world.nodes.len();
        world.nodes.push(Node {
            parent,
            ..Node::default()
        });
        if let Some(parent) = parent {
            world.nodes[parent].children.push(node);
        }
        node
    }

    fn despawn(world: &mut World, node: usize) {
        // The node stays in the list, only unlinked from its parent.
        if let Some(parent) = world.nodes[node].parent {
            world.nodes[parent].children.retain(|&c| c != node);
        }
    }

    fn reorder(world: &mut World, parent: usize, children: &[usize]) {
        world.nodes[parent].children = children.to_vec();
    }
}

// 3. Token traits.
trait TextTokens {
    fn body_size(&self) -> f32;
}

// 2. An element, reading `TextTokens` from any theme.
#[element(backend = Toy, theme = TextTokens)]
pub struct Text {
    #[elem(patch = WriteText)]
    text: Prop<World, String>,
    /// The theme's body size when unset.
    #[elem(default = theme.body_size(), patch = WriteSize)]
    size: Prop<World, f32>,
}

fn text(text: impl Into<Prop<World, String>>) -> Text {
    Text {
        text: text.into(),
        ..Text::unset()
    }
}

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

// 4. A state.
struct Hovered;

impl Condition<Toy> for Hovered {
    fn holds(world: &World, node: usize) -> bool {
        world.nodes[node].hovered
    }

    fn watch(_: &mut World, _: usize) {
        // A real backend hooks its hover events up to `mark_dirty`.
    }
}

// A theme, which any app can write its own of.
struct Warm;

impl TextTokens for Warm {
    fn body_size(&self) -> f32 {
        14.0
    }
}

// 5. Mount a view, then update it from the frame loop.
fn main() {
    let mut world = World::default();
    let mut mounted = Mounted::<Toy, Warm>::default();
    let node = {
        let mut cx = Cx::new(&mut world, &Warm, &mut mounted);
        text("Save")
            // Every text under this one grows while it is hovered.
            .when_in::<Hovered, _>(|cx: &mut Cx<Toy, Warm>| {
                cx.set::<Text>(|t, _| t.size(20.0));
            })
            .build(&mut cx)
    };

    let tick = Tick {
        delta: Duration::from_millis(16),
        reduced_motion: false,
    };
    mounted.update_structure(&mut world, &Warm);
    mounted.update_elements(&mut world, &Warm, tick);
    assert_eq!(world.nodes[node].text, "Save");
    assert_eq!(world.nodes[node].size, 14.0);

    world.nodes[node].hovered = true;
    mounted.mark_dirty(node);
    mounted.update_elements(&mut world, &Warm, tick);
    assert_eq!(world.nodes[node].size, 20.0);
}
```
