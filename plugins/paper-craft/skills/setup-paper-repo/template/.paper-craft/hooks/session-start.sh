#!/usr/bin/env bash
# RESUME (paper-craft). Prints a digest of the paper's state on stdout, headed by whether the resume
# is COMPLETE or INCOMPLETE (and why). Claude Code: SessionStart hook (stdout becomes context).
# Other harnesses: run it at session start.  Missing tooling: run .paper-craft/check-tooling.sh
. "$(dirname "$0")/lib.sh"; root
input=$(cat 2>/dev/null || true)
gaps=()                                   # what this resume could not cover, with consequence and fix
gap() { gaps+=("$1"); }
if ! have git; then
  echo "# Paper session resume (paper-craft) — INCOMPLETE"
  echo "- git not found: no state can be shown. Fix: install git, then run .paper-craft/check-tooling.sh"; exit 0
fi
sid=$(json_field session_id <<<"$input"); sid=${sid:-manual}
st=$(state_dir)
git rev-parse HEAD > "$st/$sid.start-sha" 2>/dev/null
tree_fp > "$st/$sid.ack"                  # pre-existing changes never trigger the checkpoint gate
find "$st" -type f -mtime +14 ! -name status-issue -delete 2>/dev/null
if [ -s "$st/last-end.txt" ]; then
  while IFS= read -r l; do gap "previous session end: $l"; done < "$st/last-end.txt"; rm -f "$st/last-end.txt"
fi

tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
repo=$(gh_repo); owner=${repo%%/*}; name=${repo#*/}; gh_tried=no
if [ -z "$repo" ]; then
  gap "no GitHub remote 'origin': status issue and milestones not shown. Fix: git remote add origin git@github.com:OWNER/REPO.git"
elif ! have "$PC_GH"; then
  gap "gh CLI not installed: status issue and milestones not shown. Fix: install gh (https://cli.github.com) and run: gh auth login"
