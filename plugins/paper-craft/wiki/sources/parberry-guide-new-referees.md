---
id: parberry-guide-new-referees
type: source
title: "A Guide for New Referees in Theoretical Computer Science"
authors: [Ian Parberry]
year: 1989
published_in: "SIGACT News 20(4):92–109, 1989; Bulletin of the EATCS 40:511–530, 1990; revised in Information and Computation 112(1):96–116, 1994"
url: https://ianparberry.com/pubs/referee.pdf
access: open
fidelity: full-text
retrieved: 2026-11-01
topics: [reviewing, ethics, proofs-and-math, prose, title, abstract, introduction, related-work, pearls, revision]
---
# A Guide for New Referees in Theoretical Computer Science — Ian Parberry, 1989 (rev. 1994)

> Source note: the whole guide was read from the author's own PDF (20 pages, "Copyright Academic Press, Inc., 1994",
> author at the University of North Texas). It is therefore the revised *Information and Computation* 1994 version.
> Its acknowledgements say that only "a few minor changes" were made after the 1989/1990 printings. Locators are
> section headings plus the page number of this PDF. Bibliographic details for the earlier printings are taken from
> the guide's own reference list. The 1994 page range comes from [[cormode-how-not-to-review]]'s reference list. DBLP
> reportedly lists a co-author (Pei Yuan Yan) for the SIGACT News version, but the PDF names Parberry alone
> (unverified). The guide is written for *journal* refereeing, so the Editor, cover letter and months-long
> deadlines reflect that setting.

## Gist
This is the theory-community counterpart to [[smith-task-of-the-referee]]. It was produced by consulting many people
in the theoretical CS community (Knuth, Hartmanis, Fischer, Paterson and others). It defines the referee's task as
*advisory*: the author is responsible for correctness and the Editor for the decision. It lists eleven desirable
attributes of a paper, from correctness to polish, and distinguishes *results*, *proofs* and *presentation*. It gives
two taxonomies: one of research papers (breakthrough, ground-breaking, progress, reprise, tinkering, debugging,
survey) and one of referee reports (out of scope, already published, graduate exercise, minor, major errors,
boring, high density per unit of progress, poor exposition, minor changes, perfect). Its ethics section (objectivity,
fairness, speed, professionalism, confidentiality, honesty, courtesy) is among the clearest anywhere. It is worth
reading for proof-heavy PL work because it addresses how much of a proof a referee must check, and the trap of
calling a result "trivial" in hindsight.

## Key advice
1. **The referee advises; the author and the Editor are responsible.** Give an opinion on merit, likely
   correctness and presentation. Help with proofs if you wish, but beware authors who use referees to do their work.
   (What and Why, p. 2)
2. **Judge results, proofs and presentation separately.** A result may be true while its proof is wrong, or the
   proof may be sound in principle but contain slips. (Quality Control, p. 3)
3. **If you find a flaw, say whether you still believe the claim and whether the proof can be repaired.** Spend
   some effort on finding and correcting errors, but don't do the author's research. (Correctness, pp. 3–4)
4. **Defend "obvious", "trivial" and "simple" if you use them to reject.** Problems that look easy can be ruled
   out, as can problems chosen only because they yield to the author's method, but the reviewer must back up such
   words. (Significance, p. 4)
