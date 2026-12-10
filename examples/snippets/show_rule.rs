// snippet:start
fn boxed_errors(cx: &mut Cx<Bevy, MyTheme>) {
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

fn log() -> impl View<Bevy, MyTheme> {
    column((
        label("Compiling fynix v0.0.4"),
        label("error: expected `;`").tone(Tone::Critical),
        label("Finished in 1.2s").tone(Tone::Dim),
    ))
    .gap(8.0)
    .align(AlignItems::Start)
    .rules(boxed_errors)
}
// snippet:end
