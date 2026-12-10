#import "@tola/source:0.0.0": tola-meta
#import "/components/demo.typ": example
#import "/components/visuals.typ": stack

#tola-meta((
  title: "Introduction",
  summary: "Fynix is a reactive view tree for Rust. Write views as functions, style them with set and show rules, and run them on Bevy or your own backend.",
  layout: "docs",
))

= Introduction

Fynix is a reactive view tree for Rust. A view is a value that a
function returns. Props can be bound to application state, and styles
are set and show rules, as in #link("https://typst.app")[Typst].

#example("counter")

`counter` runs once. After that, a change to `Clicks` rewrites the
label's text and nothing else.

== Architecture

Fynix splits a UI framework in two. The core is the same on every
engine. A backend defines what a node is and how props are written to
it.

#stack((
  ([Your views], [Functions and structs], [your app]),
  ([Rules, themes, transitions], [`fynix`], [same on every backend]),
  ([Elements and controls], [`Label`, `Frame`, `button`, `slider`, ..], [per backend]),
  ([Backend], [Spawns and removes nodes], [Bevy, or your own]),
))

Bevy Fynix is the backend to use today. These docs describe version
0.0.4, and their examples are Bevy Fynix code. The live ones run the
same source on a small DOM backend.

== Where to go

- #link("/docs/bevy/")[Quick start] sets up Bevy Fynix.
- #link("/docs/concepts/views/")[Views] starts the guide.
- #link("/docs/views/controls/")[Controls] lists the built-in inputs.
- #link("/docs/advanced/")[Build a backend] covers other engines.
