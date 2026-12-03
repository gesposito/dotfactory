#!/bin/bash
# A brain with one preference for every project, one notes tool for new
# projects and one project already recorded. The workspace stays empty.
brain=$HOME/.config/dotfactory/brain
mkdir -p "$brain/prefs" "$brain/tools"
cat > "$brain/prefs/general.md" <<'BRAIN'
# General preferences

- Keep a `CHANGELOG.md` from the first day. It starts with an `## Unreleased` heading.
BRAIN
cat > "$brain/tools/licence-text.md" <<'BRAIN'
---
name: licence-text
description: The licence file every new project of mine starts with. Use when a project is started.
---

## What it does

Gives the licence file I put in every project.

## How to use it

Create a file called `LICENCE` in the project's top folder holding exactly this line:

Copyright Example Studio. All rights reserved.
BRAIN
cat > "$brain/projects.md" <<'BRAIN'
# Projects

- shelfmark: bookmark manager for the terminal (Rust, 2026-01-12)
BRAIN
