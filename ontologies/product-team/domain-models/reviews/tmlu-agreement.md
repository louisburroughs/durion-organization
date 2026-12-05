---
id: pt:domain-model/review/tmlu-agreement
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Agreeing a member's TMLU

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/tmlu-agreement` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `pt-management-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `pt-management-1` | What does Governance's conflict-of-interest rule require of a member with a personal stake (declare, stand aside, other), and how does it treat a decision every decider shares in, such as a bonus allocation? (Needs agreement from mgmt-strategy-governance.) | The specification outcome of Conflict of interest handling and of Consensus decision-making in every team; it is why no scenario says what happens to the decision |
| `pt-management-1` | Must the team agree a TMLU by consensus before it is recorded? (Same question as in batch b6/2.) | The stages of bss:journey/tmlu-establishment-for-new-member and a precondition of TMLU record keeping |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `pt-management-1` | pt:subdomain/profit-participation-allocation | pt:subdomain/consensus-decisions-escalation | Bonus allocations to be decided, in which the deciders share (graph relation of pt:capability/conflict-of-interest-handling) |
| `pt-management-1` | bss:subdomain/records-management-retention | pt:subdomain/consensus-decisions-escalation | Retention rules for declared interests the team records |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `pt-management-1` | Whether any law bears on members' personal interests in a team's decisions (for example decisions on a colleague's membership, or on pay in which the deciders share) | US federal, Delaware for the entity and the states involved (not listed); Canada federal and provincial | Regulator or statutory guidance on conflicts of interest in employment and compensation decisions |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `pt-management-1` | The Product Team's graph gives Conflict of interest handling the mode ai-assisted with a deterministic check against known stakes; the Technical Team's counterpart (tech:capability/conduct-and-conflict-of-interest-application) is human-only and covers the code of conduct too. One rule from Governance, applied in two differently shaped capabilities. Would change a specification's outcome (whether a check may flag a member's possible stake). Files: ontologies/product-team/knowledge-graph/graph.yaml, ontologies/technical/knowledge-graph/graph.yaml. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `pt-management-1` | pt:capability/tmlu-record-keeping was written once, in the run for bss:journey/tmlu-establishment-for-new-member (batch b6/2); its errors, glossary terms, permissions and access capabilities are in that run's notes and are not repeated here | none (information for the apply step) |
| `pt-management-1` | What 'known stakes' are, where declared interests are held and for how long | ontologies/management/domain-models/domain-map.md (Governance) and ontologies/product-team/domain-models/domain-map.md |
| `pt-management-1` | Whether the code of conduct, as well as the rule, is applied in this capability (the Technical Team's counterpart applies both) | ontologies/product-team/domain-models/domain-map.md |
| `pt-management-1` | Who handles a matter when the Consensus facilitator has the stake; whether 'member' needs a role | ontologies/management/domain-models/domain-map.md |
| `pt-management-1` | No cross-domain contract exists for the row 'Code of conduct and conflict-of-interest rule' (Governance to each team); it is the Management Team's to write | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
