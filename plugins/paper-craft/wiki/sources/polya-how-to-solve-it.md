---
id: polya-how-to-solve-it
type: source
title: "How to Solve It: A New Aspect of Mathematical Method"
authors: [George Pólya]
year: 1945 # 1st printing, Princeton University Press; 2nd edition 1957; Princeton Science Library edition 2014 with a foreword by John H. Conway
published_in: "book, Princeton University Press"
url: https://press.princeton.edu/books/paperback/9780691164076/how-to-solve-it
access: book
fidelity: partial
retrieved: 2026-11-01
topics: [proofs-and-math, research-process, advising, process, examples]
---
# How to Solve It — George Pólya, 1945

**Fidelity: partial.** Only the publisher's free excerpts were read verbatim: the **table of contents**
(`assets.press.princeton.edu/chapters/c669.pdf`) and the **Introduction** (`…/chapters/i669.pdf`), both from the
current Princeton paperback (2014, 288 pp., ISBN 9780691164076, foreword by John H. Conway). Page numbers below
are taken from that TOC. Its OCR has small glitches, and a few dictionary entries have no page number in the
excerpt. The "How to Solve It" list itself (pp. xvi–xvii) and the body of the book were **not** read. The
description of the four phases and of the list's questions is from well-established knowledge. It is
paraphrased, never quoted, except where a question is also a dictionary heading in the TOC (those headings are
verbatim).

## Gist
Pólya presents a heuristic method for solving problems, especially mathematical problems "to find" and "to
prove". It is organised as a short list of questions and suggestions that a solver can ask themselves and that a
teacher can ask a student. The list has **four phases**: understanding the problem, devising a plan, carrying out
the plan, and looking back (Part I, §6 "Four phases", p. 5). Part I explains the list with examples, including "A
problem of construction" (§18) and "A problem to prove" (§19). Part II is a short teacher–student dialogue. Part
III, the "Short Dictionary of Heuristic", has sixty-seven alphabetical articles on individual moves: analogy,
auxiliary problem, generalization, specialization, working backwards, the inventor's paradox, and more. For a
research advisor its value is twofold. It gives a vocabulary of moves for getting unstuck on a proof or
construction, and it gives a **model of advising by questions**. The same list serves the solver and the teacher:
the teacher's job is to ask the questions the student should learn to ask themselves (Introduction, p. xxv;
§1 "Helping the student"; §16 "The teacher's method of questioning").

## Key advice
1. **Understand the problem before working on it.** Identify the unknown, the data and the condition for a
   problem to find. For a problem to prove, identify the hypothesis and the conclusion. Draw a figure and
   introduce notation (§7 "Understanding the problem", p. 6; dictionary "What is the unknown?", p. 214; "Problems
   to find, problems to prove", p. 154; "Notation", p. 134; content secondary).
2. **Devise a plan by looking for a related problem you have already solved.** Ask "Do you know a related
   problem?" (p. 98). Check "Here is a problem related to yours and solved before" (p. 110). "Look at the
   unknown" (p. 123) and look for a known problem with the same unknown or conclusion (§9 "Devising a plan",
   p. 8).
