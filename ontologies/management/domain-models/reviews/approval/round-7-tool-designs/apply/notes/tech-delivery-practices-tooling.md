# Round 7 apply notes: tech-delivery-practices-tooling

Files changed: 18 of 19. Not changed: `pipeline-tooling-provision` (kind 1 rows only).

After the edits: 90 operations, 79 proposed and 11 decided; 22 event entries, 8 proposed and 14 decided. Nothing was checked by script; each edited passage was read again.

Short names: "DPT n" is `ontologies/technical/domain-models/decisions-steward-survey.md`, Delivery Practices & Tooling n. "Findings" is `findings/tech-delivery-practices-tooling.md`. "DevOps row contract" is `ontologies/technical/knowledge-catalog/contracts/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks.md`. "SRE row contract" is `ontologies/technical/knowledge-catalog/contracts/reliability-observability-practices-to-sre-observability-practices-tooling.md`.

## Changes from the findings' counts (the one reading, A3, A6 and A7)

The findings gave 81 proposed operations and 4 proposed events.

**Two operations are now decided (A3).** Each was proposed only because of `open: true`, and its open point is not the operation's own:

- `tech:operation/agent-action-observability/record-agent-log-legal-hold`: the open point is a missing context-map row (a missing contract between domains). It was already in the file's `open_questions` (third item). Guarantees 11 and 13, the input row and the one code it cites are decided.
- `tech:operation/component-inventory-tooling/publish-inventory-tooling`: the open point is whether a team must use the tooling (contract open question 6), which is not about making a release available. It moved to `open_questions`. Guarantee 3, its rows and its one code are decided.

**Four event entries are now proposed (A5, A6 and A7).** I had counted an event as decided where its row carried the fact and only another cell of the row was marked *Proposed*. Read strictly, as I already did for the two events on the SRE row:

- `tech:event/mcp-catalog-refresh/catalog-refresh-step-offered` (emits): DevOps row contract, Exposed, row "An offered catalog refresh step", "When it is available" holds "*Proposed:* whether the 'MCP generators' row also carries it".
- `tech:event/tool-catalog-refresh-in-pipelines/catalog-refresh-step-released` (consumes): `mcp-tool-generation-to-ci-cd-practices-pipeline-tooling-tool-catalog-refresh.md`, Exposed, row "A catalog refresh step", "When it is available" holds "*Proposed:* whether a test result is needed first is open".
- `tech:event/release-and-roll-back-practice/release-and-roll-back-tooling-available` (emits): DevOps row contract, Exposed, row "An offered release and roll-back practice, and its tooling", "When it is available" is marked *Proposed* (the accepting role).
- `tech:event/permissions-file-tooling/permissions-file-tooling-released` (emits): `api-documentation-contract-tooling-to-mcp-tool-generation-openapi-yaml-permissions-yaml.md`, Exposed, row "A release of the permissions file tooling", "When it is available" holds "*Proposed:* Open: the format".

The other side should carry the same mark: `delivery-pipeline-operation.yaml` (`pt-product-development`) for the first and third; `tool-catalog-refresh-in-pipelines.yaml` and `mcp-tool-catalog-generation.yaml` (`tech-ai-agent-engineering`) for the second and fourth.

The nine operations the findings held decided were read again under A6 and stay decided: none uses a row or cites a term that is *Proposed* in whole or in part.

## (a) Changes other files need

- **Assembled files** (`ontologies/technical/tools/permissions.yaml`, `access-capabilities.yaml`): the regeneration should pick up `on_behalf_of: required` on `tech:permission/component-inventory-tooling/list-shipped-components` (A9, below). No hand-written description of this domain's permissions or bundles was found wrong; they were not read in full (B38).
- **The three rows on the Technical assembled file in my worklist** (`tech:permission/adr-and-ddr-practice/propose-decision-record-practice`, `.../read-decision-record-practice`, `tech:permission/ontology-practice-assessment/list-assessment-inputs`) are Knowledge Engineering's permissions, not this domain's. I hold no fix for them; they are for `tech-knowledge-engineering`.
- **Error vocabulary, glossary, graph, context map:** none.

## (b) Stale text met in accepted contracts (later work; not changed)

- `ontologies/technical/knowledge-catalog/contracts/ontology-check-integration.md`, open question 4: still says automation from Automation & agent tooling has no contract between domains, though `automation-agent-tooling-to-ci-cd-practices-pipeline-tooling-automation.md` is accepted and carries "An approved release of the automation".
- DevOps row contract, Exposed, row "An offered release and roll-back practice, and its tooling": the accepting role is still marked *Proposed*, though The Board's R-09 settled it. Clearing the mark would make the event `release-and-roll-back-tooling-available` decided.
- DevOps row contract, Exposed, row "A warning of a fault in a released version of the contract compatibility check": the event id is still marked *Proposed* (pt5-030), though Product Development now mirrors it (B17). The event stays proposed on both sides until the mark is dropped.
- SRE row contract, Exposed: no row names offered agent observability tooling, though its Owner section says agent-trail tooling sits with Agent action observability (B16). Adding the row is a contract point.

