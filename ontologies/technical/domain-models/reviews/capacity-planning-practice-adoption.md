---
id: tech:domain-model/review/capacity-planning-practice-adoption
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Adopting capacity planning practice

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/capacity-planning-practice-adoption` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-delivery-practices-tooling-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-delivery-practices-tooling-1` | Which context-map row carries a capacity planning practice from Reliability & observability practices to SRE and DevOps? Without one, stages 1 and 2 of tech:journey/capacity-planning-practice-adoption have no recorded hand-over and the journey's outcome ('with shared practice') rests on no link. Needs agreement from pt-product-development. | the journey's stages (whether stage 1 hands to stage 2 on a recorded link) and the outcome of the specification's first scenario (whether an approved practice is offered to every team or stays unoffered) |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-delivery-practices-tooling-1` | tech:subdomain/reliability-observability-practices | pt:subdomain/sre | An offered capacity planning practice and its tooling (the only row carries 'observability practices & tooling'). |
| `tech-delivery-practices-tooling-1` | tech:subdomain/reliability-observability-practices | pt:subdomain/devops | An offered capacity planning practice and its tooling, for Capacity and cost planning (no row from this subdomain ends in DevOps). |
| `tech-delivery-practices-tooling-1` | pt:subdomain/sre | tech:subdomain/reliability-observability-practices | A team's request for capacity planning guidance (journey trigger: growth, a launch or a cost review); the rows are one-way, out to the team. |

## Evidence still needed

None reported.

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-delivery-practices-tooling-1` | The graph relates tech:capability/capacity-planning-practice to pt:subdomain/devops and pt:subdomain/team-budget-pl, but neither the Technical nor the Product Team context map has a row from Reliability & observability practices to either; pt:catalog/contract/capacity-and-cost-planning (open question 7) records the same gap from the Product Team side. Not resolved here; answering it would change the journey's stage 1 to 2 hand-over. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-delivery-practices-tooling-1` | Whether load and usage metrics tooling for comparing actual use with the forecast is offered in Capacity planning practice or in Monitoring tooling provision. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Whether a capacity planning practice is drafted once for every team or in answer to one team's request, and what is checked before approval. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Withdrawing a superseded capacity planning practice is covered by no capability. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | What a capacity planning practice may say about what a capacity plan's approval commits, the periods a plan covers and where tracked cost comes from waits on the Product Team's own open questions (pt.undecided.capacity-plan-budget-commitment, capacity-plan-periods-undefined, capacity-cost-tracking-source-undefined). | ontologies/product-team/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Who holds the Reliability practice engineer role. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
