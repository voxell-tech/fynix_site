//! Fynix on a toy backend, whose nodes hold text. The core docs show
//! its regions, and testing it checks what they say:
//! `cargo test --bin core`

use core::any::TypeId;
use core::time::Duration;

// region: imports
use fynix::{
    Backend, Condition, Cx, Mounted, Patch, Prop, ScopedExt, Signal,
    Styled, Tick, View, element,
};
// endregion: imports

// region: backend
#[derive(Default)]
struct World {
    nodes: Vec<Node>,
    score: u32,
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
        _element: Option<TypeId>,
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
        if let Some(parent) = world.nodes[node].parent {
            world.nodes[parent].children.retain(|&c| c != node);
        }
    }

    fn reorder(world: &mut World, parent: usize, children: &[usize]) {
        world.nodes[parent].children = children.to_vec();
    }
}
// endregion: backend

// region: element
trait TextTokens {
    fn body_size(&self) -> f32;
}

#[element(backend = Toy, theme = TextTokens)]
struct Text {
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
// endregion: element

// region: patches
struct WriteText;

impl Patch<Toy, String> for WriteText {
    fn patch(world: &mut World, node: usize, text: &String) {
        world.nodes[node].text.clone_from(text);
    }
}

struct WriteSize;

impl Patch<Toy, f32> for WriteSize {
    fn patch(world: &mut World, node: usize, size: &f32) {
        world.nodes[node].size = *size;
    }
}
// endregion: patches

// region: state
struct Hovered;

impl Condition<Toy> for Hovered {
    fn holds(world: &World, node: usize) -> bool {
        world.nodes[node].hovered
    }

    fn watch(_world: &mut World, _node: usize) {
        // Start listening for hover on the node here. When it
        // changes, pass the node to `Mounted::mark_dirty`.
    }
}
// endregion: state

// region: signal
/// Reads `World::score`, again only when it has changed.
fn score() -> Signal<World, u32> {
    let mut seen = None;
    Signal::new(
        |world: &World| world.score,
        move |world: &World| {
            seen.replace(world.score) != Some(world.score)
        },
    )
}

fn score_text() -> Text {
    text(score().map(|score| format!("Score: {score}")))
}
// endregion: signal

// region: effect
struct Badge {
    score: Prop<World, u32>,
}

impl<T: TextTokens + 'static> View<Toy, T> for Badge {
    fn build(self, cx: &mut Cx<'_, Toy, T>) -> usize {
        let node = cx.build(text("Badge"));
        cx.effect(node, self.score, |world, node, score| {
            world.nodes[node].hovered = *score > 10;
        });
        node
    }
}
// endregion: effect

// region: defaults
struct Caption(String);

impl<T: TextTokens + 'static> View<Toy, T> for Caption {
    fn build(self, cx: &mut Cx<'_, Toy, T>) -> usize {
        cx.scope(|cx| {
            // Weaker than any rule of the app's.
            cx.defaults(|cx| {
                cx.set::<Text>(|text, _| text.size(11.0));
            });
            cx.build(text(self.0))
        })
    }
}
// endregion: defaults

struct MyTheme;

impl TextTokens for MyTheme {
    fn body_size(&self) -> f32 {
        14.0
    }
}

// region: mount
fn mount<T: 'static>(
    world: &mut World,
    theme: &T,
    mounted: &mut Mounted<Toy, T>,
    view: impl View<Toy, T>,
) -> usize {
    Cx::new(world, theme, mounted).build(view)
}
// endregion: mount

// region: frame
fn frame<T: 'static>(
    world: &mut World,
    theme: &T,
    mounted: &mut Mounted<Toy, T>,
    delta: Duration,
) {
    // First, `unmount` the nodes that are gone and `mark_dirty` the
    // ones whose state changed. Then:
    mounted.run_effects(world);
    mounted.update_structure(world, theme);
    mounted.update_elements(
        world,
        theme,
        Tick {
            delta,
            reduced_motion: false,
        },
    );
}
// endregion: frame

// region: main
fn main() {
    let mut world = World::default();
    let mut mounted = Mounted::default();

    let save = text("Save").when_in::<Hovered, _>(
        |cx: &mut Cx<Toy, MyTheme>| {
            cx.set::<Text>(|text, _| text.size(20.0));
        },
    );
    let node = mount(&mut world, &MyTheme, &mut mounted, save);

    let delta = Duration::from_millis(16);
    frame(&mut world, &MyTheme, &mut mounted, delta);
    assert_eq!(world.nodes[node].size, 14.0);

    world.nodes[node].hovered = true;
    mounted.mark_dirty(node);
    frame(&mut world, &MyTheme, &mut mounted, delta);
    assert_eq!(world.nodes[node].size, 20.0);
}
// endregion: main

/// The rest of what the pages say, for `cargo test --bin core`.
#[test]
fn pages() {
    main();

    let mut world = World::default();
    let mut mounted = Mounted::default();
    let (label, badge, small, ruled) = {
        let mut cx = Cx::new(&mut world, &MyTheme, &mut mounted);
        let label = cx.build(score_text());
        let badge = cx.build(Badge {
            score: score().into(),
        });
        let small = cx.build(Caption("small".into()));
        let ruled = cx.scope(|cx| {
            cx.set::<Text>(|text, _| text.size(30.0));
            cx.build(Caption("ruled".into()))
        });
        (label, badge, small, ruled)
    };

    let delta = Duration::from_millis(16);
    frame(&mut world, &MyTheme, &mut mounted, delta);
    assert_eq!(world.nodes[label].text, "Score: 0");
    assert_eq!(world.nodes[small].size, 11.0);
    assert_eq!(world.nodes[ruled].size, 30.0);

    world.score = 12;
    frame(&mut world, &MyTheme, &mut mounted, delta);
    assert_eq!(world.nodes[label].text, "Score: 12");
    assert!(world.nodes[badge].hovered);
}
