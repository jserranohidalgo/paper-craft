---
id: icfp
type: venue
title: "ICFP — ACM SIGPLAN International Conference on Functional Programming (PACMPL issue ICFP)"
publisher: "ACM SIGPLAN; papers published in Proceedings of the ACM on Programming Languages (PACMPL)"
editions_consulted: [ICFP 2027 (primary), ICFP 2026, ICFP 2025]
urls:
  call_2027: https://icfp27.sigplan.org/track/icfp-2027-icfp-papers
  call_2026: https://icfp26.sigplan.org/track/icfp-2026-icfp-papers
  call_2025: https://icfp25.sigplan.org/track/icfp-2025-papers
  artifacts_2026: https://icfp26.sigplan.org/track/icfp-2026-artifact-evaluation
  artifacts_2027: https://icfp27.sigplan.org/track/icfp-2027-icfp-artifacts
  series: https://conf.researchr.org/series/icfp
  sigplan_republication: https://www.sigplan.org/Resources/Policies/Republication/
  sigplan_empirical_eval: https://www.sigplan.org/Resources/EmpiricalEvaluation/
  double_blind_faq: https://popl24.sigplan.org/track/POPL-2024-popl-research-papers#FAQ-on-Double-Blind-Reviewing
  pacmpl_authors: https://pacmpl.acm.org/authors.cfm
access: open
fidelity: full-text
retrieved: 2026-11-01
topics: [venue-norms, reviewing, rebuttal, revision, pearls, evaluation, proofs-and-math]
---
# ICFP — venue page (calls for papers 2025–2027)

## Gist
ICFP is SIGPLAN's flagship functional-programming conference; since 2017 its papers appear as an issue of the
journal PACMPL, selected by a two-phase, full double-blind review with conditional acceptance. The **ICFP 2027**
call (Nijmegen, 26 Sep – 1 Oct 2027; PC chair Steve Zdancewic) was already published at retrieval time and is the
primary source of this page; the 2026 (Indianapolis, 24–29 Aug 2026) and 2025 (Singapore, 12–18 Oct 2025) calls
were read for comparison. Rules are stable across the three editions except where flagged **NEW 2027**.
All facts below were read in the full text of the calls (saved under `raw/icfp/`); the PACMPL author-guidelines
page and the ACM policy pages could not be fetched (Cloudflare 403) and are cited only as pointers.

## Scope
- The call seeks "original papers on the art and science of functional programming" (2027 CfP, intro), "from
  principles to practice, from foundations to features, and from abstraction to application".
- Scope covers "all languages that encourage functional programming", including imperative languages and languages
  with objects, concurrency or parallelism.
- Listed topic areas (non-exhaustive): **Language Design** (type systems, type inference, dependent / effect /
  gradual / refinement / session types, DSLs, generic, bidirectional, probabilistic, reactive, AI programming…);
  **Implementation** (abstract machines, compilation, GC, runtimes, parallel hardware, FFI);
  **Software Development Techniques** (algorithms and data structures, design patterns, specification,
  verification, proof assistants, testing, program synthesis); **Analysis and Transformation** (abstract
  interpretation, partial evaluation, program calculation); **Foundations** (semantics, lambda calculus, program
  equivalence, rewriting, type theory, logic, **category theory**, computational effects, continuations, binding);
  **Applications** (incl. hardware design, databases, GPU programming, security, interactions with AI);
  **Education**.
- Relevance check for functor/coalgebra/type-driven-development papers: "category theory", "type theory",
  "program calculation", "generic programming", "design patterns" and "specification/verification" are all named
  topics, so scope is rarely the problem; the risk is the "accessible to a broad audience" requirement (below).

## Paper categories

| Category | Must deliver | Length (submission / final) | Marking | Evaluated on |
|---|---|---|---|---|
| Regular research paper | Original research; contributions explained "in both general and technical terms" | 25 pp / 27 pp, excl. bibliography and clearly marked appendix | — | relevance, correctness, significance, originality, clarity |
| Functional Pearl | "an elegant essay about something related to functional programming"; need not be original research | 25 pp / 27 pp | Marked as pearl on the submission form **and** "Functional Pearl" in title or subtitle | "concise, instructive, and entertaining"; judged "as rigorously as ordinary papers, but using somewhat different criteria" |
| Experience Report | Experience of using FP in practice (industry, tools, education); evidence for a clear thesis; need not be novel | 12 pp / 14 pp, excl. bibliography | Title must end with "(Experience Report)" | whether it "illuminate[s] some aspect of the use of functional programming"; acceptance rate reported separately |

