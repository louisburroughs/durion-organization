# Business Support Team: RAG documents

Evidence that grounds AI in how the work is really done: manuals, standards, regulations, certification guides, interview and observation notes, and practitioner write-ups.

- Put documents in `sources/` (create sub-folders by area if it helps).
- List every document in [`manifest.yaml`](manifest.yaml) with its source, owner and licence, so retrieval can cite it and stale material can be found.
- Don't commit documents you aren't licensed to store. List them in the manifest with their `url` and leave `path` empty.
- RAG documents are evidence, not rules. When a document changes what the business accepts as true, update the knowledge catalog.
