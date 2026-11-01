---
id: disagreements
type: concept
title: "Where the sources disagree, and how paper-craft resolves it"
updated: 2026-11-01
sources: [peyton-jones-great-research-paper, dreyer-papers-people-can-read, widom-tips-technical-papers, ernst-how-to-write-technical-paper, whitesides-writing-a-paper, gopen-swan-science-of-scientific-writing, mensh-kording-ten-simple-rules, halmos-how-to-write-mathematics, lamport-21st-century-proof, knuth-mathematical-writing, bird-how-to-write-functional-pearl, shaw-writing-good-se-research-papers, beck-oopsla-paper-accepted, patterson-bad-career]
---
# Where the sources disagree

Skills must not present contested advice as law. Each entry below records the positions and a **default
resolution** for paper-craft. A skill may apply the default, but it must flag the item as a judgement
call, not a defect.

| # | Topic | Positions | Default for paper-craft |
|---|---|---|---|
| D1 | **Opening the introduction** | Open with an example: "Consider this program …" [[peyton-jones-great-research-paper]]. Use Context–Gap–Innovation, because an example-first opening "often doesn't" work [[dreyer-papers-people-can-read]]. | For a broad ICFP or POPL audience, give one or two sentences of context, then the example. For pearls and Haskell-centred audiences who share the context, open with the example. |
| D2 | **Introduction shape and length** | One page: problem plus contributions "and that is all" [[peyton-jones-great-research-paper]]. Five paragraphs answering five questions [[widom-tips-technical-papers]]. 2–4 pages in PACMPL [[dreyer-papers-people-can-read]]. | Cover Widom's five questions (including "why is it hard") within a PACMPL-sized introduction, ending with the contributions list. |
| D3 | **Related-work placement** | Late [[peyton-jones-great-research-paper]], [[dreyer-papers-people-can-read]], [[beck-oopsla-paper-accepted]]. Early when it can be short or a defensive stance is needed [[widom-tips-technical-papers]], or when the work is a small variation [[ernst-how-to-write-technical-paper]]. | Late, but position the closest work in the introduction. Early only for incremental work. |
| D4 | **Active vs passive** | Active whenever possible [[whitesides-writing-a-paper]], [[peyton-jones-great-research-paper]]. Never passive [[ernst-how-to-write-technical-paper]]. The passive is fine when it keeps the story's subject in the topic position [[gopen-swan-science-of-scientific-writing]]. | Active by default. Accept a passive that serves topic continuity. |
| D5 | **"We" for author and reader** | Forbidden [[ernst-how-to-write-technical-paper]]. Used as "We can see that …" [[peyton-jones-great-research-paper]], and standard in calculational proofs. | Allowed in derivations and proofs ("we calculate"). Avoid "we" for what a program does. |
| D6 | **When to write the abstract** | Last [[whitesides-writing-a-paper]]. Early, then revise [[ernst-how-to-write-technical-paper]]. Think about the title early [[mensh-kording-ten-simple-rules]]. Write the contributions first [[peyton-jones-great-research-paper]]. | Draft the contributions, title and abstract early as steering devices, and rewrite the abstract last. |
| D7 | **Preliminaries** | A concise Preliminaries section for non-original background [[widom-tips-technical-papers]]. Just in time, no up-front dump [[dreyer-papers-people-can-read]]. | A short Preliminaries section only for standard notation. Introduce paper-specific categorical notions just in time. |
| D8 | **Prose vs structured or symbolic proofs** | Prose recipes; equational chains are "coding" [[halmos-how-to-write-mathematics]]. Prose is a poor medium; use hierarchical steps [[lamport-21st-century-proof]]. Halmos later conceded an outline form might help ([[knuth-mathematical-writing]] p. 111). | Calculational chains with a hint on every step. Structured proofs for long metatheory. Always give a sketch. |
| D9 | **Synthetic examples** | Never `foo`/`bar`; use real or near-real code [[ernst-how-to-write-technical-paper]]. Small standard examples are the norm in pearls and theory. | Meaningful names are required. Small standard examples (`Maybe`, `List`, a toy expression language) are fine, but say how they scale [[shaw-writing-good-se-research-papers]]. |
| D10 | **Italics** | Only for definitions and quotes [[widom-tips-technical-papers]]. A tool for visual structure [[peyton-jones-great-research-paper]]. | Use italics for defined terms. Use emphasis sparingly. |
| D11 | **Paper conventions in pearls** | Contributions list, related work and conclusions are required ([[peyton-jones-great-research-paper]] and most sources). Drop them ([[bird-how-to-write-functional-pearl]]). | Switch rubric by genre (see [[paper-genres]]). |
| D12 | **Ordering: importance vs context first** | Most important results first [[whitesides-writing-a-paper]]. Context before content [[mensh-kording-ten-simple-rules]]. Both reject chronological order. | Give minimal context, then the most important result. Never chronological. |
| D13 | **Validation strength** | Persuasion is the weakest validation [[shaw-writing-good-se-research-papers]]. Quantitative evaluation is essential [[patterson-bad-career]]. In PL theory the "evaluation" is proofs and examples, and in pearls the "exam" is elegance. | Map evaluation to the genre: theorems (ideally mechanised), then case studies, then measurements. |

## Related
[[paper-genres]] · [[prose-and-flow]] · [[introduction-and-contributions]]
