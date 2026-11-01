---
id: writing-process-and-feedback
type: concept
title: "Writing process, feedback and responding to reviews"
updated: 2026-11-01
sources: [peyton-jones-great-research-paper, ramsey-technical-writing-two-hours, zobel-writing-for-computer-science, ernst-how-to-write-technical-paper, whitesides-writing-a-paper, mensh-kording-ten-simple-rules, patterson-bad-career, beck-oopsla-paper-accepted, bird-how-to-write-functional-pearl, halmos-how-to-write-mathematics, widom-tips-technical-papers]
---
# Writing process, feedback and responding to reviews

## Consensus
**Writing is part of doing the research, not its last step.** Start early, outline before prose, revise
by cutting, and get first-time readers to tell you where they got lost. Treat every review as information
about the paper's clarity.

## Process
1. **Don't wait: write.** The order is idea → write the paper → do the research. Writing shows you what you
   don't understand [[peyton-jones-great-research-paper]]. Begin early, because writing gives the project
   structure [[zobel-writing-for-computer-science]]. Outline early and use the outline to steer the
   research: mark where missing results go and what you expect them to show [[whitesides-writing-a-paper]].
2. **Outline, then map paragraphs, then draft, then rewrite.** Patterson's sequence is a one-page outline
   with a page budget, a paragraph map, a draft and rewrites, reading aloud, then feedback and back to the
   draft [[patterson-bad-career]]. Outline in one sentence per section, subsection and paragraph, and get
   feedback on the outline itself [[ernst-how-to-write-technical-paper]],
   [[mensh-kording-ten-simple-rules]] (Rule 9).
3. **Write in brief daily sessions and value the process.** Write a "shitty first draft", write long and
   then cut in dedicated cutting sessions. When cutting, keep the motivation and the examples
   [[ramsey-technical-writing-two-hours]].
4. **Prune top-down.** Every section, paragraph, sentence and word must serve its parent
   [[ernst-how-to-write-technical-paper]].
5. **Rewrite rather than edit.** Be willing to rewrite whole paragraphs [[halmos-how-to-write-mathematics]],
   [[mensh-kording-ten-simple-rules]] (Rule 10).
6. **Give the paper as a talk, then reorder the draft to follow the talk.** Put it away for months and
   polish it again [[bird-how-to-write-functional-pearl]].
7. **Polish.** The more polished an idea is, the more people attend to it [[patterson-bad-career]].
   Editing does not change the quality of the research, but it has the most impact on the reader
   [[zobel-writing-for-computer-science]].
8. **Automate the build.** One command should regenerate the data, the tables and the PDF
   [[ernst-how-to-write-technical-paper]].

## Feedback from readers
- **First readings are scarce.** Each person can read the paper for the first time only once, so use
  readers carefully. Brief them to report "I got lost here", not spelling mistakes
  [[peyton-jones-great-research-paper]].
- **Ask for comments about the reader's mind, located in the text.** "I believe the most important idea
  is …"; "I stopped understanding at this sentence." The author stays silent while the text is discussed
  [[ramsey-technical-writing-two-hours]].
- **Ask one reader at a time and revise in between** [[ernst-how-to-write-technical-paper]]. Readers
  should be outsiders who work in the area [[beck-oopsla-paper-accepted]] (Johnson).
- **Send the draft to the competition** and ask whether you describe their work fairly
  [[peyton-jones-great-research-paper]].
- **Read vague feedback as a structural problem.** Vague, unenthusiastic feedback means readers missed the
  big picture. Very specific feedback points to weak logic inside a paragraph
  [[mensh-kording-ten-simple-rules]].

## Reviews and author response (preliminary; Phase 2 will extend this)
- **Treat every review like gold dust.** Each criticism shows something to explain more clearly. Don't
  reply "you stupid person, I meant X"; fix the paper so that X is apparent [[peyton-jones-great-research-paper]].
- **If a reviewer misunderstood, the fault almost always lies with the writing**
  [[ernst-how-to-write-technical-paper]].
- **Write the author response to arm your champion, not to rebut** [[ernst-how-to-write-technical-paper]]:
  - cool off first, and answer every point privately;
  - summarise about 5 key concerns, grouped by theme rather than by reviewer, most important first;
  - don't mention reviewer numbers;
  - admit errors forthrightly, and stay civil and thankful.
- ICFP specifics: the response window is at least 96 hours and has no stated length limit. The response
  must not reveal identity, and (2027) cannot add proofs that were missing at submission. Phase 2 needs a
  cover letter that maps each mandatory revision to the paper, plus a PDF diff [[icfp]].

## Multi-author note
Zobel's chapter 5 has a section on co-authoring [[zobel-writing-for-computer-science]] (not yet read in
full). The paper repo's AGENTS.md and the GitHub-issue workflow (Phase 3) will operationalise this.

## Checks
- Was there an outline and a paragraph map before the full draft?
- Have at least one expert and one non-expert outside the author team read the paper, reporting where they got lost?
- Has the closest competing group been asked whether they are described fairly?
- Was the paper given as a talk, with the talk's order fed back into it?
- Does a single command build the PDF and every generated table or figure?

## Related
[[paper-structure]] · [[prose-and-flow]] · [[disagreements]]
