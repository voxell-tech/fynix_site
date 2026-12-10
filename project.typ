#import "@tola/address:0.0.0": url-of-asset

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
  // The docs sidebar, in reading order: what previous/next walk.
  chapters: (
    (
      title: "Get started",
      items: (
        (title: "Introduction", href: "/docs/"),
        (title: "Quick start", href: "/docs/bevy/"),
      ),
    ),
    (
      title: "Build views",
      items: (
        (title: "Views", href: "/docs/concepts/views/"),
        (title: "Layout", href: "/docs/concepts/layout/"),
        (title: "State", href: "/docs/concepts/props/"),
        (title: "Keyed and each", href: "/docs/concepts/dynamic/"),
      ),
    ),
    (
      title: "Style",
      items: (
        (title: "Themes", href: "/docs/concepts/themes/"),
        (title: "Set and show rules", href: "/docs/concepts/rules/"),
        (title: "State rules", href: "/docs/concepts/states/"),
        (title: "Motion", href: "/docs/concepts/motion/"),
        (title: "Styles", href: "/docs/concepts/styling/"),
      ),
    ),
    (
      title: "Built-in views",
      items: (
        (title: "Text and icons", href: "/docs/views/text/"),
        (title: "Controls", href: "/docs/views/controls/"),
        (title: "Menus and popups", href: "/docs/views/menus/"),
        (title: "Lists and docks", href: "/docs/views/lists/"),
      ),
    ),
    (
      title: "Other engines",
      items: (
        (title: "Elements", href: "/docs/concepts/elements/"),
        (title: "Build a backend", href: "/docs/advanced/"),
      ),
    ),
  ),
)
