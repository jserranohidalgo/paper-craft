---
id: shaw-writing-good-se-research-papers
type: source
title: "Writing Good Software Engineering Research Papers: Minitutorial"
authors: [Mary Shaw]
year: 2003
published_in: "Proceedings of the 25th International Conference on Software Engineering (ICSE 2003), IEEE Computer Society, pp. 726-736"
url: https://www.cs.cmu.edu/~Compose/shaw-icse03.pdf
access: open
fidelity: full-text
retrieved: 2026-11-01
topics: [research-framing, contributions, abstract, evaluation, related-work, reviewing, venue-norms]
---
# Writing Good Software Engineering Research Papers: Minitutorial — Mary Shaw, 2003

## Gist
Shaw read the abstracts of all 298 research papers submitted to ICSE 2002 and sat in on the program committee's
discussions. From this she builds a three-way classification: the *type of research question* (Table 1), the
*type of result* (Table 3) and the *type of validation* (Table 5). She also gives acceptance rates for each type.
Her central point is that a paper has to answer three questions explicitly: "What, precisely, was your
contribution?", "What is your new result?" and "Why should the reader believe your result?" The validation must
also fit the claim. A formal model needs proof, a technique needs a realistic example or real experience, and
"persuasion" almost never works. The data are specific to software engineering, but the framework works on any CS
paper as a diagnostic. It lets a reviewer say what kind of paper they are reading and whether its evidence matches
its claim.

## Key advice
1. **Answer the three questions: what is the contribution, what is the new result, why believe it.** The
   introduction lists sub-questions under each: what question you answered, why the reader should care, what prior
   work you build on or improve, what standard to judge the claim by, and what concrete evidence meets it. (§1)
2. **State the question and why it matters before you describe the result.** The PC looks for "a clear statement of
   the specific problem you solved" and how the answer helps with an important problem. If the PC cannot tell what
   *kind* of contribution the paper makes (a new technique, a new application of an old one, an evaluation of a
   known one), the paper is not clear. (§2.3)
3. **Classify your result honestly.** Tables 1, 3 and 5 list the types: procedure or technique, qualitative model,
   empirical model, analytic model, tool or notation, specific solution, report. A notation or formal language
   "should have a calculus, semantics, or other basis for computing or doing inference". (Table 3)
4. **Say exactly what is novel: the idea, the application, the implementation or the analysis.** Define critical
   terms precisely and use them consistently, especially in formal papers. Do not overclaim: "automatic" must mean
   no human intervention, and "distributed" must mean no single central controller. Otherwise state the exceptions.
   (§3.3)
