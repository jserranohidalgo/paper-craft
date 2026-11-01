---
id: gopen-swan-science-of-scientific-writing
type: source
title: "The Science of Scientific Writing"
authors: [George D. Gopen, Judith A. Swan]
year: 1990
published_in: "American Scientist 78:550–558 (Sigma Xi), 1990; issue no. 6, Nov–Dec (unverified)"
url: "https://human.libretexts.org/Bookshelves/Composition/Technical_Composition/Effective_Technical_Writing_in_the_Information_Age_(Schall)/10%3A_Journal_Articles_about_Writing/10.06%3A_The_Science_of_Scientific_Writing"
access: open
fidelity: full-text
retrieved: 2026-11-01
topics: [prose, revision, structure]
---
# The Science of Scientific Writing — George D. Gopen & Judith A. Swan, 1990

The original is in *American Scientist* (JSTOR stable 29774235, paywalled). The URL is a full reprint
"with the permission of American Scientist" in Joe Schall's *Effective Technical Writing in the
Information Age* (Penn State / LibreTexts). The full text was read from the reprint. The reprint has no
original page numbers, so locators below are the article's section headings. The volume and page range
(78:550–558) are confirmed by the citation in [[mensh-kording-ten-simple-rules]] (ref. 17).

## Gist
Scientific prose is often hard to read. Gopen and Swan argue that the cause is less jargon or
complexity than structure that goes against where readers *expect* to find things. Readers decide a
lot about meaning from position: what comes first in a sentence (the *topic position*) tells them
whose story it is and links back to what came before. What comes at the point of syntactic closure
(the *stress position*) is what they emphasise. A long gap between subject and verb reads as an
unimportant interruption, and readers look for the action in the verb. The authors rewrite four real
passages from biology and geophysics. In three of them, fixing the structure exposes *gaps in the
logic* that the original prose had hidden. So revising for reader expectations also checks the
argument. This is the standard reference for sentence- and paragraph-level clarity, and it gives an
editor a vocabulary (topic/stress, old/new) that turns "this is unclear" into a specific diagnosis.

## Key advice
1. **Follow a grammatical subject as soon as possible with its verb.** Readers treat anything between
   subject and verb as an interruption of lesser importance and hold off understanding until the verb
   arrives. The examples have gaps of 23, 27 and 20 words (Subject-Verb Separation).
2. **Put the material you want emphasised in the stress position.** The stress position is the point of
   syntactic closure, normally the end of the sentence. A properly used colon or semicolon creates a
   secondary one. If something unimportant sits there, readers emphasise the wrong thing (The Stress
   Position).
3. **Judge sentence length by stress positions, not word count.** A sentence is too long when it has
   more candidates for emphasis than stress positions. Sentences of ten words can be impenetrable, and
   sentences of a hundred can flow (The Stress Position).
4. **Each unit of discourse should make a single point.** This applies to the clause, sentence,
   paragraph and section alike (The Stress Position, three principles).
5. **Put the person or thing whose story it is in the topic position.** Readers read a sentence as a
   story about whatever comes first. "Pollen is dispersed by bees" is the better sentence in a paragraph
   about pollen, even though it is passive (The Topic Position).
6. **Put backward-linking old information in the topic position and emphasis-worthy new information in
   the stress position.** This is a principle, not a rule: the middle of the sentence holds both old and
   new information. Writers tend to put new information first because they rush to record the new
   thought. The authors call misplaced old and new information "the No. 1 problem" in professional
   writing (The Topic Position).
7. **Keep the topic positions of a paragraph consistent.** List the topic-position phrases of each
   sentence. If almost every one is new or different, the paragraph has no clear subject (earthquake
   example) or is telling several stories at once (TFIIIA example) (The Topic Position; Locating the Action).
8. **When a sentence has no old information, look for a logical gap.** This usually means a step the
   writer found obvious was left out. Stating it often supplies the paper's main point (the dG/dC
   enthalpy example) (Perceiving Logical Gaps).
9. **State the action of every clause in its verb.** A paragraph whose verbs are "is", "has" and "are
   presumed to be" hides what actually happens. Find the real actions ("limits", "inhibits") and make
   them the verbs (Locating the Action).
