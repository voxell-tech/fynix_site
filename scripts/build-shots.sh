#!/bin/sh
# Renders the docs' pictures of Bevy Fynix views from
# examples/snippets/ into assets/images/docs/. Needs a GPU and cwebp.
# Run it by hand after changing a snippet a picture is made from.
set -eu

cd "$(dirname "$0")/../examples"
cargo build
bin="$(cargo metadata --format-version 1 --no-deps \
    | sed 's/.*"target_directory":"\([^"]*\)".*/\1/')/debug/docs_examples"
out=../assets/images/docs
mkdir -p "$out"

# shot <snippet> <width> <height> [action..]
shot() {
    name=$1
    shift
    png="$(mktemp -d)/$name.png"
    "$bin" "$name" "$png" "$@" >/dev/null 2>&1
    cwebp -quiet -lossless "$png" -o "$out/$name.webp"
    echo "$name"
}

shot checkbox 300 120
shot context_menu 400 260 "right=Layer 1" "hover=Move"
shot dock 720 360
shot dropdown 320 240 "click=Ease out"
shot field_rows 480 240
shot foldable 300 200
shot icons 300 120
shot menu_button 320 260 "click=File"
shot number 300 120
shot rich_field 400 120
shot segmented 400 120
shot slider 320 120
shot text 480 240
shot text_field 320 120
shot tooltip 300 160 "hover=Render"
shot virtual_list 340 240
