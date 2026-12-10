//! A list whose rows come and go.

use fynix::{ScopedExt, View, ViewExt, each};
use wasm_bindgen::prelude::*;
use web_sys::HtmlElement;

use crate::backend::{Web, resource};
use crate::elements::{
    AlignItems, Color, FrameProps, JustifyContent, Tone, UiRect,
    frame, label, px,
};
use crate::tokens::{Monokai, MotionTokens};
use crate::ui::{Ui, delta};
use crate::views::{
    AppearExt, BehaviorExt, button, column, hidden, primary, row,
};

/// The rows' ids, and the next id to hand out.
pub struct Rows {
    ids: Vec<u32>,
    next: u32,
}

// snippet:start
fn list() -> impl View<Web, Monokai> {
    column((
        row((
            button(label("Add")).rules(primary).on_activate(
                |world| {
                    let rows = world.resource_mut::<Rows>();
                    rows.ids.push(rows.next);
                    rows.next += 1;
                },
            ),
            button(label("Remove")).on_activate(|world| {
                let rows = world.resource_mut::<Rows>();
                if !rows.ids.is_empty() {
                    rows.ids.remove(0);
                }
            }),
            button(label("Reverse")).on_activate(|world| {
                world.resource_mut::<Rows>().ids.reverse()
            }),
        )),
        each(
            resource::<Rows, _>(|rows| rows.ids.clone()),
            |id| *id,
            |id| {
                item(*id)
                    .appear(hidden)
                    .transition(Monokai::expand)
                    .boxed()
            },
        )
        .presence(Monokai::expand)
        .within(column(()).gap(6.0)),
    ))
    .gap(14.0)
    .transition(Monokai::interact)
}
// snippet:end

const DOTS: [Color; 5] = [
    Color::hex(0xfc9867),
    Color::hex(0xffd866),
    Color::hex(0xa9dc76),
    Color::hex(0x78dce8),
    Color::hex(0xab9df2),
];

/// One row of the list: a dot in its own colour, and its name.
fn item(id: u32) -> impl View<Web, Monokai> {
    row((
        row((
            frame()
                .padding(UiRect::all(px(5.0)))
                .radius(5.0)
                .fill(DOTS[id as usize % DOTS.len()]),
            label(format!("Row {id}")),
        ))
        .align(AlignItems::Center)
        .gap(10.0),
        label(format!("#{id:03}")).tone(Tone::Dim).size(12.0),
    ))
    .align(AlignItems::Center)
    .justify(JustifyContent::SpaceBetween)
    .padding(UiRect::axes(px(14.0), px(10.0)))
    .radius(8.0)
    .fill(Color::hex(0x2d2a2e))
    .border(1.0)
    .border_color(Color::hex(0xfcfcfa).alpha(0.08))
}

/// [`list`], starting with three rows.
#[wasm_bindgen]
pub struct EachDemo {
    ui: Ui<Monokai>,
}

#[wasm_bindgen]
impl EachDemo {
    #[wasm_bindgen(constructor)]
    pub fn new(container: HtmlElement) -> EachDemo {
        let mut ui = Ui::new(container, Monokai);
        ui.world.insert_resource(Rows {
            ids: vec![1, 2, 3],
            next: 4,
        });
        ui.mount(list());
        EachDemo { ui }
    }

    pub fn frame(&mut self, dt_ms: f64, reduced_motion: bool) {
        self.ui.frame(delta(dt_ms), reduced_motion);
    }
}
