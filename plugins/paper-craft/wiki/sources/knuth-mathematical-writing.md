---
id: knuth-mathematical-writing
type: source
title: "Mathematical Writing"
authors: [Donald E. Knuth, Tracy Larrabee, Paul M. Roberts]
year: 1989
published_in: "MAA Notes 14, Mathematical Association of America (1989), ii+115pp; course notes of Stanford CS 209 (autumn 1987); also circulated as Stanford report STAN-CS-88-1193 (unverified)"
url: https://cs.stanford.edu/~knuth/klr.html
access: open
fidelity: full-text
retrieved: 2026-11-01
topics: [proofs-and-math, prose, structure, introduction, reviewing, revision, examples, process]
---
# Mathematical Writing — Knuth, Larrabee & Roberts, 1989

Read from the PDF at https://jmlr.csail.mit.edu/reviewing-papers/knuth_mathematical_writing.pdf (the MAA also hosts
one at https://maa.org/wp-content/uploads/2024/10/NTE14.pdf; Knuth's page above offers the TeX source and errata).
Section numbers (§1, §2, …) were lost when the text was extracted, so locators below give the printed **page number**
and the running-head section title. Pages 1–6 are the "minicourse" rules; most of the rest is lecture transcripts.

## Gist
A 115-page transcript of Knuth's 1987 Stanford course on writing mathematics and computer science, with guest lectures
by Wilf, Ullman, Lamport, Nilsson, van Leunen, Stemer and Halmos. Its core is §1, "Notes on Technical Writing":
27 numbered, concrete rules about formulas, notation and sentences in mathematical prose. These rules are easy to
check mechanically and are aimed at exactly the kind of text an ICFP paper contains: definitions, lemmas, proofs and
code. The rest of the report shows the rules being applied: a sophomore's proof rewritten (pp. 7–8), the problems in
student answers (pp. 9–13), a homework on getting rid of subscripted subscripts (pp. 40–46), refereeing (pp. 31–36),
and Lamport's and Halmos's guest lectures (pp. 69–72, 106–111). Read it as a style checklist for the formal parts of a
paper.

## Key advice
1. **Separate symbols in different formulas with words.** "Consider S_q, q < p" is bad; "Consider S_q, where q < p" is good. Two formulas side by side read as one formula (p. 1, rule 1; repeated on pp. 9 and 12: "Add p k times to c").
2. **Never start a sentence with a symbol.** Put a noun first: "The polynomial xⁿ − a has n distinct zeroes" (p. 1, rule 2).
3. **In prose, write the words for ∴, ⇒, ∀, ∃ and "such that".** The exception is work on logic itself (p. 1, rule 3). Compare the Linderholm example in rule 26 (pp. 5–6), where a symbol-heavy statement of unique factorisation is rewritten as a readable sentence.
4. **Introduce a theorem with a complete sentence or a colon, and make its statement self-contained.** "We now have the following / Theorem. H(x) is continuous" breaks three rules. Better: "We can now prove the following result. Theorem. The function H(x) defined in (5) is continuous." Ideally the lead-in also motivates the theorem (pp. 1–2, rules 4–5).
5. **Use "we" to mean "you and me together", not as a formal "I".** Use it to avoid the passive voice (p. 2, rule 6; p. 10). Halmos, as a guest, preferred the imperative or a neutral form ("Replace x by 7 throughout") (p. 110).
6. **Avoid the homework style: link formulas with running commentary.** A list of formulas is not an explanation (p. 2, rule 10). The sophomore proof on p. 7 is the bad example; its rewrite (p. 8) adds clauses that "keep the reader synchronized with the current goals and subgoals and strategies of the proof".
7. **State definitions twice, in complementary ways, and define every variable when it first appears.** For example, give the set formula and also say it is "the smallest subset … closed under …" (p. 2, rule 11). Literate programming follows the same principle: explain both informally and formally (p. 22).
8. **Motivate, and keep the reader in mind: what do they know, and what do they expect next?** Motivation "only by decree" is risky. Do not praise your own work with superlatives (p. 3, rule 12).
9. **Prose should still read well if every non-trivial formula is replaced by "blah".** Many readers skim formulas on a first reading (p. 3, rule 13).
10. **One notation per concept, one concept per notation; keep index conventions fixed.** For example, use i over 1..m and j over 1..n throughout, with typographic conventions such as lowercase for elements and uppercase for sets (p. 3, rule 14).
11. **Minimise subscripts.** Don't name the elements of a set (X = {x₁,…,xₙ}) unless you need to. Hold back on enumerating, say "S is countable" instead of writing S = {s₁, s₂, …}, and use words ("its counterpart") instead of notation for a correspondence. The homework target is no subscripted subscripts or superscripts (p. 3, rule 15; pp. 41–43).
12. **Display important formulas, and number only the important ones.** Numbering every display is "usually a bad idea" (p. 3, rule 16; p. 10).
13. **"Name and conquer": give a recurring sub-expression a name.** Write "v = c + ku, where k = cᵢ − cⱼ + 1" rather than repeating the long form (p. 12).
14. **Sentences must parse left to right without backtracking.** "We prove that A and B implies C" first looks as if A is being proved. Write "We prove that the two conditions A and B imply C" (p. 3, rule 17; p. 13).
15. **Make the opening paragraph your best, and do not open with "An X is Y".** Write "Quicksort is an important method for internal sorting, because …" rather than "An important method for internal sorting is quicksort" (p. 5, rule 24). Lamport's guest lecture says the same: "Get right down to business" (p. 71).
16. **Avoid jargon and noun stacks.** Knuth's example is "the packet switched data communication network protocol problem". Even specialists prefer a nonspecialist's vocabulary (p. 5, rule 26).
17. **Mathematical notation is not programming notation.** Write p subscript r rather than p[r], and xy rather than x∗y, unless you are actually showing code (p. 9).
18. **Prefer a direct proof to a proof by contradiction, and don't settle for your first idea.** Rewritten directly, the exercise proof becomes shorter and also more general (p. 8). Halmos says the same in his guest lecture (p. 111).
19. **Split a proof into a stated subgoal plus a short finish, and say what kind of argument it is.** In the homework solutions, a proof "factored" into two pieces with a simple interface, and announced as "essentially a diagonalization technique", was the easiest to read (p. 43).
20. **Choose one tense policy.** Either use the present tense throughout, or write sequentially ("we saw…", "we will prove…") (p. 10).
21. **Referees should teach.** The first criterion is originality. Give constructive criticism, point to related work, and improve results where you can. A paper presenting an algorithm needs "a complete algorithm", "a proof or at least a convincing explanation of correctness", and "a statement of limitations" (pp. 31–33).
22. **Rewrite many times, but ship.** Knuth: "Any writing can be improved. But eventually you have to put something out the door." (p. 15).

