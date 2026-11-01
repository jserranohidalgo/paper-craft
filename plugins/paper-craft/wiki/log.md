# Wiki log

Append-only. Newest last. Format: `## YYYY-MM-DD — <operation>: <what>`.

## 2026-11-01 — setup
Created the wiki skeleton (SCHEMA, index, log; sources/, concepts/, venues/, checklists/).

## 2026-11-01 — ingest: 17 writing references + ICFP venue
Five parallel ingestion agents downloaded each source into raw/<slug>/ (gitignored) and wrote sources/<slug>.md.
Quotes were checked against the extracted text. Fidelity is full-text for 16 sources. Zobel is partial: the
TOC, preface and chapter abstracts only.
Bibliographic corrections recorded on the pages:
- Beck et al. was a panel moderated by R. Johnson, in the OOPSLA'93 proceedings pp. 429–436.
- Ramsey's affiliation at the time was Harvard.
- The Knuth tech-report number is unverified.
- The 2026 ICFP papers URL ends in /track/icfp-2026-icfp-papers.
venues/icfp.md is based on the ICFP 2027 call, which was already published; the 2026 and 2025 calls were read
for comparison. The PACMPL/ACM policy pages returned 403 and are cited as pointers only.

## 2026-11-01 — synthesis: 12 concept pages + author-self-check checklist + index
Concepts: research-framing, paper-structure, title-and-abstract, introduction-and-contributions,
examples-and-key-ideas, claims-and-evidence, related-work, mathematics-and-proofs, prose-and-flow,
writing-process-and-feedback, paper-genres, disagreements (13 entries with defaults).

## 2026-11-01 — ingest: reviewing / author-response sources
smith-task-of-the-referee, parberry-guide-new-referees, cormode-how-not-to-review, sigplan-empirical-evaluation-checklist,
author-response-advice (Hicks 2014 + Zeller 2012). All full-text. Each page has a "Reviewer / Author-response
commandments derived" section.
Corrections recorded on the pages:
- Smith is IEEE Computer 23(4):65–71.
- Parberry is SIGACT News 20(4):92–109, with the I&C 1994 revision.
- Cormode is SIGMOD Record 37(4):100–104.

## 2026-11-01 — ingest: research-advising sources
hamming-you-and-your-research (full-text), booth-craft-of-research (secondary: TOC and an author interview; 5th ed. 2024
exists), desjardins-good-graduate-student (full-text; part II is Jan 1995), polya-how-to-solve-it (partial: Princeton
free excerpts). Each page has an "Advisor commandments derived" section.

## 2026-11-01 — synthesis: roles/
New folder roles/ (registered in SCHEMA): assistant (drafting from notes plus bookkeeping), reviewer (independent panel,
review → response → re-review), advisor (20 commandments plus tensions). These are referenced from the paper repo's
AGENTS.md as pc:roles/*.
