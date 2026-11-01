---
id: dreyer-papers-people-can-read
type: source
title: "How to Write Papers So People Can Read Them"
authors: [Derek Dreyer]
year: 2016
published_in: "talk slides, PLMW@POPL 2016 (later versions: CMMRS 2018; PLMW@ICFP 2020; PLMW@ICFP 2022 as 'How to Write Papers and Give Talks That People Can Follow'; PLMW@POPL 2025)"
url: https://people.mpi-sws.org/~dreyer/talks/talk-plmw16.pdf
access: open
fidelity: full-text
retrieved: 2026-11-01
topics: [prose, structure, abstract, introduction, examples, related-work, reviewing, process]
---
# How to Write Papers So People Can Read Them — Derek Dreyer, 2016

> Source note: the text here comes from the slide decks on Dreyer's MPI-SWS page. The primary deck is
> `talk-plmw16.pdf` (PLMW@POPL 2016, 63 pages including animation builds). It was compared against the expanded
> `talk-plmw22icfp.pdf`, "How to Write Papers and Give Talks That People Can Follow" (PLMW@ICFP 2022), which also
> covers talks. There is also a `talk-cmmrs18.pdf`. The 2020 (ICFP) and 2025 (POPL) PLMW event pages list the talk
> under the 2016 title. Fidelity is "full text" of the slides only. The spoken commentary was not available, so the
> rationale given here is limited to what the slides say. Slide locators are PDF page numbers of the given deck
> (2016 unless marked "2022").
> The slides credit Rose Hoberman (MPI-SWS) as co-developer of the talk (2016 p.18). They build on Joseph Williams's
> *Style: Toward Clarity and Grace*, Ramsey's technical-writing notes and Peyton Jones's "How to write a great
> research paper".

## Gist
Dreyer says many PL papers are hard to read because they are badly written, not because readers lack
sophistication. He offers *constructive* writing principles: rules you can check against a text, and which suggest a
fix when the text fails them. "Be clear" and "Omit needless words" are not constructive. At the sentence and
paragraph level there are two principles. *Flow* means each sentence starts with old information and ends with new
information. *Coherence* means one paragraph makes one point, stated in a point sentence near its start. These are
backed by "name your baby" (one consistent name per concept) and "just in time" (introduce information only when it
is needed). At the paper level the structure is layered for readerships of shrinking size: abstract, introduction,
key ideas, technical meat, then related work. The abstract and introduction follow the Context–Gap–Innovation (CGI)
model. A "main/key ideas" section of examples and intuition comes before the technical development. Related work
goes at the end and gives real comparisons. The 2022 version adds two overarching principles: present top-down, and
tell reviewers what they want to know (importance, novelty, interest, difficulty). It also carries the same
principles over to conference talks.

## Key advice
1. **Create flow with "old to new".** Start each sentence with information the reader already has, which links it
   to the previous text. End it with new information, which links it to what follows and puts the new part in the
   position of emphasis. In the worked example, "The game-playing technique…" appears out of nowhere and is fixed by
   rewriting it to open with "To make it easier to manage such proofs, …". (pp. 20–33)
2. **Create coherence with "one paragraph, one point".** Each paragraph has one main point in a single point
   sentence, usually at or near its start. In the lions/tigers/house-cat example every sentence flows into the next,
   but the paragraph as a whole makes no point. (pp. 34–46)
3. **Name your baby.** Give each thing a unique name and use it consistently. (p. 48)
4. **Just in time.** Give information exactly when it is needed, not before. (p. 48)
5. **Keep subjects short.** A sentence's subject should be at most 8 words long. This is a "bonus principle from
   Rose". (2022 p. 51)
6. **Layer the paper for readerships of shrinking size.** 2016: abstract (1–2 paragraphs, 1000 readers), intro (1–2
   pages, 100), main ideas (2–3 pages, 50), technical meat (4–6 pages, 5), related work (1–2 pages, 100). 2022 scales
   this to longer PACMPL papers: intro 2–4 pages, key ideas 4–6, technical meat 8–12, related work 1–3. (2016 p. 50;
   2022 p. 60)
7. **Write abstract and intro with Context–Gap–Innovation.** Context sets the stage and motivates the general topic.
   Gap is the specific problem and why existing work does not solve it. Innovation is what you did that is new and
   how it fills the gap. The 2022 deck labels Gap as *Importance* and Innovation as *Novelty* and says to present
   them top-down. The intro is "an expanded version of the abstract". (2016 pp. 52–57; 2022 pp. 62–65)
8. **Be careful with SPJ's "start with an example" introduction.** Peyton Jones suggests dropping the Context and
   opening with "Consider this Haskell code…". Dreyer says this can work but "often doesn't", because it assumes the
   reader already knows the context. (p. 57)
9. **Include a "main ideas" / "key ideas" section.** Use concrete examples and high-level intuition, without the
   general solution. It forces you to have a takeaway. Many readers only want the takeaway. For readers who want the
   details, it is scaffolding. (pp. 59–60; 2022 pp. 72–73)
