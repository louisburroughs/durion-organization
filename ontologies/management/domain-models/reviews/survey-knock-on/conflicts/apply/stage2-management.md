---
id: mgmt:domain-model/review/survey-knock-on/conflicts/apply/stage2-management
status: draft
owner: Management Team (Governance)
---

# Stage 2: Management Team steward (knowledge-steward, prefix mgmt)

Read every `apply/*.md` (23 notes files). Only rows that touch the Management graph, `errors.md`, `domain-map.md` or a Management file were considered; rows for another team's graph, errors or files are left to that team's steward. No generator was run. Source added to each entry changed: `OUTCOME.md (conflict <n>)`.

## Graph (`ontologies/management/knowledge-graph/graph.yaml`)

| Notes file | Conflict | Row (short) | Result |
|---|---|---|---|
| mgmt-human-resources | 1 | Remove `offboarding` triggers `bss:capability/access-revocation` | Applied (edge removed; `offboarding` triggers `joiner-and-leaver-setup` and `joiner-and-leaver-setup` triggers `access-revocation` both exist) |
| mgmt-shared-operations | 1 | Same removal | Applied (same edit) |
| bss-data-management-security | 1 | Management half: same removal | Applied (same edit) |
| mgmt-risk-compliance | 13 | Add `obligations-register-publication` triggers `mandatory-cross-team-change-coordination` | Applied (`triggers`) |
| mgmt-shared-operations | 13 | Add the same pair as `relates_to` | Already done by the row above: the typed `triggers` edge is the one added; no second `relates_to` edge drawn (two types for one pair) |
| mgmt-strategy-governance | 10 | `signing-authority-register` relates_to `bss:role/delegated-contract-signatory` | Applied (the role id exists in the Business Support graph) |
| mgmt-team-management | 8 | Add `consensus-decision-making` triggers `team-decision-recording` | Applied (existing `requires` edge kept) |
| mgmt-team-management | 8 | Keep node `team-decision-recording` | Already done (node kept) |
| mgmt-team-management | 8 | Review its mode and description | Applied for the description (taken from the narrowed entry). `props.mode` and `mode_reason` not changed: the entry leaves the mode to review (its open question 13) |
| mgmt-team-management | 8 | Journeys' stage notes on "recording" may be reworded | Not applied: optional ("may"), names no exact change |
| mgmt-strategy-governance | 11 | Reword description if it says "keeps the IP register" | Already done: the description of `ip-ownership-and-assignment-approval` does not say it |
| mgmt-finance-investor-relations | 5 | Remove any edge to `bss:subdomain/pricing-budgeting-expense-advisory` | Already done: the graph holds none |
| mgmt-shared-operations | 22 | `tech:capability/shared-vendor-selection` precedes `mgmt:capability/vendor-sourcing-and-selection` | Not applied: the edge starts at a Technical node, so it belongs in the Technical graph (its steward) |
| 24 rows in other notes | 3, 8, 10, 16, 18, 19, 7, 17, 20, 22 | Rows for the Business Support, Product Team and Technical graphs (for example `pt:journey/budget-revision` stage 4, the `signature-routing` edges, `catalog-error-correction`) | Not applied: not this team's graph |

