// snippet:start
// `AppTheme` is the four token traits in one, see below.
fn card<T: AppTheme>() -> impl View<Bevy, T> {
    column((
        label("Deploy to production").bold(true),
        label("All checks passed.").tone(Tone::Dim),
        row((
            button(label("Later")).rules(ghost),
            button(label("Deploy")).rules(primary),
        ))
        .justify(JustifyContent::End),
    ))
    .rules(
        style::<T>()
            .fill(|theme| theme.panel())
            .frame(|frame, theme| {
                frame
                    .padding(UiRect::all(px(theme.gap() * 2.0)))
                    .radius(theme.radius() * 1.6)
            })
            .bundle(),
    )
}
// snippet:end

// region: bound
/// Everything the views in this app read.
trait AppTheme:
    TextTokens
    + SurfaceTokens
    + SpacingTokens
    + MotionTokens
    + Send
    + Sync
    + 'static
{
}

impl AppTheme for MyTheme {}
// endregion: bound
