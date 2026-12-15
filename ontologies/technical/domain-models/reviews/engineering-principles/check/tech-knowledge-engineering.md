---
id: tech:review/engineering-principles/check/tech-knowledge-engineering
status: draft
owner: tech:domain/knowledge-engineering
---
# Check by Knowledge Engineering

Two checks: the concept vocabulary in EP-AI-08, and overlaps or contradictions across the six theme files. Everything below is a **Proposal** of the Knowledge Engineering domain. Nothing here is decided. The principles files were not edited.

## 1. EP-AI-08: concept vocabulary

**Verdict: agree, if the wording changes.** The idea is sound: generate the AI's map from sources that already exist, keep the node and link types a closed set, and fail the build on gaps. It matches how this repository works. Node and edge types are a closed list in `ontologies/_schemas/README.md`. The lexicon is generated (`tools/lexicon.yaml`). `Concept` nodes come from glossary terms. Two points need changing.

1. **"The one new source of truth" competes with the glossary.** In the layer flow, accepted meaning lives in the knowledge catalog. The glossary is part of that catalog, and graph `Concept` nodes come from it (`CLAUDE.md`, "How knowledge moves through the layers"). A separate concept list that glossary terms "link to" would be a second place where meaning is defined. That breaks EP-DOM-01 and EP-DOM-02 (one owner, one name per concept). The concept list should be the glossary, extended, not something new beside it.
2. **"Never by a model" is stronger than our method.** A model may *propose* a concept or a link. A person confirms it before it enters the source (guide 3, human semantic stewardship; EP-DOM-10). What must never happen is a model writing to the map directly, or the map being rebuilt by extraction at build time.

**Proposed wording** (needs agreement from `tech-ai-agent-engineering`, and from `pt-product-ontology` for the Product Teams line):

- Title: *Build the model's map of the product from reviewed sources, never by a model at build time*
- Principle, first sentence: "Give the AI the product's structure (its business concepts, their names in each language, tools, documents, screens and permissions) as a graph generated from reviewed sources that already exist: the product's knowledge catalog and glossary, interface descriptions and permission lists."
- Add after the principle's second sentence: "A model may propose a concept or a link, but only a person's confirmation puts it in a source."
- Technical Team, last sentence: "The concept vocabulary method (how a concept, its owning domain, its terms per language and its related concepts are recorded in the glossary and turned into graph concepts) sits with Knowledge Engineering, and the build-time concept checks sit with Ontology quality & validation tooling."
- Product Teams: "Keep each concept once, in the product's glossary in its knowledge catalog, with its owning domain, its definition, its terms per language and its related concepts. Generate the map's concepts and the agents' lexicon from that glossary, and never keep a second concept list."
- Applies to: add `tech:capability/knowledge-graph-and-catalog-method`, `tech:capability/ontology-consistency-checking` and `pt:capability/glossary-drafting`.

## 2. Overlaps and contradictions between themes

### Contradictions (the principles say different things)

| # | Principles | Conflict | Proposed fix |
|---|---|---|---|
| C1 | EP-DOM-11 and EP-UX-11 | DOM-11 attaches a match automatically above a high threshold. UX-11 says a product "never combines or discards records on its own". | Keep both, but separate *linking* from *merging*. Add to UX-11: "Linking a record to a match under a published tiered rule (EP-DOM-11) is not combining; merging or discarding records always needs a person." |
| C2 | EP-DOM-09 and EP-ARC-17 | DOM-09: after approval, a change makes a new version. ARC-17: change a decision record in place with a dated amendment. | Scope DOM-09 to business documents a product approves (quotes, contracts, specifications). Add to ARC-17: "A dated amendment that keeps the replaced wording is the new version for a decision record (EP-DOM-09)." |
| C3 | EP-ARC-04, EP-OPS-14 and EP-SEC-15 | Three kinds of exception record with different fields. OPS-14 requires an expiry. ARC-04 only says "remove when its reason ends". | Use one exception record in all three: reason, the recorded decision, owner, review or expiry date. Add to ARC-04: "and a date by which it is reviewed". |
| C4 | EP-AI-08 and the knowledge layers | See part 1: a "new source of truth" for concepts beside the glossary. | Use the wording in part 1. |