5. **Use verbs of achievement, not effort.** A scale runs from "Awful" ("I completely and generally solved…") through
   "Bad"/"Poor" ("I worked on…", "contributed to…") to "Good"/"Better" ("I showed the feasibility of…", "I automated
   the production of…", with quantified improvements). (§3.3, boxed example)
6. **Compare with related work by result, not by listing names.** Another scale runs from "Awful", a bare list of
   citations, to "Better": prior approaches with their measured limits, followed by exactly how your work moves past
   them. Missing comparisons also hurt your credibility, because the PC cannot tell whether you know the area.
   (§3.3, boxed example)
7. **If you propose a new notation for an old problem, explain why it is clearly better.** Treat a new design pattern
   or style as a new model: show how it differs, why it is better, what real problem it solves and whether it
   scales. (§3.3)
8. **If the paper is a synthesis or a tool, name the transferable idea.** "A paper that simply reports on using
   numerous elements together is not enough." Ask whether a reader could apply the idea without the tool. (§3.3)
9. **Choose validation that fits the type of result.** Analysis, evaluation, experience, example, persuasion and
   blatant assertion are increasingly weak. A formal model needs proof. A "slice of life" example from a real system
   persuades best, especially when you explain why the simplified example keeps the essence of the problem. Toy
   examples often fail, except for standard model problems. (§4.1, Table 5)
10. **Validate the claim you actually made.** A performance claim needs performance evidence, not ease-of-use
    evidence. Comparisons with prior art must be objective. If you explain with a small example, add evidence of
    practical use and scalability. (§4.3)
11. **Split the thesis claim into clauses and validate each one.** Global claims ("always", "fully") usually need
    analytic validation. Qualified claims ("a 25% improvement") need evaluation or experience. Existential claims
    ("we found an instance") can be met by one example. Students who do this often restate their claims to match
    what they actually achieved. (§5)
12. **Use the four-part abstract.** Two or three sentences on the state of the art and a particular problem. One or
    two on what the paper contributes. One or two on the specific result and its main idea. One on how the result is
    shown or defended. The paper must then deliver what the abstract promises. (§6)
13. **One main idea per conference paper.** Page limits leave room for one idea, plus perhaps one or two supporting
    ideas. Synthesis belongs in a journal article. (§3.2)

## Checks a reviewer/author can apply
- Can you state in one sentence which *type* of question the paper answers (development method, analysis method,
  analysis of an instance, generalization or characterization, feasibility)?
- Does the paper say explicitly what kind of result it offers (technique, analytic model, tool or notation, …) and
  what is new about it (the idea, the application, the implementation, the analysis)?
- Does each contribution use an achievement verb ("proved", "showed", "automated", "established") rather than an
  effort verb ("studied", "explored", "worked on")?
- Does each related-work comparison state what the other work achieved, its limits, and how this paper differs or
  does better? Or is it a bare list of citations?
- Is every key term defined precisely once and used consistently afterwards?
- If a new notation, language or calculus is proposed, does it have a semantics or inference basis? Does the paper
  argue why it beats the existing notation?
- Does the kind of evidence match the kind of claim: proofs for formal or global claims, realistic examples or
  experience for techniques? Is any part supported only by "persuasion"?
- Does the paper say why its running example keeps the essence of the real problem, and say something about
  scalability?
- Has each clause of the main claim ("efficient *and* complete") been validated separately?
- Does the abstract follow problem, contribution, result and main idea, then how it is demonstrated? Does the body
  deliver everything the abstract promises?
- Do words like "automatic", "general" or "complete" hold without unstated exceptions?

## Notable quotes
- "Use verbs that show results and achievement, not just effort and activity." (§3.3)
- "It's better for you as the author to explain than for the program committee to guess." (§3.3)
- "Define critical terms precisely. Use them consistently." (§3.3)
- "As an obvious example, a formal model should be supported by rigorous derivation and proof, not by one or two
  simple examples." (§4.1)
- "Validation purely by persuasion is rarely sufficient for a research paper." (Table 5)
- "Whether you like it or not, people judge papers by their abstracts and read the abstract in order to decide
  whether to read the whole paper." (§6)

## Relevance to PL / functional-programming papers (ICFP)
- **What transfers directly:** the three framing questions, the effort-vs-achievement verb scale, the related-work
  scale and the "match validation to claim" rule. In ICFP terms, a new calculus or type system is an *analytic
  model* or a *notation* (Table 3), and Shaw requires it to have a semantics or inference basis. Its validation is
  then proof (metatheory, ideally mechanised) plus realistic examples. "We encoded a few examples" is not enough to
  support soundness. A library or DSL paper is a "tool or notation" or a "technique". Shaw's question "could the
  reader apply the idea without the tool?" separates a contribution from an artefact report.
- **Clause-by-clause validation** fits PL claims well. "A sound *and* decidable *and* practical type system" makes
  three validation obligations: a soundness proof, a decidability proof or algorithm, and case studies or an
  implementation.
- **"New notation for an old problem"** is a common ICFP pattern, for example a new encoding of effects or a new
  functor-based formulation. Shaw asks you to argue explicitly why it is better than the existing notation.
- **Functional pearls** fit poorly: their contribution is often elegance or insight, close to Shaw's
  "qualitative/descriptive model" or "report". Her validation scale (persuasion at the bottom) should not be applied
  rigidly to pearls. See [[bird-how-to-write-functional-pearl]].
- **What does not transfer:** the ICSE 2002 statistics, and the emphasis on controlled experiments, case studies
  and field experience. These matter for empirical SE and much less for a theory-heavy ICFP paper. ICFP's
  experience-report category ([[icfp]]) is the place where her "experience" validation and her "what idea can the
  reader take away?" question do apply.

## Related
- [[heilmeier-catechism]]: a similar set of framing questions (what, why now, what is new, how will you know).
- [[peyton-jones-great-research-paper]]: also asks for explicit, refutable contributions, but recommends starting
  from an example rather than a classification.
- [[beck-oopsla-paper-accepted]]: Shaw cites the 1993 OOPSLA panel. Beck's four-sentence abstract is a shorter
  version of Shaw's four-part abstract.
- [[widom-tips-technical-papers]]: a similar intro and abstract recipe (problem, why it is hard, solution,
  evidence).
- [[patterson-bad-career]]: "Never be proven wrong" is the opposite of Shaw's insistence on concrete evidence.
- [[dreyer-papers-people-can-read]]: the same Context–Gap–Innovation logic for abstracts, presented as a writing
  principle.
- [[lamport-21st-century-proof]]: one way to give the "rigorous derivation and proof" that Shaw requires for formal
  models.
