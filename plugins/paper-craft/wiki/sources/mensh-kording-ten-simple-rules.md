---
id: mensh-kording-ten-simple-rules
type: source
title: "Ten simple rules for structuring papers"
authors: [Brett Mensh, Konrad Kording]
year: 2017
published_in: "PLoS Computational Biology 13(9): e1005619 (Editorial), published 28 September 2017"
doi: 10.1371/journal.pcbi.1005619
url: https://doi.org/10.1371/journal.pcbi.1005619
access: open
fidelity: full-text
retrieved: 2026-11-01
topics: [structure, title, abstract, introduction, contributions, related-work, figures, revision, process]
---
# Ten simple rules for structuring papers — Brett Mensh & Konrad Kording, 2017

The text was read in full from the publisher's open-access PDF (CC BY). Locators are the PDF page
numbers (1/9 to 9/9) and the rule number.

## Gist
Short, compact advice on the *anatomy* of a paper, based on how readers take in information. Rules
1–4 are principles for every part of a paper: one central contribution carried by the title, writing
for naive readers, the context–content–conclusion (C-C-C) scheme at every scale, and logical flow
without zig-zag. Rules 5–8 say how the abstract, introduction, results and discussion each apply
C-C-C. Rules 9–10 cover process: spend time on the title, abstract, figures and outline, and iterate
with feedback. Table 1 gives a symptom for each rule ("Readers cannot give 1-sentence summary"). That
makes the paper unusually easy to turn into reviewer checks. Word choice and grammar are deliberately
out of scope.

## Key advice
1. **Focus on one central contribution and carry it in the title (Rule of One).** Success means readers
   can still describe the main contribution a year later. Papers with several contributions convince
   less on each. The title is the most-read element, and thinking about it early helps focus the work
   itself. A "multifaceted" single contribution is fine if something ties the facets together (Rule 1, p.2).
2. **Write for naive human readers.** You are the worst judge of your own clarity. Define technical
   terms, avoid abbreviations and acronyms, and keep few "loose threads" open given working-memory
   limits (Rule 2, p.2).
3. **Use context–content–conclusion at every scale.** For the paper: introduction / results /
   discussion. For a paragraph: first sentence gives context or topic, the body gives new content, the
   last sentence gives the conclusion to remember. This structure answers "Why was I told that?" and
   "So what?". Do not structure by chronology (Rule 3, p.3).
4. **Avoid zig-zag and use parallelism.** Cover each subject in one place; only the central idea comes
   back several times. Express parallel points in parallel form, and do not use a synonym for a concept
   already named (Rule 4, pp.3–4).
5. **Tell a complete story in the abstract.** Context narrows from the broad field to the specific gap
   and why it matters. Then "Here we" gives the approach and a summary of the results. Then a
   conclusion answers the gap question and states the broader significance. The most common mistake is
   presenting results before the reader can understand them (Rule 5, p.4).
6. **In the introduction, communicate why the paper matters as a progression of gaps.** Paragraphs
   move from field gap to subfield gap to the specific gap this paper fills, each one context → knowns
   → critical unknown. No broad literature review beyond the motivation. The last paragraph summarises
   the results that fill the gap (Rule 6, pp.4, 6).
7. **Deliver the results as a sequence of declarative statements that build the central claim.**
   Sketch the logical structure. Turn it into claim-stating subsection headers and figure titles. Begin
   each paragraph with the question it answers and end it with the answer, so a reader can find and
   check any conclusion. The first results paragraph summarises the approach (Rule 7, pp.6–7).
8. **In the discussion, say how the gap was filled, the limitations, and the relevance to the field.**
   First paragraph: the main findings. Middle paragraphs: weaknesses or strengths, assessed against the
   literature. Last: how the paper moves the field forward (Rule 8, p.7).
9. **Spend time where readers look: title, abstract, figures and outline.** Methods are read least.
   Outline with one informal sentence per planned paragraph, and check each paragraph's role at the
   outline stage before polishing wording (Rule 9, p.7).
10. **Get feedback and be willing to rewrite whole paragraphs.** If you cannot describe the outline
    to a colleague in a few minutes, distil it further. Vague, unenthusiastic reviews mean readers
    missed the big picture. Very specific feedback points to weak logic inside a paragraph
    (Rule 10, p.8; Table 1, p.8).

