#import "@tola/source:0.0.0": tola-meta

#tola-meta((
  title: "Bevy Fynix",
  summary: "Set up Bevy Fynix in a Bevy app: add the plugin, insert a theme, and mount a view.",
  layout: "docs",
))

= Bevy Fynix

Bevy Fynix is the Bevy backend for Fynix. Nodes are entities and the
world is Bevy's `World`. On top of that, it ships elements written
against `bevy_ui` (`Label`, `Rich`, `Frame`, `Icon`), composites (`row`,
`column`, `button`, `foldable`), the token traits they read, and the
state components that state rules match.

#html.elem("img", attrs: (
  src: "/images/showcase.webp",
  alt: "A motion editor built with Bevy Fynix, with a timeline, an inspector, and docked panels",
  class: "my-6 rounded-lg border border-text/10",
  style: "width: 100%; height: auto;",
))

This page assumes a working Bevy project. If you don't have one yet,
#link("https://bevy.org/learn/quick-start/getting-started/setup/")[Bevy's own Quick Start guide]
walks through creating one.

== Add the Crate

```bash
cargo add bevy_fynix@0.0.4
```

#table(
  columns: 3,
  table.header([Bevy], [Fynix], [Bevy Fynix]),
  [0.20], [0.0.3 – 0.0.4], [0.0.3 – 0.0.4],
  [0.19], [0.0.1 - 0.0.2], [0.0.1 - 0.0.2],
)

== Write a Theme

Views request roles instead of concrete colours, so an app provides a
theme: any type that implements the token traits its views read. The built-in
views read `TextTokens`, `SurfaceTokens`, `SpacingTokens` and
`MotionTokens`.

```rust
use std::time::Duration;
use bevy::color::Color;
use bevy_fynix::tokens::{
    Curve, MotionTokens, SpacingTokens, SurfaceTokens,
    TextTokens, Tone,
};

struct MyTheme;

impl TextTokens for MyTheme {
    fn tone(&self, _: Tone) -> Color {
        Color::WHITE
    }
    fn body_size(&self) -> f32 {
        14.0
    }
    fn small_size(&self) -> f32 {
        11.0
    }
}

impl SurfaceTokens for MyTheme {
    fn fill(&self) -> Color {
        Color::BLACK
    }
    fn hover(&self) -> Color {
        Color::BLACK
    }
    fn panel(&self) -> Color {
        Color::BLACK
    }
    fn accent(&self) -> Color {
        Color::WHITE
    }
}

impl SpacingTokens for MyTheme {
    fn gap(&self) -> f32 {
        8.0
    }
    fn row(&self) -> f32 {
        24.0
    }
    fn radius(&self) -> f32 {
        4.0
    }
}

impl MotionTokens for MyTheme {
    fn interact(&self) -> Curve {
        Curve {
            duration: Duration::from_millis(180),
            ease: |t| t,
        }
    }

    fn expand(&self) -> Curve {
        Curve {
            duration: Duration::from_millis(280),
            ease: |t| t,
        }
    }
}
```

== Add the Plugin

`FynixPlugin<T>` updates every mounted view against the world on each
`Update`, for views built with the theme `T`. The theme itself goes in
as the `Theme<T>` resource.

```rust
use bevy::DefaultPlugins;
use bevy::app::{App, Startup};
use bevy_fynix::{FynixPlugin, Theme};

fn main() {
    App::new()
        .add_plugins((DefaultPlugins, FynixPlugin::<MyTheme>::default()))
        .insert_resource(Theme(MyTheme))
        .add_systems(Startup, setup)
        .run();
}
```

== Mount a View

`mount` builds a view at the root of the UI. This example mounts a
heading and a button whose label switches to `Tone::Accent` on hover.

```rust
use bevy::camera::Camera2d;
use bevy::ecs::world::World;
use bevy_fynix::tokens::Tone;
use bevy_fynix::views::{FrameProps, Label, button, column, label};
use bevy_fynix::{Bevy, Cx, Hovered, ScopedExt, StateExt, mount};

fn setup(world: &mut World) {
    world.spawn(Camera2d);
    mount::<MyTheme>(
        world,
        column((
            label("Settings").size(20.0),
            button(label("Save"))
                // Every label in the button turns accent on hover.
                .when::<Hovered, _>(|cx: &mut Cx<Bevy, MyTheme>| {
                    cx.set::<Label>(|l, _| l.tone(Tone::Accent));
                })
                .transition(MyTheme::interact),
        ))
        .gap(8.0),
    );
}
```

== What Ships

- `rich` for styled spans and inline atoms, and `rich_field` for
  editable rich text with change and submit hooks.
- Text and number fields, sliders, checkboxes, segmented controls,
  nested menus, shortcuts and tooltips.
- `virtual_list`, which builds rows for the visible range only.
- `DockPlugin`, which splits the window into tabbed panes from a
  `DockTree`.
- Button styles (`ghost`, `primary`, `danger` and more) as rule
  bundles for `.rules(..)`. See
  #link("/docs/concepts/styling/")[Styling].

#link("https://docs.rs/bevy_fynix/0.0.4/bevy_fynix/")[Bevy Fynix API reference]

== Run the Showcase

The `showcase` example is a motion editor with docked panels, a
timeline, an inspector, menus and keyboard shortcuts.

```bash
git clone --branch v0.0.4 https://github.com/voxell-tech/fynix.git
cd fynix
cargo run -p bevy_fynix --example showcase
```

#link("https://github.com/voxell-tech/fynix/tree/v0.0.4/crates/bevy_fynix/examples/showcase")[Browse the showcase source]
