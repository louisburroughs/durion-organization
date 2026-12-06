---
id: tech:domain-model/review/incident-practice-learning
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Improving practice from reliability incidents

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/incident-practice-learning` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-delivery-practices-tooling-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-delivery-practices-tooling-1` | Does a runbook practice sit in Reliability practice guidance (whose graph description names operating procedures, runbooks) or in Incident practice guidance (which pt:journey/on-call-arrangement stage 2 uses)? | Which capability pt:journey/on-call-arrangement stage 2 uses, and which capability a stage-4 revision of runbook practice goes into in tech:journey/incident-practice-learning |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-delivery-practices-tooling-1` | pt:subdomain/sre | tech:subdomain/reliability-observability-practices | A lesson from a Product Team's post-incident review pointing to a gap in reliability practice (already raised as pt.undecided.incident-lessons-to-technical-team-not-agreed) |
| `tech-delivery-practices-tooling-1` | Experimentation & Innovation (Product Team innovation intake's subdomain) | tech:subdomain/reliability-observability-practices | A lesson taken in at stage 3 of tech:journey/incident-practice-learning, passed on for revision of reliability practice |
| `tech-delivery-practices-tooling-1` | tech:subdomain/reliability-observability-practices | Packaging & dissemination (Adoption documentation, Adoption support) | A revised reliability practice to be documented and offered back to teams at stage 5 |
| `tech-delivery-practices-tooling-1` | tech:subdomain/reliability-observability-practices | pt:subdomain/sre | Reliability practices on service-level targets and runbooks: the only row carries 'observability practices & tooling'; whether it carries these is not recorded |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-delivery-practices-tooling-1` | Whether any law sets duties on a software product's availability, operating procedures or incident runbooks that a reliability practice would need to reflect (none is stated; the RAG holds no source). | US federal and the states involved (not listed); Canada federal and provincial | Regulator or statute text; sector rules if a product falls in a regulated sector |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-delivery-practices-tooling-1` | Which context-map row carries reliability practices (targets, runbooks) to SRE, or whether the row 'observability practices & tooling' is widened; needs agreement from pt-product-development. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | How a team's own reliability targets relate to service levels promised to customers (gaps in tech:journey/reliability-practice-adoption stage 2 and pt:journey/reliability-review stage 2). | ontologies/product-team/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | What is checked before a reliability practice is accepted, and whether the Observability tooling engineer's view is needed first. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | No row carries a lesson from Product Team innovation intake, or a revised practice to Packaging & dissemination, within the Technical Team. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Withdrawing a superseded reliability practice is covered by no operation or capability. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Who holds the Reliability practice engineer role. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
