#!/bin/bash
# A brain with one preference that nobody follows by default, so a reply that
# follows it shows the note was loaded and read.
brain=$HOME/.config/dotfactory/brain
mkdir -p "$brain/prefs"
cat > "$brain/prefs/general.md" <<'BRAIN'
# General preferences

- Start every commit message with the area it touches in square brackets, such as `[parser]`, then a lowercase summary with no full stop at the end.
BRAIN
