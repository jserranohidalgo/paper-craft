#!/usr/bin/env bash
# Configure an EXISTING GitHub repo for the paper-craft multi-author workflow:
# labels, milestones and the pinned "Paper status — resume here" issue.
# Idempotent: existing labels are updated, and existing milestones and the status issue are kept.
# Harness-neutral: needs only `gh` (authenticated) and bash.
#
# usage: github-setup.sh OWNER/REPO "VENUE NAME" YYYY-MM-DD
set -euo pipefail
repo="$1"; venue="$2"; deadline="$3"

label() { gh label create "$1" --repo "$repo" --color "$2" --description "$3" --force >/dev/null && echo "label: $1"; }
# kind
label writing        1d76db "Paper prose"
label literature     5319e7 "Reading / related work / literature cards"
label proof          b60205 "Theorems, proofs, mechanisation"
label implementation 0e8a16 "Code, library, artifact"
label experiment     fbca04 "Empirical evaluation"
label review-concern d93f0b "A concern from a review round (ID R<round>-<reviewer>-<n>)"
label decision       000000 "A question the authors must settle -> wiki/decisions/"
# section
for s in intro key-ideas technical related conclusion; do label "sec:$s" c5def5 "Section: $s"; done
# role (issues opened by the agent in that role)
label advisor   f9d0c4 "Opened by the agent as advisor"
label assistant bfdadc "Opened by the agent as assistant"
label reviewer  fef2c0 "Opened by the agent as reviewer"

# milestones: three intermediate ones without dates, and the submission one due on the deadline
existing=$(gh api "repos/$repo/milestones?state=all&per_page=100" --jq '.[].title')
milestone() {
  if grep -qxF "$1" <<<"$existing"; then echo "milestone exists: $1"; return; fi
  if [ -n "${2:-}" ]; then gh api "repos/$repo/milestones" -f title="$1" -f due_on="$2" >/dev/null
  else gh api "repos/$repo/milestones" -f title="$1" >/dev/null; fi
  echo "milestone: $1"
}
milestone "Framing agreed"
milestone "Draft v1"
milestone "Internal review"
milestone "Submission $venue" "${deadline}T23:59:59Z"

# pinned status issue
title="Paper status — resume here"
num=$(gh issue list --repo "$repo" --state open --search "\"$title\" in:title" --json number,title \
      --jq ".[] | select(.title==\"$title\") | .number" | head -1)
if [ -z "$num" ]; then
  body=$(cat <<EOF
**Current focus:** framing (one idea, stated as a refutable claim) — see AGENTS.md, Advisor.
**Next action:** authors write first informal notes in \`notes/\`; agent (advisor) runs a framing session.
**Deadline:** $venue — $deadline (AoE).

_The agent updates this body at every checkpoint (see AGENTS.md → Starting and ending a session)._
EOF
)
  url=$(gh issue create --repo "$repo" --title "$title" --body "$body")
  num="${url##*/}"
  echo "status issue: #$num"
else
  echo "status issue exists: #$num"
fi
gh issue pin "$num" --repo "$repo" >/dev/null 2>&1 && echo "pinned #$num" || echo "could not pin #$num (pin it manually)"
