// snippet:start
fn file_menu() -> impl View<Bevy, MyTheme> {
    menu_button(
        "File",
        [
            MenuEntry::from("New"),
            MenuEntry::Noted("Save".into(), "Ctrl+S".into()),
            MenuEntry::section("Export"),
            MenuEntry::from("Image"),
            MenuEntry::from("Video"),
        ],
        // Sections are not counted: 2 is "Image".
        |_world, _index| { /* .. */ },
    )
}
// snippet:end
