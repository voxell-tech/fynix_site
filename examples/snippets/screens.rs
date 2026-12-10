// snippet:start
#[derive(Resource, Clone, Copy, PartialEq)]
enum Screen {
    Overview,
    Details,
}

fn screens() -> impl View<Bevy, MyTheme> {
    column((
        row((
            button(label("Overview")).rules(ghost).on_activate(
                |world| world.insert_resource(Screen::Overview),
            ),
            button(label("Details")).rules(ghost).on_activate(
                |world| world.insert_resource(Screen::Details),
            ),
        )),
        keyed(
            resource::<Screen, _>(|screen| *screen),
            |screen| match screen {
                Screen::Overview => label("2 scenes").boxed(),
                Screen::Details => {
                    column((label("Intro"), label("Outro"))).boxed()
                }
            },
        )
        .within(column(())),
    ))
}
// snippet:end
