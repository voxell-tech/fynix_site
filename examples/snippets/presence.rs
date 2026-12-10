// snippet:start
#[derive(Resource)]
struct Shown(bool);

fn details() -> impl View<Bevy, MyTheme> {
    column((
        button(label("Toggle")).rules(primary).on_activate(|world| {
            world.resource_mut::<Shown>().0 ^= true;
        }),
        // One item while shown, none while hidden.
        each(
            resource::<Shown, _>(|shown| {
                if shown.0 { vec!["Details"] } else { vec![] }
            }),
            |name| *name,
            |name| {
                label(*name)
                    .size(28.0)
                    .appear(hidden)
                    .transition(MyTheme::expand)
                    .boxed()
            },
        )
        .presence(MyTheme::expand)
        .within(column(())),
        label("This moves to make room").tone(Tone::Dim),
    ))
    .align(AlignItems::Start)
}
// snippet:end
