#!/usr/bin/env bash
# SESSION END (paper-craft). Claude Code: SessionEnd hook. Mechanical publishing only: push the current
# branch and post this session's commits on the pinned status issue. Problems are written to
# .paper-craft/state/last-end.txt, which the next session's resume digest reports.
. "$(dirname "$0")/lib.sh"; root
input=$(cat 2>/dev/null || true)
have git || exit 0
sid=$(json_field session_id <<<"$input"); sid=${sid:-manual}
st=$(state_dir); start=$(cat "$st/$sid.start-sha" 2>/dev/null); log="$st/last-end.txt"
[ -z "$start" ] && exit 0
commits=$(git log --format='- %h %an: %s' "$start"..HEAD 2>/dev/null)
[ -z "$commits" ] && { rm -f "$st/$sid".*; exit 0; }
br=$(git rev-parse --abbrev-ref HEAD); when=$(date '+%Y-%m-%d %H:%M')
if git rev-parse --abbrev-ref @{u} >/dev/null 2>&1; then
  with_timeout 15 git push --quiet 2>/dev/null || echo "$when: push of '$br' failed or timed out; the session's commits are only local (run: git push)" >> "$log"
else
  echo "$when: branch '$br' has no upstream; the session's commits were not pushed (run: git push -u origin $br)" >> "$log"
fi
repo=$(gh_repo); num=$(cat "$st/status-issue" 2>/dev/null)
if ! have "$PC_GH"; then
  echo "$when: gh not installed; the session summary was not posted on the status issue" >> "$log"
elif [ -n "$repo" ]; then
  [ -z "$num" ] && num=$(with_timeout 6 "$PC_GH" issue list --repo "$repo" --state open --search '"Paper status — resume here" in:title' --json number --jq '.[0].number' 2>/dev/null)
  if [ -z "$num" ]; then echo "$when: status issue not found; the session summary was not posted" >> "$log"
  else with_timeout 8 "$PC_GH" issue comment "$num" --repo "$repo" --body "**Session ended** $when on \`$br\`:
$commits" >/dev/null 2>&1 || echo "$when: could not comment on status issue #$num (gh auth/network); summary not posted" >> "$log"; fi
fi
rm -f "$st/$sid".*        # status-issue and last-end.txt are kept for the next session
exit 0