Details from the "Special categories of papers" section of the 2027 CfP:

**Functional Pearls.** Examples listed: "a new and thought-provoking way of looking at an old idea"; "an
instructive example of program calculation or proof"; "a nifty presentation of an old or new data structure";
"an interesting application of functional programming techniques"; "a novel use or exposition of functional
programming in the classroom". Pearls need not develop a program ("theoretical and educational pearls" are
included). Rejection triggers, verbatim: "A pearl is likely to be rejected if its readers get bored, if the
material gets too complicated, if too much-specialized knowledge is needed, or if the writing is inelegant." and
"The key to writing a good pearl is polishing." Pearls count toward the main acceptance rate. See
[[bird-how-to-write-functional-pearl]], which these criteria descend from.

**Experience Reports.** Topics: insights from real-world projects; FP vs. conventional programming in an industrial
project or curriculum; project-management/business/legal issues; curricular issues; real-world constraints on FP
implementations. Evidence rules: anecdotal evidence acceptable "provided it is well-argued and the author explains
what efforts were made to gather as much evidence as possible"; showing *how* FP was used beats saying *that* it
was used; before/after comparisons are effective; group experience weighs more than one person's. An industrial
report should "make a claim about how well functional programming worked and why"; a pedagogy report a claim about
a teaching style or exercise; "specifics about the experience are more valuable than generalities about functional
programming". If it also has new technical results, or refutes cherished community beliefs, consider submitting
as a full paper. Authors of ERs may be asked to give shorter talks.

## Evaluation criteria (stated in the call)
- "Submissions will be evaluated according to their relevance, correctness, significance, originality, and
  clarity." (2027 CfP, intro; identical in 2025/2026.)
- "Each submission should explain its contributions in both general and technical terms, clearly identifying what
  has been accomplished, explaining why it is significant, and comparing it with previous work."
