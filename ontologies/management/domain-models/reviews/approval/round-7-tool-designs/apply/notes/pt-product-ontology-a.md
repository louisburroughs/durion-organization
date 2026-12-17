# Round 7 apply notes: pt-product-ontology-a

Files in the worklist: 16. Files changed: 14 (`actor-role-and-journey-modeling.yaml` and `glossary-drafting.yaml` had no row to apply). Operations: 74 (67 proposed, 7 decided). Events: 13 (6 proposed, 7 decided). No operation and no event was added or removed. No `mode`, `provider`, `realization`, `ai_agent` or personal-data value was changed.

## (a) Changes other files need

- **Product Team error vocabulary** (`ontologies/product-team/knowledge-catalog/contracts/errors.md`), code `pt.undecided.catalog-entries-on-withdrawn-source`: its row in contract evidence-handoff is not marked *Proposed* (decided 10 December 2026, open register 2, pt2-057), but the code's status is `draft`. Whether the status becomes `accepted` is open; no text is given. While it is draft, `evidence-handoff/read-evidence-package` is proposed under A1.
- **Product Team error vocabulary**, codes `pt.not-found.release-plan-not-found` and `pt.not-found.release-not-found`: both are draft and neither is in the error table of contract catalog-change-control, which `issue-pre-release-report` and `record-rollback` are written from. Open: whether the contract gains the two rows. No text is given.
- **Product Team error vocabulary**, code `pt.not-found.evidence-package-not-found`: cited by `catalog-version-history/record-source-withdrawal-note`, but it is defined for contract evidence-handoff and is not in the error table of contract catalog-version-history. Open, no text.
- **Technical Team tool design** (`ontologies/technical/tools/operations/ontology-rule-correction-method.yaml`), event `tech:event/ontology-rule-correction-method/method-version-approved`: the home file states the fact as "The approved correction method"; the contract row that names the event, and the Product Team's consuming entry, state "That the method was revised or withdrawn". For `tech-knowledge-engineering`; open, no text from me.
- **Assembled files** (`ontologies/product-team/tools/permissions.yaml`, `access-capabilities.yaml`): none of the description rows in my worklist is in my own domain (they are Go-to-Market's and Management's), and I found no wrong hand-written description for my 16 files. The descriptions were not read in full (B38). After the apply, `python3 scripts/generate_tools.py` must be run: `catalog-error-correction/propose-entry-correction` gained one error code, 14 operations changed `open`, and notes were reworded.
- **Glossary, graph, context map:** nothing needed from these files.

## (b) Stale text met in accepted contracts or entries (later work; not changed)

- Contract `pt:catalog/contract/catalog-stewardship-change-control-to-customer-support-grounded-answers` exposes the correction notice (Product Ontology 13; pt-106), but no event id is written for it on either side. Whether an event is added is open and needs agreement from `pt-customer-experience` (B27).
- Contract `tech:catalog/contract/specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates` has no Exposed row for the decision record practice, so `tech:event/adr-and-ddr-practice/decision-record-practice-approved` is proposed on both sides (B16). Adding the row changes an accepted contract.
- Contract bundle-indexing-and-competency-testing, output row "Shared quality results and method experience": it names Ontology engineering methods as the receiver, on the row of Ontology quality & validation tooling. The tool design names Ontology quality & validation tooling (see (c)).
- Contract contract-definition, error row for `pt.not-found.contract-not-found`: marked *Proposed*, although the code is accepted (a decided row of contract agent-tool-exposure uses it).
- Contract approved-knowledge-publishing, input row "The approved entries of the catalog": the personal-data cell is *Proposed* (whether the catalog may hold personal data). The flag stays `false` as a proposal (A8, a *Proposed* cell: no change).

## (c) Rows not applied, and why

- `findings/pt-product-ontology-a.md`, `bundle-indexing-and-competency-testing/hand-over-quality-results`, kind 2: the row says "open" (which Technical subdomain id the output carries). Nothing changed; needs agreement from `tech-knowledge-engineering` (B27).
- `findings/pt-product-ontology-a.md`, `evidence-handoff/read-evidence-package`, kind 2: the row says "open" (the status of `pt.undecided.catalog-entries-on-withdrawn-source`). Nothing changed in the operations file; see (a).
- `findings/pt-product-ontology-a.md`, `catalog-error-correction` file row, last part: whether an event for the correction notice is added is open. The comment block and `open_questions` items 1 and 2 were reworded as the row gives; no event was added.
- `findings/pt-product-ontology-a.md`, the two "other side" rows (`decision-record-practice-approved`, `ontology-rule-correction-method/method-version-approved`): they are on Technical Team files, not mine. See (a) and (b).
- Worklist rows on the events (`pt-customer-experience-b:32` and `:80`, `pt-go-to-market-b:60`, `tech-knowledge-engineering-a:78`, `:90`, `:119`, `:120`, `:123`): all are kind 1 and change no text. The six events are in the marks file as proposed.
- Worklist rows on the assembled files (`pt-go-to-market-b:100` to `:103`, `pt-management-a:70` to `:72`): none is in my domain; not noted further.
- Ten renumbering rows on an `open_note` were overtaken by A3: where the open point moved to `open_questions`, the corrected number is written there and not in the `open_note` (`agent-tool-exposure/list-candidate-tools`, `request-standards-exception`, `read-exposure-decision`; `approved-knowledge-publishing/read-published-language`; `catalog-change-control/check-catalog-readiness`; `catalog-error-correction/issue-correction-notice`; `change-impact-tracing/publish-impact-report`; `contract-definition/propose-contract`). For `agent-tool-exposure/record-exposure-decision` and `api-documentation/publish-api-documentation` the point was already in `open_questions`, where the number is corrected.
- B35: three of my lines say more than "the flags are unreviewed", so only the unreviewed clause was replaced with the agreed text (`catalog-version-history`, `evidence-handoff`, `existing-knowledge-inventory`). Two lines wait on an open or *Proposed* cell and kept their question with the agreed reason (`approved-knowledge-publishing`, `catalog-error-correction`). For `evidence-handoff` the findings row ended "Not reviewed by Data Management & Security."; that sentence gave way to the B35 text.
- A9: no unattended operation in my 16 files has `on_behalf_of: not_applicable`. Nothing to fix.
- A6: I read strictly in the review, so no operation was re-read as decided.

