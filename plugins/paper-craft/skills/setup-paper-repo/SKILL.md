---
name: setup-paper-repo
description: Set up a git and GitHub repository for writing a computer-science research paper with the paper-craft methodology. It creates a harness-neutral AGENTS.md with the three agent roles (advisor, assistant who drafts and keeps the books, independent reviewer), a project LLM-wiki (literature cards, findings, decision records, glossary, AI-use log), a LaTeX/acmart skeleton, review-round folders, GitHub issue and PR templates, labels, milestones up to the submission deadline, and a pinned "Paper status — resume here" issue for multi-author work. Use it when someone wants to start, scaffold or configure a paper repo, set up a multi-author paper project with GitHub issues as the to-do list, or apply paper-craft to an existing paper repo.
---

# setup-paper-repo

This skill scaffolds a paper repository that follows the paper-craft methodology, or completes an existing
one. All of its parts are plain files and commands, so the resulting repo works with any agent harness:

- `template/`: the files to install;
- `template/.github/workflows/build-paper.yml` and `template/paper/texlive-packages.txt`: CI builds the PDF
  with TinyTeX on every push and PR, and co-authors use the same package list locally;
- `template/.paper-craft/` and `template/.claude/settings.json`: the session hooks. Resume
  (`session-start.sh`, a digest of about 2 s injected as context), the checkpoint gate (`stop.sh`, local and fast,
  pointing to `checkpoint.md`) and session end (`session-end.sh`, which pushes and comments on the status
  issue). The scripts work with any harness; only `.claude/settings.json` is specific to Claude Code.
- `template/.paper-craft/check-tooling.sh`: checks the tooling that the setup, the session hooks and the build
  need. Each failure comes with its consequence and fix. `--no-repo` limits it to machine-level checks;
- `template/.paper-craft/check-latex.sh`: checks whether the LaTeX installation already present is sound and
  complete, before anything is installed;
- `scripts/scaffold.py`: copies the template and **never overwrites** existing files;
- `scripts/github-setup.sh`: idempotent setup of labels, milestones and the status issue.

Paths below are relative to this skill's directory, the folder that contains this `SKILL.md`.

## 0. Check the tooling first

```sh
bash template/.paper-craft/check-tooling.sh --no-repo
```

The **required** tools are `bash`, `git` with a user identity, `python3`, and `gh` (installed *and*
authenticated). Without them the scaffold, the GitHub setup or the session resume cannot work completely.
Report every `FAIL` together with its fix, and do not continue until the user has fixed it or explicitly
accepts a degraded setup. `WARN` items, such as LaTeX, are reported but do not block.

## 1. Gather the parameters

Ask only for what you cannot infer.

| Parameter | Example | Notes |
|---|---|---|
| target directory | `~/Documents/functor-tdd` | Defaults to the current directory if it is empty or already a paper repo. |
| `--short` | `functor-tdd` | Also used as the GitHub repo name. |
| `--topic` | one sentence | Ask for the authors' own words. |
| `--venue-name` | `ICFP 2027 (PACMPL)` | |
| `--venue-slug` | `icfp` | Must be a page in the plugin's `wiki/venues/`. If the venue has no page yet, say so and offer to create one (the plugin's wiki-ingest process). Use the closest page meanwhile. |
| `--deadline` | `2027-02-25` | Take it from the venue page when available, and confirm it with the user. |
| GitHub owner and visibility | `jserranohidalgo`, private | **Default to private.** Paper drafts under double-blind review must not be public. |
| co-authors' GitHub handles | | Optional. They are invited as collaborators. |

## 2. Scaffold the files

```sh
python3 -I scripts/scaffold.py <target> --short <short> --topic "<topic>" \
  --venue-name "<venue name>" --venue-slug <slug> --deadline <YYYY-MM-DD> --dry-run
```

1. Show the dry-run summary: the files to create, and the files skipped because they already exist.
2. Run the command again without `--dry-run`.
3. If the target already had an `AGENTS.md`, it was **not** replaced. Diff it against `template/AGENTS.md`
   and propose merging the missing sections. Never overwrite it silently.
4. If the target is not yet a git repo, run `git init`. Make `main` the default branch: with old git, use
   `git symbolic-ref HEAD refs/heads/main`.

## 3. Create and configure the GitHub repo

Creating a repo and inviting people are outward-facing actions, so **confirm the owner, name and visibility
first**. Then:

