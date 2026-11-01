---
id: whitesides-writing-a-paper
type: source
title: "Whitesides' Group: Writing a Paper"
authors: [George M. Whitesides]
year: 2004
published_in: "Advanced Materials 16(15):1375–1377, 4 August 2004 (based on a group handout dated 4 October 1989)"
doi: 10.1002/adma.200400767
url: https://www.chemistry.nat.fau.eu/files/2019/07/whitesides.pdf
access: open
fidelity: full-text
retrieved: 2026-11-01
topics: [process, structure, introduction, abstract, figures, prose, revision]
---
# Whitesides' Group: Writing a Paper — George M. Whitesides, 2004

The publisher version (Wiley, DOI above) is paywalled. The URL is an open copy of the published
3-page PDF hosted by FAU Erlangen-Nürnberg. The text was read in full from that copy. It is an OCR
scan, so a few characters may be garbled, and the quotes below were checked against the context.
Locators give the journal page (1375–1377) and the section number.

## Gist
Whitesides wrote this as a handout for his Harvard chemistry group. Its claim is that a paper is the
real product of research ("interesting and unpublished" counts as non-existent), and that the
*outline* is the tool for both writing the paper and running the research. An outline is a set of
organised data (figures, tables, schemes, equations) with objectives, hypotheses and conclusions
attached. It is not an outline of prose. Student and advisor iterate on it, starting early, until
the data and the organisation are agreed. Only then is text written. Short rules follow on the
introduction, results headings, conclusions and style. The piece is worth reading because it treats
writing as a way of planning research: a good paper outline is a good research plan. Much of the
detail is specific to experimental chemistry.

## Key advice
1. **Write papers from outlines, not from prose drafts.** Most of the thought goes into organising
   the data and the analysis. It is cheaper to iterate several outlines than several full texts, and
   once the outline is agreed "the supporting text can be assembled fairly easily" (§2.1, p.1375).
2. **Start outlining early, and use the outline to steer the research.** Do not wait until data
   collection is "complete". Write possible outlines as soon as you see the basic structure of a
   project, and mark where missing data will go and what you expect it to show (§1, §2.2, p.1375–1376; §2.4, p.1377).
3. **Brainstorm, then sort ideas into Introduction / Results and Discussion / Conclusions.** Ask "Why
   did I do this work?", "What does it mean?", "What hypotheses did I mean to test?", "What ones did I
   actually test?" The objectives of the finished paper may differ from the ones used to start the work,
   and that is fine (§2.2, p.1375).
4. **Organise the outline and the paper around easily assimilated data, not text.** Figures, tables,
   schemes and equations carry the paper. The text only explains them. Whitesides may redraw a figure
   five to ten times to find the clearest form (§2.2, p.1376; §2.3 item 5; §2.4).
5. **Write the abstract last.** In the outline: "Do not write an abstract." It can be written when the
   paper is complete (§2.3 item 3, p.1376).
6. **Write the first paragraph or two of the introduction in full, and work on the opening sentence.**
   The opening sentence should state the objective concisely and say why it matters. The introduction
   should cover objectives, justification, background (who has done what, and our own previous work),
   guidance on what to watch for, and the expected conclusion (§2.3 item 4, p.1376).
7. **Use specific, informative section headings that state findings.** Prefer "The Rate of
   Self-Exchange Decreases with the Polarity of the Solvent" to "Measurement of Rates" (§2.3 item 5, p.1376).
8. **Make the conclusions a higher level of analysis, not a summary.** List them as short phrases, do
   not repeat the results, and state the significance explicitly (§2.3 item 6, p.1377).
9. **Order by importance, not chronology.** Start with the most important results. Readers do not care
   about the path from early failures to final success (§2.4, p.1377). Shorter papers are easier to read.
10. **Sentence-level style rules.** No nouns used as adjectives ("formation of ATP", not "ATP
    formation"). "This" is always followed by a noun. Report experimental results in the past tense.
    Use the active voice whenever possible. Complete every comparison ("higher ... than chlorine")
    (§3, p.1377).

## Checks a reviewer/author can apply
- Was an outline built from the figures, tables, equations and theorems before the prose was written,
  and does every section's main artefact appear in it?
- Does the paper's structure follow the order of importance, not the order in which the work was done?
  (No "first we tried X, which failed" narrative.)
- Does the first sentence of the introduction state the objective of the work and why it matters?
- Does the introduction cover objectives, justification, background (including the authors' own
  prior work) and guidance on what to watch for?
- Do section and subsection headings state findings or claims, rather than generic labels ("Results",
  "Implementation")?
- Does the conclusion add a higher-level analysis and state the significance, instead of restating the
  results?
- Could the main data artefacts (figures, tables, key definitions or theorems) be read alone, so that
  the text is an explanation of them?
- Is every "this" followed by a noun, and is every comparison complete ("faster than what")?
- Was the abstract written (or rewritten) after the rest of the paper was stable?

## Notable quotes
- "If your research does not generate papers, it might just as well not have been done." (§1, p.1375)
- "A good outline for the paper is also a good plan for the research program." (§1, p.1375)
- "Much of good science is opportunistic and revisionist." (§2.2, p.1375)
- "The text in the paper serves just to explain the data, and is secondary." (§2.3 item 5, p.1376)
- "The Conclusions section should be just that, and not a summary." (§2.3 item 6, p.1377)
- "Do not wait until the "end". The end may never come." (§2.4, p.1377)

## Relevance to PL / functional-programming papers (ICFP)
- **Outline-first carries over directly, with different artefacts.** In a PL paper the "data" are the
  key definitions (types, functors, coalgebras), the typing rules, the main theorems and lemmas, the
  running example and its code, and any benchmark tables. An outline that lists these in order, each
  with a one-line claim, is the PL version of Whitesides' data outline. The paper's argument should be
  readable from the definitions and theorems alone.
- **Claim-stating headings** suit PL papers well: "Every lawful lens is a coalgebra for the store
  comonad" is more useful than "Coalgebras". This echoes [[mensh-kording-ten-simple-rules]] Rule 7.
- **Order by importance:** do not walk the reader through the failed encodings before the one that
  works. If a naive attempt is useful to motivate the design, keep it short and say clearly that it
  serves as motivation. Functional pearls (see [[bird-how-to-write-functional-pearl]]) are a partial
  exception, since the derivation itself is the content. Even there the order is a cleaned-up logical
  derivation, not a lab diary.
- **Conclusions as higher-level analysis** maps onto what an ICFP discussion/conclusion section
  should do: say what the abstraction buys and where it does not apply, rather than repeat the
  contributions list.
- **Does not apply:** the ACS style, double spacing, the Experimental/Microfilm sections and the
  past-tense rule for experimental results. PL papers describe definitions and theorems in the present
  tense. The "active voice whenever possible" rule should be weighed against
  [[gopen-swan-science-of-scientific-writing]], which argues that the passive is sometimes the better
  choice.

## Related
- [[mensh-kording-ten-simple-rules]] — the same outline-first process (Rule 9), conclusion-stating
  headings (Rule 7) and rejection of chronological order (Rule 3)
- [[gopen-swan-science-of-scientific-writing]] — disagrees on "use the active voice whenever possible":
  the passive can be the right choice when it keeps the story's subject in the topic position
- [[peyton-jones-great-research-paper]] — also treats writing as part of doing the research
- [[heilmeier-catechism]] — the introduction elements (objective, why important, background) match its first questions
- [[widom-tips-technical-papers]] — similar list of required introduction elements
