---
id: beck-oopsla-paper-accepted
type: source
title: "How to Get a Paper Accepted at OOPSLA"
authors: [Ralph E. Johnson (moderator), Kent Beck, Grady Booch, William Cook, Richard Gabriel, Rebecca Wirfs-Brock]
year: 1993
published_in: "Panel, OOPSLA '93 proceedings, pp. 429-436"
url: https://www.cs.utexas.edu/~wcook/papers/HowToGetaPaperAcceptedToOOPSLA/HowToGetAPaperAcceptedToOOPSLA.htm
access: open
fidelity: full-text
retrieved: 2026-11-01
topics: [abstract, structure, research-framing, contributions, related-work, proofs-and-math, reviewing, venue-norms, process]
---
# How to Get a Paper Accepted at OOPSLA — Ralph E. Johnson (moderator), Kent Beck, Grady Booch, William Cook, Richard Gabriel, Rebecca Wirfs-Brock, 1993

> Bibliographic note: the online copy, hosted on William Cook's UT Austin page, says "PANEL at OOPSLA'93, pages
> 429-436 of the proceedings". Shaw's ICSE 2003 reference list gives the same ("Proc OOPSLA'93, pp. 429-436").
> Whether it appeared in the main proceedings or in the *Addendum to the Proceedings* has not been checked against
> the ACM DL (unverified). The page is filed under Beck because his "four sentences" abstract rule is the part
> usually cited, but the panel has six contributors and all of them are summarised here.

## Gist
At the time OOPSLA accepted about 9–12% of submissions. Program-committee veterans explain the shared standards
behind those decisions. Johnson opens with the most ignored piece of advice: have outside colleagues read your paper.
Cook (theory papers), Wirfs-Brock (experience papers), Booch (methods) and Gabriel (programming-language papers, in
seven sub-genres) give standards for each kind of paper. Beck closes with a writing process that also works as a
review checklist. Write to a busy PC member. Boil the paper down to one falsifiable "startling sentence". Organise it
as an argument (problem, solution, defense, related work). Write a four-sentence abstract: problem, why it is a
problem, startling sentence, implication. It is short and concrete, and Gabriel's and Cook's sections apply almost
directly to ICFP.

## Key advice
1. **Get outside readers before submitting.** Authors cannot judge their own clarity. The best reviewers are active
   in the area, attend the venue and come from another institution. The authors you cite are good candidates.
   (Johnson)
2. **Focus on a single idea.** "It is far better to have a single idea that has been thoroughly discussed than a set
   of interesting but unfocused ideas." Gabriel repeats this: the more clearly a paper fits one category, the better
   its chances. (Cook; Gabriel)
3. **State the thesis and support every claim.** Reviewers scan for the thesis and treat anything that looks like a
   claim as one, then look for its evidence. A claim of "better" or "more efficient" without analysis or evidence is
   fatal. (Cook)
4. **Theory for its own sake is not enough.** Say what the x-theoretic account provides that earlier analyses
   lacked and what can be done differently because of it. Test it on a real example or relate it to an existing
   system. A formal comparison with previous theories is very convincing. (Cook)
5. **Write to the program committee.** Picture a busy PC member with about thirty seconds to be hooked. The PC is
   expert, so something must keep an expert reading. If the topic is outside their speciality, the novel parts must
   still be readable. (Beck, step 1)
6. **Find one startling sentence.** Do not write "The Foo System In All Its Glory". Pick the single most important
   thing you did and state it so that it can be proven wrong, e.g. "network garbage collection is fast and easy".
   Vague claims feel safer only because they cannot be refuted. (Beck, step 2)
7. **Structure the paper as an argument: problem, solution, defense, related work.** After the problem section the
   reader should believe the problem is important. The solution section should convince them it could work. The
   defense should show that it does work and that you have considered the reasonable counter-arguments. Related work
   comes last and should convince them the work is novel. (Beck, step 3)
8. **Write a four-sentence abstract that summarises conclusions.** Sentence 1: the problem. Sentence 2: why it is a
   problem. Sentence 3: the startling sentence. Sentence 4: its implication. Do not argue for the conclusion in the
   abstract. PC members sort papers into an "A pile" and a "B pile" by their abstracts. (Beck, step 4)