3. **If you cannot solve it, change the problem.** Solve an **auxiliary problem**: specialise, generalise, find
   an analogy, drop part of the condition, decompose and recombine, or work backwards from the goal ("If you
   cannot solve the proposed problem", p. 114; "Specialization", p. 190; "Generalization", p. 108; "Variation of
   the problem", p. 209; "Decomposing and recombining", p. 75; "Working backwards", p. 225; "Pappus", p. 141).
4. **The more ambitious problem may be easier.** This is the **inventor's paradox**: a more general statement
   can be easier to prove because it gives a stronger hypothesis to work with. Strengthening an induction
   hypothesis is the classic case ("Inventor's paradox", p. 121; "Induction and mathematical induction",
   p. 114; content secondary).
5. **Use all the data and the whole condition.** If the plan does not use some hypothesis, either it is
   unnecessary or the plan is missing something ("Did you use all the data?", p. 95; "Separate the various parts
   of the condition", p. 173).
6. **Carry out the plan checking each step.** Make sure each step is clearly correct and can be proved, not just
   plausible (§11 "Carrying out the plan", p. 12; content secondary).
7. **Look back.** Check the result, derive it differently, and ask whether the result or the method can be used
   for other problems. Looking back is where understanding is consolidated and where new problems come from
   (§13 "Looking back", p. 14; dictionary "Can you check the result?", "Can you derive the result
   differently?", "Can you use the result?").
8. **Separate heuristic reasoning from proof.** Plausible guesses, induction from cases and analogy are how
   solutions are found. They must then be confirmed by proof ("Heuristic reasoning", p. 113; "Examine your
   guess", p. 99; "Why proofs?", p. 215).
9. **Teach by questioning: help discreetly, starting from general questions.** The teacher should put
   themselves in the student's place and ask the natural question that the student could have asked
   themselves. Start general and become more specific only if needed. Do not hand over the solution (§1
   "Helping the student", p. 1; §16, p. 20; §17 "Good questions and bad questions", p. 22; content secondary).
10. **Watch for signs of progress and keep motivation.** Problem solving involves determination, hope and
    discouragement, not only logic ("Signs of progress", p. 178; "Determination, hope, success", p. 93;
    "Subconscious work", p. 197).

## Checks a reviewer/author can apply
- For each theorem, are the hypotheses and the conclusion stated precisely and separately, and are all the
  hypotheses actually used in the proof? If not, is the theorem stated too weakly or the proof incomplete? (1, 5)
- For each construction (a term, a functor, a type former), is it clear what is unknown, what is given, and
  which conditions (laws, typing) it must satisfy? (1)
- Does the paper relate the problem to a known, already-solved one and say how the known solution was adapted?
  (2)
- Would a more general statement be both true and easier to prove, e.g. a stronger induction hypothesis or a
  result for all functors rather than for lists? (3, 4)
- Does the paper "look back": check the result independently (a second derivation, a mechanised proof, tests)
  and say what other problems the method applies to? (7)
- Is plausible reasoning (examples, analogies) clearly separated from proof? (8)

## Notable quotes
Verbatim from the publisher's Introduction excerpt (pp. xxv–xxvii).
- "If, using them properly, you address these questions and suggestions to yourself, they may help you to solve your problem." (Introduction, p. xxv)
- "If, using them properly, you address the same questions and suggestions to one of your students, you may help him to solve his problem." (Introduction, p. xxv)
- "The Dictionary should not be read too quickly; its text is often condensed, and now and then somewhat subtle." (Introduction, p. xxvi)
- "… the point of view is that of a person who is neither teacher nor student but anxious to solve the problem before him." (Introduction, p. xxvii)

## Relevance to PL / functional-programming papers (ICFP)
- **Problems to find and problems to prove meet in Curry–Howard.** Constructing a term of a type is a "problem
  to find" (unknown: the term; condition: the type). Proving a property is a "problem to prove". Type-driven
  development with holes (Agda, Idris, Haskell typed holes) is Pólya's "look at the unknown" and "working
  backwards" made mechanical: the goal type is the unknown, and the context is the data.
- **The inventor's paradox is everyday practice in PL metatheory.** Logical relations, generalised induction
  hypotheses and "prove it for all contexts, not only the empty one" are all cases where the stronger statement
  is easier to prove. A paper should say *why* the generalisation was needed. Reviewers often ask for exactly
  that.
- **Auxiliary problems become lemmas and examples.** Specialising to a small instance (lists before all
  polynomial functors; a simple effect before all algebraic effects) is also good exposition, as in
  example-first writing [[peyton-jones-great-research-paper]].
- **Looking back is the discussion section and the pearl.** A functional pearl often *is* a look-back: the
  result derived differently, or seen at a glance [[bird-how-to-write-functional-pearl]]. Lamport's structured
  proofs [[lamport-21st-century-proof]] make "carry out the plan checking each step" checkable.
- **Does not apply:** the classroom material on high-school geometry and rate problems is pedagogy. The book is
  about solving a *given* problem, not choosing which problem to work on. For that see
  [[hamming-you-and-your-research]].

## Advisor commandments derived
1. **Ask before you tell.** Advise mainly by asking the questions the student should learn to ask themselves.
   Start with general questions and narrow down only if needed; do not hand over the solution (Introduction,
   p. xxv; §16, p. 20; §17, p. 22).
2. **First establish the unknown, the data and the condition, or the hypothesis and the conclusion.** Do not
   discuss a proof strategy until the statement is precise (§7, p. 6; "Problems to find, problems to prove",
   p. 154).
3. **When the student is stuck, propose an auxiliary problem.** Suggest a special case, a generalisation, an
   analogous solved problem, or a weakened condition, rather than more effort on the same attack ("If you cannot
   solve the proposed problem", p. 114; "Variation of the problem", p. 209).
4. **Ask "did you use all the hypotheses?"** An unused hypothesis signals either a stronger theorem or a gap in
   the proof ("Did you use all the data?", p. 95).
5. **Demand that each step be checked, and that heuristic evidence be kept apart from proof** (§11, p. 12; "Why
   proofs?", p. 215; "Examine your guess", p. 99).
6. **Insist on looking back.** After every result, ask for an independent check and for "what else does this
   method solve?", the seed of the next problem (§13, p. 14; "Can you use the result?").

## Related
- [[hamming-you-and-your-research]] — Hamming's "change the problem slightly" and "solve the class" are Pólya's variation and generalization applied to problem choice
- [[lamport-21st-century-proof]] — structured proofs make "check each step" checkable
- [[halmos-how-to-write-mathematics]] — how to write up the proof once it has been found
- [[knuth-mathematical-writing]] — exposition of mathematics, the counterpart to discovering it
- [[bird-how-to-write-functional-pearl]] — pearls as "look back": a result derived differently and more elegantly
- [[booth-craft-of-research]] — Booth's question step plays the role of Pólya's "what is the unknown?" for research problems
- [[desjardins-good-graduate-student]] — advisor feedback as specific next steps; Pólya's questioning is its fine-grained version
- [[research-framing]] — stating the unknown and the condition precisely is framing at the level of a single theorem
