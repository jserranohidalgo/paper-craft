---
id: examples-and-key-ideas
type: concept
title: "Examples first and the key-ideas section"
updated: 2026-11-01
sources: [peyton-jones-great-research-paper, dreyer-papers-people-can-read, ramsey-technical-writing-two-hours, ernst-how-to-write-technical-paper, widom-tips-technical-papers, halmos-how-to-write-mathematics, shaw-writing-good-se-research-papers, knuth-mathematical-writing]
---
# Examples first, and the key-ideas section

## Consensus
Convey the **intuition first, by example, and only then the general case**. Once readers have the
intuition they can follow the details, but not the other way round
[[peyton-jones-great-research-paper]]. Strong PL papers put a **"key ideas" / overview section** between
the introduction and the formal development: concrete examples and high-level intuition, without the
general solution [[dreyer-papers-people-can-read]]. One **running example** threads through the whole
paper.

## Guidance
1. **Example before definition.** Peyton Jones's parody opening, "Consider a bifircuated semi-lattice D…",
   "sends readers to sleep, and/or makes them feel stupid". His test for a good paper is "Is there any
   typewriter font?" early on [[peyton-jones-great-research-paper]].
2. **Include a key-ideas section.** It forces you to have a takeaway. Many readers only want the takeaway,
   and for readers who want the detail it serves as scaffolding [[dreyer-papers-people-can-read]].
3. **Use a running example.** Ideally one example appears in every section [[ramsey-technical-writing-two-hours]],
   [[widom-tips-technical-papers]]. It amortises the cost of explanation, even though it is harder to find
   [[ernst-how-to-write-technical-paper]].
4. **Illustrate every general or abstract statement with an example**, and announce any pedagogical
   simplifications ("lies") [[ramsey-technical-writing-two-hours]].
5. **Pair the central example with a counterexample** that shows where the result stops
   [[halmos-how-to-write-mathematics]].
6. **Explain why the example keeps the essence of the real problem**, and say something about scale. Toy
   examples often fail to persuade, except for standard model problems
   [[shaw-writing-good-se-research-papers]].
7. **Give key definitions twice**: formally, and in a complementary informal way (an intuition, a
   universal property, an example) [[knuth-mathematical-writing]].
8. **Choose examples whose names mean something.** Ernst bans `foo`/`bar` and made-up code
   [[ernst-how-to-write-technical-paper]]. In PL theory, small standard examples (`Maybe`, `List`, a toy
   expression language) are legitimate. The rule that carries over is *meaningful* names, not real-world
   code (see [[disagreements]]).

## ICFP / type-driven-development notes
- For a paper on functors and coalgebras, show the programmer-facing payoff in Haskell, Agda or Idris
  *before* `F A → A`. The categorical structure then explains what the reader has already seen working.
- Keep code notation and mathematical notation visibly apart, and say which is which
  [[knuth-mathematical-writing]] (see [[mathematics-and-proofs]]).
- For pearls, the derivation *is* the example. Keep it brisk and self-contained
  [[bird-how-to-write-functional-pearl]].

## Checks
- Does concrete code or an example appear on page 1–2, before the general definitions?
- Is there a key-ideas or overview section a reader could stop after and still get the takeaway?
- Is there one running example used across sections?
- Is each abstract definition or theorem followed (or preceded) by an example?
- Is there a counterexample or a stated boundary of the result?
- Does the paper justify that its example is representative?

## Related
[[introduction-and-contributions]] · [[paper-structure]] · [[mathematics-and-proofs]]
