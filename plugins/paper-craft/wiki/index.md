# paper-craft wiki — index

Read this page first. Page conventions and operations are in [SCHEMA.md](SCHEMA.md); the history is in
[log.md](log.md). To answer a question, go to the relevant concept page, then to the source pages it
cites.

## Roles (the agent's roles in a paper repo; AGENTS.md links here)
- [advisor](roles/advisor.md) — direction: an important problem with an attack; problem vs topic; one refutable claim; evidence decided in advance; ask before you tell; candid written feedback.
- [assistant](roles/assistant.md) — drafting prose from the authors' notes by the wiki's guidance (no fabricated substance, glossary, provenance) plus bookkeeping (literature cards, GitHub issues, quality reports, AI-use log).
- [reviewer](roles/reviewer.md) — an independent simulated PC panel; concern IDs turned into issues; the protocols for review, author response and re-review; fairness rules; disclosure of limits.

## Checklists (operational: skills start here)
- [author-self-check](checklists/author-self-check.md) — pre-submission checklist for an ICFP-style regular paper, organised by part of the paper. Each item links to its justification.

## Concepts (synthesis across sources)
- [research-framing](concepts/research-framing.md) — one idea, stated as a refutable claim; Heilmeier framing; result types; Cook's "theory for its own sake" trap.
- [paper-structure](concepts/paper-structure.md) — layering for a shrinking readership; argument shape; claim-stating headings; outlines and page budgets; conclusion; appendix.
- [title-and-abstract](concepts/title-and-abstract.md) — the abstract templates of Beck, Shaw, Dreyer, Mensh–Kording and Widom compared; the punchline, not the topic.
- [introduction-and-contributions](concepts/introduction-and-contributions.md) — the five questions; "why is it hard"; refutable, forward-referenced contribution bullets; a PL bullet template.
- [examples-and-key-ideas](concepts/examples-and-key-ideas.md) — intuition by example first; the key-ideas section; the running example; counterexamples.
- [claims-and-evidence](concepts/claims-and-evidence.md) — validation matched to the kind of claim; clause-by-clause validation; Patterson's commandments; honesty; ICFP proof-artefact rules.
- [related-work](concepts/related-work.md) — comparison, not a laundry list; placement; generosity and fairness; verified BibTeX.
- [mathematics-and-proofs](concepts/mathematics-and-proofs.md) — notation discipline; prose around formulas; the "blah" test; structured proofs; annotated equational chains.
- [prose-and-flow](concepts/prose-and-flow.md) — old→new; one paragraph, one point; topic coherence; short subjects; consistent names; lint rules.
- [writing-process-and-feedback](concepts/writing-process-and-feedback.md) — write first; outline → paragraph map → draft → cut; first-time readers; giving the paper as a talk; responding to reviews.
- [paper-genres](concepts/paper-genres.md) — ICFP categories (regular / pearl / experience report); Gabriel's PL genres; switching the rubric by genre.
- [disagreements](concepts/disagreements.md) — 13 contested points (e.g. example-first vs Context–Gap–Innovation, related-work placement, passive voice, proof style) with paper-craft defaults.

## Venues
- [icfp](venues/icfp.md) — ICFP 2027 call (with 2026/2025 for comparison): scope; categories; criteria; full double-blind; author response; two-phase review; format; artifacts; dates; republication and AI-use policies; what an ICFP reviewer checks; sibling venues.

## Sources (one page per reference; fidelity in brackets)
### Writing CS / PL papers
- [peyton-jones-great-research-paper](sources/peyton-jones-great-research-paper.md) — Simon Peyton Jones, *How to write a great research paper*, 2016 slides [full-text]. The seven suggestions; refutable contributions; example first.
- [dreyer-papers-people-can-read](sources/dreyer-papers-people-can-read.md) — Derek Dreyer, *How to Write Papers So People Can Read Them*, PLMW 2016/2022 [full-text]. Old→new; one paragraph, one point; Context–Gap–Innovation; key-ideas section; PACMPL page budget.
- [widom-tips-technical-papers](sources/widom-tips-technical-papers.md) — Jennifer Widom, *Tips for Writing Technical Papers*, 2006 [full-text]. Five-question introduction; contribution by page 3; small-scale rules.
- [ernst-how-to-write-technical-paper](sources/ernst-how-to-write-technical-paper.md) — Michael Ernst, *How to write a technical paper or a research paper*, 2005–2024 [full-text]. Punchline first; naming; style bans; author-response advice.
- [ramsey-technical-writing-two-hours](sources/ramsey-technical-writing-two-hours.md) — Norman Ramsey, *Learn Technical Writing in Two Hours per Week*, 2006 [full-text]. Testable principles; reader-located feedback; a checklist for technical exposition.
- [zobel-writing-for-computer-science](sources/zobel-writing-for-computer-science.md) — Justin Zobel, *Writing for Computer Science*, 3rd ed., Springer 2014 [partial]. Hypotheses and evidence; style; mathematics; algorithms; reviewing (ch. 3, still to be read).
- [shaw-writing-good-se-research-papers](sources/shaw-writing-good-se-research-papers.md) — Mary Shaw, *Writing Good Software Engineering Research Papers*, ICSE 2003 [full-text]. Result types; validation matched to the claim; achievement verbs; related-work scale.
- [beck-oopsla-paper-accepted](sources/beck-oopsla-paper-accepted.md) — Johnson (moderator), Beck, Booch, Cook, Gabriel, Wirfs-Brock, *How to Get a Paper Accepted at OOPSLA*, 1993 [full-text]. The startling sentence; the four-sentence abstract; Gabriel's PL genres.
- [patterson-bad-career](sources/patterson-bad-career.md) — David Patterson, *How to Have a Bad Career in Research/Academia*, 2001 [full-text]. The five bad-writing commandments; the write–rewrite process.
- [bird-how-to-write-functional-pearl](sources/bird-how-to-write-functional-pearl.md) — Richard Bird, *How to Write a Functional Pearl*, ICFP 2006 (plus JFP / Gibbons / Swierstra guidance) [full-text]. The pearl rubric.

