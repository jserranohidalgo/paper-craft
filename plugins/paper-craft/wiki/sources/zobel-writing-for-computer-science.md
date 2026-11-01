---
id: zobel-writing-for-computer-science
type: source
title: "Writing for Computer Science"
authors: [Justin Zobel]
year: 2014
published_in: "book, Springer London, 3rd edition (© 2014; eBook published Feb 2015); 1st ed. 1997, 2nd ed. 2004"
url: https://link.springer.com/book/10.1007/978-1-4471-6639-9
access: book
fidelity: partial
retrieved: 2026-11-01
topics: [research-framing, structure, title, introduction, examples, related-work, evaluation, proofs-and-math, prose, figures, revision, reviewing, process]
---
# Writing for Computer Science — Justin Zobel, 2014 (3rd ed.)

> Source note: this is a paywalled book (xiii + 284 pp.; DOI 10.1007/978-1-4471-6639-9; ISBN 978-1-4471-6638-2
> softcover, 978-1-4471-6639-9 eBook; Springer-Verlag London, © 1997, 2004, 2014). **What was read verbatim:** the
> Springer front matter (pp. i–xiii: the Preface, dated "Melbourne, Australia, September 2014", and the full
> section-level Contents) and the public chapter previews on SpringerLink (the abstract and epigraphs of chapters 1–7,
> 9–11 and 13, plus the endnotes that Springer shows for chapters 4, 5, 6, 9 and 10). **What was not read:** the body
> of every chapter, including the end-of-chapter checklists. So the page is `partial`. Items below marked
> **(secondary)** describe chapter content from its section titles and the previews, not from the text, and should be
> weighted like a `secondary` source. Page numbers come from the printed Contents.

## Gist
The standard textbook on research writing *and* research method for computer science. The Preface says the first
edition "was almost entirely about writing", the second added research methods, and the third expands those again
(hypotheses, evidence, experiments, statistics), adding a chapter on professional writing beyond academia.
It has 17 chapters. Chapters 1–5 cover getting started, reading and reviewing, hypotheses and evidence, and writing a
paper. Chapters 6–8 cover style, style specifics and punctuation. Chapters 9–11 cover mathematics, algorithms, and
graphs/figures/tables. Chapters 12–13 cover other professional writing and editing. Chapters 14–15 cover
experimentation and statistics, and 16–17 presentations and ethics. Nine of the chapters end with a checklist ("Writing Up",
"Editing", "Experimentation"...), and exercises are collected at the end (from p. 267). Zobel admits his perspective
is mostly experimental (information retrieval, algorithms). For an ICFP-oriented plugin the most useful parts are
the chapters on hypotheses and evidence, writing a paper, mathematics and algorithms, and the reviewing material in
chapter 3.

## Key advice
1. **Begin writing early; writing gives a project structure.** "A good principle is to begin early". Shaping the work
   into a write-up gives the project structure "even if the work itself has not yet begun". (ch. 5 abstract, p. 51)
2. **A paper argues for a hypothesis or question with evidence.** Chapter 4 frames research as specific questions
   based on an informal model, stated as a hypothesis. Its sections are Hypotheses, Defending Hypotheses, Forms of
   Evidence, Use of Evidence, and Good and Bad Science. (ch. 4 abstract and contents, pp. 35–49) **(secondary** for
   the detailed criteria)
3. **Scope the paper, tell a story, organise, then draft and revise.** Chapter 5's sections run The Scope of a Paper
   → Telling a Story → Organization → The First Draft → From Draft to Submission → Co-authoring → Theses → Getting
   It Wrong, ending with a "Writing Up" checklist. (ch. 5 contents, pp. 51–73) **(secondary** for content)
4. **Don't tease the reader with withheld results.** Zobel calls the paper that baits interest with "as we show, led
   to surprising insights" without saying what they were "not an endearing style of presentation". (ch. 5, note 2)
5. **Don't motivate easy cases with unsupported promises.** A note warns that papers solving an easy case
   (iteration-free programs) "motivated by hopeful claims" about loops and recursion often never get a follow-up.
   (ch. 5, note 1)
6. **Style means communicating with likely readers, not grammar.** The topics are economy, tone, examples,
   motivation, balance, voice, "the upper hand", obfuscation, analogies, straw men, reference and citation,
   quotation, acknowledgements, grammar and beauty. (ch. 6 abstract and contents, pp. 75–93) **(secondary** for
   content) A note in this chapter warns that motivation must not take over: a two-page digression where "A sentence
   would have been sufficient". (ch. 6, note 1)
7. **Style specifics.** Titles and headings; the opening paragraphs; ambiguity; sentence structure; tense; repetition
   and parallelism; emphasis; definitions; choice of words; qualifiers; jargon; padding; plurals; acronyms. The
   chapter presents these as principles experienced writers follow, not arbitrary rules. (ch. 7 abstract and
   contents, pp. 95–121) **(secondary** for content)
8. **Mathematics must be clear, readable and well-notated.** The sections are Clarity, Theorems, Readability,
   Notation, Ranges and Sequences, Alphabets, Line Breaks, Numbers, Percentages, Units. Badly presented mathematics is
   "unpleasant work" to read. (ch. 9 abstract and contents, pp. 131–143) **(secondary** for content)