5. **Desirable attributes:** correctness, significance, innovation, interest (motivation and framework, not "a
   litany of deep but obscure theorems"), timeliness, succinctness (but not at the cost of accessibility),
   accessibility (something for the casual reader), elegance ("The Book Proof"), readability, style and polish.
   (Quality Control, pp. 3–5)
6. **Classify the paper type before judging it.** A *reprise* (a better proof of a known result) must be shorter,
   clearer or more insightful than the original. *Tinkering* extends a known result by careful, non-obvious analysis.
   *Debugging* repairs a published flaw. Every type is valuable if the contribution is genuine. (A Taxonomy of
   Research Papers, pp. 5–7)
7. **Acceptance and rejection need equal justification, against stable personal standards.** Standards should be
   neither unrealistically high nor unrealistically low. Hard work alone does not merit publication. (A Taxonomy of
   Research Papers, p. 6)
8. **Objectivity and fairness.** Ignore institution, nationality, fame and personality. Don't reject a paper for
   "misguided philosophy" or for opposing your views, and return it if you can't be fair. (Ethics, p. 7)
9. **Be professional and constructive.** List improvements even when you reject. Criticism should be specific,
   naming which reference, which technique and which change. If errors are too many to list, give examples from each
   "principal equivalence classes". (Professionalism, p. 8)
10. **Keep submissions confidential.** This covers the results, the outcome and even the fact that a submission
    exists. If you are working on the same problem, tell the Editor; don't quietly race the author. (Confidentiality,
    p. 8; Some Common Dilemmas, p. 10)
11. **Be honest about your expertise and effort.** How expert are you on the topic and the field? How closely did
    you read? Are you sure of the results and of the proofs? (Honesty, pp. 8–9)
12. **Be courteous.** Write firmly but without inflammatory language, avoid epithets and condescension, and run the
    "embarrassed if printed with my name" test. (Courtesy, p. 9)
