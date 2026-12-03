---
description: Starting a project applies a saved preference, uses a tool registered for new projects, writes a CLAUDE.md and records the project.
tags: [skill]
max_turns: 40
timeout_seconds: 600
allowed_tools: [Read, Glob, Grep, Skill, Edit, Write]
---

I'm starting a new project in this folder: a tool that renames photos by the date they were taken. It's a few POSIX shell scripts, with no build system. Call it photodate.
