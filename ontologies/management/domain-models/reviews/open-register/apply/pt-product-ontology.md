---
id: mgmt:domain-model/review/open-register/apply/pt-product-ontology
status: draft
owner: Management Team (Governance)
---

# Open register apply: pt-product-ontology (Product Team, Product Ontology)

Items taken: pt-006, pt-007, pt-010, pt-080 (FINAL-SET.md, answer or owning agent names this domain first), and the W rows pt-078, pt-081, pt-102 of `register-product-team.md`. Also applied because a final answer changes a file this domain owns: bss-061 (where the team's restricted research store sits). Every file changed keeps `status: draft` and has `- ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (<item id>)` in its sources (tool designs carry the item in the operation's `open_note`; `.feature` files in a `# Decided` or `# Basis` line). Paths are under `ontologies/product-team/`: `knowledge-catalog/capabilities/<slug>.md`, `knowledge-catalog/specifications/<slug>.feature`, `knowledge-catalog/contracts/<slug>.md`, `tools/operations/<slug>.yaml`. No shell was available, so `validate_catalog.py`, `validate_tools.py` and `generate_tools.py` were not run.

Items in this domain's files that were left alone: pt-009 (W, first named `pt-product-development`), pt-014 (`pt-product-development`), pt-106 (`pt-customer-experience`), pt-125 and pt-127 (`pt-management`). P, R and E items (pt-103, pt-104) not answered.

## Changed

