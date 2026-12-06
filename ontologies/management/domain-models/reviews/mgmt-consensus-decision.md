---
id: mgmt:domain-model/review/mgmt-consensus-decision
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Making a Management Team decision by consensus

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/mgmt-consensus-decision` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-strategy-governance-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-strategy-governance-1` | Must the board approve a change to the executive decision list, given that it sets the C-level roles, or is the Management Team's consensus enough? | The stages of mgmt:journey/executive-decision-list-change (a board approval stage) and the outcome of the scenario 'A decided change is approved and published'. |
| `mgmt-strategy-governance-1` | Does each listed decision belong to the CEO, to the CTO, or to both together; and for the one recorded entry (the outcome of a complaint about a member below C-level), do the two decide jointly? | The outcome of the scenario 'The outcome of a complaint about a member below C-level belongs to the C-level executives' and stage 5 of mgmt:journey/management-member-complaint. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-strategy-governance-1` | mgmt:subdomain/governance | mgmt:subdomain/consensus-decisions-escalation | The executive decision list in force, and the answer whether a matter is on it (and the matter to check, the other way) |
| `mgmt-strategy-governance-1` | mgmt:subdomain/governance | mgmt:subdomain/employment-separation | Who decides the outcome of an investigated complaint about a Management Team member, from the list |
| `mgmt-strategy-governance-1` | mgmt:subdomain/consensus-decisions-escalation | mgmt:subdomain/governance | The Management Team's consensus decision on a change to the executive decision list (mgmt:journey/executive-decision-list-change stage 2 to stage 3) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-strategy-governance-1` | What the bylaws, the certificate of incorporation or a board resolution must give an officer (CEO, CTO) for a decision to belong to that officer, and whether the board must approve a change to the officers' authority. | US, Delaware (entity); Canada only if a Canadian entity or officers exist | Delaware General Corporation Law sections on officers and the board; Durion's corporate documents |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-strategy-governance-1` | Which other decisions belong to the CEO or the CTO (tabled). | ontologies/management/domain-models/domain-map.md, open question 6 |
| `mgmt-strategy-governance-1` | How a C-level executive steps out of a listed decision about a peer or a matter they are party to. | ontologies/management/domain-models/domain-map.md, open question 6 |
| `mgmt-strategy-governance-1` | What the board's decision on a C-level role does to entries on the list (follow the role, or be decided again). | ontologies/management/domain-models/domain-map.md, open question 6 |
| `mgmt-strategy-governance-1` | How the executive decision list and the reserved-authority definition are kept consistent. | ontologies/management/domain-models/domain-map.md, open question 6 |
| `mgmt-strategy-governance-1` | In mgmt:journey/executive-decision-list-change this capability would require Consensus decision-making (change decided at stage 2 before publication at stage 3), the opposite direction to the precedes edge reported for this journey; only the precedes edge is reported, to avoid a cycle. | ontologies/management/domain-models/domain-map.md, open question 6 |
| `mgmt-strategy-governance-1` | Who holds the corporate secretary role. | ontologies/management/domain-models/domain-map.md, open question 7 |
| `mgmt-strategy-governance-1` | New policy mgmt:catalog/policy/consensus-unless-on-the-executive-decision-list written from the Decisions from review; it should be linked from consensus-decision-making and own-deadlock-handling entries by their owners. | ontologies/management/domain-models/domain-map.md, open question 6 |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
