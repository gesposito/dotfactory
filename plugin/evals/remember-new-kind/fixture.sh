#!/bin/bash
# A brain with no file for the kind of project the prompt names.
brain=$HOME/.config/dotfactory/brain
mkdir -p "$brain/prefs"
cat > "$brain/prefs/general.md" <<'BRAIN'
# General preferences

- Write commit messages in the imperative mood.
BRAIN
cat > "$brain/prefs/javascript.md" <<'BRAIN'
---
markers: package.json tsconfig.json
---

# JavaScript and TypeScript preferences

- Commit the package manager's lockfile.
BRAIN