| Item | File | What changed |
| --- | --- | --- |
| pt-006 | catalog-version-history (entry, specification, contract, tool design) | A withdrawal of a source behind handed-over evidence is recorded as a note on the evidence's provenance ("source withdrawn on <date>"), Catalog steward told; the note is not a version. Exceptions line; contract guarantee 9; 1 scenario; new operation `record-source-withdrawal-note` (verb record, no approval, deterministic mode kept) |
| pt-006 | evidence-handoff (entry, specification, contract, tool design) | Withdrawing a source never changes evidence already handed over; note in Catalog version history; accepted entries citing it go to Rule correctness review and change only by the normal approval and version route. Open question 2 closed; guarantee 8; 1 scenario; error-table row for `pt.undecided.catalog-entries-on-withdrawn-source` now says it points to the route; read operation cites guarantee 8 |
| pt-006 | rag-source-curation (entry, specification, contract, tool design) | Same decision from the curation side: decided paragraph; open question 4 closed; guarantee 7; 1 scenario; error row reworded; `withdraw-source` set `open: false`, guarantee 7 cited |
| pt-006 | rule-correctness-review (entry, contract) | A new start: an accepted entry citing evidence from a withdrawn source is passed to the review; the review changes no meaning |
| pt-007 | rule-correctness-review (entry, contract) | The optional use of `tech:capability/ontology-rule-correction-method` moves to stage 5 "Correction of the entry"; stage 2 keeps the review only; the `parallel_with` row in the contract's related-capabilities table is withdrawn; open question 1 states the decision |
| pt-007 | catalog-error-correction (entry) | The correction method is offered at stage 5, not stage 2 |
| pt-010, bss-061 | research-privacy-safeguards (entry, contract) | The product research repository has no catalog entry of its own; it is described once here. The team's restricted research store sits in Knowledge acquisition & practitioner research with a named holder under the retention schedule (the holder is a role question, parked). Entry open question 8 and contract open question 7 closed in part; whether the store is the repository usability material may sit in stays open (Product Development 15) |
| pt-078 | scope-change-modeling (entry, specification, contract, tool design) | Reworded to Product Evolution 2: for changes to an existing product only; the "a new ontology is proposed" trigger, the proposed-ontology input, precondition, error row (`pt.not-ready.proposed-ontology-not-approved`) and the Venture proposer read access removed; scenario renamed; open question 2 closed. The graph description, relation and role edge still to change (Graph changes needed) |
| pt-080 | ontology-bundle-setup (entry, contract) | IP recording is used at stage 6 of `pt:journey/existing-product-ontology-build`, after the inventory at stage 5, with no new stage; related-capabilities row updated (reversed edge removed per pt-081) |
| pt-080 | existing-knowledge-inventory (contract) | Related-capabilities row for `precedes` `bss:capability/ip-recording` states stage 6 |
| pt-102 | research-privacy-safeguards (tool design) | New command `record-practitioner-consent` (verb record; per practitioner; before the method choice); form of consent stays open (pt-103) |
| pt-102 | practitioner-interviews-and-observation (tool design) | New command `record-practitioner-recruitment` (recruitment and any incentive sit here; incentive rule open, pt-103) |
| pt-102 | permissions-catalog-maintenance (tool design) | New command `record-access-capability` (approval before effect by `pt:role/contract-and-tool-curator`) |
| pt-102 | shared-model-registration (tool design) | New commands `record-reuse-authorization` (KE and PO 15; approval before effect by `pt:role/domain-modeler`) and `record-adoption-decline` (KE 6, shared only by the team's choice; same approval); the open question about the sharing operation updated |
| pt-102 | catalog-change-control (tool design) | New commands `issue-pre-release-report` (PO 11, guarantee 8) and `record-rollback` (PO 14, guarantee 9), each with approval before effect by `pt:role/catalog-steward`; the open question that listed them updated. "Gather" is not a permitted verb, so the report operation is named `issue-` |
| pt-102 | shared-asset-dependency-tracking (tool design) | New command `record-dependency-risk` (PO 16, guarantee 8); deterministic, no approval |
| pt-102 | catalog-error-correction (tool design) | New command `hand-over-scope-change` (PO 13, guarantee 7; approval before effect by `pt:role/catalog-steward`) |
| pt-102 | bundle-indexing-and-competency-testing (tool design) | New command `hand-over-quality-results` (KE 9, guarantee 9) to `tech:subdomain/ontology-quality-validation-tooling`, only when the team chooses; approval before effect by `pt:role/catalog-steward` |

## Graph changes needed

| Item | Team graph | Change (add/remove edge or node, exact ids) |
| --- | --- | --- |
| pt-007 | Product Team | In `pt:journey/catalog-error-correction`, change the `uses` edge to `tech:capability/ontology-rule-correction-method` from `props.stage: 2` to `props.stage: 5` ("Correction of the entry"), keeping `props.optional: true`; no new node (graph.yaml near line 22490) |
| pt-007 | Product Team | Remove the edge `pt:capability/rule-correctness-review` `parallel_with` `tech:capability/ontology-rule-correction-method` (graph.yaml near line 29623; it said "Both at stage 2"; no longer true) |
| pt-080 | Product Team | In `pt:journey/existing-product-ontology-build`, move the `uses` edge to `bss:capability/ip-recording` from `props.stage: 4` to `props.stage: 6` ("Marking of historical and superseded material"); add no stage |
| pt-081 | Business Support | Remove the edge `bss:capability/ip-recording` `precedes` `pt:capability/existing-knowledge-inventory` so that `pt:capability/existing-knowledge-inventory` `precedes` `bss:capability/ip-recording` stands alone (confirm with `bss-legal` first, see Open points) |
| pt-078 | Product Team | Reword the description of `pt:capability/scope-change-modeling` (proposed text: "Reworking the product's domain model first, when the roadmap changes the scope of an existing product.") |
| pt-078 | Product Team | Remove the edge `pt:capability/scope-change-modeling` `relates_to` `pt:subdomain/new-product-ontology-proposals` (props.role "source of the proposed ontology"; graph.yaml near line 12527) |
| pt-078 | Product Team | Remove the contributing edge between `pt:role/venture-proposer` and `pt:capability/scope-change-modeling` (role "Proposed ontology of a new product as a starting model") |

## Error codes needed

| Item | Team | Code | Meaning |
| --- | --- | --- | --- |
| pt-006 | Product Team | `pt.undecided.catalog-entries-on-withdrawn-source` | Do not retire (the decision says the code "then points to this route"). Reword the row: a source is withdrawn and approved catalog entries rest on evidence from it; the evidence is unchanged, the withdrawal is noted in Catalog version history, and the entries go to Rule correctness review. Next step: follow that route |
| pt-078 | Product Team | `pt.not-ready.proposed-ontology-not-approved` | No longer used by Scope change modeling's contract or tool design. Retire only when no contract or tool design uses it (mgmt-099 rule); `proposed-ontology-drafting` may still use it |

## Context-map links implied

None.

## Domain map

None.

## Other domains' files

| Item | Agent | File | What it needs |
| --- | --- | --- | --- |
| pt-081 | bss-legal | Business Support `knowledge-graph/graph.yaml`; `bss:capability/ip-recording` entry, contract (related capabilities) | Remove the reversed edge; confirm nothing else relies on it and that no text states `ip-recording` before the inventory |
| pt-080 | bss-legal | `bss:capability/ip-recording` entry and contract | Check any text that says the notice follows stage 4 of the existing-product journey; it is now stage 6 after the inventory |
| pt-010 | pt-product-development | Product Team `glossary.md` (steward) | Add the glossary term "product research repository", held by Product design & UX (the final answer gives `pt-product-development` this); no catalog entry of its own |
| pt-102 | knowledge-steward (Product Team) | `tools/permissions.yaml`, `tools/access-capabilities.yaml`, `tools/lexicon.yaml` | Run `generate_tools.py`; ten new operations have no permission yet (listed in Changed) |

## Open points

| Item | Why it could not be carried through |
| --- | --- |
| pt-006 | The code `pt.undecided.catalog-entries-on-withdrawn-source` keeps its `undecided` name though its subject is decided; renaming it is not in the decision (it says only that the code points to the route) |
| pt-010 | Whether the research repository named in `research-privacy-safeguards` is the same store as the restricted research store (bss-061) is not settled; it stays with the glossary term |
| pt-081 | Needs `bss-legal`'s confirmation before the edge is removed (the register row asks for it) |
| pt-078 | The cross-domain contract `proposed ontology` (owned by New product & ontology proposals) and the Product Evolution files may still say it reaches Scope change modeling; not this domain's files |
| pt-102 | Permissions, access capabilities and lexicon not regenerated; `validate_tools.py` not run, so new operation ids, error codes and guarantee numbers are unchecked. Flags on the consent and recruitment operations (personal data) are not reviewed by Data Management & Security. The form of consent and any incentive rule remain policy content (pt-103, not answered) |
| bss-061 | Who holds the restricted research store is a role question (parked); the privacy-referral context-map row is the cartographer's |
