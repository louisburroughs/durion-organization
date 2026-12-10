---
name: add-rag-source
description: 'Add a document to a team''s RAG corpus with a complete manifest entry and a Markdown text copy, checking the licence first. Use when the user asks to keep a source as evidence.'
---

# Add a RAG source

Skills grant no invention. If a step needs a design choice that the repository, a cited source or the user has not already settled, stop and ask the user, or put it to the domain agent that owns the subdomain (see `.claude/README.md`). Every manifest field comes from the document or the user. Use `TBD` for what isn't known, never a guess.

1. **Licence:** confirm that Durion may store the document. Public government works and openly licensed documents usually can be stored. For standards (ISO and similar), paywalled articles and vendor material, store only a link (`url`, no `path`) unless the user confirms the rights. CLAUDE.md: don't commit material you aren't licensed to store.
2. **File:** put it in `ontologies/<team>/rag/sources/`, and add a Markdown text copy next to any binary document for retrieval.
3. **Manifest:** add an entry to `rag/manifest.yaml` using the fields in its header: `id: <prefix>:rag/<slug>`, title, kind, path or url, area, owner, licence, reviewed (today), text, notes.
4. **No personal data:** no individual TMLUs, personnel records, or coaching content.
5. **Plain summary:** in the manifest `notes`, say in one or two plain sentences what the document is and what it bears on (`write-plainly`). The text copy stays faithful to the source; don't simplify it.
6. RAG is evidence, not policy. Adding a source changes no model.