13. **Don't confuse easy verification with easy discovery.** A solution at the level of a graduate exercise is to
    be praised if the problem was previously thought hard. Hindsight makes old problems look easy. Take special
    care with reprise and tinkering papers. (A Taxonomy of Referee's Reports, pp. 11–12)
14. **On major errors, give an opinion on whether they can be repaired.** Unless the flaw is clearly fatal (for
    example in P = NP claims), review the rest and invite a repaired resubmission. (A Taxonomy of Referee's Reports,
    p. 12)
15. **Poor exposition with probably-right results calls for "revise", with concrete examples.** On re-review, if
    nothing was fixed, a short report is enough. (A Taxonomy of Referee's Reports, p. 13)
16. **Comment on the writing too.** Check the title (informative, not "cute"), the abstract (specific: "a quadratic
    time algorithm ... is presented", not "the complexity ... is investigated"), and whether the introduction states
    the results and their significance. Notation and definitions should be standard, consistent and genuinely key.
    Figures and examples should be the right number. The bibliography should be correct, accurate, up to date,
    accessible, and every entry cited. Allow for British versus American English. (Technical Writing, pp. 13–15)
17. **Report structure.** Open with a synopsis and the significance, written for the Editor. Keep criticisms of
    results, proofs and presentation separate from each other and from suggested improvements. End with a table of
    typos. The cover letter states your expertise and your level of effort, and must not be used for a "sneak
    attack". (Correspondence, pp. 16–17)

## Checks a reviewer/author can apply
- Does the review separate its assessment of the *claims*, the *proofs* and the *presentation*?
- For every flaw reported, does the review say whether the claim is still believed true and whether the proof
  looks repairable?
- Is every use of "trivial", "obvious" or "straightforward" in a negative review backed by an argument or a
  reference showing it was *known* to be easy before this paper?
- Does the review state the reviewer's expertise and how closely each part was read?
- Is the paper's type (progress, reprise, tinkering, debugging, survey) identified, and is it judged by the
  standard for that type?
- Are criticisms specific (which reference, which lemma, which rewrite) and given with examples from each kind of
  error?
- Would the reviewer be comfortable seeing the report printed with their name on it?
- (Author) Does the abstract state the result specifically rather than the topic investigated?
- (Author) Does the paper offer "something for the casual reader" even if its proofs are for experts?
- (Author) Is every bibliography entry cited, correct and accessible?

## Notable quotes
- "You must be able to defend terms such as “obvious”, “trivial”, and “simple” if you wish to reject a paper on these
  grounds." (Significance, p. 4)
- "You are expected to spend some time in error-detection and correction, but you are not expected to do the
  author’s research." (Correctness, p. 4)
- "You must remember that both rejection and acceptance recommendations require equal justification." (A Taxonomy
  of Research Papers, p. 6)
- "You must not confuse easy verification of a paper’s results with the difficulty of obtaining them." (A Taxonomy
  of Referee's Reports, p. 12)
- "Epithets and personal observations are unforgivable." (Courtesy, p. 9)
- "Criticism of the results, the proofs, and the presentation should be separate and clearly delineated."
  (Correspondence, p. 17)

## Relevance to PL / functional-programming papers (ICFP)
- **Highly applicable.** Theory-heavy ICFP papers (type systems, semantics, categorical structures such as
  functors and coalgebras, metatheory) are judged as Parberry's theory papers are: on claims, proofs and
  presentation.
- **Reprise ≈ functional pearl.** Parberry's "reprise" (a better, more elegant proof of a known result) and his
  emphasis on elegance and "The Book Proof" match the pearl genre (see [[bird-how-to-write-functional-pearl]],
  [[paper-genres]]). A reviewer should not reject a pearl as "known result". The question is whether the new
  presentation is shorter, clearer or more illuminating.
- **"Graduate exercise" trap.** Many type-driven development and FP results look obvious once the right type or
  abstraction is found. Advice 13 is the defence. The reviewer should ask whether the result was obvious *before*
  the paper, with evidence such as prior work that missed it.
- **Mechanised proofs.** Parberry predates proof assistants. For ICFP, "checking correctness" now includes asking
  whether the mechanisation matches the paper's statements and which axioms it uses (see [[icfp]]). Parberry's split
  between result, proof and presentation carries over: a mechanised result can still be badly presented.
- **Journal versus conference.** The months-long deadlines, cover letter and "lesser journal" advice reflect journal
  practice. Parberry also notes that conference refereeing is more superficial and papers "are judged ruthlessly",
  which is one motivation for PACMPL's two-phase process.

## Reviewer commandments derived
1. **Assess claims, proofs and presentation separately, and label each criticism by its target.** (Quality
   Control, p. 3; Correspondence, p. 17)
2. **For every flaw, say whether the claim still seems true and whether the proof seems repairable.** Don't stop
   at "this lemma is wrong". (Correctness, pp. 3–4; A Taxonomy of Referee's Reports, p. 12)
3. **Never call a result "trivial", "obvious" or "simple" without evidence.** Do not confuse easy verification with
   easy discovery. (Significance, p. 4; A Taxonomy of Referee's Reports, p. 12)
4. **Identify the paper's type and judge it by that type's standard.** For example, judge a reprise or pearl on
   elegance and insight, not on new theorems. (A Taxonomy of Research Papers, pp. 5–7)
5. **State your expertise and how closely you read each part.** Never overstate your certainty about results or
   proofs. (Honesty, pp. 8–9)
6. **Be specific and constructive even when rejecting.** Name the reference, lemma or rewrite, and give examples
   from each class of error. (Professionalism, p. 8)
7. **Treat the submission as confidential, and judge it independently of who the authors are or what views they
   hold.** (Objectivity, Fairness, p. 7; Confidentiality, p. 8)

## Related
- [[smith-task-of-the-referee]] — the applied-CS companion. Smith and Parberry cite each other's guides.
- [[cormode-how-not-to-review]] — catalogue of the abuses that Parberry's ethics section forbids.
- [[halmos-how-to-write-mathematics]] — Parberry cites Halmos on why referees should care about writing.
- [[knuth-mathematical-writing]] — Parberry cites Knuth, Larrabee and Roberts for writing and refereeing.
- [[bird-how-to-write-functional-pearl]] — the PL counterpart of the "reprise" category.
- [[paper-genres]] — Parberry's taxonomy of research papers is a genre classification.
- [[lamport-21st-century-proof]] — a more structured answer to "how much of the proof should a referee check?"
- [[author-response-advice]] — the author's side of the review loop.
