#import "@tola/source:0.0.0": tola-meta
#import "/components/visuals.typ": ladder

#tola-meta((
  title: "Styling",
  summary: "How themes, styles and state rules divide the work, the precedence of every styling layer, and custom styles built with Style.",
  layout: "docs",
))

= Styling

Three mechanisms control how a view is drawn, each with its own job:

- *Themes* provide values. A theme implements token traits, and views
  request a role (`Tone::Dim`, `theme.hover()`) instead of a concrete
  colour, so replacing the theme restyles every view.
- *Styles* are rule bundles applied with `.rules(..)`. A bundle is a
  function over `Cx` that declares set rules for the `Frame`, `Label`,
  `Icon` and other elements built under the view. `cx.root(..)` limits
  a rule to the view's root node.
- *State rules* apply while the view's root has a state component:
  `.when::<Hovered, _>(..)`, `.when::<Pressed, _>(..)`, or any
  `Component` type. `.transition(MyTheme::interact)` interpolates the
  props they change over a `Curve`.

== Precedence

Layers apply in this order, and each one overrides the layers before
it:

#ladder((
  ([View default], [a theme token]),
  ([Composite defaults], [`cx.defaults(..)`]),
  ([Set rules, outer then inner], [`cx.set::<Label>(|l, _| l.size(12.0))`]),
  ([State rules from ancestors], [`row(..).when::<Hovered, _>(..)`]),
  ([Call site], [`label("x").size(20.0)`]),
  ([State rules on the node itself], [`label("x").when::<Hovered, _>(..)`]),
))

Show rules run after set rules. They receive the element with its set
rules applied and can replace it with another view. When several state
rules on one node set the same prop, the rule from the outer scope
wins, and within one scope the later rule wins.

== Button Styles

Bevy Fynix provides its button styles as rule bundles. Each one sets
resting, hovered and pressed props from the theme's tokens and
transitions between them over `MotionTokens::interact`.

```rust
button(label("Cancel")).rules(ghost);
button(icon(save)).rules(icon_button);
button(label("Save")).rules(primary);
button(label("Delete")).rules(danger);
button(row((icon(tag), label("Tag")))).rules(tint);
```

#table(
  columns: 2,
  table.header([Bundle], [Effect]),
  [`ghost`], [No surface until hovered, then the hover fill.],
  [`tint`], [No surface. Content in `Tone::Accent` on hover, `Tone::Dim` while pressed.],
  [`icon_button`], [A square, row-high button for one icon, with no surface. Content in `Tone::Dim` at rest, `Tone::Body` on hover, `Tone::Accent` while pressed.],
  [`primary`], [Accent fill, content in `Tone::OnAccent`.],
  [`danger`], [Content in `Tone::Critical` on the usual surfaces.],
  [`menu_bar`], [No resting surface, the parent's full height, square corners.],
  [`segment(active)`], [One option in a row. Accent fill while `active`.],
)

== Custom Styles

Build a `Style` with `style::<T>()` instead of writing `cx.set`
closures by hand. Colours are closures over the theme, and each state
takes a nested `Style`:

```rust
let chunky = style::<MyTheme>()
    .fill(|t| t.panel())
    .frame(|f, t| f.radius(t.radius() * 3.0))
    .hovered(|s| s.fill(|t| t.fill()).tone(Tone::Accent))
    .pressed(|s| s.fill(|t| t.pressed()).tone(Tone::Critical))
    .transition(MyTheme::interact);

button(label("Custom")).rules(chunky.bundle());
```

- `fill` and `frame` add rules for the root `Frame` only.
- `tone` sets the tone of every `Label`, `Rich` and `Icon` in the view.
  `label` and `icon` add any rule for every `Label` or `Icon`.
- Later steps override earlier ones. Without a `pressed` step, the
  `hovered` props stay in effect while pressed, so write `pressed`
  after `hovered`.

== Composing Styles

`a.then(b)` appends the steps of `b` to `a`, so `b` wins where both
set a prop. `with(ghost)` adds an existing bundle as a step.

Chaining `.rules(a).rules(b)` nests the bundles instead. For resting
props the inner `a` wins, as set rules do, while for state rules the
outer `b` wins. Use `then` when the order matters.
