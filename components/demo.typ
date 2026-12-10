// Fynix running live in the page: js_fynix, a DOM backend compiled
// to wasm, mounts a demo into `#id`.
// Import: #import "/components/demo.typ": example, live-demo, shot, showcase
//
// The shell carries `script` as `data-demo-src` rather than a
// `<script>` tag, so the kit's demo-bootstrap.js imports it on first
// load and after Tola's SPA navigation alike.

#import "@tola/address:0.0.0": url-of-asset
#import "/shared/site/ui.typ" as ui

/// Where js_fynix's glue and wasm are, for assets/js/fynix-demo.js,
/// on any element that holds a demo. The addresses carry a hash of
/// each file, so a new build never meets a cached half of an old one:
/// the glue of one build cannot load the wasm of another.
#let wasm-attrs = (
  data-fynix-glue: url-of-asset("/wasm/js_fynix.mjs"),
  data-fynix-wasm: url-of-asset("/wasm/js_fynix_bg.wasm"),
)

/// The demo's mount point, inside its styled shell.
#let live-demo(id, script, caption: none) = html.div(
  class: "flex flex-col gap-2 my-6",
)[
  #html.elem("div", attrs: (
    class: "fynix-demo-shell",
    data-demo-src: script,
    ..wasm-attrs,
  ))[#html.div(id: id)[]]
  #if caption != none {
    html.p(class: "text-subtle text-xs text-center")[#caption]
  }
]

/// A landing page section: the demo's own Rust source beside it
/// running. `name` picks js_fynix/src/demos/<name>.rs,
/// assets/js/demos/<name>.js and the `<name>-demo` mount point.
/// `snippet` is another file to show in its place.
#let showcase(name, title, description, caption: none, reverse: false, snippet: none) = ui.showcase-demo(
  title: title,
  description: description,
  code-label: "Rust",
  preview-label: "Running in Your Browser",
  code: ui.rust-snippet(if snippet != none { snippet } else {
    "/js_fynix/src/demos/" + name + ".rs"
  }),
  preview: live-demo(
    name + "-demo",
    "/js/demos/" + name + ".js",
    caption: caption,
  ),
  reverse: reverse,
)

/// The part of a file between `// region: name` and
/// `// endregion: name`, as a code block.
#let region(path, name) = {
  let source = read(path)
  let (start, end) = ("// region: " + name + "\n", "// endregion: " + name)
  assert(start in source and end in source, message: "no region " + name)
  let code = source.split(start).at(1).split(end).first()
  raw(code.trim(), lang: "rust", block: true)
}

// What an example is made of: what it looks like, then its code.
#let _example(preview, name, caption) = html.figure(class: "example")[
  #preview
  #ui.rust-snippet("/examples/snippets/" + name + ".rs")
  #if caption != none { html.figcaption(caption) }
]

/// `examples/snippets/<name>.rs`, running, over its code. js_fynix's
/// demos/examples.rs has to list it.
#let example(name, caption: none) = _example(
  html.elem("div", attrs: (
    class: "fynix-demo-shell",
    data-demo-src: "/js/demos/example.mjs?name=" + name,
    ..wasm-attrs,
  ))[#html.div(id: name + "-demo", class: "example-demo")[]],
  name,
  caption,
)

/// `examples/snippets/<name>.rs` as Bevy draws it, over its code, for
/// views only Bevy Fynix has. scripts/build-shots.sh makes the
/// picture, at two pixels to one.
#let shot(name, alt, width, caption: none) = _example(
  html.div(class: "fynix-demo-shell")[
    #html.elem("img", attrs: (
      src: "/images/docs/" + name + ".webp",
      alt: alt,
      style: "width: " + str(width) + "px",
      loading: "lazy",
    ))
  ],
  name,
  caption,
)
