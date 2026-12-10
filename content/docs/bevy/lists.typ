#import "@tola/source:0.0.0": tola-meta
#import "/components/demo.typ": shot

#tola-meta((
  title: "Lists and docks · Bevy Fynix",
  summary: "Virtual lists for long content, and docked, tabbed panels in Bevy Fynix.",
  layout: "docs",
))

= Lists and docks

== Virtual list

Builds only the rows near the view. The arguments are the number of
rows, an estimated row height, and the row's view.

#shot("virtual_list", "A list starting at row 0", 262)

Rows are reused as the list scrolls. Read the row number from
`slot.index()`, a signal, and bind what the row shows to it.

Its height comes from its parent, so put it in a column that has one.
The `VirtualList` component on the list scrolls it, with
`scroll_to(index)` and `scroll_into_view(index)`.

== Dock

Splits the window into panels with tabs the user can drag, split and
close.

#shot("dock", "Three docked panels: Scene on the left, Viewport and Timeline on the right", 704)

+ Add `DockPlugin::<MyTheme>::default()`.
+ Register each kind of panel in the `DockRegistry`.
+ Lay them out in the `DockTree`.
+ Mount `dock::<MyTheme>()`.

`set_fraction(split, 0.25)` on the tree sets a split's share.
`DockIcons` sets the close and add icons on tabs.
