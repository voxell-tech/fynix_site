#import "@tola/source:0.0.0": tola-meta
#import "/shared/site/ui.typ" as ui
#import "/components/demo.typ": example
#import "/components/visuals.typ": stack

#tola-meta((
  title: "Introduction",
  summary: "Fynix is a reactive view tree for Rust. Build Bevy interfaces with Bevy Fynix, or use Fynix core to bring it to another engine.",
  layout: "docs",
))

= Introduction

Fynix is a reactive view tree for Rust. A view is a value that a
function returns. Props can be bound to application state, and styles
are set and show rules, as in #link("https://typst.app")[Typst].

== Two crates

#html.div(class: "my-6 grid gap-4 sm:grid-cols-2", {
  html.a(class: "docs-choice", href: "/docs/bevy/")[
    #html.p(class: "vis-title")[Bevy Fynix →]
    #html.p(class: "vis-body")[
      For apps and games made with Bevy. Text, buttons, fields, menus,
      lists and docks. Start here.
    ]
  ]
  html.a(class: "docs-choice", href: "/docs/core/")[
    #html.p(class: "vis-title")[Fynix core →]
    #html.p(class: "vis-body")[
      For other engines. The part with no engine in it, and how to
      write a backend for yours.
    ]
  ]
})

Bevy Fynix is built on Fynix core:

#stack((
  ([Your app], [Views, written as functions], []),
  ([`bevy_fynix`], [Labels, buttons, menus, and a backend for Bevy], [Bevy]),
  ([`fynix`], [Views, props, rules and transitions], [any engine]),
))

These docs describe version 0.0.4 of both.

== What it looks like

A counter in Bevy Fynix:

#example("counter")

`counter` runs once. After that, a change to `Clicks` rewrites the
label's text and nothing else.

The live examples in these docs run in your browser, on a small
backend of their own. The pictures are from Bevy.
