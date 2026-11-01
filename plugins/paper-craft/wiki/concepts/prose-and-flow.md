---
id: prose-and-flow
type: concept
title: "Prose: flow, coherence, naming and small-scale style"
updated: 2026-11-01
sources: [gopen-swan-science-of-scientific-writing, dreyer-papers-people-can-read, ramsey-technical-writing-two-hours, mensh-kording-ten-simple-rules, ernst-how-to-write-technical-paper, widom-tips-technical-papers, whitesides-writing-a-paper, peyton-jones-great-research-paper, patterson-bad-career]
---
# Prose: flow, coherence, naming and small-scale style

## Consensus
Readers have **structural expectations** of sentences and paragraphs. Meeting them is most of what "clear
writing" means [[gopen-swan-science-of-scientific-writing]]. The core principles are **testable**
[[ramsey-technical-writing-two-hours]], so a reviewer skill can apply them mechanically.

## The core principles (testable)
1. **Old before new.** Open each sentence with information the reader already has, which links back. End
   it with the new, important information, which sits in the stress position
   [[gopen-swan-science-of-scientific-writing]], [[dreyer-papers-people-can-read]],
   [[ramsey-technical-writing-two-hours]] (principles 4–5). Gopen–Swan call misplaced old and new
   information "the No. 1 problem" in professional writing.
2. **One paragraph, one point.** Put a point sentence at or near the start [[dreyer-papers-people-can-read]].
   Each unit of discourse makes a single point [[gopen-swan-science-of-scientific-writing]]. Paragraphs
   run context, content, conclusion [[mensh-kording-ten-simple-rules]]. Each paragraph has exactly one
   purpose, meaning the effect it should have on the reader [[ramsey-technical-writing-two-hours]]
   (Exercise G).
3. **Coherent topics.** The topic positions (the first 5–6 words of each sentence) in a paragraph should
   refer to a consistent set of concepts [[gopen-swan-science-of-scientific-writing]],
   [[ramsey-technical-writing-two-hours]] (Exercise E).
4. **Short subject, close to its verb, with the action in the verb.**
   - Keep the subject to at most about 8 words [[dreyer-papers-people-can-read]] (2022).
   - Put the verb right after its subject [[gopen-swan-science-of-scientific-writing]].
   - The important characters are subjects, and their verbs are real actions ("the functor preserves", not
     "there is preservation of") [[ramsey-technical-writing-two-hours]],
     [[gopen-swan-science-of-scientific-writing]].
5. **Consistent names.** Give each concept exactly one name and never use one name for two concepts. Give
   artefacts proper names rather than "our approach" or "the system"
   [[ramsey-technical-writing-two-hours]], [[dreyer-papers-people-can-read]],
   [[ernst-how-to-write-technical-paper]], [[mensh-kording-ten-simple-rules]] (Rule 4). In categorical
   papers, watch for "functor", "container", "shape" and "signature" being used as synonyms.
6. **Prefer the singular to the plural**, which makes multiplicities clear ("each well-typed term
   evaluates to a value") [[ramsey-technical-writing-two-hours]], [[ernst-how-to-write-technical-paper]].
7. **Use parallel structure for parallel content**, especially in comparisons
   [[ramsey-technical-writing-two-hours]], [[mensh-kording-ten-simple-rules]].
8. **Introduce information just in time**, not before it is needed [[dreyer-papers-people-can-read]].
   Provide context before anything new [[gopen-swan-science-of-scientific-writing]]. A sentence with no
   old information often hides a logical gap; supply the missing step
   [[gopen-swan-science-of-scientific-writing]].

## Small-scale rules (lint-able)
- Every "this" is followed by a noun [[whitesides-writing-a-paper]]. Avoid non-referential "this", "that"
  or "it" [[widom-tips-technical-papers]].
- No "etc." with non-obvious continuations, no "for various reasons" [[widom-tips-technical-papers]].
- No "clearly", "obviously", "trivially" or "easily". No puffery, and don't overuse "novel"
  [[ernst-how-to-write-technical-paper]].
- Complete every comparison ("faster than what?") [[whitesides-writing-a-paper]].
- Use "that" for defining clauses and "which" for non-defining ones [[widom-tips-technical-papers]].
- Announce the length of lists ("There are three reasons …") [[ernst-how-to-write-technical-paper]].
- Figures: the caption states what to conclude, with several sentences if needed
  [[ernst-how-to-write-technical-paper]]. Place figures on the page of their first reference
  [[widom-tips-technical-papers]].
- Read the paper aloud; spell-check and grammar-check it [[patterson-bad-career]].

## Contested rules (see [[disagreements]])
- **Active vs passive voice.** Whitesides, Peyton Jones and Ernst prefer the active voice. Gopen–Swan defend a
  passive that keeps the story's subject in the topic position.
- **"We".** Ernst bans "we" meaning author and reader together. Peyton Jones uses "We can see that …", and
  calculational papers routinely write "we calculate".
- **Italics.** Widom uses them only for definitions. Peyton Jones also uses them for visual structure.

## Checks
- In each key paragraph, list the topic-position phrases. Are they consistent, and is each one old information?
- Does each sentence end on its important new information (not a citation, a hedge or "respectively")?
- Is any subject longer than about 8 words, or separated from its verb by more than a line?
- Can the one point of every paragraph be written in one line?
- Is every concept named once and consistently? Is any name overloaded?
- Do the small-scale lint rules above pass?

## Related
[[mathematics-and-proofs]] · [[paper-structure]] · [[writing-process-and-feedback]]
