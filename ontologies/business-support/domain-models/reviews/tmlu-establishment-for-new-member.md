---
id: bss:domain-model/review/tmlu-establishment-for-new-member
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Facilitating a new member's first TMLU

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/tmlu-establishment-for-new-member` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-team-management-1`, `pt-management-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-team-management-1` | Do Management Team members have TMLUs (the operating model's proposal, Management domain map open question 2)? Until ratified, the specification's only practised outcome is that no TMLU is agreed. | The specification's outcome for every scenario but the first, and whether the Management Team's role belongs in stages 1 and 3 of bss:journey/tmlu-establishment-for-new-member at all. |
| `mgmt-team-management-1` | Where does keeping the Management Team's own TMLU records sit: in this capability ('agreeing and keeping current') or in a new record-keeping capability like the other three teams'? | Stage 4 of bss:journey/tmlu-establishment-for-new-member (it has no Management capability today) and stage 3 of mgmt:journey/mgmt-member-tmlu. |
| `mgmt-team-management-1` | Is a member's TMLU agreed between the member and the rest of the team in conversation, or is it a consensus decision of the Management Team before it stands? | The specification's second scenario and whether consensus decision-making is used in the stage. |
| `pt-management-1` | Must the team agree a TMLU by consensus before it is recorded? pt:journey/tmlu-agreement has the stage; bss:journey/tmlu-establishment-for-new-member goes from negotiation straight to recording. | The stages of bss:journey/tmlu-establishment-for-new-member (a consensus stage) and the specification outcome of TMLU record keeping (a precondition on the team's agreement) |
| `pt-management-1` | Does the Product Team's TMLU steward approve applying a legal hold to the team's TMLU records, as the Business Support Team's own record keeping does? | The specification outcome (an approval before a hold is recorded) and the graph mode (a secondary mode) |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-team-management-1` | bss:subdomain/tmlu-facilitation | mgmt:subdomain/responsibilities-tmlus | Needs identification, procedure guidance and facilitation of a Management Team member's TMLU conversation (the Business Support journey and the graph show the use; the context-map rows are to Product Teams only) |
| `mgmt-team-management-1` | mgmt:subdomain/governance | mgmt:subdomain/responsibilities-tmlus | The TMLU procedures, for the Management Team's own TMLUs (the only row carries them to Business Support's TMLU facilitation) |
| `mgmt-team-management-1` | mgmt:subdomain/responsibilities-tmlus | mgmt:subdomain/governance | A Management Team member's original TMLU for a case that leads to termination |
| `pt-management-1` | bss:subdomain/records-management-retention | pt:subdomain/responsibilities-tmlus | The retention schedule and legal holds for the team's own TMLU records (and a confirmation back) |
| `pt-management-1` | mgmt:subdomain/governance | pt:subdomain/responsibilities-tmlus | The TMLU procedures a record follows |
| `pt-management-1` | pt:subdomain/responsibilities-tmlus | mgmt:subdomain/governance | The original TMLU for a case that leads to termination |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-team-management-1` | Whether a TMLU is an employment record and which record-keeping, privacy and access rules then apply to it | US federal and the states where members work (not listed); Canada federal and by province | Regulator guidance on employment records and employee privacy |
| `pt-management-1` | Whether a TMLU is an employment record with a legally required retention period, and a member's right to see it | US federal and the states involved (not listed); Canada federal and provincial | Regulator guidance on employment record keeping and employee access to personnel records |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `mgmt-team-management-1` | The Business Support graph and journey map use mgmt:capability/member-tmlu-agreement and the Management Team's role in bss:journey/tmlu-establishment-for-new-member, but neither the Management nor the Business Support context map has a row between TMLU facilitation and the Management Team's Responsibilities & TMLUs. Answer would change a journey's stages only if the row is refused; otherwise park in the Management domain map. Needs agreement from bss-coaching-advice. |
| `mgmt-team-management-1` | The Business Support journey treats the Management Team like the other teams (a first TMLU for every new member), while the Management domain map says TMLUs for Management Team members are not ratified. Not resolved here; the specification follows the domain map. |
| `pt-management-1` | The Business Support Team's graph gives its own TMLU record keeping a secondary mode (AI-led and human-approved) with a role holder's approval of a legal hold; the Product Team's graph node for the same capability is deterministic with no approval. The two teams' versions of one capability therefore differ on whether a hold needs approval in the team. Would change a specification's outcome. Files: ontologies/business-support/knowledge-graph/graph.yaml, ontologies/product-team/knowledge-graph/graph.yaml. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-team-management-1` | The existing code mgmt.undecided.management-tmlu-not-ratified is worded for onboarding only; its meaning should be widened to any request for a Management Team member's TMLU, and this contract added to its 'raised by'. | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | What happens when a member and the team do not agree a commitment; whether the route for the Management Team's own deadlocks applies. | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | How often a Management Team member's TMLU is reviewed (the operating model proposes quarterly; evidence only). | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | Whether anything differs for a C-level executive's TMLU, and who holds the team's record when the holder of the originals (Governance) is the same people. | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | Where the ratification is recorded, so the contract's first precondition can be checked. | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | Who holds the responsibilities steward role (role question). | ontologies/management/domain-models/domain-map.md |
| `pt-management-1` | How long a TMLU record is kept, and who in the team may see its content | ontologies/business-support/domain-models/domain-map.md (Records management & retention) and ontologies/product-team/domain-models/domain-map.md |
| `pt-management-1` | What becomes of a TMLU record when a member leaves, is removed or transfers | ontologies/product-team/domain-models/domain-map.md |
| `pt-management-1` | When and how custody of the original passes to Governance in a termination case | ontologies/management/domain-models/domain-map.md |
| `pt-management-1` | Whether 'member' needs a role of its own in the graph; who holds the TMLU steward role | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
