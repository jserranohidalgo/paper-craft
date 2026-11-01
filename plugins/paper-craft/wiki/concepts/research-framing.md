---
id: research-framing
type: concept
title: "Research framing: one idea, stated as a refutable claim"
updated: 2026-11-01
sources: [peyton-jones-great-research-paper, mensh-kording-ten-simple-rules, heilmeier-catechism, shaw-writing-good-se-research-papers, beck-oopsla-paper-accepted, ernst-how-to-write-technical-paper, patterson-bad-career, zobel-writing-for-computer-science, halmos-how-to-write-mathematics]
---
# Research framing: one idea, stated as a refutable claim

## Consensus
Every source agrees that a paper is organised around **one central idea**, and that this idea should be
stated explicitly as a claim the reader could check and, in principle, refute. Most writing problems are
really framing problems. If the authors cannot say what the one idea is, no amount of polish will save the
paper.

## Guidance
1. **Exactly one idea per paper.** The sources name it in different ways:
   - Peyton Jones calls it the "ping", "a re-usable insight, useful to the reader" [[peyton-jones-great-research-paper]];
   - Mensh–Kording's "Rule of One" asks that readers can still describe it a year later [[mensh-kording-ten-simple-rules]];
   - Shaw allows one main idea per conference paper [[shaw-writing-good-se-research-papers]];
   - Cook prefers one thoroughly discussed idea to a set of unfocused ones [[beck-oopsla-paper-accepted]];
   - Halmos asks that the subject be stated in one sentence [[halmos-how-to-write-mathematics]].

   If there are several ideas, write several papers (Peyton Jones), or say explicitly what unifies them
   (Mensh–Kording).
2. **Say it out loud.** Use sentences like "The main idea of this paper is …" [[peyton-jones-great-research-paper]].
   Beck's "startling sentence" is the most important thing you did, phrased so that it can be proven wrong,
   e.g. "network garbage collection is fast and easy" [[beck-oopsla-paper-accepted]].
3. **Frame the idea as a gap that is filled.** The Heilmeier questions give the frame
   [[heilmeier-catechism]]:
   - What are you trying to do, with no jargon?
   - How is it done today, and what are its limits?
   - What is new, and why will it work?
   - Who cares?

   Ernst asks for the same four points: the problem is important, it is hard, you solved it, and the
   solution is novel [[ernst-how-to-write-technical-paper]]. Shaw's three questions say the same:
   what is the contribution, what is the new result, and why should we believe it
   [[shaw-writing-good-se-research-papers]].
4. **Classify the result honestly.** Shaw's result types are procedure or technique, qualitative model,
   analytic model, notation or tool, specific solution, and report. Say exactly what is new: the idea, the
   application, the implementation or the analysis. A new notation needs a semantics and an argument for why
   it beats the old one [[shaw-writing-good-se-research-papers]].
5. **Use verbs of achievement, not of effort.** Write "we prove", "we show", "we derive", not "we study" or
   "we explore" [[shaw-writing-good-se-research-papers]], [[peyton-jones-great-research-paper]] (refutable
   contributions).
6. **Theory for its own sake is not enough.** Say what the X-theoretic account gives that earlier ones did
   not, and test it on a real example [[beck-oopsla-paper-accepted]] (Cook). Zobel puts it this way: an
   algorithm, or construction, is uninteresting until it is shown to solve a problem
   [[zobel-writing-for-computer-science]].
7. **Make claims that can be wrong.** Patterson: if you can't be proven wrong you can't prove you're right
   [[patterson-bad-career]]. Zobel frames the paper as an argument for a hypothesis, made with evidence
   [[zobel-writing-for-computer-science]].
8. **The best ideas are obvious in hindsight.** "Anyone could have thought of that" is praise, not a reason
   to reject [[patterson-bad-career]].

## ICFP notes
- The ICFP call asks each paper to explain its contributions "in both general and technical terms",
  clearly identifying "what has been accomplished", "why it is significant", and how it compares with
  previous work [[icfp]]. That is Heilmeier Q1–Q4 in venue language.
- Papers with a categorical flavour are especially prone to Cook's trap. "A coalgebraic account of X" must
  say what the account lets us *do* or *prove* that we could not before.
- Pearls are the exception to the "research claim" frame. Their one idea is an insight or an elegant
  derivation. See [[paper-genres]] and [[bird-how-to-write-functional-pearl]].

## Checks
- Can the authors state the paper's one idea in a single sentence, and does the paper contain that sentence?
- Is the main claim refutable, and does an achievement verb carry it?
- Are Heilmeier Q1–Q4 answered in the abstract and introduction, in plain words?
- Is the result's type (technique, model, notation, tool…) clear, and what exactly is new about it?
- If the paper is an "X-theoretic account", does it show a payoff on a real example?

## Related
[[introduction-and-contributions]] · [[claims-and-evidence]] · [[paper-genres]] · [[disagreements]]