else
  gh_tried=yes
  ( with_timeout 6 "$PC_GH" api graphql -F owner="$owner" -F name="$name" -f query='
query($owner:String!,$name:String!){ repository(owner:$owner,name:$name){
  pinnedIssues(first:3){ nodes{ issue{ number title body } } }
  issues(states:OPEN){ totalCount }
  milestones(first:10, states:OPEN, orderBy:{field:NUMBER,direction:ASC}){ nodes{ title dueOn
    issues(first:25, states:OPEN){ totalCount nodes{ number title
      assignees(first:3){ nodes{ login } } labels(first:6){ nodes{ name } } } } } } } }' > "$tmp/gh.json" 2> "$tmp/gh.err"; echo $? > "$tmp/gh.rc" ) &
fi
if [ -n "$repo" ]; then ( with_timeout 5 git fetch --quiet origin 2>/dev/null; echo $? > "$tmp/fetch.rc" ) & fi
wait

if [ "$gh_tried" = yes ] && [ "$(cat "$tmp/gh.rc" 2>/dev/null)" != 0 ]; then
  err=$(head -c 300 "$tmp/gh.err" | tr '\n' ' ')
  if grep -qiE 'auth login|not logged|authenticat|401|Bad credentials' "$tmp/gh.err"; then
    gap "gh is not authenticated: status issue and milestones not shown. Fix: gh auth login"
  elif grep -qiE 'Could not resolve to a Repository|404|not found' "$tmp/gh.err"; then
    gap "gh has no access to $repo: status issue and milestones not shown. Fix: ask the owner for access, or check gh auth status"
  elif [ -z "$err" ]; then
    gap "GitHub did not answer within 6 s (offline?): status issue and milestones not shown"
  else
    gap "GitHub query failed ($err): status issue and milestones not shown"
  fi
  : > "$tmp/gh.json"
fi
[ -n "$repo" ] && [ "$(cat "$tmp/fetch.rc" 2>/dev/null)" != 0 ] && gap "git fetch failed or timed out: ahead/behind counts and co-authors' latest commits may be stale"

body="$tmp/body.md"; : > "$body"
if [ -s "$tmp/gh.json" ]; then
  if have "$PC_PY"; then
    "$PC_PY" - "$tmp/gh.json" "$st/status-issue" "$tmp/nostatus" >> "$body" <<'PY'
import json, sys
r = json.load(open(sys.argv[1]))["data"]["repository"]
st = [n["issue"] for n in r["pinnedIssues"]["nodes"] if "resume here" in n["issue"]["title"]]
if st:
    i = st[0]; open(sys.argv[2], "w").write(str(i["number"]))
    print(f"\n## Status (#{i['number']})\n" + i["body"].strip())
else:
    open(sys.argv[3], "w").write("1")
cur = next((m for m in r["milestones"]["nodes"] if m["issues"]["totalCount"]), None)
if cur:
    due = f" — due {cur['dueOn'][:10]}" if cur["dueOn"] else ""
    print(f"\n## Current milestone: {cur['title']}{due} ({cur['issues']['totalCount']} open)")
    for i in cur["issues"]["nodes"]:
        who = ",".join(a["login"] for a in i["assignees"]["nodes"]) or "unassigned"
        labs = ",".join(l["name"] for l in i["labels"]["nodes"])
        print(f"- #{i['number']} {i['title']}  [{labs}] ({who})")
else:
    print("\n## Current milestone: none with open issues")
print(f"\nOpen issues in total: {r['issues']['totalCount']}")
PY
    [ -f "$tmp/nostatus" ] && gap "no pinned 'Paper status — resume here' issue: current focus and next action unknown. Fix: bash <paper-craft>/skills/setup-paper-repo/scripts/github-setup.sh"
  else
    gap "python3 not found: GitHub data was fetched but cannot be rendered (status issue and milestones not shown). Fix: install python3"
  fi
fi

{
  echo; echo "## Local state"
  ab=$(git rev-list --left-right --count HEAD...@{u} 2>/dev/null | awk '{print "ahead "$1", behind "$2}')
  echo "- branch: $(git rev-parse --abbrev-ref HEAD) (${ab:-no upstream})"
  d=$(git status --porcelain | grep -v ' \.paper-craft/state/' | head -8)
  [ -n "$d" ] && { echo "- uncommitted (pre-existing, not yours unless you know otherwise):"; sed 's/^/    /' <<<"$d"; }
  echo "- recent commits:"; git log -6 --format='    %h %an, %ar: %s' @{u} 2>/dev/null || git log -6 --format='    %h %an, %ar: %s'
  n=$( { git log --since=14.days --name-only --format= -- notes/ 2>/dev/null; git status --porcelain notes/ | cut -c4-; } | grep -v '\.gitkeep' | sort -u | head -8)
  [ -n "$n" ] && { echo "- notes changed in the last 14 days (drafting input):"; sed 's/^/    /' <<<"$n"; }
  echo "- \\todo{} in the paper: $(cat paper/main.tex paper/sections/*.tex 2>/dev/null | grep -o '\\todo{' | wc -l | tr -d ' ')"
  q=$(ls quality/*.md 2>/dev/null | tail -1); echo "- latest quality report: ${q:-none yet}"
  l=$(grep -E '^## ' wiki/log.md 2>/dev/null | tail -1); echo "- last wiki log entry: ${l#\#\# }"
} >> "$body"

if [ ${#gaps[@]} -eq 0 ]; then
  echo "# Paper session resume (paper-craft) — COMPLETE — $(date '+%Y-%m-%d %H:%M')"
else
  echo "# Paper session resume (paper-craft) — INCOMPLETE — $(date '+%Y-%m-%d %H:%M')"
  echo "**Tell the user in your first reply that this resume is incomplete, and why:**"
  for g in "${gaps[@]}"; do echo "- $g"; done
  echo "- Full diagnosis: bash .paper-craft/check-tooling.sh"
fi
echo "_Auto-generated by .paper-craft/hooks/session-start.sh. Orient with it; follow AGENTS.md. Mention the current focus in your first reply._"
cat "$body"
