---
id: mgmt:domain-model/review/survey-knock-on/conflicts/open-points/apply/mgmt-finance-investor-relations
status: draft
owner: Management Team (Governance)
---

# Open points applied: Finance & Investor Relations (`mgmt-finance-investor-relations`)

Points P3 and P5. Source line added to every entry changed: `ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point <n>)`. Paths below are under `ontologies/management/`. No shell was available, so the checks were not run.

## Changed

| Point | File | What changed |
| --- | --- | --- |
| 3 | `knowledge-catalog/capabilities/billing-operations.md` | Cap clause now states the decision: no separate cap, approved offering bounds the first fee, start outside it goes to a person, optional cap is one value in billing service configuration, a person confirms above it, exception threshold not a second pricing limit |
| 3 | `knowledge-catalog/capabilities/billing-service-configuration.md` | Same, from the configuration side (exceptions) |
| 3 | `knowledge-catalog/contracts/billing-service-configuration.md` | Guarantee 10 added (optional cap, one value, person confirms above it, no figure) |
| 3 | `knowledge-catalog/contracts/billing-operations.md` | Guarantee 7 added (first fee unattended within offering; outside offering or above optional cap held for a person) |
| 3 | `knowledge-catalog/specifications/billing-operations.feature` | Three scenarios added: first fee within offering, start outside offering, charge above optional cap |
| 3 | `tools/operations/billing-operations.yaml` | Both open notes state the decision; `issue-invoice` lists guarantee 7 |
| 5 | `knowledge-catalog/capabilities/offering-filings.md` | Open question 3: instructing subdomain settled (New investor relations for an offering to new investors) |
| 5 | `knowledge-catalog/capabilities/term-sheet-negotiation.md` | Open question 2: New investor relations instructs for a raise |
| 5 | `knowledge-catalog/capabilities/credit-facility-management.md` | Open question 7: Capital planning instructs for a facility with no investor audience |
| 5 | `knowledge-catalog/contracts/offering-filings.md` | `mgmt.undecided.offering-counsel-engagement` row marked no longer raised; open question 3 closed |
| 5 | `knowledge-catalog/contracts/term-sheet-negotiation.md` | Counsel input row and open question 2 state the route |
| 5 | `knowledge-catalog/contracts/credit-facility-management.md` | Counsel input row and guarantee 5 state the route |
| 5 | `tools/operations/offering-filings.yaml` | `mgmt.undecided.offering-counsel-engagement` removed from the instruction operation's errors; open notes updated |
| 5 | `tools/operations/term-sheet-negotiation.yaml` | Counsel note and open question updated |
| 5 | `tools/operations/credit-facility-management.yaml` | Counsel note and open note updated |

## Graph changes needed

| Point | Team graph | Change |
| --- | --- | --- |
| 5 | Management | None needed for P3 or P5. Stage 5 of `mgmt:journey/capital-raise` still uses `bss:capability/contract-drafting`/Contract counsel ("contract-counsel"); the outcome says Legal advises and does not instruct but names no exact graph change, so it is not proposed here |

## Error codes needed

| Point | Team | Code | Meaning |
| --- | --- | --- | --- |
| 5 | Management | `mgmt.undecided.offering-counsel-engagement` | No longer raised by the offering filings contract or tools. Retire only if `grep` finds no other user outside `errors.md` and notes |

## Context-map links implied

| Point | From | To | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| 5 | Management, Finance & Investor Relations (New investor relations; Capital planning; Existing investor relations) | Management, Shared Operations (Procurement, Corporate purchasing) | Engagement of financing counsel, with the one instructing subdomain named and recorded for each engagement | Customer/supplier. Not checked against the context map: confirm whether a link exists |
| 5 | Management, Finance & Investor Relations (instructing subdomain) | External party: External legal counsel | Instruction of financing counsel (through Corporate purchasing) | Anti-corruption layer. The context map links External legal counsel only to Governance, Compliance and Disputes & claims |
| 5 | Management, Finance & Investor Relations | Management, Risk & Compliance (Disputes & claims; Compliance) | A financing that becomes a dispute is handed to Disputes & claims; a regulator inquiry is led by Compliance, the instructing subdomain supplying facts and records | Hand-over. Not checked against the context map |

## Domain map

| Point | Team | Open question closed, or text that now states an old position |
| --- | --- | --- |
| 3 | Management | Any text that leaves a cap on an unattended first fee open: close it by citing point 3 (no separate cap; optional value in billing service configuration) |
| 5 | Management | Any text that leaves "which Finance & Investor Relations subdomain instructs financing counsel" open: close it by citing point 5 |

## Other domains' files

| Point | Agent | File | What it needs |
| --- | --- | --- | --- |
| 5 | mgmt-shared-operations | `knowledge-catalog/capabilities/corporate-purchasing.md`, contracts and specification | State that Corporate purchasing engages financing counsel instructed by the named Finance & Investor Relations subdomain |
| 5 | mgmt-risk-compliance | `knowledge-catalog/capabilities/outside-counsel-instruction.md` (Disputes & claims) and government inquiry response | State that a financing that becomes a dispute is handed to Disputes & claims and a regulator inquiry is led by Compliance with the instructing subdomain supplying facts |
| 3 | pt-go-to-market | Product Team billing and pricing entries | The offering's price and plan limits stay with the Product Team's side; nothing here sets them |

## Open points

| Point | Why it could not be carried through |
| --- | --- |
| 5 | The `contract-counsel` use in stage 5 of `mgmt:journey/capital-raise` stays until the graph is changed; the outcome gives no exact graph edit |
| 5 | Signature authority for financing documents, and securities-law specifics (US federal and state notice filings), remain open; not covered by the decision |
| 3 | No cap figure is recorded, and none is invented; whether the owner of billing sets a cap is the owner's choice |
