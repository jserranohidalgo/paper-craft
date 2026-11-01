---
id: widom-tips-technical-papers
type: source
title: "Tips for Writing Technical Papers"
authors: [Jennifer Widom]
year: 2006
published_in: "web page (notes from a Stanford InfoLab lunch talk, 27 Jan 2006; lightly revised Dec 2009; reprised Oct 2012)"
url: https://cs.stanford.edu/people/widom/paper-writing.html
access: open
fidelity: full-text
retrieved: 2026-11-01
topics: [title, abstract, introduction, contributions, structure, related-work, examples, evaluation, prose, figures, process, venue-norms]
---
# Tips for Writing Technical Papers — Jennifer Widom, 2006

> Source note: the whole page was read (about 1,950 words). It is dated "January 2006". It is the notes of a talk at
> the Stanford InfoLab Friday lunch on 1/27/06, "with a few (not many) revisions" when reprised on 12/4/09 and none
> for 10/19/12. Locators are the page's section headings. Its running example is a fictitious "external multipass
> merge-sort" algorithm, which reflects Widom's database/systems background.

## Gist
A compact checklist that walks through a paper section by section: title, abstract, introduction, related work, body,
experiments, conclusions, future work, acknowledgements, citations, appendices, small-scale grammar, mechanics, and
version management. Its best-known piece is the "Stanford InfoLab's patented five-point structure" for introductions:
What is the problem? Why is it interesting and important? Why is it hard? Why hasn't it been solved before? What are
the key components of my approach and results? It ends with a bulleted "Summary of Contributions" that points to
sections. Two body guidelines go with it. A clear new contribution must be articulated by page 3. Every section tells
a linear story. The page is worth reading because it is short and opinionated, and nearly every item can be checked
mechanically. It is also pragmatic where Peyton Jones is dogmatic: related work may go at the beginning or the end,
depending on the paper.