## Checks a reviewer/author can apply
- Can a reader give a one-sentence summary of the paper's single central contribution, and does the
  title state it?
- If there are several contributions, does the paper say explicitly what unifies them into one story?
- Are all technical terms defined before use, and are acronyms and abbreviations kept to a minimum?
- Does each paragraph open with context, put its content in the middle, and close with a conclusion
  sentence a reader would remember?
- Is each subject treated in one place (no zig-zag), and is one word used consistently for each
  concept?
- Does the abstract follow broad context → specific gap → "here we" approach → results → answer to
  the gap → broader significance, without results appearing before the gap is stated?
- Does the introduction narrow down to an explicitly stated gap, and does its last paragraph summarise
  how the paper fills it? Does it avoid a literature survey unrelated to the gap?
- Are the results (or technical-development) subsection headers declarative claims that, read in
  order, form the argument for the central contribution?
- Does each results paragraph state the question it answers at the start and the answer at the end?
- Do figure titles state a conclusion, with the legend explaining how it was obtained?
- Does the discussion address limitations against the literature and state how the work advances the
  field?
- Has the paper been read by test readers who did not work on it?

## Notable quotes
- "Focus on a single message; papers that simultaneously focus on multiple contributions tend to be less convincing about each and are therefore less memorable." (Rule 1, p.2)
- "Because you are the world's leading expert at exactly what you are doing, you are also the world's least qualified person to judge your writing from the perspective of the naïve reader." (Rule 2, p.2)
- "Resist the temptation to use a different word to refer to the same concept—doing so makes readers wonder if the second word has a slightly different meaning." (Rule 4, pp.3–4)
- "The abstract is, for most readers, the only part of the paper that will be read." (Rule 5, p.4)
- "The introduction should not contain a broad literature review beyond the motivation of the paper." (Rule 6, p.6)
- "The result of each paragraph is a logical statement, and paragraphs farther down in the text rely on the logical conclusions of previous paragraphs, much as theorems are built in mathematical literature." (Rule 7, p.7)

## Relevance to PL / functional-programming papers (ICFP)
- **Rules 1–6 and 9–10 apply almost unchanged.** The Rule of One is a good check for ICFP papers
  that pile up several encodings, a library and a case study: what is the *one* idea (e.g. "effect
  handlers are folds over a free monad, so ... ")?
- **The introduction's gap progression** fits the ICFP introduction pattern: the general problem, the
  limits of existing abstractions, the specific missing piece, then "In this paper we ..." with the
  contributions. ICFP introductions usually add an explicit bulleted contributions list with forward
  references (see [[peyton-jones-great-research-paper]]), which Mensh–Kording do not require but which
  fits their last-paragraph rule.
- **Rule 7 maps onto the technical development of a PL paper.** Its own analogy is that paragraphs
  build "much as theorems are built in mathematical literature". Subsection headers should be claims
  ("Algebras for the signature functor form a category"), and definitions, lemmas and theorems should
  appear in dependency order.
- **The "Results" and "Discussion" labels** need translating. In PL the results are the definitions,
  theorems, implementation and examples, and the discussion is usually "Related Work" plus
  "Limitations / Future Work". The "no broad literature review in the introduction" rule matches the
  PL habit of a separate related-work section, often near the end.
- **Figures**, in the sense of data plots, matter less in theory-heavy PL papers. The equivalents are
  inference-rule figures, code listings and commuting diagrams. The advice that a figure's title states
  its conclusion applies to captions of code and rule figures.
- **Does not apply directly:** the biology examples, and the assumption that methods are a separate,
  rarely read section.

## Related
- [[gopen-swan-science-of-scientific-writing]] — the sentence-level basis for C-C-C (context first,
  emphasis at the end), cited as ref. 17
- [[whitesides-writing-a-paper]] — the same outline-first process, claim-stating headings and
  rejection of chronological order
- [[heilmeier-catechism]] — the abstract and introduction structure (gap, approach, significance) answers its first four questions
- [[peyton-jones-great-research-paper]] — single "ping" idea and contributions-first introduction; closely parallel to Rule 1 and Rule 6
- [[widom-tips-technical-papers]] — question list for the introduction that matches the gap structure
- [[shaw-writing-good-se-research-papers]] — another view of how a paper's claim must be supported