### Reviewing and author response
- [smith-task-of-the-referee](sources/smith-task-of-the-referee.md) — Alan Jay Smith, *The Task of the Referee*, IEEE Computer 1990 [full-text]. Summarise first; calibrate to the venue; re-review consistently.
- [parberry-guide-new-referees](sources/parberry-guide-new-referees.md) — Ian Parberry, *A Guide for New Referees in Theoretical Computer Science*, 1989/1994 [full-text]. Claims, proofs and presentation judged separately; "trivial" is not a verdict; honesty about expertise.
- [cormode-how-not-to-review](sources/cormode-how-not-to-review.md) — Graham Cormode, *How NOT to Review a Paper*, SIGMOD Record 2008 [full-text]. Anti-patterns of the adversarial reviewer.
- [sigplan-empirical-evaluation-checklist](sources/sigplan-empirical-evaluation-checklist.md) — Berger, Blackburn, Hauswirth, Hicks, *SIGPLAN Empirical Evaluation Checklist*, 2018 [full-text]. A guide to scrutiny, only for empirical claims.
- [author-response-advice](sources/author-response-advice.md) — Hicks (PL Enthusiast, 2014) and Zeller (2012) on author responses [full-text]. Arm the champion; facts and pointers; obey the rules.

### Research advising
- [hamming-you-and-your-research](sources/hamming-you-and-your-research.md) — Richard Hamming, *You and Your Research*, 1986 [full-text]. Important problems with an attack; generalise; selling the work.
- [booth-craft-of-research](sources/booth-craft-of-research.md) — Booth, Colomb, Williams et al., *The Craft of Research*, Chicago UP (5th ed. 2024) [secondary]. Topic → question → problem; condition and cost; claim, reason, evidence, warrant.
- [desjardins-good-graduate-student](sources/desjardins-good-graduate-student.md) — Marie desJardins, *How to Succeed in Graduate School*, ACM Crossroads 1994–95 [full-text]. The advisor's duties; telescoping plans; written feedback.
- [polya-how-to-solve-it](sources/polya-how-to-solve-it.md) — George Pólya, *How to Solve It*, 1945 [partial]. Four phases; auxiliary problems; ask before you tell; look back.

### General scientific writing
- [whitesides-writing-a-paper](sources/whitesides-writing-a-paper.md) — George M. Whitesides, *Writing a Paper*, Adv. Mater. 2004 [full-text]. Outline-first; claim-stating headings; order by importance.
- [gopen-swan-science-of-scientific-writing](sources/gopen-swan-science-of-scientific-writing.md) — Gopen & Swan, *The Science of Scientific Writing*, Am. Sci. 1990 [full-text]. Topic and stress positions; old before new.
- [mensh-kording-ten-simple-rules](sources/mensh-kording-ten-simple-rules.md) — Mensh & Kording, *Ten simple rules for structuring papers*, PLoS CB 2017 [full-text]. The Rule of One; context–content–conclusion.
- [heilmeier-catechism](sources/heilmeier-catechism.md) — George H. Heilmeier, *The Heilmeier Catechism*, DARPA, c. 1975 [full-text]. Eight framing questions.

### Mathematical writing and proofs
- [knuth-mathematical-writing](sources/knuth-mathematical-writing.md) — Knuth, Larrabee & Roberts, *Mathematical Writing*, MAA Notes 14, 1989 [full-text]. Rules for formulas and notation.
- [halmos-how-to-write-mathematics](sources/halmos-how-to-write-mathematics.md) — Paul R. Halmos, *How to Write Mathematics*, 1970 [full-text]. The alphabet; theorems first; "clearly" honesty.
- [lamport-21st-century-proof](sources/lamport-21st-century-proof.md) — Leslie Lamport, *How to Write a 21st Century Proof*, 2012 [full-text]. Hierarchical structured proofs.

## Not yet ingested (see Roadmap)
Allman, *Thoughts on reviewing* (CCR 2008); Hicks on writing reviews (PL Enthusiast); Zobel ch. 3 (reviewing) in full;
D. Yao, *Rebuttal How-To* (CACM 2024); the PACMPL/ACM reviewer policy pages (blocked at retrieval).