Counts: applied 8, already done 5 (including the duplicate 13 row), not applied 2 (plus 24 rows for other teams' graphs). `python3 scripts/validate_graphs.py`: 0 errors, 0 warnings.

## Error codes (`knowledge-catalog/contracts/errors.md`)

| Notes file | Conflict | Row (short) | Result |
|---|---|---|---|
| mgmt-shared-operations | 22 | Define `mgmt.not-permitted.shared-vendor-not-evaluated-by-technical-team` | Applied (row added at the end; meaning from the notes row) |
| mgmt-shared-operations | 22 | Replace the plain text in the vendor sourcing and supplier risk contracts with the backticked code | Applied (both contracts) |
| mgmt-shared-operations | 22 | Reword or retire `mgmt.not-permitted.shared-vendor-selected-in-technical-team` once unused | Applied: the two operations files (which still listed it) now list the new code, so the old code is set to `retired` with a pointer to the new one |
| mgmt-strategy-governance | 4 | Reword `mgmt.not-ready.consensus-facilitation-not-tried` to facilitation only | Applied (meaning already named facilitation; sentence added that direct discussion not held is never a reason; decision cited) |
| mgmt-strategy-governance | 11 | Confirm `mgmt.undecided.ip-record-holder` retired | Applied (status `retired`; stays defined because Business Support files still cite it) |
| bss-legal | 11 | Retire the same code | Applied (same edit) |
| mgmt-team-management | 8 | New `mgmt.declined.decision-reopening-without-consensus` | Applied (row added; this cleared the validator error for the team-decision-recording contract) |
| mgmt-team-management | 8 | Three older record codes: leave defined | Already done (left as they are) |
| other teams' rows | 3, 9, 13, 14, 20, 22, 7 | `bss.*`, `pt.*` and `tech.*` codes | Not applied: other teams' vocabularies (9 rows) |

Counts: applied 7, already done 1, not applied 0 (plus 9 rows for other teams). `validate_catalog.py`: 0 errors (4,810 error codes).

## Domain map (`domain-models/domain-map.md`)

Decisions from review rows already added were not changed; the old text below was corrected in the subdomain table and in the older rows.

| Notes file | Conflict | Row (short) | Result |
|---|---|---|---|
| mgmt-finance-investor-relations | 6 | Accounting & financial reporting holds each team's agreed budget; Payables reads it | Applied (Accounting row) |
| mgmt-finance-investor-relations | 26 | How counsel is engaged for financing | Applied (Procurement row: engaged through Corporate purchasing, instructed by Finance & Investor Relations; which subdomain instructs left open) |
| mgmt-shared-operations | 26 | Procurement line on outside services | Applied (same edit) |
| mgmt-finance-investor-relations | 5 | Payables row stays | Already done (no change needed) |
| mgmt-human-resources | 7 | Placement row wording | Already done: the domain map has no placement row; the conflict 7 row in the decisions file states it |
| mgmt-risk-compliance | 13 | Compliance row: declares; Shared services management publishes and tracks | Applied (Compliance row; "fixes the date" not copied, it is not in the decision). The "other 19" note is a Decisions from review row and was not changed |
| mgmt-shared-operations | 13 | Line saying Shared services management declares every mandatory change | Applied (the "Who runs a change that every Product Team must make" row) |
| mgmt-risk-compliance | 26 | Disputes & claims scope note | Applied (a financing that becomes a dispute passes there; Compliance leads regulator inquiries; worded as the decision, not as the notes row, which also says "inquiry") |
| mgmt-shared-operations | 22 | Row on who holds the vendor contract ("Technical Team selects") | Applied (combined wording; the verb on Procurement's step stated as open; the Board's confirmation of 9 December 2026 cited) |
| mgmt-strategy-governance | 11 | IP row in Product portfolio management | Applied |
| mgmt-strategy-governance | 10 | Governance row on the list of who may sign | Applied (names the Contract support role that signs within a delegated limit) |
| tech-talent-development | 7 | Management: HR 8 stays unchanged | Already done (no change) |

Counts: applied 9, already done 3, not applied 0.

## Other domains' files in the Management folder

Most rows were already carried out by the owning agent in its own pass (checked against the file or its notes).

| Notes file | Conflict | Row (short) | Result |
|---|---|---|---|
| mgmt-finance-investor-relations, mgmt-risk-compliance, mgmt-shared-operations (rows for the corporate purchasing, outside counsel, billing, workplace-user-support and capital-allocation entries) | 15, 16, 26 | Entries naming SO 15, the funding hand-off and the financing counsel route | Already done (9 rows) |
| mgmt-risk-compliance, mgmt-shared-operations, bss-legal | 12, 13 | Mandatory-change policy and entries; supplier risk entries | Already done (5 rows) |
| mgmt-human-resources, bss-data-management-security | 1, 2 | Offboarding entry, joiner-and-leaver-setup, break-glass custody | Already done (4 rows) |
| bss-data-management-security | 25 | Account closure, licence release, device wipe entries (joiner-and-leaver-setup, renewal-and-licence-tracking, equipment-disposal) | Already done (3 rows) |
| bss-coaching-advice | 3, 4 | Escalation entries read as the decision | Already done (2 rows) |
| bss-financial-advisory, pt-finance | 5, 6 | `team-spend-reporting` and the Payables contract | Already done (4 rows) |
| bss-service-management, pt-go-to-market | 10 | `signing-authority-register` entry (Contract support role on the list) | Already done (2 rows) |
| bss-legal, mgmt-strategy-governance | 11 | IP register wording | Already done (2 rows) |
| tech-architecture-standards | 21, 22 | Procurement vendor selection files; standards approval files stay | Already done (2 rows) |
| tech-talent-development, tech-team-management | 7 | `technical-team-placement` entry and contract | Already done (2 rows) |
| pt-management, pt-go-to-market | 8 | Entry for `team-decision-recording` narrowed | Already done (2 rows) |
| bss-legal | 10 | Policy `contracts-above-delegated-limits-signed-in-governance`: "A team signs within its limit" | Applied: point 1 now says a Contract support role on Governance's list signs within the limit, Sales receives the result; footnote 6 and source line added |
| mgmt-team-management | 8 | Entries that mention the fold | Applied for the one that did: `contracts/own-deadlock-handling.md` said "is to fold into Consensus decision-making"; now "kept and narrowed to the record, not folded", source line added. The other entries named were searched and carry no such wording |
| mgmt-team-management | 8 | `tools/permissions.yaml`, `access-capabilities.yaml` | Not applied: generated files, no generator may be run |
| mgmt-human-resources, bss-data-management-security | 25 | Leaver journey stage order (journey stages) | Not applied: the rows name no journey id or stage numbers, and Human Resources stood aside; the entries that carry the order are already done |
| tech-talent-development | 17 | Management agreement for partner feedback (confirm the condition) | Not applied: names no file and no change |

Counts: applied 2, already done 33, not applied 3 (some grouped rows above stand for several notes rows).

## Check errors left in Management files

- `validate_tools.py`: `ontologies/management/tools/operations/team-decision-recording.yaml`, three operations (`enter-received-decision`, `correct-decision-record`, `reopen-decision`): "the verb of a command must be one of approve, decline, dispose, hand-over, issue, propose, publish, record, request, withdraw". Not fixed: it would rename operation ids, which is `mgmt-team-management`'s design choice. (The Product Team's `approve-commitment-match` error is not this team's.)
- `generate_catalog_index.py --check`: `knowledge-catalog/policies/index.md` and `knowledge-catalog/specifications/index.md` are stale (generator not run, as instructed).
- `validate_graphs.py` and `validate_catalog.py`: clean for this team.

## Other files touched

`knowledge-catalog/contracts/vendor-sourcing-and-selection.md`, `knowledge-catalog/contracts/supplier-risk-and-exit-planning.md`, `tools/operations/vendor-sourcing-and-selection.yaml`, `tools/operations/supplier-risk-and-exit-planning.yaml` (new error code in place of the plain text and the old code).
