---
id: ramsey-technical-writing-two-hours
type: source
title: "Learn Technical Writing in Two Hours per Week"
authors: [Norman Ramsey]
year: 2006
published_in: "booklet (student's edition), Harvard University, 25 Oct 2006; companion instructor's edition 'Teach Technical Writing in Two Hours per Week'; hosted on Ramsey's Tufts page"
url: https://www.cs.tufts.edu/~nr/pubs/learn-two.pdf
access: open
fidelity: full-text
retrieved: 2026-11-01
topics: [prose, abstract, examples, structure, revision, process, proofs-and-math]
---
# Learn Technical Writing in Two Hours per Week — Norman Ramsey, 2006

> Source note: the student's edition (18 pages, dated October 25, 2006, author affiliation **Harvard University**)
> was read in full. Ramsey moved to Tufts later, which hosts the files. The landing page
> https://www.cs.tufts.edu/~nr/pubs/two-abstract.html offers both this edition and the longer instructor's edition,
> "Teach Technical Writing in Two Hours per Week" (`two.pdf`, 31 pages, same date). The instructor's edition was
> downloaded and its table of contents checked. It adds sections on running the group, planning a syllabus and
> sample materials. Ernst notes that the student edition is a subset of it. Locators are page numbers of the student
> edition. Ramsey says his principles come largely from Joseph Williams, *Style: Toward Clarity and Grace* (1995), and
> his practices from Robert Boice, *Advice for New Faculty Members* (2000).

## Gist
Ramsey teaches writing like an engineer. A *principle* is worth teaching only if a beginner can **test** whether a
text obeys it. "Omit needless words" fails that test, because there is no simple way to decide which words are
needless. Putting the important characters in subjects and their actions in verbs passes it. A *practice* is a writing
behaviour shown by experiment (Boice) to make writers productive, such as brief daily sessions instead of binge
writing. The booklet sets out a two-hour-per-week writing group: half an hour of preparation and a 90-minute meeting.
It gives a table of 9 principles and 7 practices (p. 8), 11 exercises that make the principles operational (pp.
9–14), and two checklists for explaining technical concepts, one of them specific to computer science (pp. 14–16).
It also has a protocol for useful feedback: comments should report events in the reader's mind, tied to locations in
the text. For a reviewing plugin this is the most directly *mechanisable* source in the set, because every principle
comes with a marking procedure.

## Key advice
1. **Only teach (and check) testable principles.** A principle is useful only if a beginner can test whether a text
   obeys it. "Omit needless words", "Pay attention to the rhythm of the paragraph" and "Group ideas into sentences in the most logical way" are untestable. (pp. 1, 7)
2. **Consistent names (starred).** Refer to each significant character (algorithm, concept, language) by the same
   word everywhere, and give each significant new character a proper name. Don't say "our language" or "the
   prototype system". Don't use two words for one idea ("data dispersal" and "revealing secrets"), or one word for
   several ideas ("system" for a model, an algorithm and an artefact). (p. 8 Principle 1; p. 10 Exercise B)
3. **Singular (starred).** Prefer singular to plural so that one-to-one relationships are not confused with n-to-m
   ones. "lexical analyzers translate regular expressions into nondeterministic finite automata" hides the
   multiplicity. Exercise I: remove as many plurals as possible without changing the meaning. (p. 7; p. 8 Principle
   2; p. 13)
4. **Subjects and verbs (starred).** Put the important characters in subjects and join each subject to a verb that
   expresses a significant action. Exercise A: list the characters and actions you perceive, underline each sentence's
   subject and verb, and compare. Exercise F: if the first 7–8 words of a sentence contain no agent-subject and
   action-verb, revise it. Ramsey notes one exception: readers sometimes like technical *description* that ignores
   this principle. (pp. 4, 8–11)
5. **Information flow (starred) and emphasis.** Move from familiar to new information in each sentence. Put what
   should carry weight at the end of the sentence. Exercises C and D: mark old and new information, or just the most
   important information, and revise so it comes last. (p. 8 Principles 4–5; pp. 10–11)
6. **Coherence (starred).** In a coherent passage, the subjects refer to a consistent set of related concepts.
   Exercise E: underline the first five or six words of each sentence and check whether the topics form a coherent
   sequence. (p. 8 Principle 6; p. 11)
7. **Parallel structure (starred).** When comparing alternatives, break each into atomic elements, classify the
   elements as same, directly comparable or unmatched, and describe all alternatives with one structure so that
   parallel elements sit in corresponding places. (p. 8 Principle 7; pp. 12–13 Exercise H)
8. **Abstract: essential information, not a list of topics.** Exercise K: mark the paper's "essential information",
   then write 200-word and 50-word abstracts from it (after Landes 1966). (p. 8 Principle 8; p. 14)
