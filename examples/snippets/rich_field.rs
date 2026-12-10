// snippet:start
fn file(name: &'static str) -> Atom {
    // Its key, the text it copies as, and its view.
    Atom::new::<MyTheme>(name, name, move || {
        label(name).tone(Tone::Accent).boxed()
    })
}

fn message() -> impl View<Bevy, MyTheme> {
    rich_field()
        .placeholder("Message")
        .content([
            Piece::Text("Have a look at ".into()),
            Piece::Atom(file("main.rs")),
            Piece::Text(" first.".into()),
        ])
        .max_lines(6)
        .enter(Enter::Submit)
        .on_submit(|_world, _pieces| { /* .. */ })
        .width(px(300.0))
}
// snippet:end
