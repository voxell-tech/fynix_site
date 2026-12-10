// snippet:start
#[derive(Resource)]
struct Muted(bool);

fn mute() -> impl View<Bevy, MyTheme> {
    row((
        checkbox(resource::<Muted, _>(|muted| muted.0)).on_change(
            |world, on| world.resource_mut::<Muted>().0 = on,
        ),
        label("Mute audio"),
    ))
    .gap(8.0)
    .align(AlignItems::Center)
}
// snippet:end
