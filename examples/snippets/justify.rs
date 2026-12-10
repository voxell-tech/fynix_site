// snippet:start
fn justified() -> impl View<Bevy, MyTheme> {
    column((
        tiles(JustifyContent::Start),
        tiles(JustifyContent::Center),
        tiles(JustifyContent::End),
        tiles(JustifyContent::SpaceBetween),
    ))
}

fn tiles(justify: JustifyContent) -> impl View<Bevy, MyTheme> {
    row((tile(), tile(), tile())).justify(justify)
}

fn tile() -> impl View<Bevy, MyTheme> {
    frame()
        .width(px(36.0))
        .height(px(20.0))
        .radius(4.0)
        .fill(Color::srgb_u8(252, 152, 103))
}
// snippet:end