## Key advice
1. **Choose a title length deliberately; a catchy name can help.** Long and descriptive, short and sweet, or the
   middle ground with "a cute name that sticks in people's minds" ("Floosh: A Linear-Time Algorithm for Approximate
   External Sort"). (Paper Title)
2. **Abstract = problem, approach and solution, main contributions; little background.** Be factual but
   comprehensive, and don't repeat the abstract word for word later in the paper. (The Abstract)
3. **The introduction decides the review.** A referee has probably made an initial decision by the end of the
   introduction and reads the rest looking for evidence to support it. (The Introduction)
4. **Use five paragraphs that answer five questions.** What is the problem? Why is it interesting and important? Why
   is it hard (why do naive approaches fail)? Why hasn't it been solved before, or what is wrong with previous
   solutions and how does mine differ? What are the key components of my approach and results, including specific
   limitations? (The Introduction)
5. **End the introduction with a bulleted "Summary of Contributions" that names sections.** This doubles as the
   outline of the rest of the paper, "saving space and eliminating redundancy". (The Introduction)
6. **Place related work by a rule, not by habit.** Put it at the beginning if it can be short yet detailed enough, or
   if you must take "a strong defensive stance" right away. Put it at the end if it can be summarised quickly early
   on, or if a proper comparison needs the paper's technical content. (Related Work)
7. **A clear new important contribution by page 3.** That is, a quarter of the way through the paper. (The Body,
   Guideline #1)
8. **Every section tells a linear story, the story of the results and not of how you got them.** There should be no
   significant interruptions; move them to the appendix. (The Body, Guideline #2)
9. **Use a running example, a concise Preliminaries section and top-down content.** Preliminaries set up notation
   and terminology that is not part of the contribution, and mark material that is not original. Content should be
   presented top-down so readers can see where it is going and skip ahead. (The Body)
10. **Be honest about experiments.** Experiments that are "hokey" or meaningless, and experiments crafted to show the work in its best light
    are common. Decide what to measure (running time, sensitivity, scalability) and what to show (absolute
    performance, and performance relative to naive approaches, previous approaches and your own variants).
    (Performance Experiments)
11. **The conclusion is short and must not repeat the abstract or introduction.** Where possible, make the original
    claims more concrete, e.g. with quantitative results. (The Conclusions)
12. **Future work matters; bullet it, and say what you are already doing.** Saying so "serves to mark your
    territory". (Future Work)
13. **Acknowledge generously; when in doubt, include them.** (The Acknowledgements)
14. **Make citations complete and consistent.** Don't paste random BibTeX entries from the web. Check every entry.
    (Citations)
15. **Appendices: random-access substantiation only.** Nothing needed to understand the contributions goes in an
    appendix. Everything most readers would not care about does. (Appendices)
16. **Define every "variable" before use, and only once.** Group global definitions in the Preliminaries and give
    other definitions just before first use. (Grammar and Small-Scale Presentation Issues)
17. **Small-scale bans.** No "etc." unless the remaining items are obvious. Never say "for various reasons"; give the
    reasons. No nonreferential "this/that/it" (Ullman). Italics only for definitions or quotes, not emphasis (Gries).
    Use "that" for defining clauses and "which" for nondefining ones. (Grammar and Small-Scale Presentation Issues)
18. **Mechanics.** Always spell-check. Floats go at the top of a page or column, on the same page as their first
    reference or the next. Fonts in figures should be about the size of the body text. Print the paper once before
    submitting. (Mechanics)
19. **Manage versions.** The full version should be the conference version plus appendices, and should overwrite all
    previous public versions. Never post a merely submitted paper with a conference copyright notice, and never cite
    "submitted to conference X". (Versions and Distribution)

## Checks a reviewer/author can apply
- Does the introduction answer, in order, all five questions: what is the problem, why it matters, why it is hard,
  why previous work hasn't solved it, and what the key components of the approach and its limitations are?
- Does the introduction end with a bulleted summary of contributions, each naming the section where it is found?
- Is a clear, new, important technical contribution stated by page 3 (a quarter of the way into the paper)?
- Is the placement of related work justified (early only if short or defensively necessary; otherwise late)?
- Does the abstract state problem, approach/solution and contributions, with little background, and is its wording
  absent from the body?
- Is there a running example, and is non-original background confined to a concise Preliminaries section?
- Is every term and notation defined before first use, and defined exactly once?
- Can the paper be understood without its appendices?
- Does the conclusion avoid restating the abstract/introduction, and does it sharpen the claims?
- Are there no instances of "etc." with non-obvious continuations, "for various reasons", or a dangling "this"?
- Is every figure/table on the page of its first reference (or the next), with figure fonts close to body size?
- Is the bibliography complete and consistent (no raw copy-pasted BibTeX)?

## Notable quotes
- "By the time a referee has finished the Introduction, they've probably made an initial decision about whether to
  accept or reject the paper -- they'll read the rest of the paper looking for evidence to support their decision."
  (The Introduction)
- "A clear new important technical contribution should have been articulated by the time the reader finishes page 3
  (i.e., a quarter of the way through the paper)." (The Body, Guideline #1)
- "Every section of the paper should tell a story." (The Body, Guideline #2)
- "Appendices should not contain any material necessary for understanding the contributions of the paper."
  (Appendices)
- "Just like a program, all "variables" (terminology and notation) in the paper should be defined before being used,
  and should be defined only once." (Grammar and Small-Scale Presentation Issues)
- "Never say "for various reasons"." (Grammar and Small-Scale Presentation Issues)

## Relevance to PL / functional-programming papers (ICFP)
- **The five questions transfer well.** For a paper on, say, a functor-based testing technique: what is the problem
  (a property hard to state or test)? Why does it matter? Why is it hard (why naive generators or encodings fail)? Why
  hasn't previous work (QuickCheck variants, the standard coalgebraic treatments) solved it? What is the key idea?
  "Why is it hard?" is the question PL introductions most often skip.
- **"Contribution by page 3" scales.** Widom assumes about 12 pages. For a 25-page PACMPL paper ([[icfp]]) the
  quarter-way mark is about page 6, but reviewers still expect the key idea on page 1–2, so the stricter reading is
  safer.
- **"Define once, before use, like a program variable"** is natural for typed-FP authors and checkable by tooling: no
  notation used before it is introduced, and no symbol overloaded.
- **Appendix rule.** ICFP allows an optional appendix outside the page limit ([[icfp]]). Widom's rule (nothing
  essential to the contributions in an appendix) is exactly the line reviewers enforce. Proof details can go there;
  the statements of theorems cannot.
- **Less applicable.** The "Performance Experiments" section reflects database systems. Many ICFP papers have no
  experiments, and their evidence is proofs, mechanisations and case studies. The "Future work marks your territory"
  advice is culture-specific. "Italics are not for emphasis" conflicts with Peyton Jones's use of italics for visual
  structure.

## Related
- [[peyton-jones-great-research-paper]] — same bulleted contributions with section pointers. SPJ's intro is just problem
  plus contributions, and he insists related work goes last, where Widom allows it first.
- [[ernst-how-to-write-technical-paper]] — Ernst's "important, hard, solved" triad overlaps Widom's five questions;
  also defers related work unless the work is a small variation.
- [[heilmeier-catechism]] — "what is the problem / why hasn't it been done / what's new" echoes the five questions.
- [[dreyer-papers-people-can-read]] — Context–Gap–Innovation is a compressed form of the five questions.
- [[shaw-writing-good-se-research-papers]] — explicit research question and result types, cf. "what is the problem".
- [[zobel-writing-for-computer-science]] — book-length version of the same section-by-section craft.
- [[icfp]] — page limits and appendix policy.
