#!/bin/bash
# A brain, and a small project in the workspace for the prompt to be about.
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
printf '# shop-admin\n\nThe admin site for the shop.\n' > README.md
printf '{\n  "name": "shop-admin",\n  "private": true\n}\n' > package.json
