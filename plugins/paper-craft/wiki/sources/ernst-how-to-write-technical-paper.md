---
id: ernst-how-to-write-technical-paper
type: source
title: "How to write a technical paper or a research paper"
authors: [Michael Ernst]
year: 2005
published_in: "web page, University of Washington (April 2005; last updated July 1, 2024)"
url: https://homes.cs.washington.edu/~mernst/advice/write-technical-paper.html
access: open
fidelity: full-text
retrieved: 2026-11-01
topics: [research-framing, structure, abstract, introduction, contributions, examples, related-work, evaluation, prose, figures, revision, reviewing, rebuttal, process]
---
# How to write a technical paper or a research paper — Michael Ernst, 2005 (updated 2024)

> Source note: the whole page was read (about 9,000 words). It is dated "April, 2005" and "Last updated: July 1,
> 2024", so year 2005 is the first version and the content reflects the 2024 revision. Locators are the page's
> section headings. Ernst works in software engineering and programming languages (program analysis, type systems,
> testing), so several examples are empirical (measurements, precision). The page ends by reproducing Norman
> Ramsey's table of principles and practices.

## Gist
A long, practical, opinionated page from a PL/SE researcher. It goes beyond the paper itself into process
(overcoming writer's block, outlining, sequential feedback, reproducible build of the paper), submission strategy
(when *not* to submit) and the author response. The paper's goal is "to change people's behavior". Every paper must
convince readers of three points: the problem is important, the problem is hard, and you have solved it, together
with novelty. Everything that does not support the main point is cut. Its strongest structural advice: give away the
punchline early (a paper is not a mystery novel), state the point before supporting it at every scale, put the best
approach first, and flag strawmen up front. It also has detailed, checkable rules on wording (no "clearly",
"obviously"; no "elegant variation"; singular over plural; tense; serial comma), figures and captions, code
examples, naming, numbers and precision, and related work. It is the best source in the set for the *rebuttal*
(author response) and for handling rejection.

## Key advice
1. **Know your message: the problem is important, it is hard, and you solved it, plus novelty.** Determine your
   thesis and the audience's background, and focus the paper around that. Explain why nobody thought of the approach
   before, or why they would have rejected it. (Know your message, and stay on message)
2. **For every point, give the *what* and the *why*.** Saying how an algorithm works is not enough; say why it
   works that way. For a figure, say what is significant in it. (Know your message)
3. **Cut every detail that doesn't support the main point, however true.** Don't write a chronological narrative of
   what you tried, and don't allocate space by time spent. (Which details to include)
4. **Best approach first; flag strawmen up front.** Discuss failed alternatives briefly, after the successful one,
   and draw a lesson from them. Never present a technique and only later reveal that it is flawed ("leading the
   reader down the garden path"). An imperfect first version is fine if it is labelled and the full solution directly
   modifies it. (Which details to include)
5. **Give away the punchline; state the point before supporting it.** Do this at the level of the paper, the section
   and the paragraph. An abstract should state the result ("Male beekeepers are 25% more likely to be bald...") rather
   than the topic ("We evaluated the relationship between..."). (Make the organization and results clear)
6. **Give each section a mini-introduction (signposts).** A paragraph for the whole paper and a sentence for a
   subsection, saying what is in each part and how the parts relate. (Make the organization and results clear)
7. **Write the abstract and introduction early, then revise them.** They frame the paper, and Ernst notes that "writing the abstract first
   will make writing the paper faster." Frame the problem and motivation before the technical approach, and for an
   algorithm, state the output and the key idea before the steps. (Make the organization and results clear)
8. **Beat writer's block.** Start verbally, outline down to topic sentences, take stream-of-consciousness notes in
   keywords, divide and conquer, and reuse progress reports. Be willing to delete. (Getting started)
9. **Be brief: prune top-down.** Ask of each section, paragraph, sentence and word whether it has a single point that
   serves its parent, and delete or rewrite it if not. Repeat several times. (Brevity)
10. **Style rules.** No passive voice. Don't use "we" to mean "the author and the reader" or for what a program does ("This
    section discusses...", not "In this section, we discuss..."). Don't anthropomorphise programs. No puffery,
    superlatives or overuse of "novel". No "clearly", "easily", "obviously" or "trivially". Singular over plural. Past tense
    for experiments and present tense for the paper itself. Avoid gratuitous future tense. "previous work", not
    "existing work". Serial comma. Hyphenate compound adjectives. Don't use "since/as" for "because" or "if" for
    "whether". (Writing style)
11. **Figures stand alone with multi-sentence captions.** The caption says what the figure shows or what conclusion
    to draw, not "The Foobar technique". Call every float a figure and number them sequentially. Use pictorial
    elements consistently, with a legend. Put figures at the top of the page and use vector graphics. Don't repeat
    the figure's numbers in the text. (Figures)
12. **Use examples, ideally one running example.** It amortises the cost of explanation, even though it is harder to
    find. (Figures)
13. **Code examples should be real or close to real; never foo/bar.** Made-up examples are harder to understand and
    suggest the technique has no real use. Highlight important parts (e.g. procedure names), not keywords. (Computer
    program source code)
14. **Name every concept descriptively and use names consistently.** No "approach 1" or "our approach", and as few
    acronyms as possible. Name by what something does, not how. No "elegant variation" (program/library/component/
    system). Never one term for several concepts. Announce the size of lists ("There are four reasons..."). Don't use
    "bug"; say fault, error or failure. (Naming)
15. **Report numbers honestly.** Don't report more digits than the measurement supports or the message needs, and use
    a consistent number of digits. Distinguish relative from absolute changes ("percentage points" vs. "%"). Avoid "3
    times faster" and "2 times fewer". (Numbers and measurements)
16. **Automate the paper build.** One command should regenerate data, tables and PDF, so results stay reproducible.
    (Processing data)
17. **Related work compares; it is not a list.** For each piece of work, give its key idea, how the works fit
    together and how yours differs. Usually put it at the end, because at the start it makes your work look
    derivative, unless your work *is* a small variation. Defer detailed limitations too, but mention them early.
    (Related work)
18. **Get feedback early and sequentially.** Ask one reader, revise, then ask the next. Misunderstanding is at least
    partly the author's fault. Mark unfinished parts in the document itself. Outline in one sentence per section,
    per subsection and per paragraph, and get feedback on the outline. (Feedback)
19. **Don't submit too early.** Submit only if you are proud to have your name on the work as it stands, and not if
    you know of significant criticisms. Bad reasons to submit: to get feedback, to pad the CV ("least publishable
    unit"), to roll the dice, or because you are tired of the paper. A resubmission is harder to get accepted than the
    same paper would have been the first time. (When to submit your paper for publication)
20. **Author response: arm your champion, don't rebut.** Cool off first. Answer every point privately, then summarise
    about 5 key concerns. Organise thematically (not by reviewer), most important first, with a short context heading
    per paragraph. Don't mention reviewer numbers. Admit errors forthrightly, and be civil and thankful. (Responding
    to conference reviews)
21. **Treat rejection as feedback.** If a reviewer didn't understand something, the fault almost always lies with the
    writing. Look past the explicit comments to the underlying issues. (Rejection)

## Checks a reviewer/author can apply
- Does the paper make explicit that the problem is important, that it is hard (why obvious approaches fail), that it
  is solved, and that the solution is novel?
- Does the abstract state the actual result or punchline, not just the topic investigated?
- Does each section and paragraph state its point before the supporting detail, and does each section open with a
  short signpost?
- Is any strawman or inferior approach labelled as such *before* it is presented, and does the best approach come
  first?
- Is the paper free of a chronological narrative of everything the authors tried?
- Does every explanation of a technique say *why* it works this way, not only *how*?
- Are "clearly", "obviously", "trivially" and "easily", and superlatives and "novel" puffery, absent?
- Does "we" refer only to the authors' own actions (not to the reader, the paper, or what a program does)?
- Does every figure have a caption that says what to conclude from it, and does the text avoid repeating the figure's
  numbers?
- Are code examples realistic (no `foo`/`bar`), with highlighting on what matters rather than on keywords?
- Is each concept named descriptively ("approach 1" never appears) and named the same way throughout?
- Do reported numbers have justified and consistent precision, with relative and absolute differences kept apart?
- Does related work compare each piece of prior work with this paper, rather than listing papers?
- Are limitations mentioned early, even if discussed in detail later?
- (Rebuttal) Is the response organised by theme and importance, with context for each point, no reviewer numbers,
  errors admitted, and a civil tone?

## Notable quotes
- "The goal of writing a paper is to change people's behavior" (Know your message, and stay on message)
- "Whenever you introduce a strawman or an inferior approach, say so upfront." (Which details to include)
- "A technical paper is not a joke or a mystery novel." (Make the organization and results clear)
- "If you can't think of a good name, then quite likely you don't really understand the concept." (Naming)
- "When readers misunderstand the paper, that is always at least partly the author's fault!" (Feedback)
- "Your paper will only be accepted if there is a champion for the paper: someone who is excited about it and will
  try to convince the rest of the committee to accept the paper." (Responding to conference reviews)

## Relevance to PL / functional-programming papers (ICFP)
- **Strong fit:** best approach first and strawmen flagged (common in papers that build a construction through
  failed attempts), what *and* why, naming (no elegant variation between "functor", "type constructor" and
  "container"), "If you can't think of a good name...", running examples, and captions that state the conclusion of a
  typing-rule figure or diagram.
- **The ban on "clearly", "obviously" and "trivially"** applies directly to proofs and calculational derivations, where such words often
  hide the missing step (see [[lamport-21st-century-proof]]).
- **Author response.** ICFP has an author-response phase ([[icfp]]). Ernst's thematic, champion-oriented format is
  directly usable by a rebuttal skill.
- **Conflicts with PL conventions.**
  - "Never use synthetic examples such as procedures or variables named foo or bar" fits tool and analysis papers.
    Functional pearls and type-theory papers legitimately use small abstract examples (`Maybe`, `List`, a toy
    expression language). The transferable rule is *meaningful* names, not *real-world* code.
  - The ban on "we" for the author and reader together conflicts with the calculational and proof style common at ICFP
    ("we now show that...", "we calculate") and with Peyton Jones's "We can see that...".
- **Less applicable.** The numbers-and-measurements rules and the past-tense rule for experiments matter only for ICFP papers with
  empirical evaluation (performance, case studies). See the SIGPLAN empirical-evaluation checklist on [[icfp]].

## Related
- [[peyton-jones-great-research-paper]] — agrees on related work late, examples, no journey narrative and gratitude to
  reviewers; disagrees on "we" (SPJ's active voice uses an inclusive "we").
- [[widom-tips-technical-papers]] — Widom's five intro questions overlap Ernst's important/hard/solved/novel; both allow
  early related work in specific cases.
- [[ramsey-technical-writing-two-hours]] — Ernst reproduces Ramsey's principles and practices; shared
  singular-over-plural and consistent-naming rules.
- [[heilmeier-catechism]] — "what is new, why will it succeed" framing behind important/hard/solved.
- [[gopen-swan-science-of-scientific-writing]] — the reader-expectation basis for "state the point first".
- [[patterson-bad-career]] — satirical counterpart on publishing strategy (least publishable units).
- [[lamport-21st-century-proof]] — "obviously"/"clearly" hide gaps in proofs.
- [[zobel-writing-for-computer-science]] — book-length treatment of the same craft topics (style, figures, numbers).
- [[icfp]] — author response and empirical-evaluation norms.
