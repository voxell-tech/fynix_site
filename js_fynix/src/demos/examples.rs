//! The docs' examples that run live: the files in
//! `examples/snippets/`, which the `examples` crate also builds on
//! Bevy. They are written against Bevy Fynix, so [`prelude`] gives
//! them this backend under its names.

use wasm_bindgen::prelude::*;
use web_sys::HtmlElement;

use crate::tokens::Monokai;
use crate::ui::{Ui, delta};

/// What a snippet may name.
#[allow(unused_imports)]
pub(super) mod prelude {
    /// A resource here is any type, so deriving it only has to
    /// compile.
    pub use core::fmt::Debug as Resource;

    pub use fynix::{AnyView, Cx, ScopedExt, View, ViewExt};

    pub use crate::backend::{
        Hovered, Pressed, Web as Bevy, World, each, keyed, resource,
    };
    pub use crate::elements::*;
    pub use crate::style::{Style, style};
    pub use crate::tokens::{Monokai as MyTheme, *};
    pub use crate::views::*;
}

/// Each snippet: the view in it to show, and what to put in the
/// world first.
macro_rules! examples {
    ($($name:ident: $view:expr, $setup:expr;)*) => {
        $(
            #[allow(dead_code, unused_imports, unused_mut)]
            mod $name {
                use super::prelude::*;
                include!(concat!(
                    env!("CARGO_MANIFEST_DIR"),
                    "/../examples/snippets/",
                    stringify!($name),
                    ".rs"
                ));

                pub fn show(ui: &mut crate::ui::Ui<MyTheme>) {
                    let setup: fn(&mut World) = $setup;
                    setup(&mut ui.world);
                    ui.mount($view);
                }
            }
        )*

        fn show(name: &str, ui: &mut Ui<Monokai>) -> bool {
            match name {
                $(stringify!($name) => $name::show(ui),)*
                _ => return false,
            }
            true
        }
    };
}

examples! {
    chunky: row((custom(),)), |_| {};
    counter: counter(), |w| w.insert_resource(Clicks(0));
    curves: curves(), |w| w.insert_resource(Grown(false));
    hover: row((save(),)), |_| {};
    justify: justified(), |_| {};
    looks: looks(), |_| {};
    meter: volume(), |w| w.insert_resource(Volume(60.0));
    presence: details(), |w| w.insert_resource(Shown(true));
    notice: column((notice(),)).align(AlignItems::Start), |_| {};
    rows: layers(), |w| w.insert_resource(Layers {
        ids: vec![1, 2, 3],
        next: 4,
    });
    screens: screens(), |w| w.insert_resource(Screen::Overview);
    set_rule: captions(), |_| {};
    show_rule: status(), |_| {};
    stats: stats(), |_| {};
    toolbar: toolbar(), |_| {};
}

/// One example, by its file's name.
#[wasm_bindgen]
pub struct ExampleDemo {
    ui: Ui<Monokai>,
}

#[wasm_bindgen]
impl ExampleDemo {
    #[wasm_bindgen(constructor)]
    pub fn new(
        container: HtmlElement,
        name: &str,
    ) -> Result<ExampleDemo, JsError> {
        let mut ui = Ui::new(container, Monokai);
        if !show(name, &mut ui) {
            return Err(JsError::new(&format!("no example {name}")));
        }
        Ok(ExampleDemo { ui })
    }

    pub fn frame(&mut self, dt_ms: f64, reduced_motion: bool) {
        self.ui.frame(delta(dt_ms), reduced_motion);
    }
}
