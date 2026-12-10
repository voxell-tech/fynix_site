fn tile() -> impl View<Bevy, MyTheme> {
    frame()
        .width(px(36.0))
        .height(px(20.0))
        .radius(4.0)
        .fill(Color::srgb_u8(252, 152, 103))
}

fn tiles(justify: JustifyContent) -> impl View<Bevy, MyTheme> {
    row((tile(), tile(), tile())).gap(8.0).justify(justify)
}

// snippet:start
fn justified() -> impl View<Bevy, MyTheme> {
    column((
        tiles(JustifyContent::Start),
        tiles(JustifyContent::Center),
        tiles(JustifyContent::End),
        // As wide apart as they go.
        tiles(JustifyContent::SpaceBetween),
    ))
}
// snippet:end
