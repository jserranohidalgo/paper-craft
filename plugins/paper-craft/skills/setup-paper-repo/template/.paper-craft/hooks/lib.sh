# Shared helpers for the paper-craft session hooks (bash; harness-neutral).
root() { cd "${CLAUDE_PROJECT_DIR:-$(git rev-parse --show-toplevel 2>/dev/null || pwd)}" || exit 0; }
state_dir() { mkdir -p .paper-craft/state && echo .paper-craft/state; }
# run a command with a time limit (portable: no coreutils `timeout` needed)
with_timeout() { local s=$1; shift; ( "$@" ) & local p=$!; ( sleep "$s"; kill "$p" 2>/dev/null ) & local k=$!; wait "$p" 2>/dev/null; local rc=$?; kill "$k" 2>/dev/null; wait "$k" 2>/dev/null; return $rc; }
json_field() { sed -nE "s/.*\"$1\" *: *\"?([^\",}]*)\"?.*/\1/p" | head -1; }
gh_repo() { git remote get-url origin 2>/dev/null | sed -E 's#^.*github\.com[:/]##; s#\.git$##'; }
# fingerprint of the working tree (to tell pre-existing changes from this session's)
tree_fp() { git status --porcelain --untracked-files=normal 2>/dev/null | grep -v ' \.paper-craft/state/' | shasum | cut -c1-16; }
