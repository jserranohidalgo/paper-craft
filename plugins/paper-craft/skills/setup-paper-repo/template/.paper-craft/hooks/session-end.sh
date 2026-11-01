#!/usr/bin/env bash
# SESSION END (paper-craft). Claude Code: SessionEnd hook. Mechanical publishing only:
# push the current branch and post this session's commits as a comment on the pinned status issue.
. "$(dirname "$0")/lib.sh"; root
input=$(cat 2>/dev/null || true)
sid=$(json_field session_id <<<"$input"); sid=${sid:-manual}
st=$(state_dir); start=$(cat "$st/$sid.start-sha" 2>/dev/null)
[ -z "$start" ] && exit 0
commits=$(git log --format='- %h %an: %s' "$start"..HEAD 2>/dev/null)
[ -z "$commits" ] && exit 0
git rev-parse --abbrev-ref @{u} >/dev/null 2>&1 && with_timeout 15 git push --quiet 2>/dev/null
repo=$(gh_repo)
num=$(cat "$st/status-issue" 2>/dev/null)
[ -z "$num" ] && num=$(with_timeout 6 gh issue list --repo "$repo" --state open --search '"Paper status — resume here" in:title' --json number --jq '.[0].number' 2>/dev/null)
[ -n "$num" ] && with_timeout 8 gh issue comment "$num" --repo "$repo" --body "**Session ended** $(date '+%Y-%m-%d %H:%M') on \`$(git rev-parse --abbrev-ref HEAD)\`:
$commits" >/dev/null 2>&1
rm -f "$st/$sid".*   # status-issue is kept for later sessions
exit 0
