---
id: title-and-abstract
type: concept
title: "Title and abstract"
updated: 2026-11-01
sources: [beck-oopsla-paper-accepted, shaw-writing-good-se-research-papers, dreyer-papers-people-can-read, mensh-kording-ten-simple-rules, widom-tips-technical-papers, ernst-how-to-write-technical-paper, ramsey-technical-writing-two-hours, whitesides-writing-a-paper, peyton-jones-great-research-paper, patterson-bad-career]
---
# Title and abstract

## Consensus
The title and abstract are the most-read parts of a paper and the basis of the reviewer's first sort
(Beck's "A pile" and "B pile" [[beck-oopsla-paper-accepted]]). The abstract must tell a **complete story
in miniature**: context, gap, what we did, the result, and why it matters. It must state *results*, not a
list of topics.

## Abstract templates (equivalent in substance)
| Source | Moves |
|---|---|
| Beck [[beck-oopsla-paper-accepted]] | (1) the problem; (2) why it is a problem; (3) the startling sentence; (4) its implication. Four sentences; do not argue the case. |
| Shaw [[shaw-writing-good-se-research-papers]] | State of the art and the problem (2–3 sentences); the contribution (1–2); the result and its main idea (1–2); how it is shown (1). |
| Dreyer [[dreyer-papers-people-can-read]] | Context, then Gap, then Innovation (2022 labels: Importance, Novelty), presented top-down. |
| Mensh–Kording [[mensh-kording-ten-simple-rules]] | Narrow from the broad field to the gap, then "here we" and the approach, then the results, then the answer to the gap and its broader significance. |
| Widom [[widom-tips-technical-papers]] | Problem, approach and solution, main contributions; little background; do not repeat it word for word later. |
| Peyton Jones [[peyton-jones-great-research-paper]] | Four sentences. |

## Guidance
1. **State the punchline, not the topic.** Write "X is 25% more likely …", not "We evaluated the
   relationship between …" [[ernst-how-to-write-technical-paper]]. An abstract carries essential
   information, not a list of topics [[ramsey-technical-writing-two-hours]] (Exercise K: write a 200-word
   and a 50-word version from the paper's essential information).
2. **Don't present results before the reader can understand them.** Mensh–Kording call this the most common
   mistake [[mensh-kording-ten-simple-rules]].
3. **The body must deliver what the abstract promises** [[shaw-writing-good-se-research-papers]].
4. **Avoid the "commandment-following" abstract.** Patterson's example is a run of method descriptions with
   no problem, no key idea and no result [[patterson-bad-career]] (slide 21).
5. **The title carries the one idea.** Think about it early [[mensh-kording-ten-simple-rules]] (Rule 1).
   Pick its length deliberately; a catchy name for the artefact can help (Widom's "Floosh"
   [[widom-tips-technical-papers]]; Patterson's RISC and RAID [[patterson-bad-career]]).
6. **Timing.** Whitesides writes the abstract last [[whitesides-writing-a-paper]]. Ernst writes the
   abstract and introduction early and revises them [[ernst-how-to-write-technical-paper]]. Peyton Jones
   writes the contributions first [[peyton-jones-great-research-paper]]. A sensible reconciliation:
   **draft early as a steering device, rewrite last** (see [[disagreements]]).

## ICFP notes
- A Functional Pearl must say "Functional Pearl" in its title or subtitle. An experience report's title must
  end with "(Experience Report)" [[icfp]].
- Under double-blind review, the system's name can stay unchanged (POPL FAQ, cited on [[icfp]]). The
  abstract must not identify the authors.

## Checks
- Does the abstract follow one of the templates above, so that a reader learns the gap, the idea and the
  result?
- Does it state the result rather than the topic?
- Does it avoid results that need undefined terms to understand?
- Does everything it promises appear in the body?
- Does the title name the one idea (or the artefact's memorable name plus the idea)?

## Related
[[research-framing]] · [[introduction-and-contributions]]
