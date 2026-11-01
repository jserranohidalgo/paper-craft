---
id: smith-task-of-the-referee
type: source
title: "The Task of the Referee"
authors: [Alan Jay Smith]
year: 1990
published_in: "IEEE Computer 23(4):65–71, April 1990 (earlier as UC Berkeley tech report UCB/CSD-89-511, 1989)"
url: https://www.eecis.udel.edu/~pollock/879tools/taskofthereferee.pdf
access: open
fidelity: full-text
retrieved: 2026-11-01
topics: [reviewing, ethics, research-framing, evaluation, revision, venue-norms]
---
# The Task of the Referee — Alan Jay Smith, 1990

> Source note: the full article was read from an open reprint carrying the "©1990 IEEE" notice (University of
> Delaware course copy, 7 pages). The Berkeley tech-report PDF
> (https://www2.eecs.berkeley.edu/Pubs/TechRpts/1989/CSD-89-511.pdf) is a scan without a text layer. The page range
> 65–71 comes from the citations in [[parberry-guide-new-referees]] and [[cormode-how-not-to-review]]. Locators
> are the article's section headings. The text extraction dropped apostrophes, and they are restored in the quotes
> below. Smith writes for *applied* CS (systems, architecture, performance evaluation). He points to Parberry for
> theory.

## Gist
This is the classic "how to referee" article for computer science. It replaced Forscher's 1965 *Science* rules,
which were written for the experimental sciences. The referee decides whether a paper "makes a sufficient
contribution", and reads it like a teacher grading a paper, with no assumption that it is correct or worthwhile.
Smith gives (a) a fixed **structure for the report**: recommendation and reasons, a 1–5 sentence summary,
significance of the goal, quality of the work, then the decision with necessary and suggested changes; (b) a long
**question bank** covering purpose, appropriateness, significance, novelty, validity of approach, correctness,
presentation, conclusions and what was learned; (c) a **7-level quality scale** to be calibrated against the
*average* paper of the venue; and (d) rules on **ethics and process**: tone, confidentiality, conflicts of interest,
timeliness, reputation, and re-review of revisions. It is worth reading because it is specific enough to turn into
a review form, and it addresses both failure modes: being too lenient and being too harsh.

## Key advice
1. **Your job is to judge whether the paper makes a sufficient contribution, reading with no presumption of
   quality.** A contribution can be new research results, an insightful synthesis, a survey or a tutorial. Read the
   way a teacher grades, not the way you read published work. (The referee's task)
2. **Walk the line between too permissive and too restrictive.** Leniency rewards poor research and misleads
   readers. Over-criticism blocks good work and damages careers. Be especially careful not to reject significant
   work that goes against current fashion. (The referee's task)
3. **Use a fixed report structure.** (i) State the recommendation and reasons briefly. (ii) Summarise the paper in
   1–5 sentences, which also checks that you understood it. (iii) Evaluate how valid and significant the goal is.
   (iv) Evaluate the quality of the work (methodology, techniques, accuracy, presentation). (v) Give the overall
   recommendation and make clear how strongly you hold it. (The referee report)
4. **Always justify the recommendation, and list changes.** A favourable report lists necessary *and* suggested
   changes. A negative one that thinks the paper can be saved gives a shorter version of the same list, and may
   suggest other venues. (The referee report; Making recommendations)
5. **Stop once you find a fatal flaw.** One or more fatal, uncorrectable flaws excuse the referee from checking
   the remaining details. Don't spend the effort on a detailed critique of a paper that can never be published. (The referee report)
6. **Criticise the paper, not the author, and don't insult.** The author receives the report verbatim. The more
   acceptable the review is to read, the more useful it is. (The referee report)
7. **Work through the question bank.** Purpose and problem stated early? Appropriate for this venue? Is the problem
   real, significant and not obsolete ("flying pigs": elegant analysis of a useless model)? New, and are related
   works cited with *specific distinctions*? Is the approach valid, are the assumptions realistic, and how sensitive
   are the results to them? Are the maths, proofs and statistics correct? Did the author do what is claimed? Is the
   paper self-contained, at the right length, and is the formalism needed? Are the conclusions supported? What did
   you learn? (Evaluating a research paper)
8. **Say what you did not check.** One or more referees should check the maths in detail, and you must tell the
   editor about any part you did not read or check. (Evaluating a research paper)
9. **Point out typos, but don't rewrite the paper.** Be patient with authors who are not native English speakers.
   (Evaluating a research paper)
10. **Incomprehensible means unpublishable.** If you or the intended reader learn nothing, or the writing prevents
    technical evaluation, the paper cannot be published as it stands. (Evaluating a research paper)
11. **Grade on a 7-point scale, calibrated to the venue's average paper.** (1) major results (<1%); (2) good,
    solid, a definite contribution (<10%); (3) minor but positive (10–30%); (4) elegant and correct but useless;
    (5) neither elegant nor useful, but not wrong; (6) wrong and misleading; (7) too badly written to evaluate.
    Compare with the *average* paper of that venue, not the best or the worst, and not your own standards.
    Acceptance rate is a poor guide to how selective a venue is. (Making recommendations)
12. **Re-review consistently.** Check that the revisions are satisfactory, but avoid comments that contradict your
    first review, and don't ask for revision after revision. Problems that are new, or were missed earlier, must
    still be raised. A conference usually cannot accept a paper that needs substantial revision. (Making
    recommendations)
13. **Ethics and process.** Flag simultaneous submission, prior publication, "least publishable unit" splitting and
    plagiarism. Keep the submission confidential and never use its material. Declare conflicts of interest (feuds
    as well as friends or students) and return the paper if you can't be objective. Be on time, or return the paper
    immediately. (Other issues)
14. **Reputation affects only how ambiguities are read.** In Smith's (explicitly personal) view, the author's
    reputation should matter only in how you interpret unclear points or references to work not presented. (The
    author's reputation)
15. **Expect area insiders to be lenient about their own area.** Insiders rarely say their area is pointless, so
    "an editor who wants to debunk a paper on alchemy sends the paper to a chemist". (The editor's role)
16. **Program committee scores deserve scepticism.** Committees use numerical scores to rank papers, and those
    scores should be "assigned carefully and viewed skeptically". (The program chair's role)

## Checks a reviewer/author can apply
- Does the review open with the recommendation and its reasons, followed by a 1–5 sentence summary of the paper in
  the reviewer's own words?
- Does the review evaluate the *goal* (valid? significant? real? obsolete?) separately from the *execution*
  (methodology, correctness, presentation)?
- Is every negative recommendation justified by specific, stated reasons, and is it clear how strong the
  recommendation is?
- Does a favourable (or salvageable) verdict list *necessary* changes separately from *suggested* ones?
- Does the review say which parts (proofs, appendices, artifacts) the reviewer did not read or check?
- Is the paper compared with the venue's average accepted paper rather than the reviewer's personal ideal?
- Does every comment address the paper rather than the authors, with no insulting language?
- (Author) Does the introduction say early what has been accomplished, and whether the system is implemented or
  only designed?
- (Author) For each related work, does the paper give a *specific* distinction from the present work?
- (Author) Are the assumptions stated, and is the sensitivity of the results to them discussed?
- (Re-review) Is each new comment consistent with the first-round review, or explicitly justified as a newly
  discovered or newly introduced problem?

## Notable quotes
- "Your role as referee is to decide whether a paper makes a sufficient contribution to the field." (The referee's task)
- "It is particularly important not to reject new and significant work that runs counter to the prevailing wisdom
  or current fashion." (The referee's task)
- "A referee who always says yes or always says no is not helpful." (The referee's task)
- "Finding one or more fatal and uncorrectable flaws excuses the referee from checking all subsequent details." (The referee report)
- "If you didn't learn anything, or if the intended reader won't learn anything, the paper is not publishable." (Evaluating a research paper)
- "A recommendation without sufficient justification will carry very little weight." (Making recommendations)

## Relevance to PL / functional-programming papers (ICFP)
- **Applies directly:** the report structure, the summary as a check on understanding, separating the goal from
  the execution, justifying the verdict, necessary versus suggested changes, tone, confidentiality, and declaring
  what was not checked. All of these map onto an ICFP review form and onto PACMPL's two-phase process, where
  first-round "mandatory revisions" are checked in phase 2 (see [[icfp]]).
- **"Elegant and technically correct but useless" (category 4)** is a real risk for type-theoretic and categorical
  work. A reviewer should ask whether the model (a calculus, a functor or coalgebra encoding) captures anything a
  functional programmer cares about. The reviewer must not dismiss foundational work only because it is abstract
  (see advice 2).
- **Re-review consistency** fits ICFP's phase 2, which only checks whether the mandatory revisions were addressed.
  A re-reviewing agent must not raise new demands unless they concern problems that are genuinely new or were
  missed before.
- **Less applicable:** the simulation and statistics questions (confidence intervals, stochastic simulation) apply
  only to empirical ICFP papers. Use [[sigplan-empirical-evaluation-checklist]] for those. The section on proposals
  is irrelevant.
- **Theory differs:** for proof-heavy papers, [[parberry-guide-new-referees]] is the better companion, especially on
  how much correctness checking is expected.

## Reviewer commandments derived
1. **Summarise the paper in 1–5 sentences of your own before judging it.** If you cannot, you have not understood
   it, and you must say so rather than reject it. (The referee report)
2. **Separate the goal from the execution, and justify every verdict.** Give reasons for the recommendation and its
   strength, and list *necessary* changes apart from *suggested* ones. (The referee report; Making recommendations)
3. **Calibrate to the venue's average accepted paper**, not to an ideal paper and not to your own taste. (Making
   recommendations)
4. **Declare what you did not check** (proofs, appendix, artifact), and never imply a thoroughness you did not
   achieve. (Evaluating a research paper)
5. **Critique the paper, never the authors.** Keep the tone acceptable to read, and treat the submission as
   confidential. (The referee report; Other issues)
6. **Do not penalise work for going against current fashion.** Ask whether its claims hold, not whether it fits the
   prevailing view. (The referee's task)
7. **On re-review, stay consistent with your first review.** Raise only problems that are new, were introduced by
   the revision, or were genuinely missed, and say which of these each one is. (Making recommendations)

## Related
- [[parberry-guide-new-referees]] — companion guide for theoretical CS, which Smith cites as such; it gives more on
  checking proofs and on "trivial" claims.
- [[cormode-how-not-to-review]] — the satirical inverse: each adversarial technique breaks one of Smith's rules.
- [[sigplan-empirical-evaluation-checklist]] — expands Smith's questions on approach validity and statistics for PL
  evaluations.
- [[author-response-advice]] — the author's side of the review → response loop.
- [[ernst-how-to-write-technical-paper]] — "important, hard, solved, novel" is the author's version of Smith's
  significance and novelty questions.
- [[claims-and-evidence]] — Smith's "Did the author do what he or she claims?"
- [[icfp]] — the venue where these rules are applied (two-phase review, mandatory revisions).
