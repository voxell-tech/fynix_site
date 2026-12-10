// snippet:start
#[derive(Resource)]
struct Easing(usize);

fn easing() -> impl View<Bevy, MyTheme> {
    dropdown(
        ["Linear", "Ease in", "Ease out"],
        resource::<Easing, _>(|easing| easing.0),
        CHEVRON,
        |world, index| world.resource_mut::<Easing>().0 = index,
    )
    .width(px(160.0))
}
// snippet:end
