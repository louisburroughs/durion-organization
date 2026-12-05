---
id: pt:domain-model/review/member-hiring
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Hiring a team member

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/member-hiring` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `pt-management-1`, `pt-management-2`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `pt-management-1` | In a Product Team, who approves the drafted role description before the vacancy is put forward: the Membership coordinator alone, or the team (which would be a second consensus in stage 3, where the decision of 5 December 2026 names only the consensus to open)? | The specification's outcome for vacancy definition (whether an approval scenario binds a Product Team, and by whom), and possibly stage 3 of pt:journey/member-hiring. |
| `pt-management-1` | Does a person approve the drafted membership need before it goes to the budget check? The Product Team filler's candidate mode is AI-led and human-approved, mirrored from Business Support; the slot's specification has no approval step and the need is not agreed by consensus. | The specification's outcome for need identification, or the filler's mode in the Product Team graph. |
| `pt-management-2` | When a Product Team's vacancy is opened, does anything cross to Talent acquisition (the vacancy, or a request to open it)? Neither the context-map row 'hiring procedures & conditions ⇄ hires' nor its cross-domain contract carries a vacancy: the contract requires from the team only the selected hire and the published role, at stage 6. This is the Product Team side of the slot's open question 1; new here is that the binding entry's 'has a row and a contract' holds for the row only, not for a message. | Stage 3 of pt:journey/member-hiring (whether it has a Management Team step) and the specification's outcome for vacancy definition; needs agreement from mgmt-human-resources. |

## Hand-overs with no context-map row

None reported.

## Evidence still needed

None reported.

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `pt-management-1` | No role relates_to pt:capability/membership-need-identification as contributing; the slot expects a role holding the view of work against members' commitments. The journey's stage 1 lists the TMLU steward (pt:role/tmlu-steward), but no edge binds it. | ontologies/product-team/domain-models/domain-map.md |
| `pt-management-1` | No typed edge between pt:capability/membership-need-identification and pt:capability/responsibility-allocation, both in stage 1; their order or dependence is not recorded. | ontologies/product-team/domain-models/domain-map.md |
| `pt-management-1` | The Product Team glossary has 'Membership need' but not 'Vacancy' or 'Role description'; the Management glossary holds both and the binding entries use them in that sense. No new term proposed. | ontologies/product-team/domain-models/domain-map.md |
| `pt-management-1` | Both fillers are marked in the graph 'not yet reviewed by the team's domain agent'. This run bound them as the graph has them and proposes no change to description, mode or owner role; the mode_reason wording can be updated by the main session if this counts as the review. | ontologies/product-team/domain-models/domain-map.md |
| `pt-management-1` | The slot entries' 'Filled by' tables (common-need-identification, common-vacancy-definition) still say the Product Team's filler has no catalog entry; they are Management files and were not edited. | ontologies/management/domain-models/domain-map.md |
| `pt-management-1` | Of whom a Product Team 'asks' for the vacancy to be opened (graph description) against the Hiring procedures contract's 'used, not started'; already the slot's open question 1. | ontologies/management/domain-models/domain-map.md |
| `pt-management-1` | Role question: who holds the Membership coordinator role. | ontologies/management/domain-models/domain-map.md |
| `pt-management-2` | Whether a filler inherits its slot's typed edges or must repeat them is not stated in ontologies/_schemas/README.md. The Product Team graph repeats the slot's budget (requires) and consensus (precedes) edges for pt:capability/vacancy-definition but has no edge to pt:capability/membership-need-identification, mgmt:capability/hiring-procedures, mgmt:capability/role-and-pay-frameworks or bss:capability/screening-criteria-definition. | ontologies/technical/domain-models/domain-map.md |
| `pt-management-2` | The slot contract common-vacancy-definition lists consensus decision-making as 'requires' (Related capabilities, first row); the Management and Product Team graphs both hold 'precedes'. | ontologies/management/domain-models/domain-map.md |
| `pt-management-2` | Nothing records whether a filler reports its slot's mgmt. error codes as they are or mirrors them under its own prefix. No pt. code names either filler; none exists for a role description not approved or declined, a role not published, or a missing view of work and commitments. | ontologies/technical/domain-models/domain-map.md |
| `pt-management-2` | The two fillers have no governed_by or documented_by edge of their own; rules and documents are reached only through is_a to the slot, so an impact check that follows governed_by alone misses them. The binding entries are not Document nodes. | ontologies/technical/domain-models/domain-map.md |
| `pt-management-2` | The screening cross-domain contract lists 'Screening criteria for the role' as required but Open and does not name the role's requirements as coming from Vacancy definition; needs agreement from bss-people-enablement. | ontologies/business-support/domain-models/domain-map.md |
| `pt-management-2` | ontologies/product-team/tools/operations/member-selection-and-hiring.yaml still says Vacancy definition 'has no catalog entry or tool design yet'; the entry now exists (the tool design does not). | ontologies/product-team/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: passed
- `generate_catalog_index --check`: passed
- `validate_tools`: passed
- `generate_tools --check`: passed
