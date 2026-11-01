---
id: bird-how-to-write-functional-pearl
type: source
title: "How to Write a Functional Pearl"
authors: [Richard Bird]
year: 2006
published_in: "talk slides (invited talk, ICFP 2006, Portland, Oregon); slides republished as supplementary material to J. Gibbons, 'Editorial', Journal of Functional Programming 20(1):1, January 2010, doi:10.1017/S0956796809990256"
url: https://static.cambridge.org/content/id/urn:cambridge.org:id:article:S0956796809990256/resource/name/S0956796809990256sup001.pdf
access: open
fidelity: full-text
retrieved: 2026-11-01
topics: [pearls, venue-norms, reviewing, prose, structure, revision, process]
also_folded_in:
  - "J. Gibbons, 'Functional Pearls' (JFP pearls-editor note, written 2009): https://www.cs.ox.ac.uk/people/jeremy.gibbons/pearls/"
  - "W. Swierstra, 'Functional pearls' (current JFP pearls-editor page, extends Gibbons): https://webspace.science.uu.nl/~swier004/pearls.html"
  - "ICFP 2027 Call for Papers, 'Functional Pearls': https://icfp27.sigplan.org/track/icfp-2027-icfp-papers"
---
# How to Write a Functional Pearl — Richard Bird, 2006

## Gist
Ten slides from Bird's ICFP 2006 invited talk, written at the PC chair's request because submitted pearls "somehow
miss the mark, by being too trivial, too complicated, or somehow not quite the elegant solution one hopes for"
(slide 04). Bird, who edited JFP's Functional Pearls column from its start in 1990, defines pearls as "polished,
elegant, instructive, entertaining" (slide 05), gives the four stop-reading instructions he sent JFP reviewers
(slide 09), and offers concrete writing advice: throw away the research-paper rule book, be short,
self-contained and engaging, tell a story with surprise, give the talk before the next draft, and polish after a
long rest (slides 10–11). The talk is the root of both JFP's pearl guidance (Gibbons, Swierstra) and the ICFP call's
pearl criteria, which repeat Bird's reviewer instructions almost word for word. This page folds those three
descendant sources in, each cited separately. The full slide text was read (the copy is the JFP supplementary PDF
linked from Gibbons's 2010 editorial; the PDF's own metadata dates it 20 Sep 2006).

## Key advice
1. **A pearl is polished, elegant, instructive and entertaining, not a short research paper.** Bird gives those four
   words as the summary of what a pearl is (slide 05). Gibbons adds that pearls "are not just shorter versions of
   standard research papers; they are not judged by the same criteria, and should not have the same structure"
   (Gibbons page, "What is a Functional Pearl?").
2. **Know the classic pearl kinds.** Bird lists "instructive examples of program calculation or proof", "nifty
   presentations of old or new data structures" and "interesting applications and programming techniques"
   (slide 08). Swierstra adds "an innovative usage of types or mathematical structure" and says the list is not
   exhaustive. ICFP 2027 adds "a new and thought-provoking way of looking at an old idea" and classroom expositions,
   and states there is "no requirement or expectation" that a pearl develop a program (CfP, "Functional Pearls").
3. **Write so that a reviewer never wants to stop reading.** JFP reviewers are told to stop when they get bored, the
   material gets too complicated, too much specialist knowledge is needed, or the writing is bad (slide 09). Gibbons
   and Swierstra keep these instructions, and the ICFP call turns them into rejection criteria.
4. **Throw away the rule book for research papers.** Pearls drop the standard framing (slide 10). Gibbons: they
   "need not have the typical academic paraphernalia of abstract, introduction, conclusion, related work, and
   thorough referencing". Swierstra: they need no "extensive discussions regarding future work or related work".
5. **Get in quick, get out quick; be self-contained.** No "long lists of references and related work" (slide 10).
   Gibbons gives 6 to 10 pages as the target length and the "short story" as the model: "brisk, engaging, accessible,
   surprising". ICFP allows 25 pages but still asks for "concise".
6. **Tell a story, with some surprise, and engage the reader.** "Writing and reading are joint ventures" (slide 10).
   Swierstra adds that good pearls are "sometimes, in their own way, funny" and may "experiment with forms of
   writing".
7. **Imitate a stylist you admire.** Bird names Martin Gardner and Don Knuth as his own models (slide 10); cf.
   [[knuth-mathematical-writing]].
8. **Give the talk before the next draft.** Present the pearl to non-specialists, students or your department. If
   you changed the order of presentation for the talk, consider using that order in the next draft (slide 11).
9. **Let it rest, then polish again.** "Put the pearl away for a couple of months at least" and then polish it again
   (slide 11). Most pearls "need more time in the oyster" (slide 09). ICFP: "The key to writing a good pearl is
   polishing."
10. **Know when it is not a pearl.** "Some pearls are better serviced as standard research papers" (slide 09). If the
   value lies in new results that need related work and evaluation, write a regular paper.
11. **Equational reasoning is the house style.** Bird's agenda: show how efficient algorithm design can be "expressed,
   organised, taught and communicated through the laws of functional programming". A typical pearl calculates an
   efficient program from a clear but inefficient specification (slide 07).
