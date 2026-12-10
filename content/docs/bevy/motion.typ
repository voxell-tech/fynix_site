#import "@tola/source:0.0.0": tola-meta
#import "/components/demo.typ": example
#import "/components/visuals.typ": timeline

#tola-meta((
  title: "Motion · Bevy Fynix",
  summary: "Animate prop changes with transitions, and views that come and go with presence.",
  layout: "docs",
))

= Motion

== Transitions

`.transition(curve)` animates prop changes in a view and everything
under it. The curve comes from the theme.

#example("curves", caption: [Left to right: no transition, `interact`, `expand`.])

#table(
  columns: 2,
  table.header([Element], [Animated props]),
  [`Frame`], [`fill`, `radius`, `border`, `border_color`, `opacity`, `scale`],
  [`Label`], [`tone`, `size`, `opacity`, `scale`],
  [`Icon`], [`tone`, `size`, `rotation`, `opacity`, `scale`],
)

Other props, such as `width` and `gap`, change at once.

== Enter and leave

Two calls animate a view that `keyed` or `each` adds or removes.
`.presence(curve)` on the list animates the space. `.appear(hidden)` on
the view fades it.

#example("presence")

They run one after the other:

#timeline((
  ([Enter], ((0, 50, [space opens]), (50, 100, [fades in]))),
  ([Leave], ((0, 50, [fades out]), (50, 100, [space closes]))),
))

`.appear` needs a `.transition` to animate, and `.presence` on its list
to play on the way out. `hidden` sets opacity to 0. Pass your own rule
bundle for another effect.

== Reduced motion

Set the `ReducedMotion` resource to skip every animation:

```rust
world.insert_resource(ReducedMotion(true));
```
