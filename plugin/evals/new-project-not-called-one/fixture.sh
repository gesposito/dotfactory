#!/bin/bash
# A brain with one preference and one recorded project. The workspace stays
# empty, which is what makes the session-start note mention /dotfactory:new.
brain=$HOME/.config/dotfactory/brain
mkdir -p "$brain/prefs"
printf '# General preferences\n\n- Write commit messages in the imperative mood.\n' > "$brain/prefs/general.md"
printf '# Projects\n\n- shelfmark: bookmark manager for the terminal (Rust, 2026-01-12)\n' > "$brain/projects.md"
