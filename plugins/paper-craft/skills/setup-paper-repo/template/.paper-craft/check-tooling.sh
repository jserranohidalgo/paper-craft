#!/usr/bin/env bash
# Check the tooling a paper-craft repo needs (setup, the session hooks and the build), and say what
# breaks without each tool. Harness-neutral; read-only (it builds a COPY of the paper for the LaTeX check).
#
# usage: check-tooling.sh [--no-repo]     --no-repo: only machine-level checks (before the repo exists)
# exit:  0 all required tools OK (resume will be COMPLETE)   1 something required is missing
here="$(cd "$(dirname "$0")" && pwd)"; . "$here/hooks/lib.sh"
norepo=no; [ "${1:-}" = --no-repo ] && norepo=yes
[ $norepo = no ] && root
fail=0; warn=0
ok()   { printf '  OK    %-24s %s\n' "$1" "$2"; }
bad()  { printf '  FAIL  %-24s %s\n        -> %s\n' "$1" "$2" "$3"; fail=$((fail+1)); }
soft() { printf '  WARN  %-24s %s\n        -> %s\n' "$1" "$2" "$3"; warn=$((warn+1)); }

echo "paper-craft tooling check ($( [ $norepo = yes ] && echo machine only || echo "repo: $(pwd)"))"
echo "Required (setup, session hooks):"
ok bash "$BASH_VERSION"
if have git; then ok git "$(git --version | cut -d' ' -f3)"
  n=$(git config user.name); e=$(git config user.email)
  [ -n "$n" ] && [ -n "$e" ] && ok "git identity" "$n <$e>" || bad "git identity" "user.name/user.email not set" "git config --global user.name '…'; git config --global user.email '…' (commit provenance needs it)"
else bad git "not found" "install git; nothing works without it"; fi
have "$PC_PY" && ok python3 "$("$PC_PY" --version 2>&1 | cut -d' ' -f2)" || bad python3 "not found" "install python3: the resume digest cannot render GitHub data, scaffold.py cannot run"
if have shasum || have sha1sum; then ok "hash tool" "$(have shasum && echo shasum || echo sha1sum)"; else soft "hash tool" "only cksum" "fine; install shasum or sha1sum for stabler fingerprints"; fi
if have "$PC_GH"; then ok gh "$("$PC_GH" --version | head -1 | cut -d' ' -f3)"
  if "$PC_GH" auth status >/dev/null 2>&1; then ok "gh auth" "$("$PC_GH" api user --jq .login 2>/dev/null)"
  else bad "gh auth" "not authenticated" "gh auth login (resume shows no status issue/milestones; session end cannot post)"; fi
else bad gh "not found" "install https://cli.github.com then gh auth login (resume shows no status issue/milestones; issues/labels/milestones cannot be managed)"; fi

if [ $norepo = no ]; then
  echo "Repository:"
  repo=$(gh_repo)
  if [ -z "$repo" ]; then bad "origin remote" "missing or not on GitHub" "git remote add origin git@github.com:OWNER/REPO.git"
  else ok "origin remote" "$repo"
    if have "$PC_GH" && "$PC_GH" repo view "$repo" --json name >/dev/null 2>&1; then ok "repo access" "can read $repo"
    else bad "repo access" "cannot read $repo with gh" "ask the owner for access; check gh auth status"; fi
    git rev-parse --abbrev-ref @{u} >/dev/null 2>&1 && ok upstream "$(git rev-parse --abbrev-ref @{u})" || soft upstream "branch has no upstream" "git push -u origin $(git rev-parse --abbrev-ref HEAD) (session end cannot push otherwise)"
    with_timeout 5 git ls-remote --heads origin >/dev/null 2>&1 && ok "git network" "origin reachable" || soft "git network" "origin unreachable" "check network/SSH keys (git fetch/push will fail)"
  fi
  wiki=$(grep -oE 'github\.com/[^/ ]+/[^/ ]+/tree/[^ )]*wiki' AGENTS.md 2>/dev/null | head -1 | cut -d/ -f2-3)
  if [ -n "$wiki" ]; then
    have "$PC_GH" && "$PC_GH" repo view "$wiki" --json name >/dev/null 2>&1 && ok "plugin wiki access" "$wiki" || soft "plugin wiki access" "cannot read $wiki" "ask for read access; the pc: links in AGENTS.md will not resolve"
  fi
  if [ -f .claude/settings.json ]; then
    if have "$PC_PY" && "$PC_PY" -c 'import json,sys; d=json.load(open(".claude/settings.json")); assert {"SessionStart","Stop","SessionEnd"} <= set(d.get("hooks",{}))' 2>/dev/null; then ok "Claude Code hooks" ".claude/settings.json wires SessionStart/Stop/SessionEnd"
    else soft "Claude Code hooks" ".claude/settings.json invalid or incomplete" "restore it from the paper-craft template"; fi
  fi
fi

echo "Build (local; CI builds the PDF anyway):"
paper="$here/../paper"; [ $norepo = yes ] && paper="$here/../paper"
if [ -f "$paper/main.tex" ]; then
  v=$(bash "$here/check-latex.sh" "$paper" 2>/dev/null | grep VERDICT | sed 's/VERDICT: //')
  case "$v" in SOUND_AND_COMPLETE*) ok LaTeX "sound and complete";;
    *) soft LaTeX "${v:-not checked}" "bash .paper-craft/check-latex.sh for details; or use the CI artifact";; esac
else soft LaTeX "no paper/main.tex to test" "skipped"; fi

echo
if [ $fail -eq 0 ]; then echo "RESULT: required tooling OK ($warn warning(s)) — session resume will be COMPLETE."; exit 0
else echo "RESULT: $fail required item(s) missing — session resume will be INCOMPLETE until fixed."; exit 1; fi
