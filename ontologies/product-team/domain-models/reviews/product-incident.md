---
id: pt:domain-model/review/product-incident
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Handling a product incident

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/product-incident` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `pt-product-development-1`, `tech-delivery-practices-tooling-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `pt-product-development-1` | Who approves a roll-back during a product incident: the Incident coordinator, who commands the incident and decides its trade-offs, or the Delivery engineer, who owns Release planning and rollback? | The outcome of the scenario 'A roll-back returns production to the prepared way back' and precondition 4; possibly a capability's owner for roll-backs during incidents (stage 4 of pt:journey/product-incident). |
| `tech-delivery-practices-tooling-1` | What does Incident practice guidance do in stage 4 ('Handling and resolution') of a live product incident, given the Technical Team runs nothing in production and no Technical Team role is named there: is it only consulted (and better placed in pt:journey/on-call-arrangement), or does a Technical Team role help during the incident without acting in the product? | The stages of pt:journey/product-incident (stage 4's capabilities and roles) |
| `tech-delivery-practices-tooling-1` | Is how an incident is classified (security, data loss, AI agent, cross-team) offered as a Technical Team incident practice, set by each Product Team, or proposed as a standard? | The stages of pt:journey/product-incident (whether Incident practice guidance is used in stage 3, whose gap this is) |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `pt-product-development-1` | pt:subdomain/devops | pt:subdomain/customer-support | Notice of what a release changes (graph edge; pt:journey/production-release stage 3); crosses from Product Development to Customer Experience |
| `pt-product-development-1` | pt:subdomain/project-management | pt:subdomain/devops | The planned work a release carries (graph edge); the 'planned work' row lands in Product engineering |
| `pt-product-development-1` | tech:subdomain/ci-cd-practices-pipeline-tooling | pt:subdomain/devops | Release and roll-back practices (graph edge); the row 'pipeline tooling, CI checks' names tooling and checks, not practices |
| `tech-delivery-practices-tooling-1` | tech:subdomain/reliability-observability-practices | pt:subdomain/sre | Incident handling and post-incident review practices; the only row carries 'observability practices & tooling', and whether it covers incident practices is not recorded. |
| `tech-delivery-practices-tooling-1` | pt:subdomain/sre | tech:subdomain/reliability-observability-practices | Lessons from a Product Team's post-incident review that point to a gap in shared practice or tooling (tech:journey/incident-practice-learning stage 3, gap). |
| `tech-delivery-practices-tooling-1` | tech:subdomain/reliability-observability-practices | bss:subdomain/security-operations-incident-response | Agreement on incident practices touching security incidents (graph relates_to 'security incident response'); no row. |
| `tech-delivery-practices-tooling-1` | tech:subdomain/reliability-observability-practices | bss:subdomain/data-governance-stewardship | Agreement on incident practices for customer data lost or corrupted without a breach (graph relates_to); no row. |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-delivery-practices-tooling-1` | Whether any duty to notify customers, users or authorities of an incident (for example a data breach) bears on what an incident practice may say; the practice states none. | US federal and the states involved (not listed); Canada federal, where it differs | Regulator or statute text (state breach-notification laws; Canadian federal privacy law), via bss-data-management-security and mgmt-risk-compliance |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `pt-product-development-1` | Whether accepting a release plan's deployment risk is the approval for deployment that Release deployment needs (pt:catalog/contract/release-deployment open question 1, already for the steward there). | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | No capability covers notice of a release to customers themselves (gap, pt:journey/production-release stage 3). | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | When a roll-back is chosen over a fix during an incident, and what becomes of data written by a release that is rolled back. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | The Delivery engineer is named as the role that accepts deployment risk only because it is the owning role; the graph mode reason says 'a role accepts'. | ontologies/management/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Which context-map row carries incident practices from Reliability & observability practices to SRE (the existing row carries 'observability practices & tooling'); needs agreement from pt-product-development. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | How lessons from a Product Team's post-incident review reach the Technical Team (also pt:catalog/contract/post-incident-review open question 2). | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | How far incident practices reach into security incidents and customer data loss, and on what agreement with Business Support; needs agreement from bss-data-management-security. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | The line between Incident practice guidance and Reliability practice guidance (runbooks); both in Reliability & observability practices. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | What is checked before an incident practice is accepted, and the Observability tooling engineer's part. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Withdrawing a superseded incident practice; no capability or operation covers it. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Who holds the Reliability practice engineer role. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
