// snippet:start
fn save() -> impl View<Bevy, MyTheme> {
    button(
        row((label("Save"), label("Ctrl+S").tone(Tone::Dim)))
            .gap(14.0),
    )
    .padding(UiRect::axes(px(14.0), px(8.0)))
    // Every label in the button that leaves its tone unset.
    .when::<Hovered, _>(|cx: &mut Cx<Bevy, MyTheme>| {
        cx.set::<Label>(|label, _| label.tone(Tone::Accent));
    })
    // Only the button's own frame.
    .when::<Pressed, _>(|cx: &mut Cx<Bevy, MyTheme>| {
        cx.root(|cx| cx.set::<Frame>(|frame, _| frame.scale(0.92)));
    })
    .transition(MyTheme::interact)
}
// snippet:end
