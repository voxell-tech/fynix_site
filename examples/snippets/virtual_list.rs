// snippet:start
fn log() -> impl View<Bevy, MyTheme> {
    column((virtual_list(100_000usize, 24.0, |slot: RowSlot| {
        row((label(slot.index().map(|index| format!("Row {index}"))),))
            .padding(UiRect::axes(px(10.0), px(4.0)))
            .boxed()
    }),))
    .width(px(260.0))
    .height(px(160.0))
}
// snippet:end
