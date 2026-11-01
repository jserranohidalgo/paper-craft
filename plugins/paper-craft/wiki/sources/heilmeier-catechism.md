---
id: heilmeier-catechism
type: source
title: "The Heilmeier Catechism"
authors: [George H. Heilmeier]
year: 1975 # approximate: Heilmeier was DARPA director 1975–1977; the DARPA page does not date the catechism
published_in: "web page (DARPA, 'About DARPA' section)"
url: https://www.darpa.mil/about/heilmeier-catechism
access: open
fidelity: full-text
retrieved: 2026-11-01
topics: [research-framing, introduction, contributions, related-work, evaluation, reviewing]
---
# The Heilmeier Catechism — George H. Heilmeier (as published by DARPA)

The source is DARPA's official page, which was read in full. The page is short: an introduction,
the list of eight questions, and a biographical note. A second official URL,
`https://www.darpa.mil/work-with-us/heilmeier-catechism`, also appears in search results and was not
compared. Other versions circulate with 7 or 9 questions (for example ARPA-H's adaptation and
university research-office guides). Their exact wording was not checked, and this page uses only
DARPA's eight. The exact year and original medium of the catechism are not given by DARPA
(unverified). The page says only that Heilmeier ran DARPA in 1975–1977 and developed the catechism
"based on his extensive career in technology R&D".

## Gist
A list of eight plain questions that DARPA says it uses "to assess and think through every proposed
research program": what are you trying to do (with no jargon), how is it done today and what are its
limits, what is new and why will it work, who cares, what are the risks, cost, time, and how will
success be checked. It was written for funding proposals, not papers. It matters here because its
first four questions and its last one are the questions a reviewer asks of a paper's introduction and
evaluation. It works as a short test of whether a paper's framing is complete.

## Key advice
The eight questions, verbatim from the DARPA page ("The Heilmeier Catechism" list):
1. **"What are you trying to do? Articulate your objectives using absolutely no jargon."** The
   objective must be understandable outside the subfield.
2. **"How is it done today, and what are the limits of current practice?"** Name the state of the art
   and its concrete limitation: the gap.
3. **"What is new in your approach and why do you think it will be successful?"** Novelty plus a
   reason to believe it works: the key insight.
4. **"Who cares? If you are successful, what difference will it make?"** Significance and who
   benefits.
5. **"What are the risks?"** What could make it fail, and which assumptions it depends on.
6. **"How much will it cost?"** Specific to proposals.
7. **"How long will it take?"** Specific to proposals.
8. **"What are the mid-term and final “exams” to check for success?"** Objective criteria, decided in
   advance, for whether the claim holds.

Framing note from the page: the catechism exists so that proposers "fully understand the context,
costs, and effort required to execute a given project" (intro paragraph).

## Checks a reviewer/author can apply
- Can the paper's objective be stated in one or two sentences without field-specific jargon, and does
  the abstract or first introduction paragraph do so? (Q1)
- Does the introduction name the current approaches and state a *specific* limitation of them, rather
  than just "existing work is limited"? (Q2)
- Does the paper say what is new *and* give a reason (an insight, a theorem, a design principle) why
  the new approach works? (Q3)
- Is it clear who would use the result and what changes for them if it holds: programmers, language
  designers, proof engineers, compiler writers? (Q4)
- Does the paper state its assumptions, limitations and failure cases openly (e.g. a
  limitations/threats subsection)? (Q5)
- Is there an explicit success criterion, and is it actually checked? For example, a soundness theorem
  proved (or mechanised), a set of case studies the abstraction must handle, or a performance target
  compared with a named baseline. (Q8)
- Could a non-specialist reviewer answer Q1–Q4 after reading only the abstract and introduction?

## Notable quotes
- "At DARPA, we rely on the Heilmeier Catechism to assess and think through every proposed research program." (intro paragraph)
- "What are you trying to do? Articulate your objectives using absolutely no jargon." (Q1)
- "How is it done today, and what are the limits of current practice?" (Q2)
- "What is new in your approach and why do you think it will be successful?" (Q3)
- "Who cares? If you are successful, what difference will it make?" (Q4)
- "What are the mid-term and final “exams” to check for success?" (Q8)

## Relevance to PL / functional-programming papers (ICFP)
- **Q1–Q4 are a skeleton for an ICFP introduction.** Problem in plain words → current practice and its
  limits (e.g. "monad transformers require O(n²) lifting instances") → the new idea and why it works
  (e.g. "a free construction gives the instances for free, by a universal property") → who benefits.
  A paper that cannot answer Q1 without jargon ("we give a coalgebraic semantics ...") often has not
  yet found its motivating problem.
- **Q3's "why do you think it will be successful"** corresponds to the *insight* that PL reviewers look
  for: a reason the construction works, often a theorem or a mathematical structure, not only that it
  works on examples.
- **Q8 is the evaluation question.** For theory papers the "exams" are theorems (soundness,
  adequacy, parametricity results), ideally mechanised. For type-driven development or library
  papers they are case studies and comparisons with existing encodings. For functional pearls
  ([[bird-how-to-write-functional-pearl]]) the exam is often elegance and a correct derivation, so Q8
  applies only loosely.
- **Q5 maps to a limitations section**, which ICFP papers often lack. Reviewers regularly ask "what
  does this not handle?" (non-strictly-positive functors, effects that do not commute, etc.).
- **Does not apply:** Q6 (cost) and Q7 (time) are about funding. Also, the catechism judges a
  *proposed* project, so it says nothing about prose, structure or presentation.

## Related
- [[mensh-kording-ten-simple-rules]] — Rules 5–6 (gap → approach → significance in the abstract and introduction) answer Q1–Q4
- [[peyton-jones-great-research-paper]] — "what is the problem / why is it interesting / what is your idea" covers similar ground for papers
- [[widom-tips-technical-papers]] — the closest paper-level analogue: a fixed list of questions the introduction must answer
- [[shaw-writing-good-se-research-papers]] — what kinds of evidence validate a research claim (the "exams" of Q8)
- [[whitesides-writing-a-paper]] — his introduction checklist (objective, why important, background) matches Q1–Q4
- [[patterson-bad-career]] — research-strategy advice from the same systems/engineering culture
