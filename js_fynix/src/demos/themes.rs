//! One view, three themes.

use wasm_bindgen::prelude::*;
use web_sys::HtmlElement;

use super::div;
use crate::tokens::{Candy, Monokai, Paper};
use crate::ui::{Ui, delta};

/// [`card`], the docs' example of a view any theme can draw.
#[allow(private_bounds, unused_imports)]
mod example {
    use crate::demos::examples::prelude::*;
    include!("../../../examples/snippets/card.rs");

    impl AppTheme for crate::tokens::Paper {}
    impl AppTheme for crate::tokens::Candy {}

    pub fn themed<T: AppTheme + Theme>() -> impl View<Bevy, T> {
        card::<T>().transition(T::interact)
    }
}

/// The card under [`Monokai`], [`Paper`] and [`Candy`], side by side.
#[wasm_bindgen]
pub struct ThemesDemo {
    dark: Ui<Monokai>,
    light: Ui<Paper>,
    sweet: Ui<Candy>,
}

#[wasm_bindgen]
impl ThemesDemo {
    #[wasm_bindgen(constructor)]
    pub fn new(container: HtmlElement) -> ThemesDemo {
        let pane = |name: &str, class: &str| {
            let pane = div(&container, &format!("fx-pane {class}"));
            div(&pane, "fx-caption").set_text_content(Some(name));
            div(&pane, "fx-stage")
        };
        let mut dark = Ui::new(pane("Monokai", "fx-dark"), Monokai);
        let mut light = Ui::new(pane("Paper", "fx-light"), Paper);
        let mut sweet = Ui::new(pane("Candy", "fx-candy"), Candy);
        dark.mount(example::themed());
        light.mount(example::themed());
        sweet.mount(example::themed());
        ThemesDemo { dark, light, sweet }
    }

    pub fn frame(&mut self, dt_ms: f64, reduced_motion: bool) {
        let delta = delta(dt_ms);
        self.dark.frame(delta, reduced_motion);
        self.light.frame(delta, reduced_motion);
        self.sweet.frame(delta, reduced_motion);
    }
}
