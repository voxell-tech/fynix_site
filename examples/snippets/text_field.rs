// snippet:start
#[derive(Resource)]
struct Name(String);

fn name() -> impl View<Bevy, MyTheme> {
    text_field(
        resource::<Name, _>(|name| name.0.clone()),
        |world, text| world.resource_mut::<Name>().0 = text,
    )
    .width(px(220.0))
}
// snippet:end
