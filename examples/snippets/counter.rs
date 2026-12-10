// snippet:start
#[derive(Resource)]
struct Clicks(u32);

fn counter() -> impl View<Bevy, MyTheme> {
    column((
        // Bound: read again when `Clicks` changes.
        label(resource::<Clicks, _>(|clicks| {
            format!("Clicked {} times", clicks.0)
        })),
        button(label("Click me"))
            .rules(primary)
            .on_activate(|world| {
                world.resource_mut::<Clicks>().0 += 1;
            }),
    ))
    .gap(12.0)
    .align(AlignItems::Start)
}
// snippet:end