9. **An algorithm must be shown to solve a problem, with correctness argued.** Many papers neither make the steps
   clear nor discuss "why the reader should believe that the algorithm is correct". The sections are Presentation,
   Formalisms, Level of Detail, Figures, Notation, Environment of Algorithms, and Asymptotic Cost. (ch. 10 abstract
   and contents, pp. 145–155)
10. **Figures and tables highlight the central results.** Use graphs for trends and relationships and tables for
    regularities. Captions and labels get their own section. (ch. 11 abstract and contents, pp. 157–178)
    **(secondary** for content)
11. **Edit: styling has the most impact on the reader.** The sections are consistency, style and proofreading, with
    an editing checklist. Polishing "does not change the quality of the research", but it is the phase "that has the
    most impact on a reader". (ch. 13 abstract and contents, pp. 191–196)
12. **Read critically and review well.** Chapter 3 covers critical reading, literature reviews, "Contribution",
    "Evaluation of Papers", "Content of Reviews", "Drafting a Review" and "Checking Your Review". It is a ready
    source for a reviewer skill. (ch. 3 contents, pp. 19–33) **(secondary** for content)
13. **Experiments need baselines, persuasive data, robustness and honest statistics.** (ch. 14 contents, pp.
    197–215; ch. 15, pp. 217–236) **(secondary)**
14. **Ethics: plagiarism, self-plagiarism, misrepresentation, authorship.** (ch. 17 contents, pp. 255–264)
    **(secondary)**

## Checks a reviewer/author can apply
(Derived from the chapter structure and previews; the book's own checklists were not read.)
- Can the paper's hypothesis or research question be stated explicitly, and is the evidence offered of a kind that
  could refute it?
- Is the scope of the paper deliberate: one contribution, neither salami-sliced nor overloaded?
- Does the paper avoid teasing (Zobel's example: "the analysis, as we show, led to surprising insights") and state the surprise where it
  is mentioned?
- If only an easy case is solved, is the claimed path to the general case argued, not merely hoped for?
- Is the motivation proportionate (a sentence where a sentence suffices)?
- Are related approaches represented fairly, without straw men?
- For every algorithm: are the steps clear, is correctness argued (proof or convincing reasoning), and is cost
  analysed with a stated cost model?
- For mathematics: is each theorem stated precisely, is notation introduced before use and kept consistent, and is
  the mathematics readable rather than merely correct?
- Do figures and tables carry the central results, with self-explanatory captions and labelled axes?
- Has the paper been edited for consistency (terminology, notation, spelling conventions) and proofread?

## Notable quotes
- "A good principle is to begin early: if it is possible to start writing, then writing should start." (ch. 5
  abstract, p. 51)
- "Style is not about correct use of grammar, but about how well you communicate with likely readers." (ch. 6
  abstract, p. 75)
- "Reading mathematics is difficult work at the best of times, unpleasant work if the mathematics is badly presented,
  and pointless if the mathematics does not make sense." (ch. 9 abstract, p. 131)
- "An algorithm by itself is uninteresting; what is of value is an algorithm that has been shown to solve a problem."
  (ch. 10 abstract, p. 145)
- "Although it does not change the quality of the research, it is this last phase—the styling of the paper—that has
  the most impact on a reader." (ch. 13 abstract, p. 191)
- "My research has involved some theoretical studies, but the bulk of my work has been experimental." (Preface,
  p. vi)

## Relevance to PL / functional-programming papers (ICFP)
- **Bias to note.** Zobel says his examples are mostly experimental (Preface, p. vi), with information retrieval
  and algorithms as the home turf. Chapters 14–15 (experiments, statistics) matter only for ICFP papers with empirical
  evaluation.
- **Directly useful:** chapter 9 (theorems, notation, readability of mathematics) and chapter 10 (presenting algorithms
  with correctness and cost arguments). For papers on functors, coalgebras or type systems, "an algorithm by itself is
  uninteresting" can be read as: a definition or construction by itself is uninteresting, so show what problem it solves and
  why it is right (laws, theorems).
- **Hypotheses and evidence (ch. 4)** gives vocabulary for checking that an ICFP paper's claims are refutable, the
  same demand as Peyton Jones's refutable contributions.
- **Reviewing (ch. 3)** is relevant to a "review as ICFP reviewer" skill: contribution, evaluation of papers and the
  content of a review. Its detailed criteria were not read, so a future ingest should try to obtain that chapter.
- **Not specific to PL venue norms.** Nothing in the visible material addresses pearls, artefacts or PACMPL
  formats.

## Related
- [[peyton-jones-great-research-paper]] — same principle of starting to write early, and refutable claims ~ hypotheses with
  evidence.
- [[ernst-how-to-write-technical-paper]] — overlapping coverage of style, figures, numbers and when to submit.
- [[widom-tips-technical-papers]] — short version of the section-by-section craft.
- [[ramsey-technical-writing-two-hours]] — testable style principles; Zobel's plurals, parallelism and editing
  sections cover similar ground (secondary).
- [[shaw-writing-good-se-research-papers]] — explicit research questions and evidence types, cf. ch. 4.
- [[knuth-mathematical-writing]] — mathematical-writing conventions, cf. ch. 9.
- [[halmos-how-to-write-mathematics]] — exposition of mathematics, cf. ch. 9.
- [[lamport-21st-century-proof]] — rigour of proofs, cf. ch. 9 "Theorems" and ch. 10 correctness.
