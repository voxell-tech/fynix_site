// snippet:start
fn notice() -> impl View<Bevy, MyTheme> {
    column((
        label("Unsaved changes").bold(true),
        label("Save before you close this tab.").tone(Tone::Dim),
    ))
    .gap(4.0)
    .padding(UiRect::axes(px(18.0), px(14.0)))
    .radius(8.0)
    .fill(Color::srgb_u8(45, 42, 46))
    .border(1.0)
    .border_color(Color::srgb_u8(91, 89, 92))
}
// snippet:end
