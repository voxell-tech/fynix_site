// snippet:start
fn chunky() -> Style<MyTheme> {
    style::<MyTheme>()
        .fill(|theme| theme.fill())
        .frame(|frame, theme| {
            frame
                .padding(UiRect::axes(px(20.0), px(10.0)))
                .radius(theme.radius() * 3.0)
        })
        .hovered(|s| s.fill(|theme| theme.hover()).tone(Tone::Accent))
        .pressed(|s| s.frame(|frame, _| frame.scale(0.94)))
        .transition(MyTheme::interact)
}

fn custom() -> impl View<Bevy, MyTheme> {
    button(label("Custom")).rules(chunky().bundle())
}
// snippet:end
