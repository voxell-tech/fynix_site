// snippet:start
fn text() -> impl View<Bevy, MyTheme> {
    column((
        label("Body text"),
        label("Large and bold").size(22.0).bold(true),
        label("Secondary").tone(Tone::Dim),
        rich(vec![
            Span::new("One text in "),
            Span::new("several").bold(),
            Span::new(" "),
            Span::new("styles").underline(LineColor::Ink),
            Span::new(" and "),
            Span::new("colours").color(Color::srgb_u8(169, 220, 118)),
        ]),
    ))
    .gap(8.0)
}
// snippet:end
