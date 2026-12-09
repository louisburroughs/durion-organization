---
id: mgmt:domain-model/review/survey-knock-on/conflicts/open-points/apply/mgmt-shared-operations
status: draft
owner: Management Team (Governance)
---

# Open-point decisions carried through: mgmt-shared-operations

Points 2, 3, 4 and 5, from `../OUTCOME.md`. Only files of capabilities that are `part_of` Standards, Shared services management, Workplace technology & support or Procurement were edited. No graph, `errors.md`, glossary, log, index, domain map, context map, diagram or generated file was edited. The checks were not run (no shell).

## Changed

| Point | File | What changed |
| --- | --- | --- |
| 2, 4 | `knowledge-catalog/capabilities/supplier-risk-and-exit-planning.md` | Team's own vendor: no Procurement result, Procurement Advisory guidance and checklist on request, team keeps its own result, risk reaches Enterprise risk through the team's risk report; supplier risk covers corporate and shared vendors and is produced here; Procurement confirms the vendor checks and contracts, Technical Team's choice binds on technical fit; "Still open" lines removed. |
| 2, 4 | `knowledge-catalog/contracts/supplier-risk-and-exit-planning.md` | Preconditions 1 and 2, guarantees 5, 6 and 7, and the not-permitted error's trigger reworded to the decisions; open point closed. |
| 2, 4 | `knowledge-catalog/specifications/supplier-risk-and-exit-planning.feature` | First scenario and the replacement scenario reworded (confirms the checks); two scenarios added (team vendor contract needs no Procurement result; Procurement Advisory guidance on request). |
| 2, 4 | `knowledge-catalog/capabilities/vendor-sourcing-and-selection.md` | Shared-vendor exception rewritten with "confirms ... and contracts with the vendor"; "selects" kept for the corporation's own purchases; scope and producer of supplier risk stated; open question 9 and "Rules it depends on" updated. |
| 2, 4 | `knowledge-catalog/contracts/vendor-sourcing-and-selection.md` | Guarantees 5 and 7, error trigger and open question 6 reworded; no "verb open" left. |
| 2, 4 | `knowledge-catalog/specifications/vendor-sourcing-and-selection.feature` | Shared-vendor scenario reworded (confirmation is of the checks); signature-routing scenario reworded; scenario added for a team's own vendor contract. |
| 4 | `tools/operations/vendor-sourcing-and-selection.yaml` | `request-supplier-offers`: when-not-to-use cites the new wording. |
| 4 | `knowledge-catalog/capabilities/shared-vendor-contract-ownership.md` | Exception on selecting/drafting reworded; Procurement confirms the checks, a failing vendor returns to the Technical Team. |
| 4 | `knowledge-catalog/contracts/shared-vendor-contract-ownership.md` | Precondition 1 and guarantee 3 reworded. |
| 3 | `knowledge-catalog/contracts/workplace-user-support.md` | Guarantee 8: no separate cap required; an optional cap is one value in `billing-service-configuration` with a person confirming above it; this capability owns none. |
| 3 | `knowledge-catalog/capabilities/workplace-user-support.md` | The same statement added. |
| 5 | `knowledge-catalog/capabilities/corporate-purchasing.md` | Financing-counsel exception: "which subdomain is open" replaced by the decision (by the matter, one named and recorded per engagement, always through Corporate purchasing, Legal advises, dispute and inquiry hand-offs). |
| 5 | `knowledge-catalog/contracts/corporate-purchasing.md` | Guarantee 16 added; error row for no named instructing subdomain. |
| 5 | `knowledge-catalog/specifications/corporate-purchasing.feature` | Three scenarios added (engaged with a named subdomain; no named subdomain, no order; becomes a dispute or inquiry). |
| 5 | `tools/operations/corporate-purchasing.yaml` | `propose-purchase-order`: guarantee 16 added; need note names financing counsel. |

Each catalog file changed has the matching `open-points/OUTCOME.md (point <n>)` line in its `sources` (the operations files carry none).

## Graph changes needed

None.

## Error codes needed

| Point | Team | Code | Meaning |
| --- | --- | --- | --- |
| 4 | Management | `mgmt.not-permitted.shared-vendor-not-evaluated-by-technical-team` (existing in the notes of the earlier conflicts file) | Meaning to read as: a vendor every product depends on that the Technical Team has not evaluated and recommended is not contracted in Procurement; the matter goes to the Technical Team. No new code; if the knowledge-steward judges the name too narrow it may reword the meaning. |

## Context-map links implied

