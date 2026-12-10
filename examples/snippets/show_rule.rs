// snippet:start
fn boxed_alerts(cx: &mut Cx<Bevy, MyTheme>) {
    cx.show_where::<Label>(
        |label| matches!(label.tone, Prop::Value(Tone::Critical)),
        |label, _| {
            AnyView::new(move |cx: &mut Cx<Bevy, MyTheme>| {
                cx.build(
                    row((label,))
                        .padding(UiRect::axes(px(10.0), px(6.0)))
                        .radius(6.0)
                        .fill(Color::srgb_u8(64, 40, 50)),
                )
            })
        },
    );
}

fn status() -> impl View<Bevy, MyTheme> {
    column((
        label("Autosave is on"),
        label("Disk almost full").tone(Tone::Critical),
        label("Last saved 2 minutes ago").tone(Tone::Dim),
    ))
    .gap(8.0)
    .align(AlignItems::Start)
    .rules(boxed_alerts)
}
// snippet:end