12. **ICFP pearls must be labelled.** Mark the submission as a pearl on the form and put "Functional Pearl" in the
   title or subtitle so reviewers apply pearl criteria. Pearls are "valued as highly and judged as rigorously as
   ordinary papers" (ICFP 2027 CfP). Same 25-page limit as regular papers. See [[icfp]].

## Checks a reviewer/author can apply
- Can the pearl's single idea be stated in one sentence, and is it the only thing the paper is about?
- Does the paper start on the problem within the first page, without a long motivation, contribution list or
  related-work survey ("get in quick")?
- Does it end soon after the payoff, without a future-work section ("get out quick")?
- Can a general ICFP/JFP reader follow it with no specialist background, and is every non-standard notion
  introduced in the text (self-contained)?
- At any point would a reviewer stop reading because they are bored, lost in complexity, missing specialist
  knowledge, or put off by the prose? Mark each such place.
- Is there a moment of surprise: a derivation step, an unexpected law, or an old idea seen anew?
- Is it instructive: does the reader take away a reusable technique, law or idiom, not just a program?
- Is it entertaining and polished: is every sentence and every line of code needed, and is the notation uniform?
- Has the author given it as a talk and fed the talk's order back into the draft?
- Would it be better as a regular paper (new results that need evaluation and related work)?
- For ICFP: is "Functional Pearl" in the title or subtitle and is the pearl box ticked? For JFP, is it roughly 6–10
  pages (Gibbons/Swierstra guidance)?

## Notable quotes
- "Well done Functional Pearls are often the highlight of an ICFP conference, but many of the submitted ones
  somehow miss the mark, by being too trivial, too complicated, or somehow not quite the elegant solution one hopes
  for." (slide 04, quoting the PC chair's brief to Bird)
- "So, pearls are polished elegant instructive entertaining" (slide 05)
- "Some pearls are better serviced as standard research papers. Most need more time in the oyster." (slide 09)
- "Throw away the rule book for writing research papers;" / "Get in quick, get out quick;" (slide 10)
- "If you changed the order of presentation for the talk, consider using the new order in the next draft;"
  (slide 11)
- "A pearl is likely to be rejected if its readers get bored, if the material gets too complicated, if too
  much-specialized knowledge is needed, or if the writing is inelegant." (ICFP 2027 CfP, "Functional Pearls")

Slide numbers are the ones printed on the slides (03–12; the title slide is 03), not PDF page numbers.

## Relevance to PL / functional-programming papers (ICFP)
- This is the defining source for the ICFP Functional Pearl category. The ICFP call's criteria (concise,
  instructive, entertaining; reject if boring, too complicated, too specialised, inelegant) come straight from
  Bird's slide 09.
- It fits papers that calculate a program from a specification, derive a data structure, or show a functor,
  coalgebra or type-driven construction in a new light. Swierstra's added category ("innovative usage of types or
  mathematical structure") covers category-theoretic and type-level pearls directly.
- **Conflict with general paper advice.** Bird tells pearl authors to drop the research-paper conventions that
  most other sources require: explicit contribution lists ([[peyton-jones-great-research-paper]]), structured
  related-work sections ([[zobel-writing-for-computer-science]]) and Heilmeier-style framing
  ([[heilmeier-catechism]]). A reviewer skill must therefore switch rubrics once a paper is labelled as a pearl.
- **Does not apply** to regular ICFP research papers, which are judged on relevance, correctness, significance,
  originality and clarity, nor to experience reports. ICFP also allows pearls up to 25 pages, far longer than
  JFP's short-story target of 6–10 pages. Even so, "concise" still applies, so a 25-page ICFP pearl must still feel
  brisk.
- **Shared ground with general paper advice:** Bird's "give the talk, then reorder the draft" agrees with
  [[peyton-jones-great-research-paper]] and [[dreyer-papers-people-can-read]] on writing for the reader and putting
  examples first.

## Related
- [[icfp]] — pearl category rules, labelling and page limits at ICFP
- [[peyton-jones-great-research-paper]] — "tell a story" and examples first agree with Bird; the contributions-list
  convention is what pearls drop
- [[knuth-mathematical-writing]] — Bird names Knuth as a style model
- [[dreyer-papers-people-can-read]] — writing for a non-specialist reader, as in the stop-reading criteria
- [[halmos-how-to-write-mathematics]] — expository mathematics as story, with rewriting and polishing
- [[heilmeier-catechism]] — the kind of research-paper framing a pearl deliberately leaves out

## Source notes
- **JFP's official pearl definition.** The JFP author-instructions page on Cambridge Core reportedly describes
  Functional Pearls as short (typically 4–10 pages) papers presenting a clever programming idea, and Theoretical
  Pearls as short papers on a theoretical issue relevant to FP. This is unverified: the page returned 404/403 to
  automated fetches, so the wording comes only from search-engine snippets.
- **Editors of the pearl column.** Bird edited it from 1990 to 2009, then Gibbons; JFP front matter of 2014 lists
  Ralf Hinze as Functional Pearls Editor, and Swierstra's page says the editorship has passed to him.
- **Related Bird talk.** The Haskell wiki also lists a related 2006 Bird talk, "Fifteen years of functional pearls"
  (unverified; not consulted).
