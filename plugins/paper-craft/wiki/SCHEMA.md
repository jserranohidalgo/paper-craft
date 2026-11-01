# paper-craft wiki — schema

This is the knowledge base of the `paper-craft` plugin, kept as an **LLM-wiki**: the LLM writes and
maintains it, and humans curate it. It has three layers:

1. **Raw sources.** The original documents (PDFs, web pages). They are never edited and **never
   committed**, because most of them are under copyright. Each source page records the URL. A local
   cache, which is gitignored, lives in `<repo>/raw/<slug>/`.
2. **Wiki pages.** Markdown files in this directory. The LLM writes them and humans review them.
3. **Schema.** This file, which fixes the layout, page types and operations.

## Layout

| Folder | Page type | Contents |
|---|---|---|
| `sources/` | `source` | One page per reference: its gist, key advice with locators, the checks it implies, short verbatim quotes, and its relevance to PL/FP papers. |
| `concepts/` | `concept` | Synthesis across sources, one topic per page (e.g. *introduction-and-contributions*). Every claim cites source pages with `[[slug]]`. |
| `venues/` | `venue` | Norms of one venue (e.g. `icfp`): categories, criteria, review process, author response, format, dates. Each page is labelled with the edition it was taken from. |
| `roles/` | `role` | The agent's roles in a paper repo: advisor, assistant (drafting and bookkeeping), reviewer. Each role is a protocol plus hard rules, grounded in the concept and source pages. The paper repo's AGENTS.md links here. |
| `checklists/` | `checklist` | Operational checklists that skills use (author self-check, reviewer form). Each item cites its concept or source pages. |
| `index.md` | — | Catalogue of every page with a one-line hook. Read it first. |
| `log.md` | — | Append-only record of ingests, syntheses and lint passes. |

## Page rules

- YAML front matter with at least `id` (equal to the file name without `.md`), `type`, `title`, and `retrieved`
  or `updated`.
- `fidelity` on source pages:
  - `full-text`: the whole source was read.
  - `partial`: only part of it was read.
  - `secondary`: written from descriptions or general knowledge, never from the source itself.

  Skills must give less weight to `secondary` pages.
- **Quotes must be verbatim** and short (two sentences at most), with a locator. Paraphrases are not
  quoted. Anything uncertain is marked "(unverified)".
- Link to other pages with `[[slug]]`. Links to pages not yet written are allowed and mark future work.
- Advice must be written so that it can be **checked**: each source and concept page ends with yes/no
  checks a reviewer can apply.

## Operations

- **Ingest** a source:
  1. Fetch it into `raw/<slug>/`.
  2. Write `sources/<slug>.md`.
  3. Update the affected `concepts/` and `checklists/` pages.
  4. Add a line to `index.md`.
  5. Append to `log.md`.
- **Query**: read `index.md`, then the relevant concept pages, then the source pages they cite. Answer
  with `[[slug]]` citations. If the answer is a useful new synthesis, file it as a concept page.
- **Lint**: look for broken or missing links, orphan pages, contradictions between sources that no page
  records, concept claims without a citation, and stale venue pages (a new edition of the call for
  papers). Fix them, or open them as issues.
