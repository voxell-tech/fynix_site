#import "@tola/source:0.0.0": tola-meta
#import "/components/demo.typ": live-demo

#tola-meta((
  title: "Tokens and Themes",
  summary: "Views read a theme only through token traits, so replacing the theme restyles every view that reads them.",
  layout: "docs",
))

= Tokens and Themes

Views read a theme only through token traits, such as `TextTokens` on
#link("/docs/concepts/elements/")[Elements]. A theme is any type that
implements the token traits its views read, so replacing the theme
restyles every view that reads them.

#live-demo(
  "themes-demo",
  "/js/demos/themes.js",
  caption: [One `card()` view, mounted under three themes.],
)

```rust
struct Large;

impl TextTokens for Large {
    fn body_size(&self) -> f32 {
        18.0
    }
}

fn main() {
    let mut ui = Ui::new(Large);
    let node = ui.build(|cx| cx.build(text("Hello")));
    assert_eq!(ui.size(node), 18.0);
}
```

== Roles

A token names a role rather than a value: `Tone::Dim` for secondary
text, `theme.hover()` for a hovered surface. A view that requests
roles renders correctly under any theme.

Bevy Fynix's views read four token traits:

- `TextTokens`: text colours by `Tone`, and the body and small sizes.
- `SurfaceTokens`: fills for surfaces, hovers, panels and the accent.
- `SpacingTokens`: gaps, row heights and corner radii.
- `MotionTokens`: curves for interactions and layout changes.

Many token methods have default implementations derived from other
tokens, so a theme only implements the methods without one. #link("/docs/bevy/")[Bevy Fynix] shows a whole
theme.

== Motion Tokens

A transition takes a function that selects a `Curve` from the theme.
Bevy Fynix's `MotionTokens` defines `interact`, for hover and press
feedback, and `expand`, for opening and closing. Custom token traits
can define more curves.

```rust
impl MotionTokens for MyTheme {
    fn interact(&self) -> Curve {
        Curve {
            duration: Duration::from_millis(180),
            ease: |t| t,
        }
    }

    fn expand(&self) -> Curve {
        Curve {
            duration: Duration::from_millis(280),
            ease: |t| t,
        }
    }
}
```

Use `.transition(MyTheme::interact)` to animate prop changes, and
`.presence(MyTheme::expand)` on `keyed` or `each` to animate children
entering and leaving.
