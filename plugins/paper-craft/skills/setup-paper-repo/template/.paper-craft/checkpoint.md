# Checkpoint (paper-craft)

Triggered automatically by the Stop hook when this session changed the working tree. Do it now, briefly.
Other harnesses: do it before ending a session.

1. **Persist what exists only in the conversation.**
   - Findings, proof ideas and comparisons go to `wiki/findings/`.
   - Literature goes to `wiki/literature/<bibkey>.md`, with verified BibTeX in `paper/refs.bib`.
   - Settled questions go to `wiki/decisions/NNNN-slug.md`.
   - New to-dos become GitHub issues (`gh issue create` with kind/section/role labels).
   - Add new pages to `wiki/index.md` and append one line to `wiki/log.md`.
2. **Update the status only if it changed.** If the current focus or the next action changed, rewrite the
   body of the pinned "Paper status — resume here" issue (`gh issue edit <n> --body-file …`).
3. **Commit your own changes.** Use a meaningful message plus provenance trailers
   (`Drafted-by: agent (from notes/<file> | prompt by <author>)` for drafted prose). Never commit changes
   that are not yours, such as a co-author's or the user's own work in progress.
4. **If you leave changes uncommitted on purpose** (the user's work in progress, a half-done draft the user
   asked to keep), acknowledge them with the command given in the hook message, so the gate stops asking.
5. **Do not push.** The SessionEnd hook pushes and posts the session's commits on the status issue.
