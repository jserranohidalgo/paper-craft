---
id: author-response-advice
type: source
title: "Author response (rebuttal) advice from the PL/SE community"
sources:
  - title: "Advice on writing an author response"
    authors: [Michael Hicks]
    year: 2014
    published_in: "The PL Enthusiast (blog), September 17, 2014"
    url: http://www.pl-enthusiast.net/2014/09/17/advice-writing-author-response/
  - title: "Patterns for writing good rebuttals"
    authors: [Andreas Zeller]
    year: 2012
    published_in: "web page / blog post, andreas-zeller.info, dated 1 October 2012"
    url: https://andreas-zeller.info/2012/10/01/patterns-for-writing-good-rebuttals.html
authors: [Michael Hicks, Andreas Zeller]
year: [2014, 2012]
published_in: "blog posts (The PL Enthusiast; andreas-zeller.info)"
url:
  - http://www.pl-enthusiast.net/2014/09/17/advice-writing-author-response/
  - https://andreas-zeller.info/2012/10/01/patterns-for-writing-good-rebuttals.html
access: open
fidelity: full-text
retrieved: 2026-11-01
topics: [rebuttal, reviewing, revision, venue-norms, process]
---
# Author response (rebuttal) advice — Michael Hicks, 2014; Andreas Zeller, 2012

