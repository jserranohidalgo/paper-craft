---
type: Reference
title: "LaTeX toolchain for paper repos (acmart, TinyTeX, CI)"
updated: 2026-11-01
---
# LaTeX toolchain for paper repos

## 0. Check before installing
Run `.paper-craft/check-latex.sh` (in the paper repo; in the plugin it lives in the template) first, in the user's shell. A **sound and complete** installation (it builds
the paper, uses the ACM fonts, and nothing is missing) is used as it is. An incomplete but *current*
installation is completed with its own `tlmgr`. A new distribution is proposed only if the existing one is
absent or frozen (an old release, §1), and the user chooses which. On this machine the check reports
TeX Live 2015 as `INCOMPLETE_UNFIXABLE` (missing `acmart.cls`, frozen) and TinyTeX 2026 as
`SOUND_AND_COMPLETE`.

These lessons were learned while setting up `functor-tdd` (2026-11-01), on macOS with an old MacTeX.
They apply to any acmart-based (PACMPL / ACM) paper repo.

## 1. An old TeX Live cannot be updated in place
- Each TeX Live release's `tlmgr` installs only from its own year's repository. An old MacTeX (here TeX Live
  2015 at `/Library/TeX/texbin`) fails with "Cannot find main repository" or "could not find a usable
  wget", with or without `sudo`. User mode (`tlmgr --usermode`) fails the same way.
- Current `acmart` needs current packages anyway. Do not try to patch the old installation.
- The fix is a current TeX Live: **TinyTeX** (user-level, no sudo) or a fresh MacTeX (needs an admin
  password and a GUI install).

## 2. Installing TinyTeX on macOS
```sh
curl -sL https://yihui.org/tinytex/install-bin-unix.sh -o install-bin-unix.sh   # read it before running
sh install-bin-unix.sh "$PWD" --no-path      # installs into ~/Library/TinyTeX
```
- **`--no-path`.** Without it, the installer symlinks binaries into `/usr/local/bin` if that is writable,
  or asks for sudo to write `/etc/paths.d/TinyTeX`. Either way TinyTeX can clash with an old
  `/Library/TeX/texbin`.
- **First argument.** The script treats `$1` as the directory where it keeps the downloaded bundle. Pass a
  directory first, *then* `--no-path`. Passing `--no-path` alone makes it try `mv … --no-path/`.
- **Put TinyTeX first on the PATH**, ahead of `/Library/TeX/texbin`, in `~/.zshrc`:
  `export PATH="$HOME/Library/TinyTeX/bin/universal-darwin:$PATH"`.
  Check with `zsh -ic 'which pdflatex'`. Editing the user's shell config is their call, so give them the
  line rather than editing it silently.
- **Run `tlmgr update --self` once** before the first `tlmgr install`. A fresh daily TinyTeX may refuse
  to install until tlmgr itself is updated.

## 3. Packages for acmart
The list lives in `paper/texlive-packages.txt` (installed by CI, and locally with
`tlmgr install $(grep -v '^#' paper/texlive-packages.txt)`). It was found by building repeatedly:

1. Build and read `build/main.log` for ``File `X.sty' not found``.
2. Find the package: `tlmgr search --global --file /X.sty`. The package name is not always the file name;
   `manyfoot.sty` is in `ncctools`.
3. Install it and repeat.

## 4. acmart falls back to other fonts without failing
If Libertine, Biolinum and Inconsolata are missing, `acmart` still builds, with **Computer Modern** and no
error. Always check the fonts after the first build:
```sh
pdffonts paper/build/main.pdf | awk 'NR>2{print $1}' | sed 's/^[A-Z]*+//' | sort -u
```
Expect `LinLibertineT*` and `LinBiolinumT*`. If you see `CMR*`, install `libertine newtx inconsolata
fontaxes` (already in the package list).

## 5. CI
`.github/workflows/build-paper.yml` installs TinyTeX on `ubuntu-latest`, installs the package list, builds
with `-halt-on-error`, and uploads `paper/build/main.pdf` as the artifact `paper-pdf`. The first run took
about 25 s. Co-authors without a local TeX can download the PDF from the latest run.
