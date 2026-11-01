---
id: patterson-bad-career
type: source
title: "How to Have a Bad Career in Research/Academia"
authors: [David A. Patterson]
year: 2001
published_in: "talk slides (UC Berkeley; deck dated November 2001)"
url: https://people.eecs.berkeley.edu/~pattrsn/talks/BadCareer.pdf
access: open
fidelity: full-text
retrieved: 2026-11-01
topics: [research-framing, prose, structure, related-work, evaluation, figures, revision, process]
---
# How to Have a Bad Career in Research/Academia — David A. Patterson, 2001

> Source note: the text here comes from the 44-slide PDF at the URL above. The title slide is dated "November 2001";
> the PDF was created 10 Dec 2001 from "BadCareer2.ppt". Patterson gave the talk many times afterwards (e.g. 2002
> and later, unverified), and later versions may differ. Fidelity is "full text" of the slides only. There is no
> transcript, so the spoken elaboration is missing. Locators are the slide numbers printed in the footers
> ("DAP Nov. 01 ©UCB n").

## Gist
Patterson gives career advice by irony. He first lists "bad career moves" and "commandments" in mock-scriptural
form, then gives the alternative for each. The parts relevant here are the advice on choosing problems, writing
papers and giving talks or posters. Choose "real stuff": a problem someone cares about, in short (3–5 year)
projects. Prefer simple solutions; the best results are "obvious in retrospect". Make claims that can be proven
wrong, and evaluate them in enough detail to be reproduced. The five "writing commandments for a bad career" make a
compact anti-checklist. Do not define terms, claim future work as done, hide drawbacks, cite nothing, publish
before implementing. The opposite gives the minimum for a good paper. The positive writing process follows: a
one-page outline with a page budget, a paragraph map with one topic sentence per paragraph, rewrite, read aloud,
feedback from friends and critics, repeat. The constant theme is that feedback and taste are acquired. "Feedback is
key: seek out & value critics."

## Key advice
1. **Choose problems someone cares about.** Do not invent a new field and stay in it forever. Do "Real Stuff":
   solve a problem someone cares about, in separate short projects, so that if you are going to fail you learn it
   early. Be excited enough to work on it for 3–5 years. (slides 11–12, 30)
2. **Keep the solution simple and pick a few innovation points.** "Let complexity be your guide" is a bad move.
   Keep things simple unless there is a very good reason not to, innovate in a few chosen places and stay compatible
   everywhere else. The best results are obvious in retrospect ("Anyone could have thought of that"). (slides 13,
   32)
3. **Make claims that can be proven wrong, and evaluate quantitatively.** Avoiding implementation, experiments and
   benchmarks is "Bad Career Move #3". The alternative: report in enough detail for others to reproduce the results.
   Use intuition to ask questions, not to answer them. Run experiments to discover the real problems. (slides 14–15,
   32, 36)
4. **Avoid the five bad-writing commandments.** I: do not define terms or explain anything. II: replace "will do"
   with "have done". III: do not mention drawbacks. IV: cite no papers. V: publish before implementing. (slide 19)
5. **Do the opposite: define terms, list related work, be honest.** Be honest about the state of the prototype and
   about performance and weaknesses. Find related work systematically (he points to the library search services of
   the day). (slide 25)
6. **Follow a write–rewrite process.** Read Strunk and White. Then: (1) a one-page outline with a tentative page
   budget per section. (2) A paragraph map: one topic phrase or sentence per paragraph, plus hand-drawn figures with
   captions. (3) Write and rewrite the draft. Long captions may carry details, Scientific American style, and tables
   hold facts that would make dreary prose. (4) Read it aloud, spell-check and grammar-check. (5) Get feedback from
   friends and critics, then go back to step 3. (slide 25)
7. **Do not skimp on polish.** "Don't waste time polishing writing or talks" is listed as a bad graduate-career
   move. The alternative is to polish, because the more polished an idea is, the more people attend to it. Practise
   presentations *and* answering tough questions. (slides 4, 6; Hamming summary on slide 39)
8. **Talks: invert the seven bad-talk commandments.** Illustrate. Be brief. Use large print. Use colour. Do not
   cover up slides by revealing one line at a time. Skip slides when a talk runs long. Practise. Allow about 2 minutes
   per slide and leave time for questions. Do not over-animate. Do dry runs with critics, including hard questions.
   Record a practice talk, and use notes instead of memorising. (slides 20, 26)
9. **Posters: answer the five Heilmeier questions.** What problem are you tackling? What is the state of the art?
   What is your key make-a-difference idea? What have you already done? What is your plan for success? (slide 27,
   credited to Randy Katz)
