---
id: pt:domain-model/review/member-hiring
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Hiring a team member

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/member-hiring` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `pt-management-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `pt-management-1` | In a Product Team, who approves the drafted role description before the vacancy is put forward: the Membership coordinator alone, or the team (which would be a second consensus in stage 3, where the decision of 5 December 2026 names only the consensus to open)? | The specification's outcome for vacancy definition (whether an approval scenario binds a Product Team, and by whom), and possibly stage 3 of pt:journey/member-hiring. |
| `pt-management-1` | Does a person approve the drafted membership need before it goes to the budget check? The Product Team filler's candidate mode is AI-led and human-approved, mirrored from Business Support; the slot's specification has no approval step and the need is not agreed by consensus. | The specification's outcome for need identification, or the filler's mode in the Product Team graph. |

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

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
