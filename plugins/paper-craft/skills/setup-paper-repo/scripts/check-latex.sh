#!/usr/bin/env bash
# Check whether the LaTeX installation on PATH is SOUND and COMPLETE for an acmart paper, before
# anyone installs another one. Harness-neutral; needs only bash and the TeX binaries being checked.
#
#   sound    = the paper builds with no errors AND uses the ACM fonts (acmart otherwise falls back to
#              Computer Modern without failing)
#   complete = no file is reported missing
#
# usage: check-latex.sh [PAPER_DIR]   (default: ./paper if present, otherwise the template's paper/)
# exit:  0 sound and complete
#        1 incomplete, and the existing tlmgr can install the missing packages
#        2 incomplete, and the existing installation cannot be completed (frozen TeX Live year, or no tlmgr)
#        3 no LaTeX found on PATH
set -uo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
paper="${1:-}"
[ -z "$paper" ] && { [ -f paper/main.tex ] && paper=paper || paper="$here/../template/paper"; }

say() { printf '%-22s %s\n' "$1" "$2"; }

eng=$(command -v pdflatex || true)
if [ -z "$eng" ]; then say "pdflatex:" "not found on PATH"; echo "VERDICT: ABSENT"; exit 3; fi
year=$(pdflatex --version | head -1 | sed -nE 's/.*TeX Live ([0-9]{4}).*/\1/p')
say "pdflatex:" "$eng"
say "TeX Live year:" "${year:-unknown}"
say "latexmk:" "$(command -v latexmk || echo 'not found')"
tl=$(command -v tlmgr || true); say "tlmgr:" "${tl:-not found}"

# Each TeX Live release can install packages only from its own year's repository. The new release
# usually appears in March or April, so before April the previous year still counts as current.
now_y=$(date +%Y); now_m=$(date +%m)
cur=$now_y; [ "${now_m#0}" -lt 4 ] && cur=$((now_y - 1))
frozen=no; [ -n "$year" ] && [ "$year" -lt "$cur" ] && frozen=yes
say "frozen release:" "$frozen (current TeX Live is about $cur)"

# Build a copy of the paper. Never build inside the repo.
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
cp -R "$paper"/. "$tmp"/
if command -v latexmk >/dev/null; then
  (cd "$tmp" && latexmk -pdf -interaction=nonstopmode -halt-on-error main.tex >/dev/null 2>&1)
else
  (cd "$tmp" && pdflatex -interaction=nonstopmode -halt-on-error main.tex >/dev/null 2>&1)
fi
built=no; [ -f "$tmp/main.pdf" ] && built=yes
missing=$(grep -oE "File \`[^']+' not found" "$tmp/main.log" 2>/dev/null | sed -E "s/File \`([^']+)'.*/\1/" | sort -u | tr '\n' ' ')
say "test build:" "$built"
[ -n "$missing" ] && say "missing files:" "$missing"

# Font check from the log, which lists the embedded font files; pdffonts is not needed.
fonts=$(grep -oE '[A-Za-z0-9_-]+\.pfb' "$tmp/main.log" 2>/dev/null | sort -u | tr '\n' ' ')
acmfonts=no; grep -qiE 'libertine|biolinum|LinLibertine|LinBiolinum' <<<"$fonts" && acmfonts=yes
say "ACM fonts used:" "$acmfonts"
[ "$built" = yes ] && [ "$acmfonts" = no ] && say "" "(fell back to: $fonts) -> install libertine newtx inconsolata fontaxes"

if [ "$built" = yes ] && [ -z "$missing" ] && [ "$acmfonts" = yes ]; then
  echo "VERDICT: SOUND_AND_COMPLETE — use this installation; install nothing."; exit 0
fi
if [ -n "$tl" ] && [ "$frozen" = no ]; then
  echo "VERDICT: INCOMPLETE_FIXABLE — install the missing packages into THIS installation:"
  echo "  tlmgr install \$(grep -v '^#' $paper/texlive-packages.txt)   (prefix with sudo for a system-wide MacTeX)"
  exit 1
fi
echo "VERDICT: INCOMPLETE_UNFIXABLE — TeX Live ${year:-?} cannot install current packages."
echo "  Offer a current TeX Live: TinyTeX (user-level, no sudo) or a fresh MacTeX/TeX Live, and let the user choose."
exit 2
