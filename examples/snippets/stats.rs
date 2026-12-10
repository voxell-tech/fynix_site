// snippet:start
fn stat(
    name: &'static str,
    value: &'static str,
) -> impl View<Bevy, MyTheme> {
    column((
        label(value).size(24.0).bold(true),
        label(name).tone(Tone::Dim),
    ))
    .gap(2.0)
}

fn stats() -> impl View<Bevy, MyTheme> {
    row((
        stat("Draw calls", "128"),
        stat("Entities", "4,096"),
        stat("Frame", "6.9 ms"),
    ))
    .gap(40.0)
}
// snippet:end
