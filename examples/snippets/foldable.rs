// snippet:start
fn assets() -> impl View<Bevy, MyTheme> {
    foldable(
        label("Meshes"),
        column((label("cube.glb"), label("sphere.glb")))
            .gap(4.0)
            .padding(UiRect::left(px(24.0))),
    )
    .open(true)
}
// snippet:end
