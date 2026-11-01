---
id: paper-structure
type: concept
title: "Paper structure: layering, ordering, headings and page budget"
updated: 2026-11-01
sources: [dreyer-papers-people-can-read, peyton-jones-great-research-paper, beck-oopsla-paper-accepted, mensh-kording-ten-simple-rules, whitesides-writing-a-paper, widom-tips-technical-papers, ernst-how-to-write-technical-paper, patterson-bad-career, halmos-how-to-write-mathematics]
---
# Paper structure

## Consensus
A paper is **layered for a readership that shrinks as it goes**. Many people read the title, fewer read
the abstract and introduction, and only a handful read the technical detail. Each layer must work for the
readers who stop there. Order the material by its logic and importance, **never by the chronology of the
work**.

## The canonical shape of a PL paper
| Layer | Peyton Jones (≈10 pp conf.) | Dreyer 2022 (PACMPL) | Purpose |
|---|---|---|---|
| Title | 1000 readers | — | The one idea ([[title-and-abstract]]) |
| Abstract | 4 sentences, 100 readers | 1–2 paragraphs | A complete story in miniature |
| Introduction | 1 page | 2–4 pages | Problem plus contributions ([[introduction-and-contributions]]) |
| Problem / key ideas | 1 + 2 pages | 4–6 pages | Intuition by example ([[examples-and-key-ideas]]) |
| Technical meat | 5 pages, 3 readers | 8–12 pages | Definitions, theorems, implementation |
| Related work | 1–2 pages | 1–3 pages | Real comparison, placed late ([[related-work]]) |
| Conclusion / future work | 0.5 page | — | Higher-level analysis, not a summary |

Sources: [[peyton-jones-great-research-paper]] slide 16; [[dreyer-papers-people-can-read]] 2016 p. 50,
2022 p. 60. The *proportions* carry over to the 25-page ICFP limit [[icfp]]; the page counts do not.

Beck reads the same shape as an **argument** [[beck-oopsla-paper-accepted]]:
- **problem**: the reader should finish it believing the problem matters;
- **solution**: the reader should believe it could work;
- **defence**: it does work, and the counter-arguments have been considered;
- **related work**: it is novel.

## Guidance
1. **Order by logic and importance, not by history.** Do not tell the story of how you discovered the
   result [[peyton-jones-great-research-paper]], [[ernst-how-to-write-technical-paper]],
   [[whitesides-writing-a-paper]]. Put the best approach first. Label any strawman as a strawman *before*
   presenting it, never "leading the reader down the garden path" [[ernst-how-to-write-technical-paper]].
   Each section tells a linear story of the results [[widom-tips-technical-papers]].
2. **Use context, then content, then conclusion, at every scale**: paper, section and paragraph
   [[mensh-kording-ten-simple-rules]]. State the point before the support, at the level of the paper,
   the section and the paragraph [[ernst-how-to-write-technical-paper]]. Present top-down, so readers can
   see where the text is going [[widom-tips-technical-papers]], [[dreyer-papers-people-can-read]].
3. **Headings should state claims.** "Every lawful lens is a coalgebra for the store comonad" is better than
   "Coalgebras" [[whitesides-writing-a-paper]], [[mensh-kording-ten-simple-rules]] (Rule 7). Read in order,
   the headings should form the argument.
4. **Outline before writing prose.** Build the outline from the artefacts:
   - **Whitesides** outlines data: figures, tables and equations [[whitesides-writing-a-paper]].
     In PL these are the definitions, typing rules, theorems and running-example code.
   - **Patterson** uses a one-page outline with a page budget, then a *paragraph map* with one topic
     sentence per paragraph [[patterson-bad-career]].
   - **Mensh–Kording** write one informal sentence per planned paragraph [[mensh-kording-ten-simple-rules]].
   - **Ernst** goes to one sentence per section, per subsection and per paragraph
     [[ernst-how-to-write-technical-paper]].
5. **Avoid zig-zag.** Treat each subject in one place; only the central idea recurs
   [[mensh-kording-ten-simple-rules]]. Give every section a short signpost introduction
   [[ernst-how-to-write-technical-paper]].
6. **Don't write "The rest of this paper is structured as follows".** Forward references from the
   contributions list do that job [[peyton-jones-great-research-paper]]. Widom's contributions list
   names sections and "doubles as the outline" [[widom-tips-technical-papers]], so the two agree in practice.
7. **The conclusion is a higher-level analysis.** It should not repeat the abstract or introduction
   [[whitesides-writing-a-paper]], [[widom-tips-technical-papers]]. It says what the work buys, its limits,
   and how it moves the field [[mensh-kording-ten-simple-rules]] (Rule 8).
8. **Appendices hold substantiation that readers consult as needed.** Nothing needed to understand the
   contributions belongs in one [[widom-tips-technical-papers]]. At ICFP reviewers "may choose not to look
   at" the appendix, so the paper must stand alone [[icfp]].
9. **Preliminaries should be concise.** Use them for non-original background only
   [[widom-tips-technical-papers]], and otherwise define things "just in time"
   [[dreyer-papers-people-can-read]]. These two pieces of advice pull in different directions; see
   [[disagreements]].

## Checks
- Does each layer (title, abstract, introduction, key ideas) work alone for the readers who stop there?
- Is a clear, new, important contribution visible by page 2–3 [[widom-tips-technical-papers]]?
- Do the section headings, read in order, form the argument?
- Is there any chronological narrative, or any unlabelled strawman?
- Is there a key-ideas or overview section between the introduction and the formal development?
- Does the conclusion add analysis rather than repeat the introduction?
- Can the paper be understood without its appendix?

## Related
[[introduction-and-contributions]] · [[examples-and-key-ideas]] · [[writing-process-and-feedback]]
