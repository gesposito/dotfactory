# dotfactory

A Claude Code plugin (`plugin/`). See `README.md` for what each part does.

- **The plugin stays generic.** It must not name a language, a tool, a product, a person or a path on someone's machine. Anything of that kind belongs in a brain file, which is data. The only exceptions are the author, owner and copyright lines. This repository is meant to be public.
- **The brain is not part of this repository.** `brain/` is ignored here and is a git repository of its own. It is the user's data: change it only through the `/dotfactory:*` skills or when asked. Never copy its content into `plugin/`, `tests/` or the README.
- After changing anything in `plugin/`, run `sh tests/hook.test.sh`, `claude plugin test plugin` and `claude plugin validate plugin`. The last one also type-checks `hooks/pane.tsx` and its test.
- After changing a skill's wording or what `session-start.sh` prints, also run `sh tests/eval.sh`. It runs the cases in `plugin/evals` in real sessions, three times each, so it makes model calls: run it for those changes, not after every edit. Never run `claude plugin eval plugin` here directly: it loads the plugin in place, which finds the real brain.
- An eval case's brain is made up in its `fixture.sh`. A grader that checks a tool call passes even when the call was denied, so a case that expects a save also checks the tool's answer in the transcript (`write-went-through`). After adding a case, read one of its transcripts (`--keep-temp`) before trusting its score.
- `plugin/scripts/session-start.sh` must always exit 0 and print under 10,000 characters. Claude Code discards a failing hook's output and cuts anything longer.
- The scripts are POSIX `sh` and must run on macOS's `/bin/sh`. No bash-only syntax, no `jq`.
- `plugin/hooks/pane.tsx` only draws. It gets its data from `plugin/scripts/pane-data.sh`, so change what the pane shows in the script and in `plugin/types/index.d.ts`, and keep the records the two agree on in step.
- Skill files are instructions for another Claude session with no context from this one. Write them to stand alone.
