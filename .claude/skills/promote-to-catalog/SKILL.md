---
name: promote-to-catalog
description: 'Move agreed meaning from a domain model into the knowledge catalog and knowledge graph (nodes, edges, catalog entries), only for recorded decisions or explicit requests. Use when the user asks to make a model authoritative.'
---

# Promote to the catalog and graph

Skills grant no invention. If a step needs a design choice that the repository, a cited source or the user has not already settled, stop and ask the user, or put it to the domain agent that owns the subdomain (see `.claude/README.md`). Catalog definitions and rules are taken from the recorded decision or a cited source. If the wording isn't there, ask. Write each entry to `write-plainly`: say plainly what the decision or source means, and cite it rather than copying it.

**Precondition:** a row in "Decisions from review", or an explicit request from the user. A domain model marked `status: draft` is not agreement. The graphs already hold each team's domains and subdomains; add to them, and don't remove or re-type those nodes.

1. **Catalog:** create entries from `ontologies/_templates/catalog-entry.md` in the right `knowledge-catalog/` folder (glossary, policies, invariants, state-models or specifications), with front matter (`id`, `status`, `steward`, `sources`). Cite the decision and any RAG ids.
2. **Graph:** add nodes and edges to `knowledge-graph/graph.yaml`:
   - ids are `<prefix>:<kind>/<slug>` and never change;
   - use only the types in `ontologies/_schemas/README.md`. A new type is first added there and to `scripts/models.py`, and the JSON Schema regenerated (`python3 scripts/generate_schema.py`);
   - link each node to its catalog entry with `sources`.
3. **Validate:** `python3 scripts/validate_graphs.py` must report 0 errors.
4. Update the "Known gaps" in `CLAUDE.md` and the team README if this closes one.
