#import "@tola/source:0.0.0": tola-meta
#import "/components/demo.typ": region, shot

#tola-meta((
  title: "Menus and popups · Bevy Fynix",
  summary: "Context menus, menu buttons, tooltips, popups and keyboard shortcuts in Bevy Fynix.",
  layout: "docs",
))

= Menus and popups

Menus close on Escape, on a press elsewhere, and when a row is chosen.

== Context menu

Opens on a right-click, on any view.

#shot("context_menu", "A context menu with Duplicate, Move and Delete, and Move's submenu open", 268)

== Menu button

#shot("menu_button", "A File menu with New, Save and an Export section", 120)

== Tooltip

#shot("tooltip", "A Render button with a Ctrl+R tooltip under it", 100)

It shows after 500 ms. Change that with the `TooltipTiming` resource.

== Popup

`popup(anchor, content)` draws `content` on a menu surface next to
`anchor`, a rect in its parent's pixels. It picks the side the window
cuts off least.

== Shortcuts

Register a command and bind it to a key:

#region("/examples/src/extras.rs", "shortcut")

`run_command(world, SAVE, Invoke::default())` runs it from code.
`MenuEntry::command(world, SAVE)` makes a menu row that shows its key.