### Overlaps (the principles say the same thing)

| # | Principles | Overlap | Proposed fix |
|---|---|---|---|
| O1 | EP-DOM-01 and EP-ARC-01 (and EP-SEC-01 for identities) | Both say one owner per fact. | Keep both, with a division. DOM-01 covers *where* a fact belongs by meaning, in the model. ARC-01 covers *how* the owning part holds it and feeds copies. Add to each: "see EP-DOM-01 / EP-ARC-01". SEC-01 stays as the identity case of ARC-01. |
| O2 | EP-DOM-04, EP-ARC-13 and EP-ARC-09 | All three say outside identifiers are never keys. DOM-04 and ARC-09 both say a partner's vocabulary is translated at the edge. | DOM-04 owns the alias rule. ARC-13 keeps the identifier's form (unique, unguessable, typed) and replaces its last clause with "outside codes follow EP-DOM-04". ARC-09 keeps the adapter and refers to DOM-04 for vocabulary. |
| O3 | EP-SEC-04, EP-ARC-15 and EP-SEC-09 | Each says the customer is taken only from verified identity. | SEC-04 owns the source of the customer. ARC-15 keeps storage-level isolation and refers to SEC-04. |
| O4 | EP-ARC-12, EP-OPS-03 and EP-UX-09 | All say: never invent an answer, and unknown is not zero. | Keep three layers: ARC-12 (the server degrades or refuses), OPS-03 (the answer code for "not here yet"), UX-09 (what the screen shows). Cross-reference them. Consider one shared title phrase: "Say only what you know". |
| O5 | EP-DOM-13 and EP-ARC-16 | Every quantity carries its unit; every amount carries its currency. | ARC-16 is the money case of DOM-13. Add to DOM-13: "(money: EP-ARC-16)". |
| O6 | EP-AI-14, EP-AI-10 and EP-OPS-05 | Each request's trace: decision values, map version, correlation id. | Add to AI-14: "keyed by the request's correlation id (EP-OPS-05)". |
| O7 | EP-SEC-06, EP-OPS-06 and EP-AI-08 | Permissions declared once, descriptions generated, tool map generated from both. | No change needed. They chain. Add to AI-08's Technical Team line: "from the files EP-SEC-06 and EP-OPS-06 require". |
| O8 | EP-DOM-10, EP-UX-13 and EP-AI-04 | An unconfirmed machine reading is not yet a fact, and a person confirms it. | Consistent. UX-13 could refer to DOM-10. |
| O9 | EP-UX-08 and EP-OPS-08 | A guard counts only if a test fails without it. | Consistent. UX-08 could refer to OPS-08. |
| O10 | EP-AI-02 and EP-OPS-02 | Act on typed codes, never on free text. | Consistent. No change needed. |
| O11 | EP-AI-03, EP-AI-12, EP-SEC-05, EP-SEC-08 and EP-SEC-13 | A model or a screen never widens access. | Consistent. SEC-13 is stricter than the BSS policy (already listed in the security file's cross-team point 2). |

### Vocabulary drift across the files (Knowledge Engineering's side)

- **The customer whose data is kept apart** has three names: "customer" (ARC), "tenant" (SEC), "customer organisation" (UX). The UX file also uses British spelling, where the repository uses "organization". Proposal: use "customer" throughout, explained once as "one organization a product serves, whose data is kept apart". Keep "tenant" only as a parenthesis in SEC-04.
- **The AI's "map"** (AI-08 to AI-12) is the product's knowledge graph, served as rule 26's published revision. Proposal: say so once in the AI introduction, so readers don't take it for a third artefact.
- **"Access bundle"** (SEC) is this repository's "access capability". The SEC introduction already says so. No change needed.

## Open questions

- Whether a product's glossary may carry terms per language: no catalog template field exists for that yet. This would be a Knowledge Engineering method change, to be decided with `pt-product-ontology`.
- Cross-team: none found that would change a journey's stages, a capability's owner or a specification's outcome. Park C1 to C3 in the Technical domain map's open questions until the principles are reviewed together.