10. **Seek feedback by design.** Hold regular outside reviews of the project (twice-yearly retreats with industry
    guests) and plan mid-course corrections. "Avoid feedback" and "don't read" are listed as bad moves. (slides 16,
    34, 42)
11. **Finish projects, and pick a good name.** People count the projects you finish. Taste in problems and simple
    solutions comes from finishing projects. A memorable name helps (RISC, RAID, ROC). (slides 33, 35)
12. **Value quality over quantity.** "The LPU (Least Publishable Unit) is Good for You" and the "publication pyramid"
    (1 idea, 4 journal papers, 16 extended abstracts, 64 technical reports) are offered as ways to have a bad career.
    (slide 18)

## Checks a reviewer/author can apply
- Is every technical term and notation defined before or at first use? (Commandment I)
- Does the paper ever present planned or partial work as finished ("we have implemented", "we prove") when the
  artefact or proof does not exist or is incomplete? (Commandment II)
- Does the paper name its limitations and drawbacks: weaknesses, unsupported features, performance costs, the
  state of the prototype? (Commandment III)
- Is related work cited and engaged with? (Commandment IV)
- Are the claims backed by an implementation, proof or mechanisation, not just proposed? (Commandment V)
- Can the main claim be proven wrong? Is enough detail given (artefact, definitions, benchmarks) for someone else
  to reproduce or check it?
- Is the solution as simple as it can be, with the novelty in a few named places and conventional choices
  elsewhere?
- Does the problem matter to someone outside the authors' group?
- Was the paper planned with a page budget and a paragraph map, so that each paragraph has a topic sentence and
  sections fit their budget?
- Have detail-heavy facts been moved into tables and figure captions instead of dense prose?
- Has the draft been read aloud and reviewed by critics outside the author team?
- Does the abstract avoid the "following all the commandments" failure: a run of method descriptions with no
  problem, no key idea and no clear result? (slide 21 example)

## Notable quotes
- "Thou shalt not define terms, nor explain anything." (slide 19, Commandment I)
- "Thou shalt not mention drawbacks to your approach." (slide 19, Commandment III)
- "In the marketplace of ideas, the more polish the more likely people will pay attention to your ideas" (slide 6)
- "Best results are obvious in retrospect" (slide 32)
- "Use intuition to ask questions, not answer them" (slide 32)
- "Feedback is key: seek out & value critics" (slide 42)

## Relevance to PL / functional-programming papers (ICFP)
- **The five writing commandments transfer completely** and make a good minimum screen for an ICFP reviewer skill.
  Two are especially common in PL submissions. Commandment II: claiming metatheory or an implementation as done
  when it is partial or not mechanised. Commandment III: hiding the restrictions of a type system or encoding, such
  as no higher-rank types, no effects or a decidability caveat. ICFP's artifact-evaluation process
  ([[icfp]]) is the institutional form of "report in sufficient detail for others to reproduce".
- **"Best results are obvious in retrospect"** describes the functional-pearl ideal and the simple-in-hindsight
  functor or type-class discovery that ICFP rewards. The reviewer's "this is obvious" is then praise, not a reason to
  reject. Patterson lists "simple and obvious in retrospect ⇒ reject" as a bad reviewing habit (slide 16).
- **"Pick innovation points carefully, and be compatible everywhere else"** applies to language and type-system
  design. Innovate in one place and use a standard formalism everywhere else.
- **Does not transfer as-is:** the emphasis on quantitative evaluation and benchmarks (Move #3, slide 36) comes from
  computer systems. For a theory-heavy ICFP paper, read "can be proven wrong / evaluate" as "precise theorems with
  proofs, ideally mechanised, plus realistic examples". The career, project-management and technology-transfer
  advice is out of scope for paper writing.

## Related
- [[heilmeier-catechism]]: Patterson's poster advice is the Heilmeier questions.
- [[shaw-writing-good-se-research-papers]]: the positive counterpart to "never be proven wrong": match evidence to
  claim.
- [[dreyer-papers-people-can-read]]: the paragraph map with one topic sentence per paragraph is Dreyer's "one
  paragraph, one point". Both decks also cover talks.
- [[peyton-jones-great-research-paper]]: also polish, feedback from critics, and honesty about related work and
  limitations.
- [[whitesides-writing-a-paper]]: an outline-first writing process similar to Patterson's outline → paragraph map →
  draft loop.
- [[beck-oopsla-paper-accepted]]: Johnson's "get outside readers" there equals Patterson's "feedback from friends and
  critics".
