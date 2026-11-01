---
id: sigplan-empirical-evaluation-checklist
type: source
title: "SIGPLAN Empirical Evaluation Checklist (Empirical Evaluation Guidelines)"
authors: [Emery D. Berger, Stephen M. Blackburn, Matthias Hauswirth, Michael Hicks]
year: 2018
published_in: "web page + 1-page PDF checklist, ACM SIGPLAN (ad hoc committee of the SIGPLAN Executive Committee); current version dated October 26, 2018"
url: https://www.sigplan.org/Resources/EmpiricalEvaluation/
access: open
fidelity: full-text
retrieved: 2026-11-01
topics: [evaluation, reviewing, figures, venue-norms]
---
# SIGPLAN Empirical Evaluation Checklist — Berger, Blackburn, Hauswirth, Hicks, 2018

> Source note: both the web page (introduction and FAQ) and the PDF checklist
> (https://github.com/SIGPLAN/empirical-evaluation/raw/master/checklist/checklist.pdf, 2 pages: the checklist plus
> notes and FAQ) were read in full. The PDF footer reads "October 2018. E. D. Berger, S. M. Blackburn, M. Hauswirth,
> and M. Hicks for the ACM SIGPLAN EC". The web page says the committee was formed in August 2017 and chaired by
> Blackburn, with Shriram Krishnamurthi as external collaborator. The first checklist was released in January 2018
> and the current one dates from October 26, 2018. Locators are the checklist's **category / item** names, plus
> "FAQ" or "Notes".

## Gist
A one-page, Checklist-Manifesto-style list of the evaluation weaknesses that a SIGPLAN committee found recurring in
recent ASPLOS, ICFP, OOPSLA, PLDI and POPL papers. It has **seven categories**, each with example violations:
*Clearly Stated Claims*, *Suitable Comparison*, *Principled Benchmark Choice*, *Adequate Data Analysis*, *Relevant
Metrics*, *Appropriate and Clear Experimental Design*, *Appropriate Presentation of Results*. The FAQ insists the
checklist "is meant to support informed judgement, not supplant it". A paper with every box checked need not be
accepted, a paper missing one or two may still merit acceptance, and an unchecked box only "deserves some scrutiny
in that category". Boxes can be partly filled. It is the PL community's own standard for empirical claims, and the
ICFP call points reviewers to it (see [[icfp]]).

## Key advice
The seven categories and their example violations follow, in checklist order.

1. **Clearly Stated Claims.**
   - *Claims not explicit*: claims must be explicit so that the reader can judge whether the evaluation supports
     them, and should say *how* a result is achieved, not only *what* is achieved. The notes list implied generality
     ("works for all Java" when only a static subset is handled; "real hardware" when only simulated; "automatic"
     when human supervision is needed).
   - *Claims not appropriately scoped*: the claim must follow from the evidence.
   - *Fails to acknowledge limitations*: listing no limitations, or only minor ones, misleads readers. The FAQ keeps
     this item although SE-style "threats to validity" sections are often token gestures.
2. **Suitable Comparison.**
   - *Fails to compare against appropriate baseline*: without one, evidence lacks context. A strawman presented as
     the state of the art inflates the benefit. The notes add that a naive baseline, such as random testing, can be
     the right comparison.
   - *Comparison is unfair*: e.g. compiling the baseline at -O0 while the proposed system uses -O3.
3. **Principled Benchmark Choice.**
   - *Inappropriate suite*: use established suites, in context (no single-threaded suite for a parallel claim).
   - *Unjustified use of non-standard suite(s)*: a subset or homegrown suite needs a rationale and stated
     limitations. Subsetting and cherry-picking are the common PL problem, more than overfitting. A "benchmark"
     includes its parameters, such as the timeout.
   - *Kernels instead of full applications*: claims about applications need applications.
4. **Adequate Data Analysis.**
   - *Insufficient number of trials*: non-determinism and warm-up require repeated runs, otherwise noise is treated
     as signal.
   - *Inappropriate summary statistics*: geometric mean only for values with different ranges, harmonic mean for
     rates, median when there are outliers (Notes).
   - *No data distribution reported*: report variance, standard deviation, quantiles or confidence intervals, not
     just the mean or median.
5. **Relevant Metrics.**
   - *Indirect or inappropriate proxy metric*: a proxy (such as cache misses) may stand in for the real metric
     (end-to-end time, energy) only if the substitution is explicitly justified.
   - *Fails to measure all important effects*: e.g. the cost in compile time of an optimisation that speeds up the
     program.
6. **Appropriate and Clear Experimental Design.**
   - *Insufficient information to repeat*: give all parameters (including defaults), software versions and hardware
     details.
   - *Unreasonable platform*: e.g. a claim about mobile devices evaluated only on servers.
   - *Ignores key design parameters*: vary them over a range, e.g. heap size for garbage collection, and consider
     warm-up versus steady state.
   - *Gated workload generator*: load generators should be open-loop.
   - *Tested on training set*: a general tool developed by studying specific examples must be evaluated on other
     data. A static analysis must not be evaluated only on the programs that informed its design.
7. **Appropriate Presentation of Results.**
   - *Misleading summary of results*: e.g. "up to 49%" when the speedups are 4%, 6%, 7% and 49%. Report the whole
     distribution.
   - *Inappropriately truncated axes*: any zoom must be pointed out.
   - *Ratios plotted incorrectly*: 2.0 and 0.5 on a linear scale distort the picture. Use a log scale or normalise.
   - *Inappropriate level of precision*: e.g. "49.9%" when the error is ±1%.
