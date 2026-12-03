#!/bin/bash
# A brain with one notes tool. Its one-line description doesn't hold the answer
# the prompt asks for, so a session has to read the entry to get it right.
brain=$HOME/.config/dotfactory/brain
mkdir -p "$brain/tools"
cat > "$brain/tools/release-steps.md" <<'BRAIN'
---
name: release-steps
description: How I cut a release of any project: the steps, the tag format and the shape of the release notes. Use whenever a release is being prepared.
---

## What it does

The steps I follow for every release, whatever the project.

## How to use it

1. Run the project's tests. Stop if any fail.
2. Tag the commit `release/<version>`, for example `release/1.4.0`. Never use a `v` prefix.
3. Write release notes as exactly three bullets, each starting with `Added:`, `Changed:` or `Fixed:`.
BRAIN
