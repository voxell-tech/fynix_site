#import "@tola/source:0.0.0": tola-meta
#import "/components/demo.typ": example, shot

#tola-meta((
  title: "Controls · Bevy Fynix",
  summary: "Buttons, checkboxes, sliders, fields, segmented controls and dropdowns in Bevy Fynix.",
  layout: "docs",
))

= Controls

A control shows a value and calls a handler when the user changes it.
It does not change the value itself. Bind the value to a resource and
write that resource in the handler.

== Button

#example("looks")

Any view can be a button's content. Run something with
`.on_activate(|world| ..)`. See
#link("/docs/bevy/styles/")[Styles] for these looks.

== Checkbox

#shot("checkbox", "A ticked checkbox labelled Mute audio", 104)

== Slider

#shot("slider", "A slider at 70 percent", 220)

`range` is 0 to 1 when unset.

== Number field

#shot("number", "A number field showing 60", 88)

Drag sideways to change the value, or click to type. `step` is the
change per pixel. It works with integers and floats.

== Text field

#shot("text_field", "A text field showing Cube", 218)

The handler runs on Enter or when focus leaves. Escape restores the
value.

== Segmented

#shot("segmented", "Three segments, Move, Rotate and Scale, with Move picked", 240)

== Dropdown

#shot("dropdown", "An open dropdown with Linear, Ease in and Ease out", 160)

== Field rows

`field_row` lines up a label with a control, here three from above.

#shot("field_rows", "An inspector with a name field, an opacity slider and a frames field", 400)

== Foldable

#shot("foldable", "An open section named Meshes with two files in it", 92)
