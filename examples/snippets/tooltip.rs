// snippet:start
fn render() -> impl View<Bevy, MyTheme> {
    button(label("Render"))
        .rules(primary)
        .tooltip(|| label("Ctrl+R"))
}
// snippet:end
