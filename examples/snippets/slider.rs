// snippet:start
#[derive(Resource)]
struct Opacity(f32);

fn opacity() -> impl View<Bevy, MyTheme> {
    slider(resource::<Opacity, _>(|opacity| opacity.0))
        .range(0.0, 1.0)
        .on_change(|world, value| {
            world.resource_mut::<Opacity>().0 = value;
        })
        .width(px(220.0))
}
// snippet:end
