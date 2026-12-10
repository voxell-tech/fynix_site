#[derive(Resource, Clone, Copy, PartialEq)]
enum Screen {
    Overview,
    Details,
}

fn screens() -> impl View<Bevy, MyTheme> {
    column((
        row((
            tab("Overview", Screen::Overview),
            tab("Details", Screen::Details),
        ))
        .gap(4.0),
        page(),
    ))
    .gap(14.0)
    .align(AlignItems::Start)
}

// snippet:start
fn page() -> impl View<Bevy, MyTheme> {
    keyed(
        resource::<Screen, _>(|screen| *screen),
        |screen| match screen {
            Screen::Overview => label("2 scenes").boxed(),
            Screen::Details => {
                column((label("Intro"), label("Outro"))).boxed()
            }
        },
    )
    .within(column(()))
}

fn tab(
    name: &'static str,
    screen: Screen,
) -> impl View<Bevy, MyTheme> {
    button(label(name))
        .rules(ghost)
        .on_activate(move |world| world.insert_resource(screen))
}
// snippet:end