- "The technical content should be accessible to a broad audience."
- Authors "are strongly encouraged to follow the SIGPLAN guidelines for Empirical Evaluation" (a 1-page,
  seven-category checklist: https://www.sigplan.org/Resources/EmpiricalEvaluation/).
- **NEW 2027 — mechanized proofs:** if mechanized proofs are a main contribution, the proof scripts should be
  supplied as anonymized supplementary material *at submission*; authors are "strongly encouraged" to state which
  axioms are used. Proofs not presented at submission "will not be permitted" at author-response time.

## Review process
- **Full double-blind** (ICFP 2024 onward; before 2024 ICFP used *lightweight* double-blind, per the 2025 CfP).
  Author identities are hidden from reviewers until after conditional-acceptance decisions, and then revealed only
  for conditionally accepted papers.
  - Omit names and institutions; cite own prior work in the third person ("We build on the work of …").
  - Supplementary material must be fully anonymized; links to external sites are not permitted.
  - The author response must not reveal identity.
  - Posting preprints (personal site, institutional repository, arXiv) is allowed; do not take steps that "would
    almost certainly reveal" identity to the PC (contacting PC members, publicising on widely-visible social media
    or major mailing lists).
  - Anonymity must not weaken the paper ("nothing should be done in the name of anonymity that weakens the quality
    of the submission"); hard cases go to the PC chair.
  - The referenced POPL double-blind FAQ adds: don't rename your own system; cite a published workshop version in
    the third person and explain the delta; an unpublished talk need not be cited but should be disclosed in the
    "Confidential Comments for the Program Chair" field; code/demo links that cannot be anonymized go only in that
    confidential field.
- **Phase 1** assesses relevance, correctness, significance, originality, clarity.
- **Author response:** reviews released, then a minimum 96-hour window (2027: 19–22 Apr 2027 AoE). The calls state
  **no word/length limit** for the response; the only stated rule is not to reveal identity, plus (2027) no new
  proofs of claimed results that were not supplied at submission.
- **Conditional acceptance or rejection** at the end of phase 1. Conditionally accepted papers receive reviews plus
  "optional or mandatory revisions", expected to be feasible "within a couple of weeks".
- **Phase 2 (revision):** a revised paper is due ~3–4 weeks later; it must come with a **cover letter mapping each
  mandatory revision request to specific parts of the paper** and (2027) a **PDF "diff"** of the changes. "the
  absence of a cover letter will be grounds for the paper's rejection." The second phase only checks whether
  mandatory revisions were adequately addressed, then fixes final accept/reject.
- Two Associate Chairs help monitor reviews and solicit external / reserve expert reviews.
- **NEW 2027 — reserve reviewers:** for each paper at least one *senior* author (PhD in 2022 or earlier) must
  register as a reserve reviewer (on the submission form and on TPMS) unless exempt (no senior author; a senior
  author is on the PC; all senior authors new to SIGPLAN — fewer than 3 papers at PLDI/POPL/OOPSLA/ICFP — or
  chairing a major SIGPLAN conference in 2027–28; or an exception cleared with the PC chair ≥3 days before
  submission). Non-compliance "may result in desk-rejection".
- Each author may be (co)author of **at most four submissions**. The General Chair and PC Chair may not submit;
  other PC members may.
- **Publication:** accepted papers appear in PACMPL issue ICFP (Gold Open Access journal); ACM's open-access model
  applies (APC unless the institution is in ACM Open; 2027 subsidised APC $500 members / $750 non-members).
  Publication no earlier than 1 Aug 2027 (relevant for patent deadlines).

## Format, length, supplementary material
- PDF, US Letter, black-and-white printable, **"ACM Small"** template, numeric citations. Suggested header:
  `\documentclass[acmsmall,screen,anonymous,review]{acmart}`.
- Limits: 25 pp (regular / pearl), 12 pp (experience report), bibliography and an optional clearly marked appendix
  excluded. Final versions get +2 pages (27 / 14) to address reviews. Over-length or mis-formatted submissions
  "will be desk rejected".
- Appendix / supplementary material (PDF or tarball) allowed, uploaded at submission time (not via URL), anonymized,
  "on the understanding that reviewers may choose not to look at" it — so the paper must stand alone.
- Updates allowed until the deadline; the deadline is "strictly enforced".

## Artifact evaluation
- Voluntary, only after **conditional acceptance**; does not affect the paper decision. Run by a separate Artifact
  Evaluation Committee; **single-blind** (artifacts need not be anonymized).
- Accepted artifact forms (2026 call): working software with dependencies/benchmarks/case studies, data sets,
  **mechanized proofs**. "Paper proofs are not accepted as artifacts for evaluation."
- Criteria: consistent with the paper's claims; as complete as possible; well-documented; future-proof; easy to
  extend. Badges: **Functional** (reproduction), **Reusable**, **Available** (durably archived, e.g. as ACM DL
  "source materials"). Submissions normally come as a VM image provided by the committee; small fixes allowed
  during evaluation, but no substantially new material.
- Note the interaction with the 2027 rule above: proof scripts must be in the *paper* submission's supplementary
  material even if you also plan AE.

## Important dates (data)

| Milestone (AoE) | ICFP 2027 | ICFP 2026 | ICFP 2025 |
|---|---|---|---|
| Submission | Thu 25 Feb 2027 | Thu 19 Feb 2026 | Thu 27 Feb 2025 |
| Reviews released | Mon 19 Apr 2027 | Mon 20 Apr 2026 | Mon 28 Apr 2025 |
| Author response | 19–22 Apr 2027 | 20–23 Apr 2026 | 28 Apr – 1 May 2025 |
| Conditional acceptance | Fri 7 May 2027 | Thu 14 May 2026 | Fri 23 May 2025 |
| Revised papers | Tue 1 Jun 2027 | Wed 3 Jun 2026 | Thu 12 Jun 2025 |
| Final notification | Fri 11 Jun 2027 | Wed 10 Jun 2026 | Fri 27 Jun 2025 |
| Camera ready | Thu 1 Jul 2027 | Wed 1 Jul 2026 | Fri 11 Jul 2025 |
| Conference | 26 Sep – 1 Oct 2027, Nijmegen | 24–29 Aug 2026, Indianapolis | 12–18 Oct 2025, Singapore |
| Submission site | https://icfp27.hotcrp.com | https://icfp26.hotcrp.com | https://icfp25.hotcrp.com |

## Policies
**SIGPLAN republication policy** (https://www.sigplan.org/Resources/Policies/Republication/, read in full):
- No submission of papers that have appeared, or may appear, in a journal before the conference.
- No simultaneous submission of substantially the same paper to more than one journal/conference/workshop; a paper
  with a major/minor-revision decision elsewhere still counts as under submission unless withdrawn.
- Closely related prior conference/workshop paper with proceedings: cite it, explain the relationship, and
  explicitly inform the PC chair; the new paper is judged on its additional value. "We foresee no circumstances
  under which an unrevised conference paper will be accepted to a second conference."
- PC chairs may reject violations immediately; in doubt, tell the chair in advance or at submission. Best practice:
  every paper describes its relation to earlier versions.

**Generative AI (authors)** — 2027 CfP, "ACM Policy on Authorship and AI use" (**NEW 2027**):
- AI used *in the research* (code, proofs, data, tests, tools, program translation, debugging, other artifacts)
  must be described. Because ICFP papers rarely have a methods section, the paper should include a clearly
  identifiable **"AI Use" section**, published with the paper and **counting toward the page limit**, explaining
  which tools were used and how.
- AI used only to *assist writing* no longer needs disclosure under the revised ACM policy, but all named authors
  remain accountable for content regardless of source; ACM may reject or retract for AI-caused integrity issues.
- ORCID iDs are required for all authors at publication.

**Generative AI (reviewers):** not stated in the ICFP calls. ACM's peer-review policy FAQ
(https://www.acm.org/publications/policies/peer-review-faq) reportedly forbids uploading confidential submissions
to generative-AI tools that do not guarantee confidentiality, while allowing AI help to polish review wording
without confidential content (unverified — ACM pages returned 403; summarised from search results).

## What an ICFP reviewer will check
1. **Category and marking:** Is the paper marked correctly — "Functional Pearl" in title/subtitle and on the form;
   "(Experience Report)" ending the title? Is it judged in the right category (e.g. an ER with new technical results
   should be a full paper)?
2. **Format:** ACM Small, anonymous review mode, numeric citations; ≤25 pp (≤12 for ER) excluding bibliography and
   clearly marked appendix? (Otherwise desk reject.)
3. **Anonymity:** no names/affiliations/acknowledgements; own work cited in the third person; no external links in
   paper or supplement; no identifying statements in the response?
4. **Contributions stated in general *and* technical terms:** does the paper say what was accomplished, why it is
   significant, and how it compares with previous work?
5. **Relevance:** is the connection to functional programming explicit (not just "uses Haskell")?
6. **Correctness:** are theorems stated precisely with proofs (in paper or appendix)? If mechanized proofs are a
   main contribution, are the proof scripts in the supplementary material and are the axioms used stated
   (**2027**)? Does the paper make the paper↔formalization correspondence inspectable?
7. **Originality / significance:** is the delta over the closest prior work (including the authors' own workshop
   versions) explicit?
8. **Clarity / accessibility:** is the technical content accessible to a broad ICFP audience, not only to
   specialists in one sub-area (e.g. category theory)? Does the paper stand alone without the appendix?
9. **Empirical claims** (if any): do they follow the SIGPLAN Empirical Evaluation checklist (baselines, metrics,
   statistical treatment, claims proportional to evidence)?
10. **Pearls:** concise, instructive, entertaining, polished; would a reader get bored, lost, need too much
    specialised knowledge, or find the writing inelegant?
11. **Experience reports:** a clear claim/thesis with evidence; *how* FP was used, context sufficient for readers
    to judge transferability; specifics over generalities; efforts to gather evidence explained.
12. **AI Use section (2027):** present if AI tools contributed to code, proofs, data, tests or artifacts?
13. **Republication:** related prior/simultaneous submissions cited and relationship explained?
14. **Phase 2:** does the revision come with a cover letter mapping each mandatory revision to paper locations, plus
    a PDF diff?

## Sibling venues
- **POPL** — SIGPLAN Symposium on Principles of Programming Languages; foundations-heavy, also a PACMPL issue,
  full double-blind (https://conf.researchr.org/series/popl).
- **OOPSLA** — PACMPL issue OOPSLA at SPLASH; broad PL/SE, multiple submission rounds (unverified); origin of the
  reserve-reviewer policy (https://conf.researchr.org/series/splash).
- **ECOOP** — European Conference on Object-Oriented Programming; broad PL, published in LIPIcs (unverified)
  (https://conf.researchr.org/series/ecoop).
- **Haskell Symposium** — co-located with ICFP; Haskell-specific research, experience reports and pearls-style
  papers (categories unverified) (https://conf.researchr.org/series/haskellsymp).
- **TFP** — Trends in Functional Programming; draft-paper submission, post-symposium formal review (unverified)
  (https://trendsfp.github.io/).
- **JFP** — Journal of Functional Programming (Cambridge UP); no page limit pressure, hosts the Functional Pearls
  column (https://www.cambridge.org/core/journals/journal-of-functional-programming).

## Related
[[bird-how-to-write-functional-pearl]] — origin of the pearl rejection criteria quoted in the ICFP call
[[peyton-jones-great-research-paper]] — "state your contributions" matches the CfP's "general and technical terms"
[[dreyer-papers-people-can-read]] — accessibility to a broad audience is an explicit ICFP criterion
[[beck-oopsla-paper-accepted]] — sibling-venue advice on clear, checkable claims
