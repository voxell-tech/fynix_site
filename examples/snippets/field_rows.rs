// snippet:start
fn inspector() -> impl View<Bevy, MyTheme> {
    column((
        field_row(label("Name"), name()),
        field_row(label("Opacity"), opacity()),
        field_row(label("Frames"), frames()),
    ))
    .gap(8.0)
    .width(px(400.0))
}
// snippet:end
