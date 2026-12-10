// snippet:start
#[derive(Resource)]
struct Tool(usize);

fn tools() -> impl View<Bevy, MyTheme> {
    segmented(
        ["Move", "Rotate", "Scale"],
        resource::<Tool, _>(|tool| tool.0),
        |world, index| world.resource_mut::<Tool>().0 = index,
    )
    .width(px(240.0))
}
// snippet:end
