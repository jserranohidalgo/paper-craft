---
id: lamport-21st-century-proof
type: source
title: "How to Write a 21st Century Proof"
authors: [Leslie Lamport]
year: 2012
published_in: "Journal of Fixed Point Theory and Applications 11 (2012), doi:10.1007/s11784-012-0071-6 (published 6 March 2012; issue pages 43–63 unverified)"
url: https://lamport.azurewebsites.net/pubs/proof.pdf
access: open
fidelity: full-text
retrieved: 2026-11-01
topics: [proofs-and-math, structure, prose, revision]
---
# How to Write a 21st Century Proof — Leslie Lamport, 2012

Read from the author's PDF (dated 23 November 2011, "minor change on 15 January 2012"). Locators are the PDF's page
numbers and section numbers. It updates Lamport's earlier **"How to Write a Proof"**, in *Global Analysis in Modern
Mathematics* (Publish or Perish, 1993), pp. 311–321, also in *American Mathematical Monthly* 102(7):600–608, 1995 (as
cited in ref. [5] of this paper). The 1993 paper first proposed structured proofs and recounted how they exposed an
error in a published proof of the Schroeder–Bernstein theorem (p. 16). The earlier paper was not read for this page.

## Gist
Mathematicians write formulas in symbols but still write proofs as 17th-century prose. Lamport argues that this makes
proofs both hard to read and prone to error. His remedy is two principles, **structure** and **naming**: a proof is a
numbered hierarchy of steps, each step has its own (sub)proof, each proof cites by name the facts it uses, and each
proof ends with a Q.E.D. step. He restructures Spivak's four-sentence proof of a Mean Value Theorem corollary and
shows that it hides a step that cannot be proved and never says why it proves the corollary (§2). He then presents
the TLA+ proof constructs (ASSUME/PROVE, SUFFICES, PICK, CASE, local definitions) as an informal vocabulary (§4), and
answers common objections (§6). This is the standard reference for writing a long proof so that a reader, or the
author, can check it.

## Key advice
1. **Structure every non-trivial proof as a numbered sequence of assertions, each with its own proof.** Structure makes clear whether a sentence asserts a new fact or justifies an earlier one (§1, p. 1; §2, pp. 3–5).
2. **Name everything and cite by name.** Number the steps, name the assumptions (1.1, 1.2), name the objects ("Let's give the nameless interval … the name I"), and have each step's proof list exactly the steps, hypotheses and theorems it uses (§1, p. 1; §2, p. 6).
3. **End every (sub)proof with a Q.E.D. step whose proof shows why the steps establish the goal.** In Spivak's proof the reader is never told why the steps prove the corollary. A mandatory Q.E.D. step makes that "gaffe" impossible (§2, p. 5).
4. **Open with a SUFFICES step when you reduce the goal.** "It suffices to assume a, b ∈ I and a < b and prove f(b) > f(a)" makes the reduction explicit and gives it a justification ("by definition of increasing") (§2, pp. 5–6; §4.1, pp. 11–12).
5. **Imagine a curious child asking "Why?" after every assertion.** This is how hidden uses of earlier theorems surface, e.g. that differentiability implies continuity (§3, pp. 6–7).
6. **Add detail by adding levels, not lemmas or longer paragraphs.** When a step's justification grows, replace its paragraph with a structured sub-proof (2.1, 2.2, 2.3 Q.E.D.). Readers can skip the indented detail, and the interesting results aren't buried "in a sea of lemmas" (§3, p. 8).
7. **Keep each level to about 4–10 steps** (§4.1, p. 12).
8. **Make the scope of every assumption explicit.** Prose proofs are hard partly because it is unclear how long an assumption stays in force. ASSUME/PROVE, CASE and PICK bound it, and a step may cite only earlier steps at its own level or at enclosing levels (§4.1, pp. 10–13; §4.2, p. 13).
9. **Use equational (calculational) chains for the lowest level, each relation justified in brackets.** On paper, equational proofs work well only where each relation's proof is very short (§4.3, p. 14, Fig. 5).
10. **Put a proof sketch between a statement and its proof, at any level.** The sketch explains the intuition and key steps, and a reader can stop there. A sketch is not a proof (§4.4, pp. 14–15; §6, p. 18).
11. **For a long proof, publish the sketch and put the full structured proof online (appendix or supplement).** A referee complained that his long proofs did not "distinguish the trivial manipulations from the nontrivial or surprising parts". His answer is proof sketches, with the detail moved to an online appendix (§5, p. 17).
12. **Treat formal, machine-checkable proof as the ideal that informal structure approximates.** You should be able to keep answering "why?" down to the axioms. Learning to write formal proofs teaches what a proof is (§4.5, pp. 15–16; Appendix).
13. **Separate readability from rigour.** Lamport now presents structure as a readability device in its own right, hoping it will lead to more rigour. Asking for both at once was "too high a barrier" (§1, p. 2).

