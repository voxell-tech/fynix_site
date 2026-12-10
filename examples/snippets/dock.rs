// snippet:start
fn seed(world: &mut World) {
    let mut kinds = world.resource_mut::<DockRegistry<MyTheme>>();
    for name in ["Viewport", "Scene", "Timeline"] {
        kinds.register(
            name,
            DockWindowKind::new(name, move || panel(name).boxed()),
        );
    }

    let mut tree = world.resource_mut::<DockTree>();
    let center = tree.set_root_leaf(
        DockLeaf::new("center", DockAreaStyle::TabBar)
            .with_windows(vec!["Viewport".into()]),
    );
    tree.split(center, Edge::Left, "Scene".into());
    tree.split(center, Edge::Bottom, "Timeline".into());

    mount::<MyTheme>(world, dock::<MyTheme>());
}

fn panel(name: &'static str) -> impl View<Bevy, MyTheme> {
    column((label(name).tone(Tone::Faint),))
        .padding(UiRect::all(px(12.0)))
}
// snippet:end
