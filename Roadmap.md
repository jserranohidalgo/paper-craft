# Roadmap

## Phase 1 — Knowledge base: writing (done)
- [x] Prior-art survey of existing research plugins → `docs/prior-art.md`
- [x] Ingest classic references on writing CS papers → `wiki/sources/`
- [x] ICFP venue page → `wiki/venues/icfp.md`
- [x] Synthesis concept pages + author self-check checklist

## Phase 2 — Knowledge base: reviewing and rebuttal
- [x] Ingest: Smith, Parberry, Cormode, SIGPLAN Empirical Evaluation Checklist, author-response advice (Hicks, Zeller)
- [x] Ingest research-advising sources: Hamming, Craft of Research, desJardins, Pólya
- [ ] Still to ingest: Allman "Thoughts on reviewing"; Hicks on writing reviews; Zobel ch. 3 in full;
      Yao "Rebuttal How-To" (CACM 2024); ACM/PACMPL reviewer policy pages (403 at retrieval)
- [ ] Reviewer checklist built on the ICFP review form

## Phase 2b — Roles
- [x] `wiki/roles/assistant.md`
- [x] `wiki/roles/advisor.md`
- [x] `wiki/roles/reviewer.md`

## Phase 3 — Skills
- [x] `setup-paper-repo` (skills/setup-paper-repo: template + scaffold.py + github-setup.sh; dogfooded on functor-tdd): turn `~/Documents/functor-tdd/AGENTS.md` into a template (role commandments, general
      okf-style principles: harness-neutral, repo-as-memory, analyse-once, checkpoint/resume), plus the `wiki/` skeleton,
      GitHub labels, milestones and the pinned "Paper status" issue; optionally the okf provenance hook / checker
- [x] Session hooks in the repo template: resume (SessionStart digest), checkpoint gate (Stop), push and
      status comment (SessionEnd); harness-neutral scripts in `.paper-craft/hooks/`
- [x] Tooling check in setup (`check-tooling.sh`, required vs optional, consequence + fix) and resume
      completeness reporting (COMPLETE/INCOMPLETE with causes)
- [ ] `review`: simulated reviewer panel for a target venue → review + concern matrix (→ issues)
- [ ] `rebuttal`: author response within venue rules, traced to concern IDs
- [ ] `re-review`: reviewers update scores in light of the rebuttal
- [ ] `related-work`: state-of-the-art search (DBLP, Semantic Scholar, arXiv), no fabricated BibTeX
- [ ] `wiki-ingest` / `wiki-lint` maintenance skills

## Phase 4 — Dogfooding
- [ ] Use on the functor/coalgebra type-driven-development paper (`~/Documents/functor-tdd`)
