// snippet:start
#[derive(Resource)]
struct Frames(u32);

fn frames() -> impl View<Bevy, MyTheme> {
    number_field(
        resource::<Frames, _>(|frames| frames.0),
        |world, value| world.resource_mut::<Frames>().0 = value,
    )
    .range(24, 240)
    .width(px(90.0))
}
// snippet:end
