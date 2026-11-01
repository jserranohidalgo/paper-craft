---
id: introduction-and-contributions
type: concept
title: "Introduction and contributions"
updated: 2026-11-01
sources: [peyton-jones-great-research-paper, widom-tips-technical-papers, dreyer-papers-people-can-read, mensh-kording-ten-simple-rules, heilmeier-catechism, ernst-how-to-write-technical-paper, whitesides-writing-a-paper, beck-oopsla-paper-accepted, shaw-writing-good-se-research-papers]
---
# Introduction and contributions

## Consensus
**The introduction decides the review.** By its end the referee has probably made an initial decision and
reads the rest looking for evidence to support it [[widom-tips-technical-papers]]. It must:
- establish the problem and why it matters;
- say why the problem is hard or unsolved;
- give the key idea;
- end with an **explicit, bulleted list of refutable contributions**, each pointing to the section that
  substantiates it.

## Guidance
1. **Content.** The sources ask for overlapping things:
   - Widom's five paragraphs: what is the problem; why it is interesting and important; why it is hard;
     why it has not been solved before; the key components of the approach, with its limitations
     [[widom-tips-technical-papers]];
   - Heilmeier Q1–Q4 [[heilmeier-catechism]];
   - Ernst: important, hard, solved, novel [[ernst-how-to-write-technical-paper]];
   - Mensh–Kording: a narrowing sequence of gaps, from the field to the subfield to the specific gap this
     paper fills, with the last paragraph summarising how the paper fills it
     [[mensh-kording-ten-simple-rules]];
   - Dreyer: the introduction is an expanded version of a Context–Gap–Innovation abstract
     [[dreyer-papers-people-can-read]].
2. **"Why is it hard?" is the question PL introductions most often skip**
   ([[widom-tips-technical-papers]], ICFP note). Say why the naive encodings or obvious approaches fail.
   Ernst adds: explain why nobody thought of this before, or why they would have rejected it
   [[ernst-how-to-write-technical-paper]].
3. **Open with substance, not generic importance.** Not "Computer programs often have bugs … [1,2]" but
   "Consider this program, which has an interesting bug …" [[peyton-jones-great-research-paper]] ("Molehills
   not mountains"). Whitesides' first sentence states the objective and why it matters
   [[whitesides-writing-a-paper]]. Dreyer warns that opening with code assumes the reader already has the
   context; it "often doesn't" work [[dreyer-papers-people-can-read]]. See [[disagreements]] for how to choose.
4. **Contributions: written first, bulleted, refutable, forward-referenced.**
   - Write the list first, because it drives the paper [[peyton-jones-great-research-paper]].
   - Not "We describe the WizWoz system" but "We prove that the type system is sound, and that type
     checking is decidable (Section 4)" [[peyton-jones-great-research-paper]].
   - End the introduction with a bulleted summary that names sections [[widom-tips-technical-papers]].
   - Use achievement verbs [[shaw-writing-good-se-research-papers]].
   - Every claim made in the introduction must have evidence in the body, reached by a forward reference
     [[peyton-jones-great-research-paper]] slide 24.
5. **Length.** Peyton Jones says one page, problem plus contributions "and that is all". Dreyer's 2022 PACMPL
   budget is 2–4 pages. For a 25-page ICFP paper, aim for roughly 1.5–3 pages.
6. **Mention limitations early**, even if they are discussed in detail later
   [[ernst-how-to-write-technical-paper]], [[widom-tips-technical-papers]] (fifth paragraph).
7. **Tell reviewers what they want to know**: why the work is important, novel, interesting and challenging
   [[dreyer-papers-people-can-read]] (2022). Write for a busy PC member with about 30 seconds to be hooked
   [[beck-oopsla-paper-accepted]].

## Contribution-bullet template (PL)
> - We define *X*, a … that … (Section 3).
> - We prove that *X* is sound/adequate/… with respect to … ; the proof is mechanised in Agda (Section 4, supplementary material).
> - We show that *X* subsumes/simplifies *Y* by re-deriving *A*, *B* and *C* (Section 5).
> - We implement *X* as a Haskell library and use it to … (Section 6).

Each bullet should be a theorem, an artefact or a demonstrated capability, with a section reference.
Avoid "we study", "we explore", "we discuss".

## Checks
- Does the introduction state the problem, why it matters, why it is hard, why prior work falls short, and the key idea?
- Is there a bulleted contributions list in which each item is refutable and forward-references its evidence?
- Does every forward reference land on a section that actually delivers the claim?
- Does the first paragraph avoid generic importance claims padded with citations?
- If the introduction opens with code, does the reader already have the context to see why it matters?
- Are limitations at least mentioned?
- Is there no "the rest of this paper is organised as follows" paragraph that duplicates the contributions list?

## Related
[[research-framing]] · [[title-and-abstract]] · [[examples-and-key-ideas]] · [[claims-and-evidence]]
