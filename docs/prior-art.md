# Prior art: existing Claude Code plugins/skills for academic research

Survey done 2026-11-01, before starting `paper-craft`. Purpose: avoid reinventing, borrow good
designs, and record why we still build our own. Star counts and versions are as seen that day.

## Verdict

No existing plugin covers the combination we need:

1. a knowledge base (LLM-wiki) grounded in the **classic references on writing CS papers**;
2. **PL/FP venue norms** (ICFP/PACMPL review form, author response, two-phase review,
   functional pearls / experience reports, artifact evaluation for proof-assistant/Haskell code);
3. a **multi-author** workflow, with the ToDo list on **GitHub issues**;
4. a methodology pinned into the paper repo through `AGENTS.md`.

So we build our own, small and PL/FP-specific, and borrow ideas (and MIT code) from the list below.

## Plugins and skills

| Project | License | What it offers | Borrow / avoid |
|---|---|---|---|
| [Imbad0202/academic-research-skills](https://github.com/imbad0202/academic-research-skills) (~55k★, v3.24.0 2026-10-27; Codex port: [academic-research-skills-codex](https://github.com/Imbad0202/academic-research-skills-codex)) | **CC BY-NC 4.0** | Pipeline research → write → integrity check → review → **re-review** → revise. 7-agent reviewer panel (journal-fit reviewer, 3 dynamic reviewers, devil's advocate); `rebuttal-audit` mode; R&R traceability matrix (concern → claimed fix → verified); Semantic Scholar citation verification; calibration mode. | **Ideas only** (non-commercial licence; we may want to license our plugin): re-review against a traceability matrix; devil's-advocate reviewer; honest "not calibrated" disclaimer. |
| [lingzhi227/agent-research-skills](https://github.com/lingzhi227/agent-research-skills) (443★) | none stated | 31 skills over the whole lifecycle; literature search (Semantic Scholar, arXiv, OpenAlex, CrossRef); `novelty-assessment` via repeated searches; three-persona `self-review` (NeurIPS form) with meta-review; `rebuttal-writing` (parse concerns, rank by severity, answer citing sections/equations). | Ideas: novelty assessment loop; severity-ranked concern parsing. ML-centric. No licence → do not copy code. |
| [JeanDiable/academic-research-plugin](https://github.com/JeanDiable/academic-research-plugin) (30★) | **MIT** | Literature survey (topic- or paper-triggered); unified search over **arXiv + Semantic Scholar + DBLP**, dedup by DOI + fuzzy title (0.85); BibTeX fallback chain S2 → DBLP → arXiv ("never fabricates entries"); venue-specific reviewing with adjustable severity. | **Code reusable** (with attribution): the search/dedup/BibTeX chain, the DBLP part especially (DBLP is the key index for PL). |
| [borgr/paper-sharpener](https://github.com/borgr/paper-sharpener) (19★) | none stated | Review simulation with 3 reviewers of different seniority (senior adjacent-area, mid-career and early-career same-subfield), then interactive revision; writing assistant built on Leshem Choshen's community writing guide. Rebuttal assistant only proposed. | Idea: reviewer personas by seniority/distance to the subfield. Decisions persisted per paper repo. |
| [AlexWortega/ai-peer-review-skill](https://github.com/AlexWortega/ai-peer-review-skill) (adapted from poldrack/ai-peer-review) | see repo | N independent reviews via parallel subagents + synthesized meta-review + CSV "which reviewer raised which concern". | Idea: concern × reviewer matrix → feeds GitHub issues nicely. |
| [lishix520/academic-paper-skills](https://github.com/lishix520/academic-paper-skills) | see repo | Strategist (planning) + composer (writing) skills; reviewer simulation scored on 7 dimensions / 35 points. Philosophy/interdisciplinary. | Idea: plan/compose split. |
| [franklee16/academic-research-skills](https://github.com/franklee16/academic-research-skills/wiki) | see repo | Economics/social sciences; `referee2` multi-agent review. | — |
| [kgraph57/paper-writer-skill](https://github.com/kgraph57/paper-writer-skill) | see repo | IMRAD, medical reporting guidelines (CONSORT, PRISMA…). | Not relevant to PL. |
| [yuangao-tum/rebuttal-skills](https://awesomeclaudeplugins.com/yuangao-tum/rebuttal-skills) | see repo | `write-rebuttal` (process + tactics) and 28 per-concern answer templates (NLP). | Idea: per-concern templates (adapt to PL concerns: "no mechanisation", "only toy examples", "relation to X unclear"…). |
| [lingzhi227 rebuttal-writing skill](https://claudemarketplaces.com/skills/lingzhi227/agent-research-skills/rebuttal-writing) | — | see above | — |
| [JeanDiable / curryfromuestc academic-paper](https://www.claudepluginhub.com/plugins/curryfromuestc-academic-paper) | see listing | Empirical EECS papers, LaTeX/BibTeX, NeurIPS/CVPR/IEEE. | — |
| Overviews: [claudecodehq: Claude skills for academic writing](https://www.claudecodehq.com/blog/claude-skills-academic-writing), [ARS playbook](https://www.claudecodehq.com/playbooks/academic-research-skills) | — | Directory articles. | — |

## Research on LLM reviewing / rebuttal (design input)

- **MARG** — D'Arcy et al., *Multi-Agent Review Generation for Scientific Papers*, 2024. [arXiv:2401.04259](https://arxiv.org/abs/2401.04259). Agents split a long paper, share info, specialised agents (experiments, clarity, impact). Best variant MARG-S improved "good comments", yet most generated comments were still rated bad by authors.
- **AgentReview** — Jin et al., 2024. Simulates reviewers, authors and area chair to study bias, rebuttal and discussion effects. Closest model of the review → rebuttal → re-review loop.
- **The AI Scientist** — Lu et al., 2024; Yamada et al., 2025. Automated reviewer as acceptance gate.
- **TreeReview** — [arXiv:2506.07642](https://arxiv.org/pdf/2506.07642). Dynamic tree of questions for review; reports issues in the original MARG implementation.
- **DIAGPaper** — [arXiv:2601.07611](https://arxiv.org/html/2601.07611v2), Jan 2026. Author agents debate reviewer agents to validate weaknesses (rebuttal as a filter on reviewer claims).
- **InternReviewer & InternAdvocate** — [arXiv:2608.28612](https://arxiv.org/pdf/2608.28612), 2026. RL-trained review and rebuttal agents.
- **Survey: Autonomous Research Agents and the Verification Gap** — [arXiv:2608.05179](https://arxiv.org/pdf/2608.05179). Warns that the reviewer agent is usually from the same model family that produced the artifact. → our review skill must disclose this limitation and never replace human review.

## Design consequences for paper-craft

- Reviewer simulation: several independent reviewer personas (by expertise distance, à la paper-sharpener) +
  a devil's advocate, using the **actual ICFP review form and scale**; output a concern × reviewer matrix
  that can be turned into GitHub issues.
- Rebuttal: follow the venue's author-response rules (length, no new results unless allowed); each answer
  traced to a concern ID; a "rebuttal audit" step.
- Re-review: reviewers re-score taking the rebuttal into account, against the traceability matrix.
- Literature search: DBLP first for PL, plus Semantic Scholar/arXiv; never fabricate BibTeX (fallback chain).
- Knowledge: LLM-wiki of classic writing references + venue pages; skills cite wiki pages for every piece of advice.
