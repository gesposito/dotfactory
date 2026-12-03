#!/bin/sh
# Runs the plugin's eval suite: real sessions, scored by the graders in
# plugin/evals. Every run is a model call on your account.
#
#   sh tests/eval.sh                            every case, 3 runs each, with the plugin
#   sh tests/eval.sh --case 'remember-*'        some cases
#   sh tests/eval.sh --runs 1                   one quick pass
#   sh tests/eval.sh --ablation with-without    also run every case without the
#                                               plugin, to see what it adds
#
# Options go to `claude plugin eval`. Results land in .eval/results.
#
# The suite runs on a copy of the plugin, not on plugin/ itself. An eval run
# loads the plugin from where it is, and in a checkout with a brain/ folder the
# plugin would find that brain: your real one. The copy has no brain beside it,
# so the plugin looks in the run's own temporary home folder, where each case's
# fixture.sh has put a made-up brain. Nothing personal reaches a run or its
# report, and the report stays on this machine.

set -eu
repo=$(cd "$(dirname "$0")/.." && pwd)
work=$repo/.eval

rm -rf "${work:?}/plugin"
mkdir -p "$work"
cp -R "$repo/plugin" "$work/plugin"

# The grants let a run write files and reach the made-up brain in its temporary
# home. No shell is granted: Claude Code refuses a shell-granting run on a
# machine where it can't fence off every credentials file, and no case needs one.
#
# The run without the plugin is off unless asked for. It doubles the cost, and
# for most cases it can only fail, because without the plugin there is no brain
# to save to.
exec claude plugin eval "$work/plugin" \
  --scaffold --no-publish \
  --output-dir "$work/results/$(date +%Y-%m-%dT%H-%M-%S)" \
  --allow-tools Write Edit 'Read(~/.config/dotfactory/brain/**)' 'Edit(~/.config/dotfactory/brain/**)' \
  --ablation none \
  "$@"
