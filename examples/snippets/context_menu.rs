// snippet:start
fn layer() -> impl View<Bevy, MyTheme> {
    label("Layer 1").context_menu(|| {
        (
            menu_item(label("Duplicate"))
                .on_activate(|_world| { /* .. */ }),
            submenu(label("Move"), || {
                (
                    menu_item(label("To the top")),
                    menu_item(label("To the bottom")),
                )
            }),
            menu_item(label("Delete").tone(Tone::Critical)),
        )
    })
}
// snippet:end
