#[derive(Resource)]
struct Volume(f32);

fn meter() -> impl View<Bevy, MyTheme> {
    column((
        level(),
        row((step("Quieter", -10.0), step("Louder", 10.0))).gap(8.0),
    ))
    .gap(14.0)
}

// snippet:start
fn level() -> impl View<Bevy, MyTheme> {
    column((
        label(resource::<Volume, _>(|v| format!("{}%", v.0))),
        frame()
            .width(resource::<Volume, _>(|v| px(v.0 * 2.0)))
            .height(px(8.0))
            .fill(Color::srgb_u8(252, 152, 103)),
    ))
    .align(AlignItems::Start)
}

fn step(
    name: &'static str,
    by: f32,
) -> impl View<Bevy, MyTheme> {
    button(label(name)).rules(ghost).on_activate(move |world| {
        let mut volume = world.resource_mut::<Volume>();
        volume.0 = (volume.0 + by).clamp(0.0, 100.0);
    })
}
// snippet:end