## Checks a reviewer/author can apply
- Is every proof longer than ~10 lines (Lamport's own threshold, p. 16) structured into numbered steps, or at least into announced sub-goals?
- Does each step's justification name the hypotheses, earlier steps, lemmas or laws it uses (e.g. "by the functor composition law and step 2"), rather than "clearly" or "it follows"?
- Does the proof make clear why the final step establishes the theorem, i.e. is there an explicit Q.E.D./conclusion step?
- Is any reduction of the goal (WLOG, "it suffices", "by coinduction it suffices to exhibit a bisimulation") stated as a step with its own justification?
- Is the scope of each assumption, case split and chosen witness clear: where does each case end, and are the cases shown to be exhaustive?
- Are equational chains annotated with a justification for every `=`/`≤` step?
- Does every long proof have a sketch giving the key idea, so a reader can skip the detail?
- If proofs are moved to an appendix or a mechanisation, does the main text keep a sketch that says which steps are non-trivial?
- Has the author played the "curious child" on each step: is any used fact (e.g. naturality, a fusion law, strict positivity) left implicit?

## Notable quotes
- "Making proofs easier to understand is easy. It requires only the simple application of two principles: structure and naming." (§1, p. 1)
- "Structuring proofs makes it possible to avoid errors; hard work is needed to make it probable." (§1, p. 1)
- "The only way to avoid errors is to be ruthlessly suspicious of everything you believe." (§3, p. 8)
- "Proofs are generally easiest to read if each level contains about 4 to 10 steps." (§4.1, p. 12)
- "Proof sketches are fine, but they are not proofs." (§6, p. 18)
- "A proof should not be great literature; it should be beautiful mathematics." (§6, p. 19)

## Relevance to PL / functional-programming papers (ICFP)
This applies strongly to metatheory (type soundness, adequacy, parametricity, bisimulation and coinduction proofs),
where the cases are many, the ideas shallow, and the bookkeeping heavy. That is Lamport's "mathematically shallow but
complicated" category (§5, p. 16). Many ICFP papers already mechanise their proofs in Agda/Coq/Lean. Lamport's
advice then becomes: the paper should give a structured *informal* proof or proof sketch whose steps line up with the
named lemmas in the artifact. Functional programmers' calculational style (Bird–Meertens, fold fusion, functor and
monad laws used as rewrite steps) is his §4.3 equational proof. Annotate every step with the law used, and use the
style only where each step is short. For a type-driven-development paper (functors, coalgebras), the "name everything"
rule means: name every law (identity, composition, naturality, the coalgebra-homomorphism square), and cite it at the
step where it is used. Where it fits less well: a functional pearl, which values a short, elegant derivation
(see [[bird-how-to-write-functional-pearl]]). There a fully hierarchical proof may be heavier than the reader wants,
and a well-annotated calculation is the better format.

## Related
- [[knuth-mathematical-writing]] — Lamport's 1987 guest lecture there (pp. 69–72) already pushes tabular "statement-reason" proofs; Knuth's rules ask for proofs that announce goals and sub-goals.
- [[halmos-how-to-write-mathematics]] — **disagreement**: Halmos dislikes symbol-heavy, coded presentation and wants prose recipes in place of bare chains of equalities. Lamport calls prose "a poor medium". (In Knuth's course Halmos rejected tabular proofs, then conceded that an outline form might help.) They agree on stating the goal first and on rewriting.
- [[bird-how-to-write-functional-pearl]] — calculational proofs as the FP form of Lamport's equational proofs.
- [[dreyer-papers-people-can-read]] — on separating proof detail from the main story so a PL paper stays readable.
