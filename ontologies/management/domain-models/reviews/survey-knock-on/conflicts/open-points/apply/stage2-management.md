---
id: mgmt:domain-model/review/survey-knock-on/conflicts-open-points/apply/stage2-management
status: draft
owner: Management Team (Governance)
---

# Stage 2, Management knowledge-steward: open points 1 to 5

No generator was run. Decisions from review rows were not changed. Source line used: `ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point <n>)`.

| Notes file | Conflict (point) | Section | Row (short) | Applied / already done / not applied: reason |
|---|---|---|---|---|
| mgmt-human-resources | P1 | Graph | Journey `mgmt:journey/technical-team-placement`: return path from admission stage to placement decision | Not applied: the graph has no field for a return path, and the row names no exact property or edge ("as the stage sequence allows"). Left for The Board or the Technical Team proposal. |
| mgmt-human-resources | P1 | Graph | No change to capability ids | Nothing to do. |
| tech-talent-development, tech-team-management | P1 | Graph | Optional stage note on a Technical journey on a decline | Not applied: Technical graph, and optional. |
| mgmt-finance-investor-relations | P5 | Graph | None; `contract-counsel` use in stage 5 of `mgmt:journey/capital-raise` | Not applied: the notes name no exact change. Stays as it is. |
| mgmt-finance-investor-relations | P5 | Error codes | Retire `mgmt.undecided.offering-counsel-engagement` if no other user | Not applied: still cited by `contracts/offering-filings.md` (as no longer raised) and `competency-questions.md`; the code stays defined. |
| mgmt-shared-operations | P4 | Error codes | `mgmt.not-permitted.shared-vendor-not-evaluated-by-technical-team`: read the meaning as "not evaluated and recommended; not contracted" | Applied: meaning and source reworded in `knowledge-catalog/contracts/errors.md`; code unchanged. |
| bss-legal | P5 | Error codes | `bss.declined.financing-counsel-instructed-from-finance-investor-relations` | Not mine: Business Support's `errors.md`. |
| mgmt-human-resources, mgmt-risk-compliance, mgmt-shared-operations, bss-procurement-advisory, pt-finance, pt-go-to-market, tech-*, bss-legal | all | Error codes | Other rows | None needed. |
| mgmt-risk-compliance, mgmt-shared-operations, mgmt-finance-investor-relations | P5 | Domain map | Procurement row: "which subdomain instructs is open; conflict 26" | Applied: closed by open point 5 in the Procurement row of `domain-models/domain-map.md` (by the matter; one named and recorded per engagement; always through Corporate purchasing; Legal advises). |
| mgmt-risk-compliance, mgmt-shared-operations | P2 | Domain map | Procurement row: scope of the supplier risk condition; a team's own vendor needs no Procurement result | Applied, in the same Procurement row. |
| mgmt-human-resources | P1 | Domain map | Talent acquisition: a declined placement returns as an uncompleted placement; Employment & separation holds the record only | Applied, in the Talent acquisition row. |
| mgmt-risk-compliance | P5 | Domain map | Disputes & claims: a regulator inquiry is led by Compliance | Already done: the row says a financing that becomes a dispute passes there and Compliance leads regulator inquiries. |
| mgmt-shared-operations | P4 | Domain map | Replace "Procurement selects only among vendors the Technical Team has evaluated" | Not applied: that text is in a Decisions from review row (line 121), which may not be changed. The decision is in `decisions-steward-survey.md` (open points). |
| mgmt-risk-compliance | P2 | Domain map | Conflict 12 "still open" text | Already done: closed by the open-points rows in `decisions-steward-survey.md`. |
| mgmt-finance-investor-relations | P3 | Domain map | Cap on an unattended first fee | Nothing to change: no domain map text leaves it open. |
| tech-architecture-standards, tech-team-management, tech-talent-development, bss-* | all | Domain map | Rows for the Technical, Business Support and Product Team maps | Not mine: other teams' stewards. |
| mgmt-risk-compliance | P2 | Other domains' files | `supplier-risk-and-exit-planning` entry, contract, tool design: scope, team vendor, guidance | Already done by mgmt-shared-operations (entry, contract, specification). Tool design unchanged, as the notes say it lists no team-vendor operation. |
| mgmt-risk-compliance | P5 | Other domains' files | Financing counsel entries of Finance & Investor Relations | Already done (offering-filings, term-sheet-negotiation, credit-facility-management entries and contracts). |
| mgmt-finance-investor-relations | P5 | Other domains' files | `corporate-purchasing` entry, contracts, specification | Already done (guarantee 16, three scenarios). |
| mgmt-finance-investor-relations | P5 | Other domains' files | `outside-counsel-instruction` | Already done by mgmt-risk-compliance. |
| mgmt-shared-operations | P3 | Other domains' files | `billing-service-configuration` entry, contract, specification (optional cap) | Entry and contract already done (mgmt-finance-investor-relations). No Management specification scenario is named by the row beyond the notes; billing-operations scenarios were added. |
| pt-go-to-market | P3 | Other domains' files | Same as the row above | Already done. |
| tech-talent-development | P1 | Other domains' files | `technical-team-placement` entry, specification, contract | Already done by mgmt-human-resources. |
| mgmt-finance-investor-relations | P5 | Other domains' files | Capital-raise `contract-counsel` use | Not applied: no exact change named (see graph row). |
| bss-procurement-advisory, tech-architecture-standards | P4 | Other domains' files | Procurement entries: "confirms the checks", "contracts with" | Already done by mgmt-shared-operations (vendor-sourcing-and-selection, shared-vendor-contract-ownership and their contracts and specification). |
| bss-legal | P2 | Other domains' files | Management `supplier-risk-and-exit-planning`: not for team vendors | Already done. |
| mgmt-human-resources, mgmt-shared-operations, bss-legal, pt-finance, tech-architecture-standards | P1, P2, P4 | Context-map rows | Rewording and links | Not mine: the cartographer's file `stage2-context-maps.md`. |

## Check results (no generator run)

- `python3 scripts/validate_catalog.py`: 0 errors.
- `python3 scripts/validate_graphs.py`: not run; no graph changed.
- `python3 scripts/validate_tools.py`: 2 errors, both because the new operation `record-placement-decline` in `tools/operations/technical-team-placement.yaml` has no permission in `permissions.yaml` and no access capability in `access-capabilities.yaml`. They clear when `python3 scripts/generate_tools.py` is run, which was not run as instructed. The generated `lexicon.yaml` also needs regenerating.

## Left open

- A graph representation of the declined-placement return path (P1).
- Retiring `mgmt.undecided.offering-counsel-engagement` (P5), until its two remaining citations are changed.
- The error code name `shared-vendor-not-evaluated-by-technical-team` kept as is (P4).
- Domain map line 121 (Decisions from review) still has the older wording on Procurement's verb; the decision is recorded in `decisions-steward-survey.md`.
