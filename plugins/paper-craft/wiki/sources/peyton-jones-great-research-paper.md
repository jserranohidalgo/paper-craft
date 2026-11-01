---
id: peyton-jones-great-research-paper
type: source
title: "How to write a great research paper"
authors: [Simon Peyton Jones]
year: 2016
published_in: "talk slides and video, Microsoft Research Cambridge (2016 version; earlier versions from at least 2004, and a 34-minute Cambridge Computer Lab recording from Spring 2013)"
url: https://simon.peytonjones.org/great-research-paper/
access: open
fidelity: full-text
retrieved: 2026-11-01
topics: [research-framing, structure, abstract, introduction, contributions, examples, related-work, prose, figures, revision, reviewing, process]
---
# How to write a great research paper — Simon Peyton Jones, 2016

> Source note: the text here comes from the 2016 slide deck linked from Peyton Jones's own page
> (https://simon.peytonjones.org/great-research-paper/): the PDF
> `https://www.microsoft.com/en-us/research/uploads/prod/2016/07/How-to-write-a-great-research-paper.pdf`
> (52 pages, created 27 July 2016) and the matching PPTX (`.../2016/08/How-to-write-a-great-research-paper.pptx`), whose
> text boxes were used to recover words that the PDF renders only as images (section-title slides 2, 3, 8, 14, 17, 26,
> 33, 40, 46). The PPTX has no speaker notes. The same page embeds the Microsoft Research video of the talk (YouTube
> `VK51E3gHENc`, uploaded 26 July 2016, about 58 minutes) and links a shorter 34-minute recording (Cambridge Computer
> Lab, Spring 2013). This is the most recent version found. Earlier versions of the deck circulated from at least the
> mid-2000s (unverified exact dates). The videos were **not** transcribed, so the spoken rationale is missing and only
> slide text is quoted. Locators are PDF page numbers of the 2016 deck ("slide N"). Slides 38 and 49 are mostly
> pictures (example pages of real papers), so their content is only partly recoverable.

## Gist
Peyton Jones gives "Seven simple, actionable suggestions that will make your papers better" (slide 2): (1) don't
wait: write; (2) identify your key idea; (3) tell a story; (4) nail your contributions to the mast; (5) related work:
later; (6) put your readers first (examples); (7) listen to your readers (slide 45). Behind them are two theses.
First, writing is part of *doing* research, not only a way to report it, so you should start writing before the
research is done. Second, a paper exists to transfer one reusable idea into the reader's head, so every structural
choice serves the reader: a one-page introduction that states the problem by example and then lists refutable
contributions with forward references; the idea explained by example and intuition before the general case; related
work after the reader understands your idea. It is the most widely cited writing talk in the PL community, and
its examples are PL examples (type soundness, decidable type checking, code in typewriter font). That makes it the
default model for ICFP-style introductions. Its weak spots are deliberate: it says little about sentence-level
craft (only two slides, 50–51) and it presents the layout as a fixed template for a short conference paper.

## Key advice
1. **Don't wait: write.** Do not follow the model idea → do research → write paper. Follow idea → write paper → do
   research. Writing forces clarity and focus, shows what you don't understand, and opens a dialogue with others.
   (slides 3–7)
2. **Write about any idea, however small it seems.** "You need to have a fantastic idea before you can write a
   paper" is a fallacy. Writing the paper is how the idea develops, and it usually turns out more interesting than it
   first seemed. (slides 10–11)
3. **Have exactly one "ping": one clear, sharp idea.** The idea is "A re-usable insight, useful to the reader".
   You may not know the ping when you start, but you must know it when you finish. If you have lots of ideas, write
   lots of papers. (slides 9, 12)
4. **Say the idea out loud.** Many papers contain good ideas but never distil them. Be 100% explicit, with
   sentences like "The main idea of this paper is...." and "In this section we present the main contributions of the
   paper." (slide 13)
5. **Tell a story, as at a whiteboard.** The narrative is: here is a problem; it is interesting; it is unsolved;
   here is my idea; my idea works (details, data); here is how it compares with other people's approaches.
   (slide 15)
6. **Shape the paper for a shrinking readership.** For a conference paper: title (1000 readers), abstract (4
   sentences, 100 readers), introduction (1 page, 100), the problem (1 page, 10), my idea (2 pages, 10), the details
   (5 pages, 3), related work (1–2 pages, 10), conclusions and further work (0.5 pages). (slide 16)
7. **The introduction is one page: describe the problem, state your contributions, "...and that is all".** Use an
   example to introduce the problem. The slide is headed "Molehills not mountains": not "Computer programs often have bugs. It is
   very important to eliminate these bugs [1,2]..." ("Yawn!") but "Consider this program, which has an interesting
   bug..." ("Cool!"). (slides 18–20)
8. **Write the list of contributions first; it drives the whole paper.** The rest of the paper substantiates the
   claims. Put them in a bulleted list so the reader does not have to guess. (slides 21–22)
9. **Make contributions refutable.** Not "We describe the WizWoz system. It is really cool" or "We study its
   properties". Instead, "We prove that the type system is sound, and that type checking is decidable (Section 4)".
   (slide 23)
10. **Tie each claim to evidence by a forward reference.** The introduction makes claims and the body provides
    evidence for each one. Check every claim, find its evidence, and forward-reference it. Evidence can be analysis
    and comparison, theorems, measurements or case studies. (slide 24)
11. **No "The rest of this paper is structured as follows".** Forward references from the narrative do the job.
    The introduction, including the contributions, should survey the whole paper and so forward-reference every
    important part. (slide 25)
12. **Related work goes after your idea, not before it.** If it comes first, the reader knows nothing about the
    problem yet, so the compressed comparisons make no sense. It also "gets between the reader and your idea".
    (slides 27–30)
13. **Credit is not like money.** Warmly acknowledge people who helped you. Be generous to the competition ("In his
    inspiring paper [Foo98] Foogle shows.... We develop his foundation in the following ways...") and acknowledge
    weaknesses in your own approach. (slides 31–32)
14. **Convey the intuition first, by example, then the general case.** A formal opening ("Consider a bifircuated
    semi-lattice D...") "Sends readers to sleep, and/or makes them feel stupid". Explain as if at a whiteboard. Once
    the reader has the intuition she can follow the details, but not the other way round. A reader who skips the
    details still takes away something valuable. (slides 35–37)
15. **Put an example right away: "is there any typewriter font?"** "The Simon PJ question" asks whether code (an
    example) appears early, and the slide's tagline is "Example right away". The pictured pages are not recoverable.
    (slide 38)
16. **Don't recount your journey of discovery.** Choose the most direct route to the idea. (slide 39)
17. **Get many friendly guinea pigs to read it, and brief them.** Experts and non-experts are both useful. Each
    person can read the paper for the first time only once, so use readers carefully. Ask for the right kind of
    comment: "I got lost here" matters far more than "Jarva is mis-spelt". (slide 41)
18. **Send the near-final draft to the competition.** Ask them, "could you help me ensure that I describe your work
    fairly?". They often respond with useful critique, and they are likely to be your referees anyway. (slide 42)
19. **Treat every review like gold dust.** Read each criticism as a suggestion for something you could explain more
    clearly. Don't answer "you stupid person, I meant X". Fix the paper so that X is apparent even to the stupidest
    reader, and thank the reviewers warmly. (slides 43–44)
20. **Basic stuff and style.** Submit by the deadline and keep to the length limits. Don't narrow the margins or use
    6pt font. Put supporting evidence (data, written-out proofs) in an appendix when needed, and use a spell checker
    (slide 47). Give strong visual structure with sections, bullets, italics and laid-out code, and draw pictures
    (slide 48). Use the active voice ("We ran 34 tests", not "34 tests were run") (slide 50) and simple, direct
    language ("The garbage collector was really slow") (slide 51).

## Checks a reviewer/author can apply
- Can the paper's single key idea ("ping") be stated in one sentence, and does the paper itself state it
  explicitly (e.g. "The main idea of this paper is...")?
- Is the introduction about one page, and does it contain only (a) the problem, motivated by a concrete example, and
  (b) the contributions?
- Does the introduction open with a concrete example (a program, a type, a term), not with generic importance
  claims ("X is very important [1–6]")?
- Are the contributions a bulleted list?
- Is each contribution refutable (a theorem proved, a system built and used, a measurable result), not "we
  describe/study X"?
- Does each contribution carry a forward reference to the section with its evidence, and does that section deliver
  it?
- Is there **no** "The rest of this paper is structured as follows" paragraph, with the structure carried by forward
  references instead?
- Does the first code or example appear early (on page 1 or 2), before any general definitions?
- Does each technical section give the intuition and an example before the general/formal statement?
- Is related work placed after the main technical idea, unless there is a stated reason to put it earlier?
- Is related work generous and specific ("X shows...; we extend it by..."), and are the paper's own weaknesses
  acknowledged?
- Does the paper avoid narrating the authors' path of discovery (false starts, chronology)?
- Is the prose in the active voice and plain words, and are the length limits and template respected without layout
  tricks?
- (Process) Has the draft been read by at least one non-expert and one expert, and by the authors of the closest
  competing work?

## Notable quotes
- "Writing papers is a primary mechanism for doing research (not just for reporting it)" (slide 7)
- "Your paper should have just one “ping”: one clear, sharp idea" (slide 12)
- "Do not leave the reader to guess what your contributions are!" (slide 22)
- "Introduce the problem, and your idea, using EXAMPLES and only then present the general case" (slide 37)
- "Giving credit to others does not diminish the credit you get from your paper" (slide 32)
- "Read every criticism as a positive suggestion for something you could explain more clearly" (slide 44)

## Relevance to PL / functional-programming papers (ICFP)
- **Built for this community.** The refutable-contribution examples are PL claims: syntax and semantics of a
  language, type soundness plus decidable type checking, a GUI toolkit built in the language (slide 23). "Is there any
  typewriter font?" asks whether the reader sees code early. For a paper on functors, coalgebras or type-driven
  development, this means a small concrete Haskell/Agda/Idris example in the introduction, before any categorical
  definition. The "bifircuated semi-lattice" parody (slide 35) is aimed squarely at papers that open with category
  theory.
- **Contributions → theorems/artefacts.** In ICFP papers, the evidence named on slide 24 is mostly theorems (often
  mechanised), implementations and case studies, and only sometimes measurements. A forward reference from each bullet
  to its theorem or section is directly checkable.
- **Page budget needs rescaling.** Slide 16 assumes a short conference paper of about 10 pages. An ICFP / PACMPL
  regular paper or pearl has 25 pages (see [[icfp]]), so the *proportions* (introduction ≈ 1/10, idea before details,
  related work 1–2 pages) are the transferable part, not the page counts. [[dreyer-papers-people-can-read]] gives the
  rescaled PACMPL version.
- **Pearls.** The one-ping rule, example-first exposition and "no journey of discovery" fit
  [[bird-how-to-write-functional-pearl]] closely. A pearl may not need a contributions list in the strict sense,
  but it still needs an explicit statement of what the reader will learn.
- **Where it may not apply.** Opening with an example presumes the reader already knows the context. Dreyer warns that
  this "often doesn't" work and recommends Context–Gap–Innovation instead. "Related work: later" can backfire when the
  contribution is an incremental refinement of a known construction, where reviewers need positioning early (Widom and
  Ernst both allow an early related-work section in that case).

## Related
- [[dreyer-papers-people-can-read]] — PL-specific descendant; agrees on layered structure and related work last, but
  qualifies "start with an example" (prefers Context–Gap–Innovation).
- [[widom-tips-technical-papers]] — also has a bulleted contributions list with section pointers, but a five-paragraph
  intro and allows related work early.
- [[ernst-how-to-write-technical-paper]] — agrees on related work last, no journey narrative and feedback; disagrees on
  "we" (Ernst bans the author-and-reader "we" that SPJ's "We can see that..." uses).
- [[ramsey-technical-writing-two-hours]] — supplies the sentence-level craft this talk skips; shares "write early"
  (shitty first draft).
- [[bird-how-to-write-functional-pearl]] — example-first, story-telling exposition for pearls.
- [[mensh-kording-ten-simple-rules]] — the same "one central message" principle in the life sciences.
- [[whitesides-writing-a-paper]] — writing (outlining) as part of doing research, started early.
- [[heilmeier-catechism]] — "what is new, why will it work" questions behind refutable contributions.
- [[zobel-writing-for-computer-science]] — book-length treatment; also says to begin writing early.
- [[icfp]] — venue page; 25-page limit and pearl criteria.