10. **Provide context before asking the reader to consider anything new, and make the structure's
    emphasis match the substance's emphasis.** These are principles 6 and 7 of the summary list. All
    seven are "not rules": skilled writers violate expectations on purpose, but only against a
    background where they mostly fulfil them (Writing and the Scientific Process).

## Checks a reviewer/author can apply
- In each key paragraph (especially the introduction and the contribution statement), list the
  topic-position phrase of every sentence. Do they name a consistent subject, and is each one old
  information from earlier in the paragraph?
- Does the end of each sentence carry its new, important information, rather than a citation, a
  hedge, a parenthetical or a "respectively"?
- Is any subject separated from its verb by more than about a line of text (long noun phrases,
  parenthetical definitions, "as well as" clauses)?
- Does any sentence carry more ideas that deserve emphasis than it has stress positions? Could it be
  split, or given a semicolon or colon?
- Does each sentence that opens with new, unexplained material hide a missing logical step? Is that
  step stated somewhere?
- Do the verbs carry the action ("the functor preserves", "the checker rejects") rather than "is",
  "has", "is performed", "is done"?
- Is each new term, definition or notation given context (why it is needed, what it relates to)
  before it is used?
- Does each paragraph make one point?
- Is the passive voice used only where it keeps the story's subject in the topic position, and not
  removed or required by rote?

## Notable quotes
- "Improving the quality of writing actually improves the quality of thought." (opening paragraph)
- "Readers expect a grammatical subject to be followed immediately by the verb." (Subject-Verb Separation)
- "A sentence is too long when it has more viable candidates for stress positions than there are stress positions available." (The Stress Position)
- "Readers expect a unit of discourse to be a story about whoever shows up first." (The Topic Position)
- "Put in the topic position the old information that links backward; put in the stress position the new information you want the reader to emphasize." (The Topic Position)
- "In real and important ways, the structure of the prose becomes the structure of the scientific argument." (Writing and the Scientific Process, final paragraph)

## Relevance to PL / functional-programming papers (ICFP)
- **Applies fully.** The advice is about prose structure and does not depend on the field. PL papers
  rely on long noun phrases ("the free monad over the polynomial functor induced by the signature
  Σ"), which tend to separate subject and verb and push new terms into the topic position. Defining
  such phrases first and then referring back to them as old information is the fix.
- **Old-before-new matches how a technical development is built.** A definition is new information
  in the stress position. Afterwards it should appear as old information in the topic position of the
  sentences that use it ("This coalgebra ..."). Introducing notation in the middle of a sentence about
  something else violates the expectation.
- **Logical-gap detection works as a review tool for proofs and derivations.** A step whose sentence
  has no backward link is often a skipped lemma or an unstated assumption. This is useful when
  reviewing pearls and calculational proofs. Compare [[lamport-21st-century-proof]], which tackles
  the same problem with structured proofs.
- **Locating the action in verbs** suits explanations of type-driven development: "the type checker
  rejects ...", "the index refines ..." rather than "there is a check of ...".
- **Limits:** the article works at the sentence and paragraph level. It says nothing about paper
  structure, contributions or evaluation; for those see [[mensh-kording-ten-simple-rules]] and
  [[peyton-jones-great-research-paper]]. Its examples come from experimental science, but no principle
  depends on that.

## Related
- [[mensh-kording-ten-simple-rules]] — applies the same context-first idea at paragraph and paper
  scale (C-C-C, Rule 3), and its rule against changing words for the same concept fits the topic-position
  continuity here. It cites this article (ref. 17).
- [[whitesides-writing-a-paper]] — disagreement: Whitesides says "use the active voice whenever
  possible", while this article treats rote adherence to the active voice as a mistake and defends
  passives that keep the topic in place
- [[knuth-mathematical-writing]] — sentence-level advice for mathematical prose
- [[lamport-21st-century-proof]] — another way to expose logical gaps in an argument
- [[zobel-writing-for-computer-science]] — CS-specific style guide that covers the same ground more broadly
