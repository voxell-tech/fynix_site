#import "@tola/address:0.0.0": url-of-asset

// The first group of the sidebar that is about a crate: the crate's
// name over the group's own.
#let docs-section(crate, group) = {
  html.span(class: "docs-section")[#crate]
  group
}

// What the shared site kit (shared/site/) needs to know about Fynix.
// The site's title, description, and origin live in tola.toml's
// [site].
#let project = (
  repo: "https://github.com/voxell-tech/fynix",
  // The nav's home link: Fynix's logo and name.
  brand: html.span(class: "fx-brand", {
    for theme in ("dark", "light") {
      html.elem("img", attrs: (
        class: "fx-logo-" + theme,
        src: "/images/logo" + if theme == "light" { "-light" } + ".svg",
        alt: "",
        width: "161",
        height: "146",
      ))
    }
    html.span[Fynix]
  }),
  // SPDX identifier, for the home page's schema.org data.
  license: "MIT OR Apache-2.0",
  // Social preview card, 1200x630 (assets/images/og.png, made from
  // scripts/og-image.typ). Bump `v` whenever the image changes:
  // Discord, X, and others cache preview images by URL, so the same
  // URL keeps showing the old card.
  og-image: "/images/og.png?v=5",
  og-image-alt: "Fynix, with its phoenix logo: a reactive view tree, styled like a Typst document. Hamlet's commit graph and a diff, built with it.",
  // An embed's side on Discord, and a phone's browser bar: Fynix's
  // accent.
  theme-color: "#fc9867",
  // The kit links /favicon.ico (the logo, in assets/favicon/); this is
  // the logo on black for a home screen, where iOS fills in anything
  // transparent anyway.
  // `html.link` takes only the standard `rel`s, so a plain element.
  head: html.elem("link", attrs: (
    rel: "apple-touch-icon",
    href: url-of-asset("/apple-touch-icon.png"),
  )),
  scripts: ("/js/docs-rail.js",),
  // The docs sidebar, in reading order: what previous/next walk.
  chapters: (
    (
      title: [Fynix],
      items: ((title: "Introduction", href: "/docs/"),),
    ),
    (
      title: docs-section[Bevy Fynix][Get started],
      items: ((title: "Quick start", href: "/docs/bevy/"),),
    ),
    (
      title: [Build views],
      items: (
        (title: "Views", href: "/docs/bevy/views/"),
        (title: "Layout", href: "/docs/bevy/layout/"),
        (title: "State", href: "/docs/bevy/state/"),
        (title: "Keyed and each", href: "/docs/bevy/keyed-and-each/"),
      ),
    ),
    (
      title: [Style],
      items: (
        (title: "Themes", href: "/docs/bevy/themes/"),
        (title: "Set and show rules", href: "/docs/bevy/rules/"),
        (title: "State rules", href: "/docs/bevy/state-rules/"),
        (title: "Motion", href: "/docs/bevy/motion/"),
        (title: "Styles", href: "/docs/bevy/styles/"),
      ),
    ),
    (
      title: [Built-in views],
      items: (
        (title: "Text and icons", href: "/docs/bevy/text/"),
        (title: "Controls", href: "/docs/bevy/controls/"),
        (title: "Menus and popups", href: "/docs/bevy/menus/"),
        (title: "Lists and docks", href: "/docs/bevy/lists/"),
      ),
    ),
    (
      title: docs-section[Fynix core][Other engines],
      items: (
        (title: "Overview", href: "/docs/core/"),
        (title: "Props and signals", href: "/docs/core/props/"),
        (title: "Rules and states", href: "/docs/core/rules/"),
        (title: "Elements", href: "/docs/core/elements/"),
        (title: "Build a backend", href: "/docs/core/backend/"),
      ),
    ),
  ),
)
