// snippet:start
fn icons() -> impl View<Bevy, MyTheme> {
    row((
        icon(PLUS),
        icon(CLOSE).tone(Tone::Critical),
        icon(CHEVRON).size(24.0).rotation(180.0),
    ))
    .gap(16.0)
    .align(AlignItems::Center)
}
// snippet:end