| Point | From (team, subdomain) | To (team, subdomain or external party) | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| 2 | Management, Procurement | Business Support, Procurement Advisory | Supplier-risk guidance and a checklist for a team's own vendor, on request (advice only; no gate). Check existing rows first. | Customer/supplier |
| 2 | Product Teams | Management, Enterprise risk | A team vendor's risk, through the team's own risk report (reword the existing line "a team vendor's risk back" on the Product Teams and Procurement row; no Procurement leg) | Customer/supplier |
| 4 | Management, Procurement | Technical, Component sourcing (build or buy) | Row "Selection of vendors every product depends on": reword to the Technical Team recommends, Procurement confirms the checks and contracts; a failing vendor returns | Customer/supplier |
| 5 | Management, Finance & Investor Relations (New investor relations, Capital planning or Existing investor relations, one named per engagement) | Management, Procurement | An instruction to engage financing counsel as an outside service, with the named instructing subdomain recorded (same as the earlier conflict 26 row, now with the subdomains decided) | Customer/supplier |

## Domain map

| Point | Team | Open question closed, or text that now states an old position |
| --- | --- | --- |
| 5 | Management | The Procurement row: "which subdomain instructs is open; conflict 26" is closed by open point 5 (by the matter; New investor relations, Capital planning or Existing investor relations; one named and recorded per engagement; always through Corporate purchasing; Legal advises and does not instruct). |
| 4 | Management | The row "The Technical Team selects the vendor; Procurement holds the contract; Legal drafts" and the Technical Team's `shared-vendor-selection` wording: replace with "The Technical Team recommends the vendor, and its choice binds on technical fit. Procurement confirms that the vendor checks are met and contracts with the vendor: it holds the contract and signs; Legal drafts. A vendor that fails the checks returns to the Technical Team." Applies to vendors every product depends on only. |
| 2 | Management | The Procurement row: state that the supplier risk condition covers the corporation's own purchases and the vendors every product depends on, produced in Procurement; a team's own vendor needs no Procurement result. |
| 3 | Management | Nothing in Shared Operations' lines; if the domain map restates a cap on an unattended first fee, it stays optional and sits in billing service configuration. |

## Other domains' files

| Point | Agent | File | What it needs |
| --- | --- | --- | --- |
| 2 | `bss-legal` | `signature-routing` contract, Legal 2 | "Checks only that the results that apply to that route are on record, without judging them"; a team's own vendor contract needs no Procurement result; open question 10 closed. |
| 2 | `bss-procurement-advisory` | Procurement Advisory entries and contract | Supplier-risk guidance and a checklist for a team's own result, on request; advice only, nobody outside the team approves the result. |
| 2 | `pt-finance` | Team vendor management entries | The team makes and keeps its own supplier risk result; the risk reaches Enterprise risk through the team's own risk report. |
| 2 | `mgmt-risk-compliance` | Enterprise risk entries | Receives a team vendor's risk only through the team's own risk report; assesses no individual vendor. |
| 3 | `mgmt-finance-investor-relations` | `billing-service-configuration` entry, contract, specification | Optional cap as one value there; a person confirms any charge above it; no figure recorded. |
| 3 | `pt-go-to-market` | First-fee and billing entries | No separate cap on a first fee within the approved offering; a start outside the approved offering goes to a person. |
| 4 | `tech-architecture-standards` | `shared-vendor-selection` entry, contract, specification; cross-domain contract with Procurement | Recommends; choice binds on technical fit; Procurement's confirmation is of the checks; a failing vendor returns. |
| 4 | `bss-procurement-advisory` | Procurement Advisory 4 notes | Verb settled: "confirms ... and contracts with the vendor" for vendors every product depends on. |
| 5 | `mgmt-finance-investor-relations` | Capital-raise `contract-counsel` use; entries of New investor relations, Capital planning, Existing investor relations | Instructing subdomain by the matter, one named and recorded per engagement, through Corporate purchasing; Legal advises. |
| 5 | `mgmt-risk-compliance` | `outside-counsel-instruction` entry, "Not settled" and open question 1 | "Which subdomain of Finance & Investor Relations instructs financing counsel (conflict 26, stays open)" is closed by open point 5; a financing that becomes a dispute passes to Disputes & claims, and Compliance leads a regulator inquiry. |
| 5 | `bss-legal` | Financing-counsel entries | Legal advises and does not instruct. |

## Open points

| Point | Why it could not be carried through |
| --- | --- |
| 2 | How a team's own result and risk report are made and kept belongs to the Product Team and Business Support; no team-side file is mine. The tool design of `supplier-risk-and-exit-planning` was left unchanged because it lists no team vendor operation. |
| 3 | No figure for an optional cap is recorded, and none is invented. The billing owner's files are not mine. |
| 4 | The error code's name still says "not evaluated"; it was kept, with the trigger reworded, rather than invented anew. The domain map and the Technical Team's files were not edited. |
| 5 | The error row for a financing engagement with no named subdomain reuses `mgmt.not-ready.purchase-need-not-stated`; whether a code of its own is wanted is for the knowledge-steward. No context-map row carries the instruction yet. |
