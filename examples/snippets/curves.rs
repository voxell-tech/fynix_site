// snippet:start
#[derive(Resource)]
struct Grown(bool);

fn curves() -> impl View<Bevy, MyTheme> {
    column((
        button(label("Toggle")).rules(primary).on_activate(|world| {
            world.resource_mut::<Grown>().0 ^= true;
        }),
        row((
            tile(),
            tile().transition(MyTheme::interact),
            tile().transition(MyTheme::expand),
        )),
    ))
    .align(AlignItems::Start)
}

fn tile() -> impl View<Bevy, MyTheme> {
    frame()
        .width(px(56.0))
        .height(px(56.0))
        .fill(Color::srgb_u8(252, 152, 103))
        .radius(resource::<Grown, _>(|g| if g.0 { 28.0 } else { 6.0 }))
        .scale(resource::<Grown, _>(|g| if g.0 { 1.0 } else { 0.5 }))
}
// snippet:end
