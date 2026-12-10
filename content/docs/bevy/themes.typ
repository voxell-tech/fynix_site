#import "@tola/source:0.0.0": tola-meta
#import "/shared/site/ui.typ" as ui
#import "/components/demo.typ": live-demo, region

#tola-meta((
  title: "Themes · Bevy Fynix",
  summary: "Views read colours, sizes and curves through token traits, so a new theme restyles all of them.",
  layout: "docs",
))

= Themes

A view asks the theme for a role, such as "dim text" or "hovered
surface". The theme decides the value. Below is one view under three
themes.

#live-demo("themes-demo", "/js/demos/themes.js")

#ui.rust-snippet("/examples/snippets/card.rs")

== Token traits

A theme is any type that implements the traits its views read. Bevy
Fynix's views read four:

#table(
  columns: 2,
  table.header([Trait], [Required methods]),
  [`TextTokens`], [`tone`, `body_size`, `small_size`],
  [`SurfaceTokens`], [`fill`, `hover`, `panel`],
  [`SpacingTokens`], [`gap`, `row`, `radius`],
  [`MotionTokens`], [`interact`, `expand`],
)

Other methods have defaults derived from these. `pressed()` is
`hover()` darkened, for example. The
#link("/docs/bevy/")[quick start] has a whole theme.

== Tones

`Tone` is a colour by role, for `Label`, `Rich` and `Icon`:

```rust
label("Saved").tone(Tone::Dim)
```

#table(
  columns: 2,
  table.header([Tone], [For]),
  [`Body`], [Default text],
  [`Dim`, `Faint`], [Secondary text],
  [`Accent`], [Interactive or current],
  [`OnAccent`], [Content on an accent surface],
  [`Critical`], [Errors and destructive actions],
)

There are also status tones, such as `Success`, `Warning` and `Info`.

== Views for any theme

`MyTheme` in a signature ties a view to one theme. To accept any, make
it generic. `AppTheme`, from the example above, names the bounds once:

#region("/examples/snippets/card.rs", "bound")

== Your own tokens

Declare a trait and bound your views on it:

```rust
trait ChartTokens {
    fn series(&self, index: usize) -> Color;
}

fn chart<T: ChartTokens + TextTokens>() -> impl View<Bevy, T> {
    // ..
}
```