## (c) Rows not applied, or applied in part, and why

- Findings, `mandatory-change-tooling` (`realization_note`), and B15: not applied. `consent/tech-architecture-standards.md` agrees to remove "follows each team's progress to the fixed date" and "deadline and reminder behaviour", but no row gives the new sentence, and removing the two phrases leaves no sentence that reads. The note stays: "Reviewed against the buy-or-build criteria (14 December 2026): an open-source workflow and tracking platform follows each team's progress to the fixed date; Durion adds the deadline and reminder behaviour in its own systems." Open; the value `open_source` is unchanged.
- Findings, the flag-review line (row 21) and B35: applied in eight files, two more than the row lists (`observability-pattern-adoption` and `reliability-practice-guidance` carry the same line). Each line also gave the footing for the `false` flags, so the B35 text was followed by that clause kept as its own sentence, for example "The flags are false on the footing that the Technical Team runs nothing in a product."
- B35, second form: `incident-practice-guidance/propose-incident-practice`, input note of "A lesson from a team's post-incident review": "the flag stays false until Data Management & Security reviews it." -> "No decision settles this flag; the round 7 review left it a proposal." The open question is kept.
- Findings, `dependency-watch-tooling/publish-watch-tooling` and `ontology-check-integration/approve-pipeline-steps` (`open_note` -> ""): `open` set to `false` as given; the note was not emptied but cites the settling decision, as A4 asks. The two texts are in (d).
- Findings, `mandatory-change-tooling/read-tooling-check-result` (`open_note` -> ""): applied as given; the operation was already `open: false`, so it is not in (d).
- `contract-compatibility-checking.yaml`, the comment above the event `fault-warning-issued` ("the id is a Proposal until pt-product-development agrees and adds the consumes on delivery-pipeline-operation.yaml"): no row gives new text. After B17 the consumes entry is added and the id stays a Proposal until the contract drops its mark; the comment is left as it stands.
- B17: nothing to change in my file; the emits entry stays proposed. A fault warning for the OpenAPI generation tooling has no row or event: open.
- B16: nothing to change beyond `open_questions` item 1 of `agent-action-observability.yaml` (applied as the findings give); the event stays proposed.
- B29: applied through the three `mandatory-change-tooling` rows (DPT 6). Needs `mgmt-shared-operations` to hold the same on its side; its notes read the same decision as decided.
- A3: no other open point was moved. Every other operation with `open: true` also cites a *Proposed* term or row or a draft code, so it stays proposed whatever is moved.
- All kind 1 rows, mine and the three worklist rows from `pt-product-development-b`: no text to change; each is in the marks file.

## A9: unattended operations

`tech:operation/component-inventory-tooling/list-shipped-components` had `ai_agent: unattended` with `on_behalf_of: not_applicable`. I found no exception under rule 9 of the runtime-access policy recorded for it, so it is now `on_behalf_of: required`. Every other unattended operation in the 19 files already had `required`.

## (d) `open: true` set to `false`

| Operation | Decision it cites | Decided now? |
|---|---|---|
| `tech:operation/dependency-watch-tooling/publish-watch-tooling` | Product Development 3 and 8 (DevOps row contract, open question 2, closed); DPT 4 for the approver. New note: "Adopting the tooling is optional; only a Management-approved standard binds (cross-domain contract open question 2, closed by decisions Product Development 3 and 8)." | Yes (A4) |
| `tech:operation/ontology-check-integration/approve-pipeline-steps` | DPT 4 (contract open question 6, closed; guarantee 8). New note: "A Pipeline tooling engineer other than the builder approves a release (contract open question 6, closed by decision Delivery Practices & Tooling 4; contract guarantee 8)." | No: part of guarantee 1 is *Proposed* and its code is draft |
| `tech:operation/agent-action-observability/record-agent-log-legal-hold` | Business Support runtime policies, The Board, 14 December 2026 (contract guarantees 11 and 13). New note: "That a recorded hold pauses deletion, with record ids only, is decided (contract guarantees 11 and 13; Business Support runtime policies, The Board, 14 December 2026). The missing context-map row for the hold is not this operation's own point and is in open_questions (contract open question 8)." | Yes (A3) |
| `tech:operation/component-inventory-tooling/publish-inventory-tooling` | DPT 4 (contract precondition 1; open question 2, closed). New note: "Who approves a release is decided (decision, Delivery Practices & Tooling 4; contract precondition 1). Whether a team must use the tooling is not this operation's own point and is in open_questions (contract open question 6)." New `open_questions` item: "Whether a team must use the tooling is open (contract open question 6)." | Yes (A3) |

The two A3 moves are my reading of "not the operation's own". If the steward reads either point as the operation's own, set `open: true` back and add the operation to the marks file.
