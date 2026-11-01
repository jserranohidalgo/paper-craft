---
id: related-work
type: concept
title: "Related work"
updated: 2026-11-01
sources: [peyton-jones-great-research-paper, dreyer-papers-people-can-read, shaw-writing-good-se-research-papers, ernst-how-to-write-technical-paper, widom-tips-technical-papers, beck-oopsla-paper-accepted, patterson-bad-career, zobel-writing-for-computer-science]
---
# Related work

## Consensus
Related work is a **comparison, not a laundry list**. For each piece of prior work, say what it achieved,
where it stops, and exactly how this paper differs or goes further. Be **generous and fair** to the
competition.

## Guidance
1. **Compare by result, not by name.** Shaw's scale runs from "Awful", a bare list of citations, to
   "Better": prior approaches with their limits, then exactly how this work moves past them
   [[shaw-writing-good-se-research-papers]]. For each work, give its key idea, how the works fit together,
   and how yours differs [[ernst-how-to-write-technical-paper]]. Show in detail how your work fills the gap
   where theirs does not [[dreyer-papers-people-can-read]].
2. **Placement: usually late, but choose it deliberately.**
   - **Late** is the default for Peyton Jones, Dreyer, Beck and Ernst. Readers can only follow a compressed
     comparison once they know your idea, and early related work "gets between the reader and your idea"
     [[peyton-jones-great-research-paper]]. Placed first, it also makes your work look derivative
     [[ernst-how-to-write-technical-paper]].
   - **Early** is right if the section can be short yet detailed, if you must take a strong defensive stance
     at once [[widom-tips-technical-papers]], or if the work *is* a small variation of a known one
     [[ernst-how-to-write-technical-paper]].
   - Either way, the introduction must already position the work against the closest prior work, in a
     sentence or two.
3. **Credit is not like money.** Write "In his inspiring paper [Foo98] Foogle shows … We develop his
   foundation in the following ways …" [[peyton-jones-great-research-paper]]. Send the near-final draft to
   the competition and ask them to check that you describe their work fairly; they are likely to be your
   referees anyway [[peyton-jones-great-research-paper]].
4. **Comparisons must be fair.** The designers of each compared approach should agree with your account of
   it [[beck-oopsla-paper-accepted]] (Gabriel). Don't use straw men [[zobel-writing-for-computer-science]].
5. **Missing comparisons cost credibility.** The PC cannot tell whether you know the area
   [[shaw-writing-good-se-research-papers]]. Find related work systematically [[patterson-bad-career]].
6. **Describe parallel approaches with parallel structure**, so that corresponding elements line up
   [[ramsey-technical-writing-two-hours]].
7. **Citations must be complete and consistent.** Never paste random BibTeX from the web; check every entry
   [[widom-tips-technical-papers]].

## ICFP notes
- The ICFP call explicitly asks each submission to compare its contributions "with previous work" [[icfp]].
- Double-blind review: cite your own prior work in the third person, and explain the delta over any
  published workshop version. The SIGPLAN republication policy applies [[icfp]].
- Pearls usually drop the related-work section [[bird-how-to-write-functional-pearl]].
- The planned `related-work` skill (state-of-the-art search) must produce *comparisons* in this sense,
  not lists. It must search DBLP first for PL, and never fabricate BibTeX (see `docs/prior-art.md`).

## Checks
- Does each cited work get a statement of what it does, its limits, and how this paper differs?
- Is the placement of the section justified, and is the closest prior work positioned in the introduction?
- Would the authors of the compared work agree with how it is described?
- Are obvious comparisons missing (closest DBLP neighbours, the standard references for the abstraction used)?
- Is the authors' own prior work cited in the third person, with its delta explained?
- Are the BibTeX entries verified, complete and consistent?

## Related
[[claims-and-evidence]] · [[introduction-and-contributions]] · [[disagreements]]