> Source note: both posts were read in full. **Hicks** (University of Maryland, PL; POPL'12 PC chair) wrote just
> after the POPL'15 response period. He gives principles and a full annotated example response (IEEE S&P 2014). The
> comment thread, also read, has a useful reviewer-side exchange. **Zeller** (CISPA/Saarland, SE; ESEC/FSE 2011 PC
> chair) gives 14 named "patterns" for SE conferences (ICSE, ESEC, FSE, ASE, ISSTA). His post is dated 1 October
> 2012, and its change log reads "2012-01-10", probably 1 October 2012 in another date format (unverified). Both
> posts are cited in D. Yao, "Rebuttal How-To", *CACM* 67(1):47–49 (2024), which was not read. Locators are the
> posts' headings (Hicks) and pattern names (Zeller).
> Not duplicated here: Ernst's section "Responding to conference reviews" in
> [[ernst-how-to-write-technical-paper]]. Also read but not ingested: Matt Might, "Responding to peer review"
> (https://matt.might.net/articles/peer-review-rebuttals/). Its method is to quote every review, reply to every
> point, sort by importance, cut from the bottom, then put the most accurate reviewer summary on top, under three
> principles: polite, conciliatory, thorough.

## Gist
Both authors treat the response as a **targeted intervention in the PC's decision process**, not a point-by-point
defence. Its job is to give a **champion** (a reviewer leaning towards acceptance) the arguments they need to
overcome detractors in discussion, and to sway the **undecided**. Strong detractors rarely move. The response should
therefore put the most important and most shared concerns first, quote or closely paraphrase each concern so
reviewers can find their own points, answer with facts and pointers into the paper, and promise *specific* changes
(sketched, not just "we will add this"). It should be polite and thankful, and it must not be expected to rescue a
paper that is not on the borderline. Hicks adds a history (responses were originally limited to "factual
inaccuracies" with no new results; many venues have since relaxed this) and how to handle length: hit the main
points within the suggested limit, then add optional point-by-point material below a line. Zeller adds the PC
chair's view: report verifiably bad reviews, but if *all* reviewers misunderstood, the fault is the paper's.

## Key advice
1. **The goal is a champion, not unanimity.** Persuade at least one reviewer to argue for acceptance, and answer
   the other reviewers' main concerns that the champion cannot handle alone. If most reviewers favour rejection,
   there is little hope. (Hicks, "The goal of your response"; Zeller, "Identify the champion", "Arm the champion")
2. **Know the process and the roles.** Identify the champion, the undecided (who like the paper but not its
   details, or say they could be swayed) and the detractors. Focus effort on the undecided and on arming the
   champion, rather than on converting a strong detractor. (Zeller, "Understand the decision process", "Identify the
   undecided", "Identify the detractors")
3. **Most important and most common concerns first.** Address them "right away, and decisively". Reviewers in the
   PC meeting may read only the opening. (Hicks, "Address the main concerns first"; Zeller, "Write for the
   committee", "Organize your rebuttal")
4. **Make each concern easy to find.** Reference concerns close to the reviewers' own wording, or quote them, so a
   reviewer who wrote the review a month earlier can match your answer to the point. Hicks heads each point with
   the reviewers it concerns ("Reviewers A and D: ..."). Zeller tags questions R1Q1, R1Q2, and uses bullets and short
   sentences. (Hicks, "Reference the key concerns..."; Zeller, "Organize your rebuttal", "Answer the questions")
5. **Point into the paper.** Citing the section where the answer already is shows that the content was there and
   saves words. (Hicks, "Reference your own paper...")
6. **Promise specific changes, sketched concretely.** Not "Yes" and not "Thanks! We'll add this", but the actual
   definition or fix in a sentence plus a commitment to elaborate. (Zeller, "Convince"; Hicks's example: "We will
   include the exact parameters for each experiment.")
7. **Choose which comments to answer.**
   - Hicks: don't address every concern. Say explicitly that you considered all the remaining points, largely agree,
     and will handle them in revision.
   - Zeller: skip typos and simple presentation fixes, which are taken for granted, but "refute every single issue
     raised by the detractors".
   (Hicks, "Do not address every concern"; Zeller, "Choose comments wisely", "Arm the champion")
8. **Length is a tool, with limits.** Where limits are suggested rather than enforced, put the main points within
   the limit and the lower-priority, reviewer-specific answers after a separator. Very long responses (Hicks saw
   6,600 words) put reviewers off. Never game hard limits, e.g. with underscores between words or acronyms. (Hicks,
   "Address smaller concerns..."; Zeller, "No tricks")
9. **Admit real mistakes plainly.** Hicks's example answers one point with "This is sloppiness on our part" and
   commits to a fix, and concedes "The reviewer is right" where the reviewer is right. (Hicks, "Example response")
10. **Write for the PC chair when a review is defective.** Report checkable facts: the review is one paragraph,
    or it claims "no Foo" when Section 3 is "All about Foo". If everyone misunderstood, fix the paper rather than
    blaming the reviewers. (Zeller, "Write for the PC chair")
11. **Be polite and thankful.** Reviewers volunteered their time, and insulting them changes no minds. (Hicks,
    "Be polite and appreciative"; Zeller, "Thank the reviewers")
12. **Keep expectations modest.** A response matters mainly for borderline papers or obvious reviewer errors, but
    it improves the paper whatever happens. (Zeller, "Don't expect too much")
13. **New results are a grey area.** Strict "no new results" rules are hard to enforce, since a better explanation
    is arguably new material, and some reviewers will weigh a decisive new result. Follow the venue's stated rules.
    (Hicks, "What is author response?") ICFP 2027 bans new proofs of claimed results not supplied at submission
    and sets no length limit (see [[icfp]]).
14. **Reviewer side (Hicks's comment thread).** Commenter Adam Smith attaches to each strongly negative point a
    question whose answer could change his mind. Hicks replies that this helps only if reviewers think about which
    problems are the "lynchpins". (Hicks, comments of 17–18 Sept 2014)

## Checks a reviewer/author can apply
- Does the response open with the one or two concerns most likely to decide the outcome, stated so the whole PC
  can follow them?
- Is it clear who the likely champion is, and does the response give them answers to the detractors' main points?
- Is each answered concern quoted or closely paraphrased, and labelled with the reviewers who raised it?
- Does each answer point to the relevant section, figure or theorem of the submission where possible?
- Is every promised change specific (the definition, parameter or clarification sketched in the response), not
  just "we will add this"?
- Does the response explicitly acknowledge the points it does not address?
- Are real errors admitted plainly, without defensiveness?
- Is the response within the venue's limits and rules (length, anonymity, no new proofs at ICFP), with optional
  material clearly separated?
- Is the tone polite and thankful throughout, with no claims that a reviewer is incompetent?
- (Re-review) After reading the response, can each reviewer say for each of their main concerns whether it was
  resolved, partly resolved, or unaddressed?

## Notable quotes
- "Instead, you want to convince at least one reviewer that your paper is sufficiently above the bar that he/she
  will argue to accept your paper." (Hicks, "The goal of your response")
- "Do not address every concern." (Hicks, "General themes for writing the response")
- "Remember that a reviewer probably read your paper and wrote the review a month before reading your response to
  the review." (Hicks, "General themes...")
- "If there’s one thing you want the committee to know, say so in the very beginning (because that’s all most
  reviewers will read)." (Zeller, "Write for the committee")
- "If all reviewers misunderstood your paper, the problem is not the reviewers." (Zeller, "Write for the PC chair")
- "You don’t need to provide the full change; just sketch the change you will make." (Zeller, "Convince")

## Relevance to PL / functional-programming papers (ICFP)
- **Hicks's advice is native to SIGPLAN** (POPL, ICFP-style author response). Zeller's is from SE but process-
  compatible. Both assume a PC discussion in which champions argue. ICFP keeps this in phase 1, then adds conditional
  acceptance with mandatory revisions (see [[icfp]]).
- **The ICFP response has no word limit**, which raises the risk Hicks warns about. Use his structure: a decisive
  core first, optional material after a separator.
- **ICFP 2027 forbids new proofs** of claimed results not supplied at submission. When a reviewer doubts a lemma,
  point to the existing proof or the mechanisation and say where it is, or concede and sketch the fix for the
  revision. Never present a new proof in the response.
- **Pearls and theory papers.** Common concerns are "trivial", "known" and "why not X". Answer "trivial" as in
  Might's and Parberry's examples: simple once seen, but not obvious before, citing prior work that missed it (see
  [[parberry-guide-new-referees]]). Answer "why not X" (moved goalposts, see [[cormode-how-not-to-review]]) by
  restating the paper's problem in one sentence and explaining X's cost or irrelevance.
- **Anonymity:** the ICFP response must not reveal identity (see [[icfp]]).

## Author-response commandments derived
1. **Lead with the decisive concerns, and arm the champion.** The first paragraph must answer the one or two issues
   that could swing the decision, for a PC member who reads nothing else. (Hicks, "The goal of your response",
   "Address the main concerns first"; Zeller, "Arm the champion", "Write for the committee")
2. **Quote or closely paraphrase every concern you answer, and label who raised it**, so each reviewer can find
   theirs. (Hicks, "Reference the key concerns..."; Zeller, "Organize your rebuttal")
3. **Answer with facts and pointers into the submission**, not persuasion. (Hicks, "What is author response?",
   "Reference your own paper...")
4. **Promise concrete, sketched changes**, and state explicitly that the remaining points were considered and will
   be addressed. (Zeller, "Convince"; Hicks, "Do not address every concern")
5. **Admit errors plainly and stay courteous.** If everyone misunderstood, take responsibility for the writing.
   (Hicks, "Be polite and appreciative", "Example response"; Zeller, "Write for the PC chair", "Thank the reviewers")
6. **Obey the venue's rules exactly**: length, anonymity, and at ICFP no new proofs. Put optional detail after a
   clear separator, and never game limits. (Hicks, "Address smaller concerns..."; Zeller, "No tricks"; [[icfp]])
7. **(For the re-reviewing agent) Read the response against your own review, point by point.** Record which concerns
   it resolves, and update scores and text accordingly. Write first-round reviews so they can be answered: tie each
   major negative point to a question whose answer could change your mind. (Hicks, comment thread; Zeller, "Don't
   expect too much")

## Related
- [[ernst-how-to-write-technical-paper]] — the third PL/SE voice on responses ("arm your champion, don't rebut"),
  intentionally not duplicated here. It **disagrees with Zeller** on reviewer numbers: Ernst says don't mention them,
  Zeller tags R1Q1.
- [[smith-task-of-the-referee]] — the reviewer's obligations when reading a response and re-reviewing (consistency
  with the first review).
- [[parberry-guide-new-referees]] — reviewer side, including "the paper wasn't fixed and my opinion hasn't changed".
- [[cormode-how-not-to-review]] — the adversarial review techniques a response may have to deal with.
- [[disagreements]] — record Hicks ("do not address every concern") vs. Zeller ("refute every single issue raised by
  the detractors") vs. Might ("be thorough"), and Ernst vs. Zeller on naming reviewers.
- [[icfp]] — response window, no length limit, no new proofs, anonymity, phase-2 cover letter.
