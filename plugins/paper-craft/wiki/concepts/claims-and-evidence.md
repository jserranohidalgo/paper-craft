---
id: claims-and-evidence
type: concept
title: "Claims, evidence and honesty"
updated: 2026-11-01
sources: [shaw-writing-good-se-research-papers, peyton-jones-great-research-paper, beck-oopsla-paper-accepted, patterson-bad-career, heilmeier-catechism, zobel-writing-for-computer-science, widom-tips-technical-papers, ernst-how-to-write-technical-paper, halmos-how-to-write-mathematics]
---
# Claims, evidence and honesty

## Consensus
Every claim needs evidence **of the kind that fits the claim**. Reviewers scan for claims (anything that
*sounds* like one counts) and then look for their support [[beck-oopsla-paper-accepted]] (Cook).
Limitations are stated openly, and unfinished work is never presented as finished.

## Guidance
1. **Match the validation to the claim** [[shaw-writing-good-se-research-papers]].
   - Shaw's scale of validation runs, from strongest to weakest: analysis, evaluation, experience,
     example, persuasion, blatant assertion.
   - A formal model needs proof.
   - A performance claim needs performance evidence, not evidence of ease of use.
   - Global claims ("always", "fully") need analytic validation.
   - Qualified claims ("25% faster") need evaluation.
   - Existential claims ("we found an instance") can be met by a single example.
2. **Split compound claims and validate each clause.** "Sound *and* decidable *and* practical" creates three
   obligations [[shaw-writing-good-se-research-papers]].
3. **Forward-reference every claim to its evidence.** The evidence can be theorems, analysis and comparison,
   measurements, or case studies [[peyton-jones-great-research-paper]].
4. **Decide the "exams" in advance.** Heilmeier Q8 asks for objective success criteria [[heilmeier-catechism]].
   For a PL paper these are typically theorems (ideally mechanised), a set of case studies the abstraction
   must handle, or a comparison with named baselines.
5. **Avoid Patterson's five bad-writing commandments** [[patterson-bad-career]]:
   - undefined terms;
   - "will do" written as "have done";
   - hidden drawbacks;
   - no citations;
   - publishing before implementing.
6. **State the risks and limitations.** Heilmeier Q5 asks for the risks [[heilmeier-catechism]]. Mention
   limitations early [[ernst-how-to-write-technical-paper]] and in the introduction's fifth paragraph
   [[widom-tips-technical-papers]]. Acknowledge your own weaknesses generously
   [[peyton-jones-great-research-paper]].
7. **Don't overclaim.** Words like "automatic", "general" and "complete" must hold without unstated
   exceptions [[shaw-writing-good-se-research-papers]]. Don't motivate an easy case with hopeful promises
   about the hard one [[zobel-writing-for-computer-science]]. Don't tease the reader with withheld results
   [[zobel-writing-for-computer-science]].
8. **Make the status of every statement clear**: proved here, cited, or conjectured. Every "clearly" must be
   true and actually clear [[halmos-how-to-write-mathematics]]. Ernst bans "clearly", "obviously" and
   "trivially" altogether [[ernst-how-to-write-technical-paper]].
9. **Report experiments honestly.** No "hokey" experiments, and no experiments crafted to show the work in
   its best light. Compare against naive and previous approaches [[widom-tips-technical-papers]]. Report
   numbers with justified precision [[ernst-how-to-write-technical-paper]]. Give enough detail for others
   to reproduce the results [[patterson-bad-career]].
10. **Don't submit too early.** Submit when you would be proud of the paper as it stands and know of no
    significant criticism [[ernst-how-to-write-technical-paper]].

## ICFP notes
- The evidence for most ICFP papers is **proofs** (often mechanised), **implementations** and **case
  studies**. Empirical claims should follow the SIGPLAN Empirical Evaluation checklist [[icfp]].
- **New in ICFP 2027:** if mechanised proofs are a main contribution, the proof scripts must be in the
  anonymised supplementary material *at submission*. Proofs that are missing then cannot be added during
  the author response. State which axioms the proofs use [[icfp]].
- Artifact evaluation (after conditional acceptance) checks consistency with the paper's claims. Paper
  proofs are not accepted as artifacts [[icfp]].

## Checks
- For each contribution bullet: what kind of claim is it (global, qualified, existential), and does the evidence match?
- Is any compound claim validated clause by clause?
- Is anything presented as done that is partial (an unmechanised "we prove", an unimplemented "we implemented")?
- Are limitations, restrictions and failure cases stated (e.g. "only strictly positive functors", "no effects")?
- Do "automatic", "general", "complete", "sound" hold without hidden exceptions?
- Are "clearly"/"obviously"/"trivially" absent, or justified?
- For ICFP 2027: are proof scripts in the supplement, and are the axioms used stated?

## Related
[[research-framing]] · [[mathematics-and-proofs]] · [[related-work]]
