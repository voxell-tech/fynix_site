//! Docs snippets with nothing to show, only compiled.

#![allow(dead_code)]

use bevy::app::App;
use bevy::ecs::component::Component;
use bevy::ecs::entity::Entity;
use bevy::input::keyboard::KeyCode;
use bevy::ui::px;
use bevy_fynix::shortcut::{
    Chord, CommandId, CommandSpec, GLOBAL, Mods, ShortcutAppExt,
};
use bevy_fynix::tokens::*;
use bevy_fynix::views::*;
use bevy_fynix::{
    AnyView, Bevy, Cx, Prop, ScopedExt, StateExt, View, component,
    derived, every_frame, style,
};

use crate::theme::MyTheme;

// region: shortcut
const SAVE: CommandId = CommandId("file.save");

fn shortcuts(app: &mut App) {
    app.add_command(
        CommandSpec {
            id: SAVE,
            label: "Save",
            scope: GLOBAL,
            run: |_world, _invoke| { /* .. */ },
            enabled: |_world| true,
            repeat: false,
        },
        // Cmd+S on macOS, Ctrl+S elsewhere.
        &[Chord {
            key: KeyCode::KeyS,
            mods: Mods::PRIMARY,
        }],
    );
}
// endregion: shortcut

// region: component
#[derive(Component)]
struct Health(f32);

fn health(player: Entity) -> impl View<Bevy, MyTheme> {
    // `None` while the entity has no `Health`.
    label(component::<Health, _>(player, |health| match health {
        Some(Health(hp)) => format!("{hp} HP"),
        None => "Dead".to_string(),
    }))
}
// endregion: component

// region: derived
fn count() -> impl View<Bevy, MyTheme> {
    label(
        derived(|world| {
            format!("{} entities", world.entities().len())
        })
        .when(every_frame()),
    )
}
// endregion: derived

// region: prop
fn chip(text: impl Into<Prop<String>>) -> impl View<Bevy, MyTheme> {
    label(text).size(12.0).tone(Tone::Dim)
}
// endregion: prop

// region: anyview
fn swatch() -> AnyView<Bevy, MyTheme> {
    AnyView::new(|cx: &mut Cx<Bevy, MyTheme>| {
        let fill = cx.theme().accent();
        cx.build(frame().width(px(24.0)).height(px(24.0)).fill(fill))
    })
}
// endregion: anyview

// region: own_state
#[derive(Component)]
struct Selected;

fn item(name: &'static str) -> impl View<Bevy, MyTheme> {
    button(label(name)).when::<Selected, _>(
        |cx: &mut Cx<Bevy, MyTheme>| {
            cx.set::<Label>(|label, _| label.tone(Tone::Accent));
        },
    )
}
// endregion: own_state

// region: compose
fn confirm() -> impl View<Bevy, MyTheme> {
    let wide = style::<MyTheme>()
        .frame(|frame, theme| frame.radius(theme.radius() * 2.0));

    button(label("Save"))
        .rules(style().with(primary).then(wide).bundle())
}
// endregion: compose
