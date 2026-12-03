#!/bin/bash
# A brain with a file for every project and a file for one ecosystem.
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
