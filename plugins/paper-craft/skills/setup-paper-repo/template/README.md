# @@PAPER_SHORT@@

@@PAPER_TOPIC@@

- **Target:** @@VENUE_NAME@@, with submission due @@DEADLINE@@ (AoE).
- **Status and next steps:** the pinned issue "Paper status — resume here", and the milestones.
- **How we work:** [`AGENTS.md`](AGENTS.md), which follows the paper-craft methodology (@@PLUGIN_WIKI_URL@@).
- **Build the paper:** `cd paper && latexmk -pdf -outdir=build main.tex`. This needs a current TeX Live; with TinyTeX, run
  `tlmgr install $(grep -v '^#' paper/texlive-packages.txt)`. Otherwise download the PDF from the latest
  "Build paper" CI run (Actions → artifact `paper-pdf`).
