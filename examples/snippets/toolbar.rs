// snippet:start
fn toolbar() -> impl View<Bevy, MyTheme> {
    row((
        button(label("File")).rules(ghost),
        button(label("Edit")).rules(ghost),
        // An empty frame takes the free space.
        frame().grow(1.0),
        button(label("Render")).rules(primary),
    ))
    .gap(4.0)
    .align(AlignItems::Center)
}
// snippet:end
