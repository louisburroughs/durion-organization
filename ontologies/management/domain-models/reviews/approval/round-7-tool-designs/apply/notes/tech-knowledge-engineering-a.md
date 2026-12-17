# Round 7 apply notes: tech-knowledge-engineering-a

Files changed: 7 of 14 (`ontologies/technical/tools/operations/`): adr-and-ddr-practice, ai-assisted-interview-method, ambiguity-criteria-writing, capability-and-cross-domain-contract-method, knowledge-graph-and-catalog-method, model-adoption-record, ontology-coverage-measurement. Every kind 2, 3 and 4 row of my findings that gives a text was applied with the row's text. No operation or event was added or removed. No flag, caller, approval block, mode, provider or realization value was changed.

Result: 54 operations, all 54 proposed; 11 event entries, 3 proposed and 8 decided.

## (a) Changes other files need

- **`ontologies/technical/tools/permissions.yaml`, `tech:permission/adr-and-ddr-practice/propose-decision-record-practice`, description** (contract guarantee 6): "Draft a new or revised practice for recording ADRs and DDRs, for the Specification practice coach to approve; a draft is offered to no team." -> "Draft a new or revised practice for recording DDRs, linked to ADR practice, for the Specification practice coach to approve; a draft is offered to no team."
- **Same file, `tech:permission/adr-and-ddr-practice/read-decision-record-practice`, description** (contract guarantee 6): "Read the approved practice for recording architecture and domain decisions, to record a product's decisions." -> "Read the approved DDR practice and its link to ADR practice, to record a product's domain decisions."
- **Same file, `tech:permission/ontology-practice-assessment/list-assessment-inputs`, description** (contract guarantee 5; Knowledge Engineering 9): "takes nothing from a Product Team." -> "takes nothing from a Product Team that has not chosen to share its results."
- **B38:** the hand-written descriptions for these 14 files were read in full in the review; these three are the only wrong ones found. Not read again at the apply.
- **`ontologies/product-team/tools/operations/knowledge-graph-authoring.yaml`, consumes entry `tech:event/knowledge-graph-and-catalog-method/method-version-approved`, fact** (`pt-product-ontology`'s file, not edited by me): "The approved method" -> "The knowledge graph and catalog method", the wording of Exposed row 2 of the contract between domains. My emitting entry now carries the new wording; until the consuming entry follows, the two sides word the fact differently.
- **Error vocabulary, glossary, graph, context map:** no change needed by my edits.

## (b) Stale text met in accepted contracts or entries (later work; not changed)

- `ontologies/technical/knowledge-catalog/contracts/specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates.md`, Exposed: no row carries the decision record practice, though the "May not" column names decision records and `adr-and-ddr-practice.yaml` emits `decision-record-practice-approved` on this contract (B16). Adding the row is a contract change that needs agreement from `pt-product-ontology`.
- `ontologies/technical/knowledge-catalog/contracts/model-adoption-record.md`, Links: the contract between domains for the shared model registry is called "(draft)"; it is `status: accepted`.
- Same contract, Error behaviour, first paragraph: "every other code is new and is reported in the run notes" is a note from the run that wrote it; the codes are in the Technical `errors.md`.
- Same contract, Error behaviour: `tech.not-found.registered-model-not-found` is an accepted code, and its only row here is marked *Proposed* and worded for an adoption ("The adoption names a model the registry does not hold"). `list-recorded-adopters` and `read-adoption` cite the code for a read, which no row words. Under A2 this alone keeps `list-recorded-adopters` proposed.

## (c) Rows not applied, and why

- **Findings last row, B15 (realization notes naming technologies):** open, no text given. The notes of `model-adoption-record`, `ontology-consistency-checking`, `ontology-coverage-measurement` and `ontology-freshness-measurement` stand as they are; they are the Component sourcing proposal and need `tech-architecture-standards`.
- **Findings row on `model-adoption-record.yaml`, open_questions (flags not reviewed):** the row said "open". B35 has since given the text, so it was applied: the footing ("false on the footing that the record names teams, never a person") was kept as a sentence of its own, then the B35 text in full. The footing was kept because it says why the flags are set, which the B35 text does not replace.
- **`ambiguity-criteria-writing.yaml`, realization_note:** applied as the row gives (B15, "where the row gives text"). The row asked for agreement from `tech-architecture-standards`; the realization value is unchanged.
- **Worklist rows `pt-product-ontology-a:144`, `pt-product-ontology-b:36`, `pt-product-ontology-a:82` and `pt-product-ontology-a:67`:** each agrees with my own row; the three events are in the marks file and no file change was needed.
- **Kind 1 rows:** no file change; they are the marks file.

## (d) `open: true` set to `false`

- **`capability-and-cross-domain-contract-method/read-contract-method` (A4):** the note named only a settled point. It now cites the decision: the template binds a team only once Standards approves it (Product Development 3; open register 2, confirmation 16; contract open question 1). The operation stays proposed on guarantee 4, part of guarantee 3 and a draft code.
- **`model-adoption-record/list-recorded-adopters` (A3):** its open point was who else may read (the governing team, other adopters; contract open question 6), which is not the operation's own. The point moved to the file's `open_questions` and the `open_note` was emptied. The operation stays proposed under A2 (see (b), last item).
- **`model-adoption-record/read-adoption` (A3):** its open point was whether the adopting team's Domain modeler may read its own record entry (contract open question 6). Moved to the same `open_questions` line; the `open_note` was emptied. The operation stays proposed on part of guarantee 1 and a draft code.

Readings applied:

- **A3, elsewhere:** no other open point was moved. In every other operation with `open: true` the point is its own: an input it takes, a term or an undecided code it cites, or a figure or criteria it rests on. My consent file named no move; the two above are the "who else may read" case that A3 names, found at the apply.
- **A6 (strict):** my review read no operation narrowly; all 54 were already proposed. Each mark names the part where a term is proposed in part.
- **A7:** the 8 decided events were read again against their rows in the six contracts between domains: none of the rows has a *Proposed* part.
- **A8:** no flag changed; no row of the flag review is on my files.
- **A9:** the 19 unattended operations in these files all have `on_behalf_of: required`. No change.

Decided events (8): `ai-assisted-interview-method/interview-method-set`, `ai-assisted-interview-method/interview-method-set-for-agents`, `capability-and-cross-domain-contract-method/contract-method-approved`, `capability-and-cross-domain-contract-method/contract-method-approved-for-tooling`, `domain-modeling-and-context-mapping-method/ontology-method-set`, `gherkin-acceptance-criteria-method/gherkin-practice-approved`, `knowledge-graph-and-catalog-method/method-version-approved`, `ontology-coverage-measurement/coverage-tooling-offered`.

Not checked by me: no script was run, so the YAML was checked by reading each edited passage only.
