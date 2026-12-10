// Pages that have moved: a page at each old address that sends the
// reader to the new one, since GitHub Pages cannot.

#import "@tola/site:0.0.0": site

#let moved = (
  "docs/concepts/views/": "/docs/bevy/views/",
  "docs/concepts/layout/": "/docs/bevy/layout/",
  "docs/concepts/props/": "/docs/bevy/state/",
  "docs/concepts/dynamic/": "/docs/bevy/keyed-and-each/",
  "docs/concepts/themes/": "/docs/bevy/themes/",
  "docs/concepts/rules/": "/docs/bevy/rules/",
  "docs/concepts/states/": "/docs/bevy/state-rules/",
  "docs/concepts/motion/": "/docs/bevy/motion/",
  "docs/concepts/styling/": "/docs/bevy/styles/",
  "docs/views/text/": "/docs/bevy/text/",
  "docs/views/controls/": "/docs/bevy/controls/",
  "docs/views/menus/": "/docs/bevy/menus/",
  "docs/views/lists/": "/docs/bevy/lists/",
  "docs/concepts/elements/": "/docs/core/elements/",
  "docs/advanced/": "/docs/core/backend/",
)

#let redirects = for (from, to) in moved {
  document(from + "index.html", format: "html")[
    #html.html(lang: site.language.tag)[
      #html.head[
        #html.meta(charset: "utf-8")
        #html.title[Moved]
        #html.link(rel: "canonical", href: site.origin + to)
        // The script keeps the #section, and the refresh works without it.
        #html.script("location.replace(" + json.encode(to) + " + location.hash)")
        #html.elem("meta", attrs: (
          http-equiv: "refresh",
          content: "0; url=" + to,
        ))
      ]
      #html.body[#html.a(href: to)[This page has moved.]]
    ]
  ]
}
