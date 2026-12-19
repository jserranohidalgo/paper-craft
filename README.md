# paper-craft

A Claude Code plugin for writing computer-science research papers with a scientific method. It
starts with programming languages and functional programming (ICFP and similar venues).

- **Knowledge base**: an LLM-wiki of classic references on writing and reviewing CS papers, plus venue
  norms. Start at [`plugins/paper-craft/wiki/index.md`](plugins/paper-craft/wiki/index.md).
- **Skills:** [`setup-paper-repo`](plugins/paper-craft/skills/setup-paper-repo/SKILL.md) is done. It scaffolds a multi-author paper repo: a harness-neutral AGENTS.md
  with the advisor, assistant and reviewer roles, a project LLM-wiki, LaTeX, GitHub labels, milestones and a
  pinned status issue. Planned: reviewer simulation, rebuttal, re-review and state-of-the-art search.

Install:

```
/plugin marketplace add jserranohidalgo/paper-craft
/plugin install paper-craft@paper-craft
```

See [`Roadmap.md`](Roadmap.md) for the plan and [`docs/prior-art.md`](docs/prior-art.md) for how this compares with existing plugins.
