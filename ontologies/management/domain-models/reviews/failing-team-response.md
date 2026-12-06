---
id: mgmt:domain-model/review/failing-team-response
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Determining and responding to a failing Product Team

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/failing-team-response` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-strategy-governance-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-strategy-governance-1` | Which capability chooses the response to a team determined to be failing (support, cover, rebuilding, transfer or retirement), and how is the choice made? Stage 4 of mgmt:journey/failing-team-response names roles and three capabilities but none makes the choice. | the journey's stages (a choice capability or decision is missing at stage 4) |
| `mgmt-strategy-governance-1` | May cover be given, as a response to failure, to a Product Team that can still run its product? The decision speaks only of a product whose team cannot run it. | the specification's outcome (whether cover can be imposed on a team that still runs its product, and whether that would be a gate) |
| `mgmt-strategy-governance-1` | May Technical Team members provide cover for a product as individuals, given that the Technical Team runs nothing in production? | the specification's outcome (who may be arranged as cover) |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-strategy-governance-1` | pt:subdomain/product-succession-continuity | mgmt:subdomain/product-portfolio-management | The report that a Product Team cannot run its product, and its continuity plan (the cover row runs out to the team only) |
| `mgmt-strategy-governance-1` | mgmt:subdomain/talent-acquisition | mgmt:subdomain/product-portfolio-management | Named people available to cover a product (the only row runs the other way and carries capacity needs, never named people) |
| `mgmt-strategy-governance-1` | tech:subdomain/advancement-transfer-pathways | mgmt:subdomain/product-portfolio-management | Technical Team members available to cover a product (the Technical context map sends members available for selection to Product Teams and Business Support only) |
| `mgmt-strategy-governance-1` | mgmt:subdomain/product-portfolio-management | mgmt:subdomain/workplace-technology-support | A request to use break-glass access to recover a product's critical accounts while it is under cover |
| `mgmt-strategy-governance-1` | mgmt:subdomain/product-portfolio-management | mgmt:subdomain/enterprise-risk | The cover situation as a risk, and coordination if it becomes a declared emergency (the row 'Product and delivery risk' exists, but its contract covers the failure determination only) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-strategy-governance-1` | What employment, wage-and-hour or other law applies when an employee is asked to step in to run a product outside the employee's own team (changed duties, extra time, pay for the cover). | United States, federal and the states involved (not listed); Canada, federal and provincial | Regulator guidance (US Department of Labor; Employment and Social Development Canada) and state or provincial labour agencies |
| `mgmt-strategy-governance-1` | Whether people from outside Durion may be engaged as cover, and what classification rules (employee or contractor) apply. | United States, federal and the states involved (not listed); Canada, federal and provincial | Regulator guidance on worker classification (US Department of Labor, IRS; Canada Revenue Agency) |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `mgmt-strategy-governance-1` | The Management domain map's decision on cover names no emergency ('Who keeps a product running when its Product Team cannot?'), while the Product Team domain map lists arranging cover among what is reserved to the Management Team in an emergency. Whether cover is reserved outside an emergency is not settled; changes none of a journey's stages, an owner or an outcome as now written; park in the Management domain map. |
| `mgmt-strategy-governance-1` | The graph relates cover to Talent acquisition for 'help finding available people', while the Management context map says the portfolio asks Human Resources for capacity, never for named people (same tension as Product Team rebuilding). Needs agreement from mgmt-human-resources. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-strategy-governance-1` | What 'cannot run its product' means and who reports it when no member is available. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | The terms of cover, and whether stepping in changes a person's TMLU, team membership or profit share. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | What shows that a team can take a product back from cover, and who decides it. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Where the record of who covers a product is held (personal data), and which roles may see it. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Whether arranging cover is reserved only in an emergency (Product Team domain map) or also outside one (Management domain map), and whether it waits for Enterprise risk's declaration. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Whether a successor team taking a product back from cover makes an edge between cover and Product succession and retirement. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Who arranges cover when the accountable role holder is unavailable or has a personal stake (role question; conflict-of-interest rule not recorded). | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | The cross-domain contract's two maps name different receiving ends (Product Teams; Product succession & continuity). | ontologies/product-team/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
