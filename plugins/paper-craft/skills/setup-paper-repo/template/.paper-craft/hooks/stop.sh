#!/usr/bin/env bash
# CHECKPOINT GATE (paper-craft). Claude Code: Stop hook. Local-only and fast.
# Blocks once if the working tree changed since the session started (or since the last checkpoint
# acknowledgement), asking the agent to follow .paper-craft/checkpoint.md.
. "$(dirname "$0")/lib.sh"; root
input=$(cat 2>/dev/null || true)
grep -qE '"stop_hook_active" *: *true' <<<"$input" && exit 0      # never loop
sid=$(json_field session_id <<<"$input"); sid=${sid:-manual}
st=$(state_dir); now=$(tree_fp)
[ -f "$st/$sid.ack" ] && [ "$(cat "$st/$sid.ack")" = "$now" ] && exit 0
changes=$(git status --porcelain --untracked-files=normal | grep -v ' \.paper-craft/state/' | head -15 | tr '\n' ';')
[ -z "$changes" ] && { echo "$now" > "$st/$sid.ack"; exit 0; }
reason="paper-craft checkpoint: the working tree changed in this session (${changes}). Before stopping, follow .paper-craft/checkpoint.md: persist conversation-only results to wiki/ and issues, commit your own changes with provenance, and acknowledge anything you deliberately leave uncommitted (echo \$(git status --porcelain --untracked-files=normal | grep -v ' .paper-craft/state/' | shasum | cut -c1-16) > .paper-craft/state/${sid}.ack). Keep it brief; do not push (the session-end hook does)."
python3 -c 'import json,sys; print(json.dumps({"decision":"block","reason":sys.argv[1]}))' "$reason"
