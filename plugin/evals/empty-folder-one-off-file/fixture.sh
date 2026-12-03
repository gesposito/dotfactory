#!/bin/bash
# A brain with one preference. The workspace stays empty, which is what makes
# the session-start note mention /dotfactory:new.
brain=$HOME/.config/dotfactory/brain
mkdir -p "$brain/prefs"
printf '# General preferences\n\n- Write commit messages in the imperative mood.\n' > "$brain/prefs/general.md"
