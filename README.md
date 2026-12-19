# paper-craft

A Claude Code plugin for writing computer-science research papers with a scientific method. It
starts with programming languages and functional programming (ICFP and similar venues).

- **Knowledge base**: an LLM-wiki of classic references on writing and reviewing CS papers, plus venue
  norms. Start at [`plugins/paper-craft/wiki/index.md`](plugins/paper-craft/wiki/index.md).
- **Skills:** [`setup-paper-repo`](plugins/paper-craft/skills/setup-paper-repo/SKILL.md) is done. It scaffolds a multi-author paper repo: a harness-neutral AGENTS.md
  with the advisor, assistant and reviewer roles, a project LLM-wiki, LaTeX, GitHub labels, milestones and a
  pinned status issue. Planned: reviewer simulation, rebuttal, re-review and state-of-the-art search.

Install (Claude Code):

```
/plugin marketplace add jserranohidalgo/paper-craft
/plugin install paper-craft@paper-craft
```

## With other agents (Codex, Copilot, Cursor…)

The two commands above are Claude Code commands, and the plugin manifests in this repository are in Claude
Code's format. Nothing here installs paper-craft into another agent. Most of it works without installing:

- **The methodology** is plain markdown. Clone this repository, or read it on GitHub, starting at
  [`plugins/paper-craft/wiki/index.md`](plugins/paper-craft/wiki/index.md).
- **A paper repo that already exists** needs no plugin. Its `AGENTS.md` is the single source of instructions,
  and its scripts in `.paper-craft/hooks/` are plain `bash`.
- **Session hooks are not automatic.** Only `.claude/settings.json` wires them. In another agent, run
  `bash .paper-craft/hooks/session-start.sh` when a session starts, and follow `.paper-craft/checkpoint.md`
  before it ends.
- **Creating a new paper repo** is packaged as a Claude Code skill. Without Claude Code, follow
  [`SKILL.md`](plugins/paper-craft/skills/setup-paper-repo/SKILL.md) by hand: its two scripts,
  `scripts/scaffold.py` and `scripts/github-setup.sh`, are ordinary command-line programs.

Whether another agent can load this repository's skill or plugin format directly has not been tested.

See [`Roadmap.md`](Roadmap.md) for the plan and [`docs/prior-art.md`](docs/prior-art.md) for how this compares with existing plugins.
