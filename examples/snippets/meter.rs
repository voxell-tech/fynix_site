// snippet:start
#[derive(Resource)]
struct Volume(f32);

fn volume() -> impl View<Bevy, MyTheme> {
    column((
        label(resource::<Volume, _>(|v| format!("{}%", v.0))),
        frame()
            .width(resource::<Volume, _>(|v| px(v.0 * 2.0)))
            .height(px(8.0))
            .fill(Color::srgb_u8(252, 152, 103)),
        row((
            button(label("Quieter"))
                .rules(ghost)
                .on_activate(|world| change(world, -10.0)),
            button(label("Louder"))
                .rules(ghost)
                .on_activate(|world| change(world, 10.0)),
        )),
    ))
    .align(AlignItems::Start)
}

fn change(world: &mut World, by: f32) {
    let mut volume = world.resource_mut::<Volume>();
    volume.0 = (volume.0 + by).clamp(0.0, 100.0);
}
// snippet:end
