---
id: author-self-check
type: checklist
title: "Author self-check before submission (ICFP-style regular paper)"
updated: 2026-11-01
---
# Author self-check before submission

Use this list for a regular research paper. Each item links to the concept page that justifies it. For a
**Functional Pearl** or an **Experience Report**, first apply [[paper-genres]], which switches off or
replaces several items. Items marked ⚖ are judgement calls (see [[disagreements]]); flag them, don't fail
them.

## 0. Genre and venue
- [ ] The category is chosen and marked correctly: pearl title/subtitle, or "(Experience Report)" [[paper-genres]], [[icfp]].
- [ ] Format: acmsmall, anonymous review, no more than 25 pp (12 pp for an ER) excluding bibliography and appendix [[icfp]].
- [ ] Anonymity: own work cited in the third person, no external links, no identifying acknowledgements [[icfp]].
- [ ] AI Use section, if AI helped produce code, proofs, data or tools (ICFP 2027) [[icfp]].
- [ ] Mechanised proofs are in the anonymised supplement, and the axioms used are stated (ICFP 2027) [[icfp]].

## 1. Framing
- [ ] The one idea can be stated in a single sentence, and the paper contains that sentence [[research-framing]].
- [ ] The main claim is refutable and carried by an achievement verb [[research-framing]].
- [ ] Heilmeier Q1–Q4 are answered in plain words in the abstract and introduction [[research-framing]].
- [ ] If the paper is an "X-theoretic account", the payoff is shown on a real example [[research-framing]].

## 2. Title and abstract
- [ ] The title names the one idea [[title-and-abstract]].
- [ ] The abstract runs context → gap → idea → result → significance, and states results rather than topics [[title-and-abstract]].
- [ ] The body delivers everything the abstract promises [[title-and-abstract]].

## 3. Introduction
- [ ] It covers the problem, why it matters, why it is hard, why prior work falls short, and the key idea [[introduction-and-contributions]].
- [ ] It ends with bulleted, refutable contributions, each with a forward reference that lands [[introduction-and-contributions]].
- [ ] ⚖ The opening suits the audience: example first, or context then example [[disagreements]] D1.
- [ ] Limitations are mentioned early [[claims-and-evidence]].

## 4. Structure
- [ ] There is a key-ideas or overview section with a concrete example before the formal development [[examples-and-key-ideas]].
- [ ] A running example is used across sections [[examples-and-key-ideas]].
- [ ] The headings, read in order, form the argument. There is no chronological narrative or unlabelled strawman [[paper-structure]].
- [ ] The conclusion adds analysis instead of repeating the introduction [[paper-structure]].
- [ ] The paper stands alone without its appendix [[paper-structure]].

## 5. Claims and evidence
- [ ] Each contribution's evidence matches its kind of claim, and compound claims are validated clause by clause [[claims-and-evidence]].
- [ ] Nothing partial is presented as done (Patterson's commandment II) [[claims-and-evidence]].
- [ ] "Automatic", "general", "complete" and "sound" hold without hidden exceptions [[claims-and-evidence]].
- [ ] Empirical parts, if any, follow the SIGPLAN Empirical Evaluation checklist [[icfp]].

## 6. Mathematics and proofs
- [ ] The notation is fixed: one symbol per concept, every operation typed, code and maths kept apart [[mathematics-and-proofs]].
- [ ] Each theorem is introduced by a sentence and stated precisely. Long proofs are structured and sketched [[mathematics-and-proofs]].
- [ ] Every step of each equational chain carries a hint, and the laws used are named [[mathematics-and-proofs]].
- [ ] Every paragraph containing formulas passes the "blah" test [[mathematics-and-proofs]].

## 7. Related work
- [ ] Each entry is a comparison (what it does, its limits, our delta), not a list [[related-work]].
- [ ] ⚖ The placement is justified, and the closest work is positioned in the introduction [[related-work]], [[disagreements]] D3.
- [ ] The BibTeX entries are verified and none are fabricated [[related-work]].

## 8. Prose
- [ ] Old before new; one point per paragraph; coherent topic positions [[prose-and-flow]].
- [ ] Consistent names, with no synonyms for one concept and no overloaded names [[prose-and-flow]].
- [ ] The lint rules pass: no dangling "this", no "clearly/obviously/trivially", no "etc." [[prose-and-flow]].

## 9. Process
- [ ] At least one expert and one non-expert outside the author team have read the paper and said where they got lost [[writing-process-and-feedback]].
- [ ] The closest competing group was asked whether its work is described fairly ⚖ (double-blind: do this after decisions, or via a non-identifying route) [[writing-process-and-feedback]].
- [ ] The paper has been given as a talk [[writing-process-and-feedback]].
- [ ] One command builds the PDF [[writing-process-and-feedback]].
