---
id: cormode-how-not-to-review
type: source
title: "How NOT to Review a Paper: The Tools and Techniques of the Adversarial Reviewer"
authors: [Graham Cormode]
year: 2008
published_in: "ACM SIGMOD Record 37(4):100–104, December 2008"
url: https://www.grid.ucy.ac.cy/assets/files/resources/HowNotToReview-cormode.pdf
access: open
fidelity: full-text
retrieved: 2026-11-01
topics: [reviewing, ethics, evaluation, related-work, rebuttal]
---
# How NOT to Review a Paper: The Tools and Techniques of the Adversarial Reviewer — Graham Cormode, 2008

> Source note: the full 5-page article was read from an open copy of the SIGMOD Record PDF (hosted at the
> University of Cyprus). The author's bibliography page is https://www.cs.ox.ac.uk/people/graham.cormode/pubs/html/Cormode09.html.
> Locators are section numbers and SIGMOD Record page numbers (100–104). The piece is **satire**. It describes the
> adversary's strategy, so every technique below is an **anti-pattern**, and the actionable rule is its negation.
> Its examples come from database conferences (SIGMOD/ICDE review forms with "three strong / three weak points").

## Gist
Cormode writes as if the adversarial reviewer were an adversary in a CS proof, and describes how such a reviewer
can manufacture a case for rejecting almost any paper. The adversary is irritated, believes it is better to reject
ten adequate papers than accept one subpar paper, is certain and in a hurry. Their skill is producing a review that
*looks* unimpeachable: piling up complaints until the paper "cannot be accepted in its present form". The catalogue
covers general techniques (Goldilocks, selective silence, low scores without comments, unspecific language
complaints, moving the goalposts, boilerplate criticism), attacks on each section of a paper, abuse of the review
form (fake expertise, loaded summaries, empty strong points, "I didn't like it" weak points), and abuse of
resubmission and the discussion phase. His conclusion: reviewers should avoid these techniques and "focus on the
genuine contributions of the paper rather than peripheral issues", and anyone can slip into the role under adverse
conditions. That makes it a direct test suite for an AI reviewer.

## Key advice
Each item is the anti-pattern in bold, followed by the rule an honest reviewer follows instead.

1. **Goldilocks: "too hot" or "too cold", never just right** (examples, proofs, analysis, experiments). The
   "iterated" version complains that proofs are missing in round 1 and that they are obvious in round 2. →
   Criticise an amount only if you can say what the right amount is, and don't contradict yourself within a review
   or across rounds. (§2.1, pp. 100–101)
2. **"If you can't say something nasty..." Skip the sections that are fine, so the review reads as uniformly
   negative.** → Acknowledge what is sound as well as what is not. (§2.2, p. 101)
3. **Silent but deadly: very low scores with minimal or no comments.** → Every score must be explained, with
   something the authors can act on. (§2.3, p. 101)
4. **"The natives are restless": demand native-speaker revision without naming a single passage.** → Point to
   the specific passages that are unclear, and don't use English as a proxy for rejection. (§2.4, p. 101)
5. **Moving the goalposts: judge the paper against a different problem the reviewer would rather have seen
   solved.** → Judge the paper on the problem it actually sets itself. Whether that problem is worth solving is a
   separate, explicit question. (§2.5, p. 101)
