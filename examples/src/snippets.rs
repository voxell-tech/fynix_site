//! The files in `snippets/`, each in a module of its own. They hold
//! no imports, so js_fynix can build the ones that run live against
//! its own names for the same things.

/// What a snippet may name.
pub mod prelude {
    pub use bevy::color::Color;
    pub use bevy::ecs::resource::Resource;
    pub use bevy::ecs::world::World;
    pub use bevy::ui::{AlignItems, JustifyContent, UiRect, px};
    pub use bevy_fynix::dock::{
        DockAreaStyle, DockLeaf, DockRegistry, DockTree,
        DockWindowKind, Edge,
    };
    pub use bevy_fynix::icons::*;
    pub use bevy_fynix::tokens::*;
    pub use bevy_fynix::views::*;
    pub use bevy_fynix::{
        AnyView, Bevy, Cx, Hovered, Pressed, ScopedExt, StateExt,
        Style, View, ViewExt, each, hidden, keyed, mount, resource,
        style,
    };
    pub type Prop<T> = bevy_fynix::Prop<T>;

    pub use crate::theme::MyTheme;
}

/// `name: view, setup;` is `snippets/name.rs`, the view in it to
/// show, and what to put in the world first. Extra files named in
/// brackets are read into the same module.
macro_rules! snippets {
    ($($name:ident $([$($with:ident),*])?: $view:expr, $setup:expr;)*) => {
        $(
            #[allow(dead_code, unused_imports)]
            mod $name {
                use crate::snippets::prelude::*;
                snippets!(@include $name);
                $($(snippets!(@include $with);)*)?

                pub fn show(world: &mut World) {
                    let setup: fn(&mut World) = $setup;
                    setup(world);
                    mount::<MyTheme>(
                        world,
                        column(($view,))
                            .padding(UiRect::all(px(crate::snippets::MARGIN)))
                            .align(AlignItems::Start),
                    );
                }
            }
        )*

        /// How to show each snippet, by name.
        pub const SNIPPETS: &[(&str, fn(&mut prelude::World))] = &[
            $((stringify!($name), $name::show)),*
        ];
    };
    (@include $name:ident) => {
        include!(concat!(
            env!("CARGO_MANIFEST_DIR"),
            "/snippets/",
            stringify!($name),
            ".rs"
        ));
    };
}

/// Between a view and the window's edge.
pub const MARGIN: f32 = 24.0;

snippets! {
    // Live: js_fynix builds these too.
    card: card::<MyTheme>(), |_| {};
    chunky: custom(), |_| {};
    counter: counter(), |w| w.insert_resource(Clicks(3));
    curves: curves(), |w| w.insert_resource(Grown(true));
    hover: save(), |_| {};
    justify: column((justified(),)).width(px(300.0)), |_| {};
    looks: looks(), |_| {};
    meter: volume(), |w| w.insert_resource(Volume(60.0));
    presence: details(), |w| w.insert_resource(Shown(true));
    notice: notice(), |_| {};
    rows: layers(), |w| w.insert_resource(Layers {
        ids: vec![1, 2, 3],
        next: 4,
    });
    screens: screens(), |w| w.insert_resource(Screen::Overview);
    set_rule: captions(), |_| {};
    show_rule: status(), |_| {};
    stats: stats(), |_| {};
    toolbar: column((toolbar(),)).width(px(420.0)), |_| {};
    // Rendered to pictures by this crate.
    checkbox: mute(), |w| w.insert_resource(Muted(true));
    context_menu: layer(), |_| {};
    dropdown: easing(), |w| w.insert_resource(Easing(2));
    field_rows [text_field, slider, number]: inspector(), |w| {
        w.insert_resource(Name("Cube".into()));
        w.insert_resource(Opacity(0.7));
        w.insert_resource(Frames(60));
    };
    foldable: assets(), |_| {};
    icons: icons(), |_| {};
    menu_button: file_menu(), |_| {};
    number: frames(), |w| w.insert_resource(Frames(60));
    rich_field: message(), |_| {};
    segmented: tools(), |w| w.insert_resource(Tool(0));
    slider: opacity(), |w| w.insert_resource(Opacity(0.7));
    text: text(), |_| {};
    text_field: name(), |w| w.insert_resource(Name("Cube".into()));
    tooltip: render(), |_| {};
    virtual_list: column((log(),)).radius(6.0)
        .border(1.0).border_color(Color::srgb_u8(64, 62, 65)), |_| {};
}

/// The dock, which mounts itself.
#[allow(dead_code, unused_imports)]
mod dock {
    use bevy_fynix::dock::dock;

    use super::prelude::*;
    include!("../snippets/dock.rs");

    pub fn show(world: &mut World) {
        seed(world);
    }
}

pub fn dock(world: &mut prelude::World) {
    dock::show(world);
}
