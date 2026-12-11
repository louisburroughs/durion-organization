---
id: mgmt:review/open-register-5-evidence-review-brief
status: draft
owner: mgmt:subdomain/governance
---

# Brief: owners review their "needs evidence" flags (11 December 2026)

The Board asked each owning domain agent to review the "needs evidence" flags in its own files, now that the evidence pass (`../EVIDENCE-PASS.md`) added 19 research notes. Your files are listed under your name in `FILES.md`.

For each flag in your files:

1. Read the flag, the policy row it refers to (P-ids are The Board's answers in `../../open-register-3/` and later registers, recorded in the teams' `decisions-steward-survey.md`) and the research notes `EVIDENCE-PASS.md` section 6 names for it (in the teams' `rag/sources/research-notes/`).
2. Decide one of:
   - **Clear:** the notes support the point as written. Remove the flag and cite the note's RAG id (`<prefix>:rag/<slug>`) where the flag was.
   - **Narrow:** the notes support part of it. Keep the flag only on the part still unsupported, say what is missing, and cite the note for the rest.
   - **Keep:** the notes don't support it. Leave the flag; say in your notes why.
   - **Conflict:** a note contradicts a figure, period, limit or rule The Board set. **Change nothing**; record it for The Board. Never change, add or propose a figure.
3. A finding marked search-summary only, or "carried" rather than read again, doesn't clear a flag by itself.

Rules: edit only your own files in `FILES.md`, in place. No invention. Don't edit graphs, `errors.md`, generated files or the decisions files. Run `python3 scripts/validate_catalog.py` (and `validate_tools.py` if you touched a tool design) if you have a shell. Don't commit or push. Don't start background work of your own.

Write `evidence-review/<your-name>.md` with a table `| File | Flag (P-id) | Result | Note cited / reason |`, then counts of clear, narrow, keep and conflict. Reply in two lines.
