#!/bin/bash
# A brain with no tools yet.
brain=$HOME/.config/dotfactory/brain
mkdir -p "$brain/prefs" "$brain/tools"
printf '# General preferences\n\n- Write commit messages in the imperative mood.\n' > "$brain/prefs/general.md"
