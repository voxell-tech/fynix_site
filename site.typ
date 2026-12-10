// The site's entry. The shared site kit (shared/site/build.typ) turns
// every source under content/ into a page; project.typ is what it
// needs to know about Fynix.

#import "/components/redirects.typ": redirects
#import "/project.typ": project
#import "/shared/site/build.typ": build
#import "/shared/site/views.typ" as kit

// The kit's docs view, with the crate a page is about over its title.
#let docs-view(project, page, body) = kit.docs-view(project, page, {
  if page.route.starts-with("/docs/bevy/") {
    html.p(class: "docs-crate")[Bevy Fynix]
  } else if page.route.starts-with("/docs/core/") {
    html.p(class: "docs-crate")[Fynix core]
  }
  body
})

#build(project, views: (docs: docs-view))
#redirects
