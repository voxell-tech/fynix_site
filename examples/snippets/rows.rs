#[derive(Resource)]
struct Rows {
    ids: Vec<u32>,
    next: u32,
}

fn rows() -> impl View<Bevy, MyTheme> {
    column((
        row((
            button(label("Add")).rules(primary).on_activate(|world| {
                let mut rows = world.resource_mut::<Rows>();
                let id = rows.next;
                rows.ids.push(id);
                rows.next += 1;
            }),
            button(label("Reverse")).rules(ghost).on_activate(|world| {
                world.resource_mut::<Rows>().ids.reverse();
            }),
        ))
        .gap(8.0),
        list(),
    ))
    .gap(14.0)
}

// snippet:start
fn list() -> impl View<Bevy, MyTheme> {
    each(
        resource::<Rows, _>(|rows| rows.ids.clone()),
        |id| *id,
        |id| {
            layer(*id)
                .appear(hidden)
                .transition(MyTheme::expand)
                .boxed()
        },
    )
    .presence(MyTheme::expand)
    .within(column(()).gap(6.0))
}
// snippet:end

fn layer(id: u32) -> impl View<Bevy, MyTheme> {
    row((
        label(format!("Layer {id}")),
        button(label("Remove")).rules(tint).on_activate(
            move |world| {
                world.resource_mut::<Rows>().ids.retain(|i| *i != id);
            },
        ),
    ))
    .justify(JustifyContent::SpaceBetween)
    .align(AlignItems::Center)
    .padding(UiRect::axes(px(12.0), px(4.0)))
    .radius(6.0)
    .fill(Color::srgb_u8(45, 42, 46))
}