9. **Structure check: purpose of every paragraph.** Exercise G: for each paragraph, ask what its purpose is (the
   event it causes in the reader's mind, as distinct from its content) and how well it fulfils it. This catches
   paragraphs with two or three purposes, paragraphs with no obvious purpose, introductory material at the end of a
   section, scattered paragraphs that serve one purpose, and redundant paragraphs. (pp. 11–12)
10. **Cut by purpose, and keep motivation and examples.** Exercise J: label paragraph purposes, drop whole jobs the
    section need not do, else grade paragraphs A/B/C and cut the Cs, then the Bs. When cutting, resist the temptation
    to keep the "real content" and drop motivation and examples. (p. 13)
11. **Practices: brief daily sessions (starred) and process over product.** Ignore the myth that writing needs long
    uninterrupted blocks. Reward the consistency of your input, not the size of your output. (p. 8 Practices 1–2;
    p. 9)
12. **Practices: prewrite, index cards, a "Shitty First Draft" (starred), write long and then cut, and dedicated
    cutting sessions.** Value a first draft because it exists. Don't worry about page limits while drafting. Plan a
    revision session whose only goal is cutting. Index cards help reorganise a section. (p. 8 Practices 3–7; p. 9)
13. **Ask for comments about the reader's mind, located in the text.** Good: "I believe that the most important idea
    in the paper is..." or a report that the reader stopped understanding at a named sentence of a named
    paragraph. Bad: "the third section is not
    well written". The author stays silent while the text is discussed, as in real reviewing. (pp. 5–6)
14. **Explaining a technical concept (Guideline 1).** Have you listed all of its properties? Said whether they
    characterise it completely? Named each property, and given it a symbol if it is mathematical? Given the kind of
    value of each property? Explained the relationships among the properties, and who or what guarantees them?
    (p. 14)
15. **Checklist for technical exposition (Guideline 2).** Identify the target audience and what readers should take
    away. Give plentiful, parallel, connected examples, ideally one running example in every section. Illustrate
    every general, abstract declaration with an example. Announce pedagogical simplifications ("lies"). Mention every
    concept before use, and define most before use. Give the type of every operation. Explain each variable name and
    Greek letter (e.g. that ρ stands for an environment). Pick one style for abstract data types, Hoare's
    abstraction-based style or the algebraic/equational style (Goguen, Guttag), and say so if you use both. (pp.
    15–16)

## Checks a reviewer/author can apply
- Does each key concept, algorithm, system or language have exactly one name, used everywhere, and does no name
  denote two different things?
- Do the paper's own artefacts have proper names (not "our approach", "the system")?
- In the technical sections, could any plural be made singular to make the multiplicity clear (one-to-one vs.
  n-to-m)?
- In a sampled paragraph, are the subjects of the sentences the important characters and the verbs their actions
  (no long nominalised subjects)? Do the first 7–8 words of each sentence contain an agent and an action?
- Does each sentence begin with old/familiar information and end with the new or important point?
- Do the sentence topics (first 5–6 words) of each paragraph form a coherent sequence?
- When alternatives are compared (e.g. related approaches, encodings), are they described with parallel structure?
- Does the abstract convey the paper's essential information (results, not a list of topics covered)?
- Can a reader state the *purpose* of every paragraph in a section, and does each paragraph have exactly one purpose?
- If the paper was cut to fit the limit, did motivation and examples survive?
- Is every general or abstract statement followed by a concrete example, and is there a running example?
- Is the type of every operation given, and is every Greek letter or variable convention explained?
- For each new technical concept, are its properties enumerated, named, typed, and their invariants stated?
- Are simplifications made for teaching purposes announced as such?

## Notable quotes
- "A principle is useful only if a beginning writer can test to see if a text obeys it." (p. 7)
- "Put your important characters in subjects, and join each subject to a verb that expresses a significant action."
  (p. 8, Principle 3)
- "In an abstract, don’t enumerate a list of topics covered; instead, convey the essential information found in your
  paper." (p. 8, Principle 8)
- "Value a first draft not because it’s great but because it’s there." (p. 8, Practice 5)
- "When cutting a technical paper, it is tempting to keep all the “real content” and to remove motivation and
  examples. Resist this temptation." (p. 13)
- "Types help. Do you give the type of every operation?" (p. 15)

## Relevance to PL / functional-programming papers (ICFP)
- **Written by a PL researcher, with PL examples.** Ramsey works on compilers and functional programming. His
  examples are lexical analysers, stack frames vs. activation records, environments (ρ), constructors such as `gbind`
  and abstract data types. Guideline 2's checks (the type of every operation, the meaning of each Greek letter, and Hoare
  vs. algebraic style for ADTs) fit papers on functors, algebras/coalgebras and type-driven development almost
  verbatim. For example: state the signature of every combinator, and say whether a structure is presented by its
  abstraction (a model) or by its equations (laws).
- **Consistent names is the most common ICFP failing it catches.** Examples are "functor", "container", "shape" and
  "signature" used interchangeably, or one symbol for both an object and its carrier. Exercise B is a direct lint
  rule.
- **Singular vs. plural** matters for precise statements of theorems ("each well-typed term evaluates to a value"
  rather than "well-typed terms evaluate to values").
- **Feedback protocol** (comments about the reader's mind, located in the text) is a good format for a "review as
  ICFP reviewer" skill: report "at line X I lost track of what F denotes", not "section 3 is unclear".
- **Less applicable.** The group-logistics material (meetings, moderators) is about teaching, not papers. The
  sentence-level principles apply less well to dense formal definitions, where Ramsey himself notes the
  subject/verb principle fits technical description poorly.

## Related
- [[gopen-swan-science-of-scientific-writing]] — the reader-expectation source of old→new information flow and
  stress position (Principles 4–5).
- [[dreyer-papers-people-can-read]] — PL talk built on the same Williams principles (flow, coherence, "name your
  baby"), and credits Ramsey.
- [[ernst-how-to-write-technical-paper]] — reproduces Ramsey's principles/practices table verbatim; shares
  singular-over-plural and consistent naming (no "elegant variation").
- [[peyton-jones-great-research-paper]] — paper-level structure that this booklet mostly leaves aside; shares "write
  early" and examples.
- [[knuth-mathematical-writing]] — sentence-level conventions for mathematical text, complementary to Guideline 1.
- [[halmos-how-to-write-mathematics]] — exposition of definitions and notation in mathematics.
- [[zobel-writing-for-computer-science]] — longer treatment of style, plurals and editing.
- [[bird-how-to-write-functional-pearl]] — the running-example and every-abstraction-illustrated advice suits pearls.
