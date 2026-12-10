//! The quick start's whole app. The page shows its regions.

// region: imports
use std::time::Duration;

use bevy::prelude::{
    AlignItems, App, Camera2d, Color, DefaultPlugins, Resource,
    Startup, World,
};
use bevy_fynix::tokens::{
    Curve, MotionTokens, SpacingTokens, SurfaceTokens, TextTokens,
    Tone,
};
use bevy_fynix::views::{
    BehaviorExt, FrameProps, button, column, label, primary,
};
use bevy_fynix::{
    Bevy, FynixPlugin, ScopedExt, Theme, View, mount, resource,
};
// endregion: imports

// region: theme
struct MyTheme;

impl TextTokens for MyTheme {
    fn tone(&self, tone: Tone) -> Color {
        match tone {
            Tone::Dim | Tone::Faint => Color::srgb_u8(147, 146, 147),
            Tone::Accent => Color::srgb_u8(252, 152, 103),
            Tone::OnAccent => Color::srgb_u8(25, 24, 26),
            Tone::Critical => Color::srgb_u8(255, 97, 136),
            _ => Color::srgb_u8(252, 252, 250),
        }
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
        Color::srgb_u8(45, 42, 46)
    }

    fn hover(&self) -> Color {
        Color::srgb_u8(64, 62, 65)
    }

    fn panel(&self) -> Color {
        Color::srgb_u8(34, 31, 34)
    }

    fn accent(&self) -> Color {
        Color::srgb_u8(252, 152, 103)
    }
}

impl SpacingTokens for MyTheme {
    fn gap(&self) -> f32 {
        8.0
    }

    fn row(&self) -> f32 {
        28.0
    }

    fn radius(&self) -> f32 {
        6.0
    }
}

impl MotionTokens for MyTheme {
    // Hover and press.
    fn interact(&self) -> Curve {
        Curve {
            duration: Duration::from_millis(160),
            ease: |t| 1.0 - (1.0 - t) * (1.0 - t),
        }
    }

    // Opening and closing.
    fn expand(&self) -> Curve {
        Curve {
            duration: Duration::from_millis(260),
            ease: |t| 1.0 - (1.0 - t) * (1.0 - t),
        }
    }
}
// endregion: theme

include!("../../snippets/counter.rs");

// region: app
fn main() {
    App::new()
        .add_plugins((
            DefaultPlugins,
            FynixPlugin::<MyTheme>::default(),
        ))
        .insert_resource(Theme(MyTheme))
        .insert_resource(Clicks(0))
        .add_systems(Startup, setup)
        .run();
}

fn setup(world: &mut World) {
    world.spawn(Camera2d);
    mount::<MyTheme>(world, counter());
}
// endregion: app
