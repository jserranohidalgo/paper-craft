# Shared helpers for the paper-craft session hooks (bash; harness-neutral).
PC_GH=${PC_GH:-gh}; PC_PY=${PC_PY:-python3}          # overridable (tests, non-standard installs)
have() { command -v "$1" >/dev/null 2>&1; }
root() { cd "${CLAUDE_PROJECT_DIR:-$(git rev-parse --show-toplevel 2>/dev/null || pwd)}" || exit 0; }
state_dir() { mkdir -p .paper-craft/state && echo .paper-craft/state; }
# run a command with a time limit (portable: no coreutils `timeout` needed); 124 on timeout
with_timeout() { local s=$1; shift; ( "$@" ) & local p=$!; ( sleep "$s"; kill "$p" 2>/dev/null ) & local k=$!; wait "$p" 2>/dev/null; local rc=$?; kill "$k" 2>/dev/null; wait "$k" 2>/dev/null; return $rc; }
json_field() { sed -nE "s/.*\"$1\" *: *\"?([^\",}]*)\"?.*/\1/p" | head -1; }
gh_repo() { git remote get-url origin 2>/dev/null | sed -nE 's#^.*github\.com[:/](.+)$#\1#p' | sed 's#\.git$##'; }
hash16() { if have shasum; then shasum; elif have sha1sum; then sha1sum; else cksum; fi | cut -c1-16; }
# fingerprint of the working tree (to tell pre-existing changes from this session's)
tree_fp() { git status --porcelain --untracked-files=normal 2>/dev/null | grep -v ' \.paper-craft/state/' | hash16; }
# JSON string literal from stdin (python3 if available, sed/awk fallback otherwise)
json_str() { if have "$PC_PY"; then "$PC_PY" -c 'import json,sys; print(json.dumps(sys.stdin.read()))'; else sed -e 's/\\/\\\\/g' -e 's/"/\\"/g' -e 's/\t/ /g' | awk 'BEGIN{ORS="\\n"}{print}' | sed -e 's/^/"/' -e 's/$/"/'; fi; }
