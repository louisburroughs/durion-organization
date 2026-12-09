---
id: mgmt:domain-model/review/survey-knock-on/conflicts-apply/mgmt-risk-compliance
status: draft
owner: Management Team (Governance)
---

# Conflicts 12, 13 and 26: what Risk & Compliance carried through

## Changed

| Conflict | File | What changed |
|---|---|---|
| 13 | `ontologies/management/knowledge-catalog/capabilities/obligations-register-publication.md` | Source added; the exception that left "who declares" open now states: Compliance declares a legal-obligation change and fixes its date; Shared services management publishes, tracks and takes later-date requests |
| 13 | `ontologies/management/knowledge-catalog/policies/obligations-published-once-for-every-domain.md` | Source added; point 5 "Mandatory changes" added |
| 13 | `ontologies/management/knowledge-catalog/specifications/obligations-register-publication.feature` | Source added; scenario "Compliance declares a legal change and Shared services management carries it to the teams" added |
| 13 | `ontologies/management/knowledge-catalog/contracts/obligations-register-publication.md` | Source added; output "Declaration of a mandatory change" to Shared services management; guarantee 9 added |
| 26 | `ontologies/management/knowledge-catalog/capabilities/outside-counsel-instruction.md` | Source added; exception that financing counsel is engaged through Corporate purchasing and instructed by Finance & Investor Relations, unchanged here; open point on which Finance subdomain instructs |
| 12 | none | Enterprise risk's entries already take supplier risk from Procurement (`corporate-continuity-planning`); nothing in this domain states that Enterprise risk assesses vendors |

## Graph changes needed

| Conflict | Team graph | Change |
|---|---|---|
| 13 | Management | Add edge `mgmt:capability/obligations-register-publication` `triggers` `mgmt:capability/mandatory-cross-team-change-coordination` (legal-obligation changes only; declaration then publication and tracking) |

## Error codes needed

None.

## Context-map links implied

| Conflict | From | To | Message or service | Pattern |
|---|---|---|---|---|
| 13 | Management, Risk & Compliance (Compliance) | Management, Shared Operations (Shared services management) | Declaration of a mandatory change from a legal obligation, with its date | Customer/supplier; check whether the existing row only needs rewording |
| 26 | Management, Finance & Investor Relations (subdomain open) | Management, Shared Operations (Procurement, Corporate purchasing) | Engagement of financing counsel | Customer/supplier (name only; no role id) |

## Domain map

| Conflict | Team | Open question closed, or text that now states an old position |
|---|---|---|
| 13 | Management | Risk & Compliance other 19 note and the Compliance row: state that Compliance declares and fixes the date, Shared services management publishes and tracks |
| 26 | Management | Disputes & claims scope note: a financing that becomes a dispute or inquiry passes to Disputes & claims; Compliance leads regulator inquiries |

## Other domains' files

| Conflict | Agent | File | What it needs |
|---|---|---|---|
| 13 | `mgmt-shared-operations` | `knowledge-catalog/policies/mandatory-cross-team-change-declared-in-shared-services-management.md`, `capabilities/mandatory-cross-team-change-coordination.md`, its specification and contract | Reword: Shared services management publishes, tracks and takes later-date requests; Compliance declares legal changes; standard and vendor-exit changes stay with Standards or Shared services management |
| 13 | `bss-legal` | Legal 14 wording in Business Support entries | Keep "Compliance declares"; Compliance does not publish to the teams |
| 12 | `mgmt-shared-operations` | `capabilities/supplier-risk-and-exit-planning.md`, `capabilities/signature-routing`-related entries | Supplier risk is a result Procurement records; Enterprise risk does not assess vendors; whether it covers team vendors is open |
| 26 | `mgmt-finance-investor-relations` | `capabilities/offering-filings.md`, `term-sheet-negotiation.md`, capital-raise journey stage 5 | Engage financing counsel through Corporate purchasing; Finance instructs |
| 26 | `mgmt-shared-operations` | `capabilities/corporate-purchasing.md` | Accept the financing counsel engagement; checks in proportion; urgent engagements not gated |

## Open points

| Conflict | Why it could not be carried through |
|---|---|
| 12 | Whether the condition covers team vendors, and who produces the result, stays open (OUTCOME.md) |
| 26 | Which Finance & Investor Relations subdomain instructs stays open (OUTCOME.md) |
| 13 | No tool operation of mine changes: no operations file for `obligations-register-publication` states who declares or publishes |
