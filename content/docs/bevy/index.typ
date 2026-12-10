#import "@tola/source:0.0.0": tola-meta
#import "/shared/site/ui.typ" as ui
#import "/components/demo.typ": example, region

#tola-meta((
  title: "Quick start · Bevy Fynix",
  summary: "Set up Bevy Fynix in a Bevy app: add the crate, write a theme and a view, and mount it.",
  layout: "docs",
))

= Quick start

Build a counter in Bevy. This assumes a working Bevy project. If you
need one, follow
#link("https://bevy.org/learn/quick-start/getting-started/setup/")[Bevy's setup guide].

== Add the crate

```bash
cargo add bevy_fynix@0.0.4
```

#table(
  columns: 2,
  table.header([Bevy], [Bevy Fynix]),
  [0.20], [0.0.3, 0.0.4],
  [0.19], [0.0.1, 0.0.2],
)

== Write a view

`row` and `column` lay out their children, `resource` binds a prop to
a resource, and `on_activate` runs on a click or a key press.

#example("counter")

== Write a theme

The built-in views read their colours, sizes and curves from a theme:
any type that implements these four traits.

#region("/examples/src/bin/quick_start.rs", "theme")

#link("/docs/bevy/themes/")[Themes] covers what each token does.

== Mount it

`FynixPlugin` updates mounted views every `Update`, and `mount` builds
a view at the root of the UI.

#region("/examples/src/bin/quick_start.rs", "app")

#html.elem("details", attrs: (class: "my-6"))[
  #html.elem("summary", attrs: (class: "cursor-pointer text-sm text-subtle"))[
    The imports
  ]
  #region("/examples/src/bin/quick_start.rs", "imports")
]

== Run the showcase

The showcase is a motion editor with docked panels, a timeline and an
inspector.

```bash
git clone --branch v0.0.4 https://github.com/voxell-tech/fynix.git
cd fynix
cargo run -p bevy_fynix --example showcase
```

#html.elem("img", attrs: (
  src: "/images/showcase.webp",
  alt: "A motion editor built with Bevy Fynix, with a timeline, an inspector, and docked panels",
  class: "my-6 rounded-lg border border-text/10",
  style: "width: 100%; height: auto;",
))

See also the
#link("https://docs.rs/bevy_fynix/0.0.4/bevy_fynix/")[API reference] and
the
#link("https://github.com/voxell-tech/fynix/tree/v0.0.4/crates/bevy_fynix/examples/showcase")[showcase source].
