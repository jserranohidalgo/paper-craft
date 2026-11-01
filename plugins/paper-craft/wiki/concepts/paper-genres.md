---
id: paper-genres
type: concept
title: "Paper genres and the rubric each one is judged by"
updated: 2026-11-01
sources: [bird-how-to-write-functional-pearl, beck-oopsla-paper-accepted, shaw-writing-good-se-research-papers, peyton-jones-great-research-paper, heilmeier-catechism]
---
# Paper genres, and the rubric each is judged by

A reviewer (human or skill) must first decide **what kind of paper this is**, because the criteria change
with the genre. Applying the regular-paper rubric to a pearl is a classic reviewing error, and so is the
reverse.

## ICFP categories [[icfp]]
| Category | What it must deliver | Rubric |
|---|---|---|
| Regular research paper | Original research, with contributions in general and technical terms | Relevance, correctness, significance, originality, clarity. Everything in [[research-framing]], [[introduction-and-contributions]], [[claims-and-evidence]] and [[related-work]] applies. |
| Functional Pearl | "an elegant essay"; need not be original research | Concise, instructive, entertaining, polished. It is rejected if readers get bored, if the material gets too complicated, if it needs too much specialised knowledge, or if the writing is inelegant. |
| Experience Report | Experience of using FP in practice, as evidence for a clear thesis | Does it illuminate the use of FP? Specifics over generalities; *how*, not merely *that*; the effort made to gather evidence is explained. |

## Pearls switch off several general rules [[bird-how-to-write-functional-pearl]]
Bird, Gibbons and Swierstra ask pearl authors to:
- throw away the research-paper rule book;
- "get in quick, get out quick";
- stay self-contained;
- tell a story with some surprise;
- polish relentlessly.

Pearls usually **drop the contributions list, the related-work section and the future-work
section**. That contradicts [[peyton-jones-great-research-paper]] and [[heilmeier-catechism]]-style
framing, deliberately. A pearl still needs **one idea** and an explicit statement of what the reader will
learn. JFP aims at about 6–10 pages. ICFP allows 25, but still asks for concision.

## Gabriel's PL genres [[beck-oopsla-paper-accepted]]
Each genre carries its own checks:
- **Language extension / new language.** Show only what is novel, keep syntax to one or two examples, and
  compare with other languages only on the novel aspects.
- **Language implementation.** Write at two levels: implementable by an expert and understandable by a
  general audience. Prove the technique correct, or benchmark it.
- **Language semantics.** Use a well-known formalism and say *why* the semantics is needed (an ambiguity
  resolved, a property made provable).
- **Language reflection (insight).** Present one new insight compellingly. This is the closest genre to a
  pearl or a "functors are really X" paper.
- **Comparison / critique.** Be fair, and state your principles and justify them.

## Shaw's result types [[shaw-writing-good-se-research-papers]]
The result types are technique, qualitative model, analytic model, notation or tool, specific solution, and
report. Shaw requires a notation or calculus to have "a calculus, semantics, or other basis for computing
or doing inference". Her validation scale ranks persuasion lowest, which **should not be applied rigidly
to pearls**.

## Where a type-driven-development paper on functors and coalgebras may land
- **Regular paper.** It proposes a methodology or a library grounded in categorical structure, with
  theorems and case studies. Watch Cook's trap: the paper must show what the account buys
  [[research-framing]].
- **Pearl.** It shows an elegant derivation, or "an old idea seen anew" through functors or coalgebras.
  Swierstra's pearl category "innovative usage of types or mathematical structure" covers this
  [[bird-how-to-write-functional-pearl]].
- **Experience report.** It reports applying the methodology in industry or in teaching, with evidence.

## Checks
- Has the paper declared its category, and is it marked correctly (pearl title/subtitle; "(Experience Report)")?
- Is the paper judged with the rubric of its category?
- Would it be better served by another category (e.g. an experience report with new technical results should be a full paper)?

## Related
[[disagreements]] · [[research-framing]] · [[icfp]]