10. **Put related work at the end and give real comparisons, not a "laundry list".** You can only compare properly
    once your own work has been explained. Show in detail how your work fills the Gap where related work does not.
    (p. 62)
11. **Write top-down for a diverse, rushed PC.** Reviewers may not be experts, may have 10–20 papers each, and often
    have less than a day per paper. Explain at several levels of abstraction, starting high and accessible to
    non-experts. (2022 pp. 55–56)
12. **Tell reviewers what they want to know.** How is your work important? Novel? Interesting? How was it
    challenging? (2022 pp. 57–59)
13. **(Talks) A talk is not a paper.** The talk's goal is to give the audience positive feelings about you and your
    work, not to cover the paper. Present the intro and key ideas, plus about a minute on what else is in the paper.
    Present the general problem first, then the specific one. State the contributions and follow them immediately
    with the key idea. Use old-to-new within and between slides, one point per slide, and 2–4 minute "talklets" with
    transitions. Make it clear where to look and avoid text-heavy slides. (2022 pp. 84–134)

## Checks a reviewer/author can apply
- Does each sentence open with something already introduced (old information) and end with the new item? Can you
  find a sentence whose subject appears from nowhere?
- Does each paragraph have one point sentence, at or near its start, that the rest of the paragraph supports? Can
  you write down that point in one line per paragraph?
- Is every concept given exactly one name, used consistently? Are there synonyms for the same thing, e.g.
  "functor" / "mapping" / "lifting" used interchangeably?
- Is each definition, notation or lemma introduced just before its first use, not in an up-front preliminaries dump?
- Are sentence subjects short, about 8 words at most?
- Do the abstract and introduction show Context, then Gap (specific problem and why existing work falls short), then
  Innovation (what is new and how it fills the gap)?
- If the introduction starts with code, does the reader already have the context to see why the code matters?
- Is there a key-ideas / overview section with concrete examples and intuition before the general technical
  development? Could a reader stop after it and still get the takeaway?
- Is related work at the end, and does each entry explain how this work fills the gap where that work does not, not
  just list it?
- Does the paper say explicitly why the work is important, novel, interesting and challenging?
- Could a non-expert PC member, with less than a day for the paper, follow the top two levels of abstraction?

## Notable quotes
- "But in fact, many papers are poorly written." (p. 6)
- "It should be clear how each sentence and paragraph relates to the adjacent ones" (p. 20, "Flow")
- "A paragraph should have one main point, expressed in a single point sentence" (p. 44)
- "Give information precisely when it is needed, not before" (p. 48, "Just in time")
- "Give real comparisons, not a “laundry list”!" (p. 62)
- "Explain your work at multiple levels of abstraction, starting at a high level (accessible to non-experts) and
  getting progressively more detailed" (2022 p. 56, "Top-down")

## Relevance to PL / functional-programming papers (ICFP)
This source is the closest fit in the collection: it was written for PL researchers at PLMW, with POPL and ICFP
papers in mind.
- The **abstract / intro / key ideas / technical meat / related work** layering is the standard shape of a strong
  POPL or ICFP paper. The 2022 page budgets match current PACMPL lengths. A reviewer skill can check for the "key
  ideas" (overview-by-example) section explicitly. Many rejected PL papers go straight from the introduction into
  formal definitions.
- **"Name your baby"** matters a great deal in papers full of categorical or type-theoretic vocabulary (functor,
  natural transformation, algebra, carrier, interpretation, handler). Each concept should get one name and one
  notation.
- **"Just in time"** argues against long "Preliminaries" sections that define every categorical notion up front.
  Introduce coalgebras, distributive laws and so on where the development first needs them.
- **The disagreement with Peyton Jones** on opening with code is directly relevant to functional pearls and
  Haskell-centred ICFP papers. Example-first openings can work when the audience already shares the context, as
  pearl readers usually do. For a broader ICFP or POPL audience, Dreyer's CGI opening is safer.
- **What does not apply:** nothing in particular. The talk section is relevant for preparing the ICFP presentation
  rather than the paper.

## Related
- [[peyton-jones-great-research-paper]]: a named inspiration. They agree on the key-ideas section and related work at
  the end, and disagree on opening the introduction with an example.
- [[ramsey-technical-writing-two-hours]]: a named inspiration. Ramsey's exercises cover the same sentence- and
  paragraph-level discipline.
- [[gopen-swan-science-of-scientific-writing]]: the reader-expectation basis of "old to new" (topic and stress
  positions), from the same Williams-school tradition.
- [[beck-oopsla-paper-accepted]]: CGI corresponds to Beck's problem / why a problem / startling sentence. Both put
  related work last.
- [[shaw-writing-good-se-research-papers]]: the same abstract logic, plus Shaw's related-work quality scale, which
  matches the "not a laundry list" advice.
- [[mensh-kording-ten-simple-rules]]: also context–content–conclusion at every scale (paper, paragraph).
- [[bird-how-to-write-functional-pearl]]: where example-first openings are the norm.
- [[patterson-bad-career]]: also advises per-paragraph topic sentences ("paragraph map") and feedback loops.
