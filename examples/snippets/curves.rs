#[derive(Resource)]
struct Grown(bool);

fn curves() -> impl View<Bevy, MyTheme> {
    column((
        button(label("Toggle")).rules(primary).on_activate(|world| {
            world.resource_mut::<Grown>().0 ^= true;
        }),
        row((
            named("none", tile()),
            named("interact", tile().transition(MyTheme::interact)),
            named("expand", tile().transition(MyTheme::expand)),
        ))
        .gap(32.0),
    ))
    .gap(18.0)
    .align(AlignItems::Start)
}

// snippet:start
fn tile() -> impl View<Bevy, MyTheme> {
    frame()
        .width(px(56.0))
        .height(px(56.0))
        .fill(Color::srgb_u8(252, 152, 103))
        .radius(resource::<Grown, _>(|g| if g.0 { 28.0 } else { 6.0 }))
        .scale(resource::<Grown, _>(|g| if g.0 { 1.0 } else { 0.5 }))
}

fn tiles() -> impl View<Bevy, MyTheme> {
    row((
        tile(),
        tile().transition(MyTheme::interact),
        tile().transition(MyTheme::expand),
    ))
}
// snippet:end

fn named(
    name: &'static str,
    view: impl View<Bevy, MyTheme>,
) -> impl View<Bevy, MyTheme> {
    column((view, label(name).tone(Tone::Dim)))
        .gap(8.0)
        .align(AlignItems::Center)
}
