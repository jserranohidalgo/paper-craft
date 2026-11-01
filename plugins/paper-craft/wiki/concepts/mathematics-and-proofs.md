---
id: mathematics-and-proofs
type: concept
title: "Mathematical writing, notation and proofs"
updated: 2026-11-01
sources: [knuth-mathematical-writing, halmos-how-to-write-mathematics, lamport-21st-century-proof, ramsey-technical-writing-two-hours, widom-tips-technical-papers, zobel-writing-for-computer-science, dreyer-papers-people-can-read, ernst-how-to-write-technical-paper]
---
# Mathematical writing, notation and proofs

This page matters most for papers about functors, (co)algebras and type-driven development, where
definitions, laws and proofs carry the contribution.

## Consensus
- **Fix the notation before writing, then never change it.**
- **Keep the argument in the prose that surrounds the formulas.**
- **State the theorem before the proof**, in one precise sentence.
- **Make every justification explicit.**

## Guidance
### Notation and naming
1. **Think about the alphabet first.** Use one symbol per concept, and never one symbol for two things
   [[halmos-how-to-write-mathematics]], [[knuth-mathematical-writing]] (rule 14). Give each concept one
   name ("name your baby" [[dreyer-papers-people-can-read]]; "consistent names"
   [[ramsey-technical-writing-two-hours]]; no elegant variation [[ernst-how-to-write-technical-paper]]).
2. **Define every variable before use, and only once**, like a program variable
   [[widom-tips-technical-papers]]. Explain each Greek letter and variable convention (e.g. that ρ stands
   for an environment), and **give the type of every operation** [[ramsey-technical-writing-two-hours]].
3. **For each new concept, list its properties.** Name and type each property, and say who guarantees it
   [[ramsey-technical-writing-two-hours]] (Guideline 1). Decide whether a structure is presented by its
   *model* (Hoare's abstraction style) or by its *equations* (the algebraic style), and say so
   [[ramsey-technical-writing-two-hours]].
4. **Keep code and mathematics visibly apart.** Never let `p[r]` or `*` creep into the maths unless it is
   code [[knuth-mathematical-writing]]. In FP papers, distinguish `Fix f` / `cata alg` from `μF` / `⦇α⦈`,
   and never drift between them for the same object.
5. **When a theorem has too many hypotheses, name the concept they describe** (e.g. "a lawful traversable
   functor") [[halmos-how-to-write-mathematics]].
6. **Avoid subscripted subscripts. Number only the displays you reference** [[knuth-mathematical-writing]],
   [[halmos-how-to-write-mathematics]].

### Prose around formulas
7. **Separate formulas with words.** Don't start a sentence with a symbol. Use words rather than ∀, ∃ or ⇒
   in prose (except in sections that are *about* logic) [[knuth-mathematical-writing]] (rules 1–3),
   [[halmos-how-to-write-mathematics]].
8. **The "blah" test.** Replace every non-trivial formula with "blah"; the paragraph should still read as
   an argument [[knuth-mathematical-writing]].
9. **Give key definitions twice**: formally and informally [[knuth-mathematical-writing]].

### Theorems and proofs
10. **Introduce each theorem with a full sentence.** Its statement should be short, self-contained, free of
    irrelevant hypotheses, and should name every object it mentions [[knuth-mathematical-writing]] (rules
    4–5), [[halmos-how-to-write-mathematics]] (§11). Make the status of each claim clear
    [[halmos-how-to-write-mathematics]] (§10).
11. **Structure long proofs.** Use hierarchically numbered steps with an explicit Q.E.D. step. Each step
    names what it uses (hypotheses, earlier steps, lemmas, laws) instead of saying "clearly". Play the
    "curious child" asking "why?" at every step [[lamport-21st-century-proof]]. Lamport's threshold is
    about 10 lines.
12. **Announce the strategy** ("by coinduction", "this is fold fusion") and give a sketch, so a reader can
    skip the details [[knuth-mathematical-writing]] (rule 19), [[lamport-21st-century-proof]].
13. **Prefer direct proofs to proofs by contradiction** [[knuth-mathematical-writing]].
14. **Don't repeat a proof; extract the shared lemma** [[halmos-how-to-write-mathematics]] (§12). In
    datatype-generic work, that lemma is often the real contribution.
15. **Annotate every step of an equational chain** with the law it uses, e.g. `= { functor composition }`.
    This reconciles the calculational style (Lamport §4.3) with Halmos's dislike of bare chains of
    equalities (see [[disagreements]]).
16. **Argue that an algorithm is correct.** Many papers never say why the reader should believe it is
    [[zobel-writing-for-computer-science]].

## ICFP notes
- Mechanised proofs: keep a structured informal proof or sketch in the paper whose steps line up with the
  named lemmas in the artefact [[lamport-21st-century-proof]]. ICFP 2027 requires the proof scripts at
  submission and asks for the axioms used to be stated [[icfp]].
- Theorem *statements* must be in the main text. Proof details may go in the appendix
  [[widom-tips-technical-papers]], [[icfp]].
- For pearls, a well-annotated calculation is preferable to a fully hierarchical proof
  [[lamport-21st-century-proof]], [[bird-how-to-write-functional-pearl]].

## Checks
- Is there a notation table or convention paragraph, and is any symbol used for two things?
- Does every operation have its type given? Is every Greek letter explained?
- Do any two formulas sit side by side without a connecting word? Does any sentence start with a symbol?
- Does each paragraph with formulas pass the "blah" test?
- Is each theorem introduced by a sentence, stated in one precise sentence, with every object named?
- Do proofs longer than about 10 lines have structure, named justifications and a sketch?
- Does every step of each equational chain carry a hint?
- Are the laws used (identity, composition, naturality, the homomorphism square, fusion) named and cited at the step that uses them?

## Related
[[claims-and-evidence]] · [[prose-and-flow]] · [[examples-and-key-ideas]]