6. **Blind reviewing: boilerplate that fits any paper** ("leaves many questions unanswered", "open to other
   interpretations", "some claims are questionable", "of limited interest"), and complaints about the tool used
   (Word vs. LaTeX). → Every criticism must be specific to this paper: say *which* questions and *which* claims.
   (§2.6, p. 101)
7. **Introduction: disagree with every subjective sentence; "insufficiently motivated".** → Challenge motivation
   with a reason, not by assertion. (§3.1, p. 102)
8. **Related work: "many important references are omitted" without naming them, unrelated papers, or "the
   important related work by Yu".** → Give full, relevant citations and explain how each one bears on the claims.
   (§3.2, p. 102)
9. **Proposed method: dismiss it as too simple, impractical or well known; raise concerns outside its stated scope
   (e.g. high dimensions for a low-dimensional method); pose questions like "Should this be < or ≤?" without
   checking; spot-check pseudo-code for bugs without understanding it.** → Respect the stated scope, check a
   suspected error before reporting it, and separate typos from errors that affect correctness. (§3.3, p. 102)
10. **Experiments: plots too small, data unrepresentative (synthetic data is fake, real data is "just one
    instance"), data too small, whatever the size, ever-larger datasets demanded, "unrepeatable".** → Ask for what
    the claims actually require, and state a threshold that would satisfy you. (§3.4, p. 102)
11. **Conclusions: "No you didn't"; dismiss future work.** → Disagree with a claimed result only by pointing to
    where the evidence falls short. (§3.5, p. 102)
12. **Mix typos with major complaints, and pad the review with "At minimum, the authors must..." demands that take
    hundreds of hours.** → Keep major issues apart from minor ones, and make demands proportionate to the venue's
    revision window. (§3.6, p. 102)
13. **Review form abuse.** The reviewer marks themself "expert" on everything, writes a loaded summary ("attempts
    to address", "the obvious approach"), gives empty strong points ("Paper is clearly written"), and weak points
    that really mean "I didn't like it" ("assumptions are unrealistic", "not a good fit for this venue",
    "experiments are unconvincing"). → State your confidence honestly. Write a neutral summary the authors would
    recognise. Make strong points concrete, and back weak points with reasons. (§4, pp. 102–103)
14. **Resubmission: copy and paste the old review without checking what changed.** → Re-read the paper and diff it
    against the earlier version. Acknowledge fixes, and keep only complaints that still apply. (§5, pp. 103–104)
15. **Discussion phase: specious arguments the authors never see; inflated confidence ("super-expert") and an
    extreme score to drag down the average.** → Arguments made in discussion must be ones you could defend to the
    authors. Your confidence must reflect your actual expertise. (§5, p. 104)
16. **Conflict of interest as a motive.** The adversary is most active "if the reviewer has submitted a paper to
    the same venue and wants to even up the odds a bit". → Never let competition shape a review. (§2, p. 100)
17. **Adversarial authors exist too.** Examples include "for space reasons" used to skip details, padding to the
    exact page limit, and promised "full details" in an inaccessible tech report. → Authors should write so that the
    paper is readable "in worst-case settings". (§1, p. 100; §5, p. 104; footnotes 1–2)

## Checks a reviewer/author can apply
- Does every complaint about quantity (examples, proofs, experiments, length) say what the right amount would be,
  and is it consistent with the other complaints in the same review?
- Is every low score accompanied by specific, actionable reasons?
- Does every language or clarity complaint identify at least one concrete passage?
- Is the paper judged against the problem it states, with any objection to the problem itself raised separately
  and argued for?
- Is every "missing related work" complaint a full citation with an explanation of how it affects the claims?
- Are suspected errors (inequalities, pseudo-code bugs) checked before being reported, and labelled as typos or as
  affecting correctness?
- Are concerns about generality limited to the scope the paper claims?
- Does the review separate major issues from minor ones, so that typos cannot be mistaken for fatal flaws?
- Is the summary neutral, free of words like "attempts" or "obvious" that prejudge the verdict?
- Does the stated confidence match the reviewer's actual expertise on the topic?
- (Re-review) Does the review of a resubmission or revision reflect what changed since the previous version?
- (Author) Is the paper readable without the appendix, the tech report or external links, and are "for space
  reasons" omissions kept to a minimum?

## Notable quotes
- "It details techniques that are unethical, unfair, or just plain nasty." (Abstract, p. 100)
- "The most skilled adversary can find fault where none exists." (§2, p. 100)
- "Of course, the ambiguous passages are never identified." (§2.4, p. 101)
- "By mixing up minor issues with major complaints, it disorients readers of the review, leading them to believe the
  paper is riddled with major errors." (§3.6, p. 102)
- "The adversarial reviewer always marks themself as an ‘expert’ on every topic, even ones which they have never
  heard of before." (§4, p. 103)
- "For reviewers to avoid falling into these techniques when reviewing, and focus on the genuine contributions of
  the paper rather than peripheral issues." (§6, p. 104)

## Relevance to PL / functional-programming papers (ICFP)
- **The anti-patterns apply to any field**, and they are the failure modes an LLM reviewer is most prone to:
  boilerplate criticism (§2.6), unspecific clarity or language complaints (§2.4), long lists of minor issues
  presented as if they were major (§3.6), overstated confidence (§4) and Goldilocks inconsistency (§2.1).
- **Proof Goldilocks (§2.1)** matters for ICFP. Asking for proofs and then calling them "simple and obvious" is a
  live risk for papers whose proofs are routine inductions but whose *definitions* are the contribution. Judge the
  definitions. Pair with [[parberry-guide-new-referees]] on "trivial".
- **Moving the goalposts (§2.5)** is common for PL papers: "why not dependent types?", "why not a full effect
  system?". Judge the paper on the problem it sets itself. The choice of problem is a separate argued question.
- **Method dismissed as "too simple" (§3.3)** threatens functional pearls, whose value *is* simplicity (see
  [[paper-genres]], [[bird-how-to-write-functional-pearl]]).
- **Experiments (§3.4)** applies only to empirical ICFP papers. There, use [[sigplan-empirical-evaluation-checklist]]
  to make demands principled rather than adversarial.
- **Not applicable:** the database-specific "three strong / three weak points" form. ICFP uses its own form and a
  two-phase process (see [[icfp]]).

## Reviewer commandments derived
1. **Never write a criticism that would fit any paper.** Each one must name the specific claim, passage, lemma,
   reference or experiment it concerns. (§2.6, §2.4, §3.2)
2. **Explain every score, and make the review internally consistent.** No low score without reasons, no
   "too long" alongside "details missing" unless you say exactly where, and no reversal across rounds. (§2.1, §2.3)
3. **Judge the paper on the problem it states and within the scope it claims.** If you think the problem itself is
   wrong, argue that separately and openly. (§2.5, §3.3)
4. **Verify before you accuse.** Check a suspected bug, inequality or counterexample, and report it as confirmed,
   suspected or a typo. (§3.3)
5. **Separate major from minor issues, and keep demands proportionate** to what the venue's revision process can
   absorb. (§3.6)
6. **State your confidence honestly, write a neutral summary, and keep strong points concrete.** Never inflate
   expertise or use loaded words like "attempts" or "obvious" in the summary. (§4)
7. **On resubmission or re-review, read what changed.** Never recycle an earlier review, and never use the
   discussion phase for arguments you would not show the authors. (§5)

## Related
- [[smith-task-of-the-referee]] — the serious version. Cormode cites Smith first among the "sober" guides.
- [[parberry-guide-new-referees]] — also cited by Cormode. Its ethics section forbids most of these techniques.
- [[sigplan-empirical-evaluation-checklist]] — a principled alternative to the adversarial experiment complaints of §3.4.
- [[author-response-advice]] — how authors can respond to (possibly adversarial) reviews.
- [[patterson-bad-career]] — same genre: advice given by satirically describing what not to do.
- [[disagreements]] — Cormode's satire meets the earnest guides on how harsh a reviewer should be.
