// snippet:start
// A rule bundle: a function that declares rules.
fn caption(cx: &mut Cx<Bevy, MyTheme>) {
    cx.set::<Label>(|label, _| label.size(12.0).tone(Tone::Dim));
}

fn captions() -> impl View<Bevy, MyTheme> {
    column((
        column((
            label("Set by the rule"),
            label("The call site wins").size(20.0),
        ))
        .gap(4.0)
        .rules(caption),
        label("Outside the rule's scope"),
    ))
    .gap(14.0)
}
// snippet:end