8. **How to use it.** Authors should use it while designing the evaluation, and reviewers to organise their
   thinking "to reduce the chances that an important aspect is overlooked". It is not formally part of SIGPLAN
   review. Artifact evaluation, by contrast, checks the paper against the artifact *after* review. (FAQ)

## Checks a reviewer/author can apply
- Is every empirical claim stated explicitly, including *how* it is achieved, and scoped to what was actually
  evaluated (the language subset, simulated vs. real platform, the amount of human intervention)?
- Are the important limitations stated, rather than only minor ones?
- Is there a baseline representing the state of the art, or an honest naive baseline, configured fairly (same
  optimisation level, same resources)?
- Is a standard benchmark suite used where one exists, and is any subset or homegrown suite justified, with its
  limitations stated? Are parameters like timeouts reported?
- Are claims about applications tested on applications rather than only on micro-kernels?
- Were there enough trials, with warm-up handled, and is a measure of spread or confidence interval reported?
- Is the summary statistic appropriate (geometric mean for normalised ratios, harmonic mean for rates, median when
  there are outliers)?
- Is any proxy metric justified, and are the costs measured as well as the benefits (e.g. compile time)?
- Could someone repeat the experiment from the stated parameters, versions and hardware?
- Was the tool evaluated on inputs other than those used to develop it?
- Does the text summarise the full distribution of results rather than "up to X%"? Are axes untruncated (or the
  truncation flagged), ratios plotted on a log scale, and precision consistent with the measurement error?

## Notable quotes
- "This checklist is meant to support informed judgement, not supplant it." (checklist header)
- "Claims should also aim to state not just what is achieved but how." (Clearly Stated Claims / Claims not explicit)
- "Just because a paper has every box checked doesn’t mean it should be accepted. Conversely, a paper with one or two
  boxes unchecked may still merit acceptance." (FAQ: How do you see reviewers using this checklist?)
- "When a paper fails to check a box, it deserves some scrutiny in that category." (FAQ: How do you see reviewers
  using this checklist?)
- "For science to progress, we need to be honest about what we have achieved." (FAQ / Notes: Fails to Acknowledge
  Limitations)
- "Papers we looked at often subset a benchmark, or cherry-picked particular programs." (FAQ / Notes: Unjustified
  Use of Non-Standard Suite(s))

## Relevance to PL / functional-programming papers (ICFP)
- **ICFP papers were in the sample** that produced the checklist, and the ICFP call points to it for papers with
  empirical claims (see [[icfp]]). An ICFP reviewer should apply it to any paper that claims performance, scalability,
  bug-finding power, expressiveness measured on a corpus, usability, or an inference or synthesis success rate.
- **Pure theory and pearls:** most categories do not apply, and an AI reviewer must not demand benchmarks for a
  paper that makes no empirical claim. Category 1 (*Clearly Stated Claims*: explicit, scoped claims and
  acknowledged limitations) applies to every paper. A type-system paper claiming to "handle Haskell" while
  formalising a core calculus without type classes is the analogue of "works for all Java" on a subset.
- **Typical FP evaluation pitfalls the checklist catches:** comparing a new library or compiler pass against a
  naive version of the competitor (*unfair comparison*); timing lazy code without forcing results or without
  warm-up, and GHC/JVM runs with one trial (*insufficient trials*); averaging speedups arithmetically
  (*summary statistics*); presenting a type-inference or synthesis tool only on the examples that motivated it
  (*tested on training set*); omitting the compile-time cost of a type-level technique (*fails to measure all
  important effects*).
- **Experience reports** with quantitative evidence should also be checked against the checklist, with less
  stringency than full research papers.
- **Human-factors studies** are explicitly not covered by its examples (FAQ). Use field-specific methodology for
  those.

## Reviewer commandments derived
1. **First decide whether the paper makes empirical claims at all.** Apply the checklist only to those claims, and
   never demand an evaluation of a theory paper or pearl that claims none. (FAQ: What about human factors...;
   checklist header)
2. **Map each empirical claim to its evidence and check its scope** (language subset, platform, degree of
   automation). Flag any over-broad claim, quoting it. (Clearly Stated Claims)
3. **Check the baseline and the fairness of the comparison before looking at the numbers.** (Suitable Comparison)
4. **Check the statistics before believing them:** number of trials, warm-up, spread or confidence intervals, and
   the right mean. Name the specific missing item. (Adequate Data Analysis)
5. **Check that the summary matches the distribution**, and flag "up to X%", truncated axes, linear-scale ratios
   and spurious precision. (Appropriate Presentation of Results)
6. **Use the checklist as a scrutiny guide, not a scoring rubric.** An unchecked box calls for a closer look and a
   stated consequence for the claims, not automatic rejection, and a full set of checks is not a reason to accept.
   (FAQ: How do you see reviewers using this checklist?; Why did you use checkboxes...)
7. **Ask for the specific missing detail** (parameters, versions, hardware, timeout) rather than making a generic
   "not repeatable" complaint. (Appropriate and Clear Experimental Design; Principled Benchmark Choice notes)

## Related
- [[claims-and-evidence]] — the checklist is the empirical half of matching claims to evidence.
- [[smith-task-of-the-referee]] — Smith's questions on approach validity and statistics (1990), made concrete for PL.
- [[cormode-how-not-to-review]] — §3.4 lists adversarial experiment complaints. The checklist is the principled
  alternative.
- [[ernst-how-to-write-technical-paper]] — overlaps on honest numbers (precision, relative vs. absolute changes).
- [[shaw-writing-good-se-research-papers]] — SE view of what kinds of validation suit what kinds of claims.
- [[icfp]] — the venue's call references this checklist for empirical claims.