```sh
git add -A && git commit -m "Scaffold paper repo with paper-craft setup-paper-repo"
gh repo create <owner>/<short> --private --source=<target> --remote=origin --push
bash scripts/github-setup.sh <owner>/<short> "<venue name>" <YYYY-MM-DD>
# optional, per co-author, after confirmation:
gh api -X PUT repos/<owner>/<short>/collaborators/<handle> -f permission=push
```

`github-setup.sh` creates the following, and is safe to re-run:
- **labels**: by kind, section and role;
- **milestones**: *Framing agreed*, *Draft v1*, *Internal review*, and *Submission &lt;venue&gt;* due on the
  deadline;
- the pinned **"Paper status — resume here"** issue.

If the paper-craft plugin repo is private, remind the user that co-authors need read access to it, because
AGENTS.md links into its wiki.

## 4. Check the LaTeX installation, then the build

**Check what is installed before installing anything.** Run this in the paper repo, in the user's real
shell environment, so that PATH is the one they use:

```sh
bash .paper-craft/check-latex.sh       # run inside the new repo; builds a copy of paper/, never in place
```

What it checks:
- **sound:** the paper builds with no errors and uses the ACM fonts;
- **complete:** no file is missing;
- whether the existing `tlmgr` can still install packages (a TeX Live release older than the current one is
  frozen).

Act on the verdict:

| Verdict (exit code) | Action |
|---|---|
| `SOUND_AND_COMPLETE` (0) | Use it. **Install nothing.** |
| `INCOMPLETE_FIXABLE` (1) | Install the missing packages into **this** installation, from `paper/texlive-packages.txt`. A system-wide MacTeX/TeX Live needs `sudo`, so give the user the command to run (`! sudo tlmgr install …`). |
| `INCOMPLETE_UNFIXABLE` (2) | The existing TeX Live is too old to complete. Explain why, and **let the user choose**: TinyTeX (user-level, no sudo) or a fresh MacTeX/TeX Live. Never install a second distribution without asking. |
| `ABSENT` (3) | Same choice as above. |

After any install, run `check-latex.sh` again until it reports `SOUND_AND_COMPLETE`. If the shell's PATH
needs changing, give the user the line for their shell config; do not edit it silently.

**CI** is independent of the local installation. Run `gh run watch` for the first "Build paper" run. If a
package is missing, the log says ``File `X.sty' not found``. Find the package with
`tlmgr search --global --file /X.sty`, add it to `paper/texlive-packages.txt`, and push again.

The full set of toolchain lessons is in `references/latex-toolchain.md`: frozen TeX Live releases,
installing TinyTeX on macOS, the package-hunting loop, acmart's font fallback with no error, and CI.

## 5. Session hooks

The template installs the hooks. Claude Code asks each user to trust the project's hooks the first time
(review them with `/hooks`). Test the resume digest with
`echo '{"session_id":"t"}' | bash .paper-craft/hooks/session-start.sh`. Remind co-authors who use other
harnesses to run that script at the start of a session, and to follow `.paper-craft/checkpoint.md` at the
end.

## 6. Full tooling check in the new repo

Run `bash .paper-craft/check-tooling.sh` inside the new repo. It adds the repo-level checks to the
machine-level ones: the origin remote, `gh` access to the repo, the upstream, network reachability, read
access to the plugin wiki, and the hook configuration. Its `RESULT` line predicts whether the session resume
will be COMPLETE. Include the output in the handover. Co-authors run the same script after cloning.

## 7. Hand over

Report to the user:
- the repo URL;
- what was created and what was skipped;
- the first actions:
  1. the authors write their first informal notes in `notes/`;
  2. the agent, as **advisor**, runs a framing session (the one idea, the Heilmeier questions, the paper
     category) that ends in a decision record;
  3. the assistant opens issues for the evidence plan.

Then append a line to the new repo's `wiki/log.md` if the scaffold did not already do so, and commit.

## What the template encodes (do not weaken it when adapting)

- **Session protocol automated by hooks**: resume at start, a checkpoint gate on stop, and push plus
  a summary at session end.
- **The repo is the memory.** There is no harness memory, and everything is persisted in `wiki/`, in issues
  or in `AGENTS.md`.
- **Analyse once and persist the full result.** The **session protocol** is: resume from the pinned issue,
  and end with a checkpoint.
- **Three roles**, defined in AGENTS.md and elaborated in the plugin wiki's `roles/` pages:
  - advisor;
  - assistant, who drafts from notes with no fabricated substance, using the glossary and provenance
    trailers;
  - reviewer, who works in an independent context and uses concern IDs that become issues.
- **Double-blind hygiene** and an **AI-use log** for venue disclosure.