## Checks a reviewer/author can apply
- Is there any place where two formulas are adjacent with only a comma or space between them, with no connecting word?
- Does any sentence or caption begin with a symbol or a function name in code font?
- Outside a logic section, does the running prose contain ∀, ∃, ⇒, ∴ or "s.t."?
- Is every theorem/lemma introduced by a complete sentence (or a colon), and does its statement name every object it mentions ("The functor F defined in (3) …")?
- Is every variable and type parameter defined at or before first use, and is any symbol used for two different things (e.g. `F` as both a functor and a fold)?
- If every non-trivial formula is replaced by "blah", does the paragraph still read as an argument?
- Are key definitions given twice: formally, and in a complementary informal way (an intuition, a universal property, or an example)?
- Are there subscripted subscripts or superscripts that could be avoided by not naming elements, or by using words?
- Are only the important displays numbered, and is every numbered one actually referenced?
- Does any proof go by contradiction where a direct proof exists? Does each long proof announce its strategy?
- Is the first sentence of the paper its best one, and does it avoid the "An X is Y" pattern?
- Is mathematical notation kept separate from programming syntax (no `p[r]` or `*` in the maths unless it is code)?

## Notable quotes
- "Symbols in different formulas must be separated by words." (p. 1, rule 1)
- "Many readers will skim over formulas on their first reading of your exposition. Therefore, your sentences should flow smoothly when all but the simplest formulas are replaced by “blah” or some other grunting noise." (p. 3, rule 13)
- "Perhaps the most important principle of good writing is to keep the reader uppermost in mind: What does the reader know so far? What does the reader expect next and why?" (p. 3, rule 12)
- "The opening paragraph should be your best paragraph, and its first sentence should be your best sentence." (p. 5, rule 24)
- "If you try to write for the novice, you will communicate with the experts—otherwise you communicate with nobody." (p. 22, Literate Programming (1))
- "Bad writing comes from bad thinking, and bad thinking never produces good writing." (Lamport, guest lecture, p. 69)

## Relevance to PL / functional-programming papers (ICFP)
These rules fit ICFP papers closely. The paper's formal content (functor laws, coalgebra definitions, fusion proofs,
equational reasoning) is exactly the "mathematical prose" Knuth targets. Rules 1–3 and 13 (words between formulas, no
sentence-initial symbols, prose that survives "blah") catch the most common problems in papers that mix Haskell/Agda
code with mathematics. Rule 17 has a PL twist. When a paper has both a categorical notation (`F A → A`, `μF`,
`⦇alg⦈`) and code (`Fix f`, `cata alg`), it should say which is which and keep them apart; it should not drift
between them for the same object (rule 14). Rule 11 on subscripts suggests replacing indexed families of
constructors or variables with names. Rule 19 ("factored" proofs announcing their technique, e.g. "by coinduction" or
"this is fold fusion") is how good pearls present proofs. Less transferable: the typographic specifics (Euler font,
quotation-mark conventions, ellipsis spacing), most of which LaTeX/acmart now handle; and the book-publishing
chapters. Knuth's and Halmos's preference for words over logical symbols has to be relaxed in sections that *are*
about logic or type theory (rule 3's own exception).

## Related
- [[halmos-how-to-write-mathematics]] — Knuth recommends it as a classic. Halmos's guest lecture (pp. 106–111) restates his rules "Do organize" and "Do not distract".
- [[lamport-21st-century-proof]] — Lamport's guest lecture (pp. 69–72) previews structured "statement-reason" proofs. Halmos, in the same course, prefers prose proofs (p. 111).
- [[gopen-swan-science-of-scientific-writing]] — the left-to-right parsing rule (rule 17) and reader expectations (rule 12) anticipate Gopen & Swan's reader-expectation principles.
- [[peyton-jones-great-research-paper]] — both stress examples and putting the reader first. Lamport's "one solid example" (p. 70) echoes SPJ's advice to explain with examples.
- [[bird-how-to-write-functional-pearl]] — "factored" proofs and direct calculational arguments suit the pearl style.
- [[dreyer-papers-people-can-read]] — the same reader-first stance applied to PL papers.
