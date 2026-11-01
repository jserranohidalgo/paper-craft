# AGENTS.md — paper-craft plugin repository

This file is for every coding agent, whatever the harness (Claude Code, Codex, Copilot…). `CLAUDE.md`
only imports it.

## What this repo is

A Claude Code plugin marketplace that holds a single plugin, `paper-craft`, in `plugins/paper-craft/`.
The plugin supports writing CS research papers according to a scientific methodology. Its first target
is programming languages / functional programming: ICFP and its sibling SIGPLAN/PACMPL venues. It has
four parts:

- **Knowledge base**: `plugins/paper-craft/wiki/`. This is an LLM-wiki whose rules are in
  [`wiki/SCHEMA.md`](plugins/paper-craft/wiki/SCHEMA.md); read that file before you touch the wiki.
- **Skills** (planned): reviewing as a venue reviewer, rebuttal, re-review after the rebuttal,
  state-of-the-art search, and scaffolding a paper repo (AGENTS.md plus GitHub issues as the ToDo list).
- **Prior art and design decisions**: `docs/` (see [`docs/prior-art.md`](docs/prior-art.md)).
- **Roadmap**: [`Roadmap.md`](Roadmap.md).

## Conventions

- Raw sources are cached in `raw/`, which is gitignored. Never commit copyrighted documents. Only their
  summaries go into the wiki, with short verbatim quotes.
- Never fabricate references, quotes or BibTeX. If something cannot be verified, say so.
- The wiki is in English. Skills answer in the user's language.
- Every change to the wiki is recorded in `wiki/log.md`. New pages are also added to `wiki/index.md`.
- Bump `version` in both `plugins/paper-craft/.claude-plugin/plugin.json` and `.claude-plugin/marketplace.json`
  when shipping user-visible changes.
- Code borrowed from MIT-licensed prior art needs attribution (see `docs/prior-art.md`). Nothing may be
  copied from projects that are non-commercial or have no licence.
