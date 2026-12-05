---
id: tech:domain-model/review/transfer-to-business-support
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Transferring a member to the Business Support Team

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/transfer-to-business-support` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-team-management-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-team-management-1` | Are a transferred member's first responsibilities allocated before the first TMLU is negotiated? bss:journey/new-member-onboarding allocates at stage 3 before negotiating at stage 4; stage 6 of tech:journey/transfer-to-business-support uses New member onboarding and TMLU negotiation only, with no Responsibility allocation and no TMLU record keeping. | Stage 6 of tech:journey/transfer-to-business-support (adding bss:capability/responsibility-allocation and bss:capability/tmlu-record-keeping), a precondition of TMLU negotiation, and an edge between the two capabilities. |
| `bss-team-management-1` | Does the Business Support Team agree a member's TMLU by consensus before it is recorded, as the Technical Team's tech:journey/first-tmlu-agreement has it, or does the negotiation between the member and the rest of the team end in the record directly, as the Business Support journeys have it? | Where TMLU negotiation ends (the specification's outcome 'passed on to be recorded'), and whether Consensus decision-making is a stage of the Business Support onboarding and transfer journeys. |
| `bss-team-management-1` | What becomes of a transferred member's earlier TMLU with the Technical Team: does it end, stay closed in that team's records, or come with the member? | Whether a specification scenario and an input of TMLU negotiation cover the earlier TMLU, and whether a stage of the transfer journey closes the Technical Team's record. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-team-management-1` | tech:subdomain/advancement-transfer-pathways | bss:subdomain/membership-hiring | The member who has moved from the Technical Team, with the hand-over of skills and remaining development needs (stages 4 and 6 of the journey); the Business Support context map has no row for it |
| `bss-team-management-1` | bss:subdomain/tmlu-facilitation | bss:subdomain/responsibilities-tmlus | Facilitation of a TMLU negotiation inside the Business Support Team itself (graph relation 'facilitation of negotiation when asked'); the context map carries 'TMLU negotiation & reviews' to Product Teams only |
| `bss-team-management-1` | mgmt:domain/strategy-governance | bss:subdomain/responsibilities-tmlus | The TMLU procedures the team's own negotiation follows (graph relation 'the TMLU procedures'); the context map brings them to TMLU facilitation only |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-team-management-1` | Whether a TMLU and its negotiated commitments are an employment or personnel record, how long they must be kept, and whether commitments bear on the employment agreement when an employee moves between teams | US federal first, then the states involved (not listed); Canada federal and by province | Regulator guidance on employment and personnel records (EEOC and US Department of Labor recordkeeping rules; state personnel-file statutes; Canadian federal and provincial employment standards) |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-team-management-1` | The Technical Team's files end TMLU negotiation at 'ready for the team's agreement', with Consensus decision-making and TMLU record keeping as later stages (tech:catalog/contract/tmlu-negotiation, guarantee 2); the Business Support journeys put negotiation and recording in one stage with no agreement stage, and this contract follows them. The two teams' journeys differ; neither is chosen. Would change a specification's outcome (see for_steward). Needs agreement from tech-team-management and mgmt-strategy-governance (the TMLU procedures). |
| `bss-team-management-1` | tech:journey/transfer-to-business-support, stage 3, records as a gap that bss:capability/member-selection does not mention members made available by the Technical Team, and the Business Support context map does not mirror a row for transfer availability or the transfer hand-over. Not resolved here; member-selection is complete and was not touched. Would change a context map only; park in ontologies/business-support/domain-models/domain-map.md unless the steward wants the row. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-team-management-1` | Whether the Business Support Team's TMLU facilitation facilitates a negotiation inside its own team (the like point for hiring is already parked; the code bss.undecided.tmlu-facilitation-of-own-team exists). | ontologies/business-support/domain-models/domain-map.md |
| `bss-team-management-1` | No catalog entry states 'each team keeps its own TMLU records' for the Business Support Team; the Product Team's policy is linked for comparison. One entry for every team in the Management catalog, or one per team, is undecided. | ontologies/management/domain-models/domain-map.md |
| `bss-team-management-1` | The TMLU procedures are not in a catalog and no context-map row brings them to any team's Responsibilities & TMLUs. | ontologies/management/domain-models/domain-map.md |
| `bss-team-management-1` | With whom a member negotiates: 'the rest of the team' (graph) or 'affected colleagues' (operating model). | ontologies/management/domain-models/domain-map.md |
| `bss-team-management-1` | Whether the Technical Team's hand-over of skills and remaining development needs is used in the negotiation; it reaches Membership & hiring only. | ontologies/business-support/domain-models/domain-map.md |
| `bss-team-management-1` | Who holds the Business Support TMLU record keeper role (role question). | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: passed
- `generate_catalog_index --check`: passed
- `validate_tools`: passed
- `generate_tools --check`: passed
