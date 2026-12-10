// snippet:start
fn looks() -> impl View<Bevy, MyTheme> {
    row((
        button(label("Ghost")).rules(ghost),
        button(label("Tint")).rules(tint),
        button(label("Primary")).rules(primary),
        button(label("Danger")).rules(danger),
    ))
    .gap(8.0)
    .align(AlignItems::Center)
}
// snippet:end