## (d) Each `open: true` set to `false`

All 14 operations below stay **proposed** for another reason (a *Proposed* term or row, or a draft code), named in the marks file. None becomes decided.

Under A4 (the note names only settled points):

| Operation | Decision cited |
|---|---|
| `catalog-version-history/read-version-in-force` | Product Evolution 16 (in force from release); R-39, 10 December 2026 (the approver is never a person); the contract's decided output row gives the receiver. |

Under A3 (the open point is not the operation's own; it is now in the file's `open_questions`):

| Operation | Point moved | What stays in the `open_note` |
|---|---|---|
| `agent-tool-exposure/list-candidate-tools` | Neither the standards nor the security policies reach the subdomain on a context-map row (contract open question 1). | Product Ontology 9. |
| `agent-tool-exposure/record-exposure-decision` | The contract between domains does not list the exposure decision (contract open question 2); already in `open_questions`. | Product Ontology 1 and 9; pt3-043.13. |
| `agent-tool-exposure/request-standards-exception` | No row runs from Contracts & MCP tool catalog to Standards (contract open question 1). | Nothing. |
| `agent-tool-exposure/read-exposure-decision` | The Site reliability engineer reads across a boundary no row carries (contract open question 3). | Nothing. |
| `api-documentation/publish-api-documentation` | No row carries the implementation metadata or the tooling (contract open questions 1 and 3); already in `open_questions`. | pt3-043.4. |
| `approved-knowledge-publishing/read-published-language` | Whether the product's own AI agent reads the published language unattended (contract open question 3). | Nothing. |
| `bounded-context-mapping/record-context-map-agreed` | Whether the map travels on the "agreed model" row, and no row carries the team's agreement in (contract open questions 2 and 3). | Product Ontology 1. |
| `capability-and-specification-writing/propose-capability-record` | No contract between domains or event id for the two-way row with Product engineering; already in `open_questions`. | pt3-043.12. |
| `catalog-change-control/check-catalog-readiness` | No row carries planned work in or readiness out (contract open question 1). | pt3-043.5. |
| `catalog-error-correction/issue-correction-notice` | No row carries the notice to SRE or Product engineering (contract open question 3). | Nothing. |
| `change-impact-tracing/publish-impact-report` | No row carries the report out of Product Ontology (contract open question 2). | Product Evolution 3. |
| `contract-definition/propose-contract` | Which row carries the contract template (contract open question 1). | Product Development 3. |
| `existing-knowledge-inventory/propose-inventory` | How the artifacts and a new venture's proposed ontology reach the subdomain (contract open questions 1 and 2). | Product Ontology 4 and 17. |

Left `open: true` because the point is the operation's own (who approves or confirms, what the operation does, a figure or a schedule still to be set): 21 operations, among them every one whose note names both an own point and a missing row.

## Other changes made, for the record

- Renumbered contract open questions (round 6) in notes, `open_note` and `open_questions` of 11 files, as the findings rows give.
- `catalog-error-correction/propose-entry-correction`: added the accepted code `pt.not-ready.data-governance-assessment-not-approved` (precondition 5, which the operation already cites).
- Wording (a subdomain acts): `catalog-change-control/record-rollback` and `catalog-version-history/record-legal-hold` (`when_to_use`), `change-impact-tracing/record-impact-report` (`when_not_to_use`).
- Removed "permissions are to be reassembled" (two files) and "The permission is to be added when permissions are regenerated" (one operation).
- `open_questions` brought up to date with recorded decisions in `bounded-context-mapping`, `domain-agent-scoping`, `contract-definition`, `approved-knowledge-publishing`, `catalog-version-history`, `existing-knowledge-inventory` and `evidence-handoff`, with the exact text of the findings rows.
- No check could be run. Each edited passage was read again; `generate_tools.py` and `validate_tools.py` still need a run.
