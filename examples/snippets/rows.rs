// snippet:start
#[derive(Resource)]
struct Layers {
    ids: Vec<u32>,
    next: u32,
}

fn layers() -> impl View<Bevy, MyTheme> {
    column((
        row((
            button(label("Add")).rules(primary).on_activate(|world| {
                let mut layers = world.resource_mut::<Layers>();
                let id = layers.next;
                layers.ids.push(id);
                layers.next += 1;
            }),
            button(label("Reverse")).rules(ghost).on_activate(
                |world| world.resource_mut::<Layers>().ids.reverse(),
            ),
        )),
        each(
            resource::<Layers, _>(|layers| layers.ids.clone()),
            |id| *id,
            |id| layer(*id).boxed(),
        )
        .within(column(())),
    ))
}

fn layer(id: u32) -> impl View<Bevy, MyTheme> {
    row((
        label(format!("Layer {id}")),
        button(label("Remove")).rules(tint).on_activate(
            move |world| {
                let mut layers = world.resource_mut::<Layers>();
                layers.ids.retain(|each| *each != id);
            },
        ),
    ))
    .align(AlignItems::Center)
}
// snippet:end