9. **For a new language, show only what is novel.** People know a language does arithmetic. Keep syntax to one or
   two examples ("no one cares about syntax"). Compare with existing languages only on the novel aspects. Say
   whether it solves a new problem or an old one better. A prototype implementation helps. (Gabriel, "Whole Cloth
   Languages")
10. **For an implementation technique, write at two levels and give proof of concept.** Explain it well enough that
    an expert implementor could build it, and simply enough that a general CS audience gets the idea. Then either
    prove it correct or give benchmarks, following the current standard of proof in that sub-area. (Gabriel,
    "Language Implementations")
11. **Give formal semantics a reason.** Use a well-known formalism. Go deep enough that an expert could complete it
    and keep it clear enough for a general audience. Say why the semantics is needed (an existing ambiguity or
    confusion) rather than presenting it "for the fun of it". (Gabriel, "Language Semantics")
12. **A "language reflection" paper has one rule: present a new insight compellingly.** His example is showing that
    abstract data types and classes are orthogonal ways of expressing modularity. (Gabriel)
13. **Comparisons and critiques must be fair.** Designers of each compared language should agree with the paper, so
    have ardent users of each language read it. A critique states its principles, justifies them and measures the
    language against them. Pure pans or accolades rarely get accepted. (Gabriel)
14. **Assume one reading.** Referees are busy and distracted, and each usually reads the paper exactly once. (Gabriel,
    "A note on writing")
15. **Methods papers must be usable and balanced.** Make the method applicable without "unnatural leaps of faith".
    Make it unambiguously comparable to previous work. Temper the claimed benefits with limitations. Method
    comparisons need clear, repeatable criteria. (Booch)

## Checks a reviewer/author can apply
- Can the paper's main claim be written as one falsifiable "startling sentence"? Does it appear early?
- Does the abstract follow problem, why it is a problem, key claim, implication, in about four sentences, without
  trying to argue the case?
- After the problem section, would a PC member agree the problem is important? After the defense, are the
  reasonable counter-arguments answered?
- Is related work placed and written so that it establishes novelty?
- Does every sentence that sounds like a claim ("faster", "simpler", "more general") have evidence or proof in the
  body?
- If the paper presents a theory or formalisation, does it say what the formalisation gives that earlier ones did
  not, and apply it to at least one real example?
- If it presents formal semantics, is the reason stated (an ambiguity resolved, a property made provable)?
- If it presents a language or extension, does it skip syntax not needed to show the novel features? Does it compare
  with existing languages only on those features?
- Is the implementation technique explained at two levels: expert-implementable and general-audience
  understandable?
- Has someone outside the authors' group who works in the area read the draft?
- Does the paper focus on one idea, or is it "the Foo system in all its glory"?

## Notable quotes
- "I have a hard time telling whether a paper I wrote is easy to understand -- I never have any trouble
  understanding my papers." (Johnson)
- "Theory for its own sake is not enough." (Cook)
- "A good rule of thumb is that no one cares about syntax." (Gabriel, "Whole Cloth Languages")
- "I have maybe thirty seconds to grab their interest." (Beck, "Write to the program committee")
- "You want the reader's eyes to open wide when they realize what it is you've just said." (Beck, "One startling
  sentence")
- "The abstract is your four sentence summary of the conclusions of your paper." (Beck, "Abstract")

## Relevance to PL / functional-programming papers (ICFP)
- **Gabriel's categories map closely onto ICFP paper types.** "Language extensions" covers new type-system features.
  "Language implementations" covers compilers and runtime work. "Language semantics" covers denotational or
  operational accounts. "Language reflection" covers insight papers and is closest to a functional pearl or a
  "functors are really X" paper. Each category comes with its own checks; a reviewer skill can first assign the
  category and then apply them.
- **Cook's "x-theoretic account of concept-y" warning** applies directly to category-theory-flavoured ICFP papers:
  "a coalgebraic account of …", "a functorial semantics of …". The reviewer question is: what does this account let
  us do or prove that the previous one did not? Is it tested on a real program or library?
- **The startling sentence** suits PL papers well. "Type-driven development of X reduces to building a functor
  between Y and Z" can be refuted, which is the point.
- **Caveats.** Beck's structure puts related work last and leaves out an example-first "key ideas" section. ICFP
  papers usually need an overview by example between the introduction and the formal development (see
  [[peyton-jones-great-research-paper]], [[dreyer-papers-people-can-read]]). Read "solution" as overview plus formal
  development. Wirfs-Brock's experience-paper advice says to avoid code, which suits OOPSLA 1993. ICFP experience
  reports will normally include code. The A/B pile model of reviewing predates double-blind, rebuttal-based PACMPL
  reviewing, but the "one reading" assumption still holds.

## Related
- [[shaw-writing-good-se-research-papers]]: cites this panel. Her four-part abstract structure is a longer version
  of Beck's four sentences.
- [[peyton-jones-great-research-paper]]: also "one clear, sharp idea" and refutable contributions. SPJ likewise puts
  related work near the end.
- [[dreyer-papers-people-can-read]]: Context–Gap–Innovation is essentially Beck's problem / why-a-problem / startling
  sentence. Dreyer also puts related work at the end.
- [[widom-tips-technical-papers]]: a similar abstract and intro formula.
- [[heilmeier-catechism]]: the problem / why it matters / what is new framing in proposal form.
- [[icfp]]: venue norms for experience reports and pearls, which differ from 1993 OOPSLA.
