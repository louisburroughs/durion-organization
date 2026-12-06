---
id: bss:domain-model/review/product-pl-explanation
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Explaining a team's product P&L for a closed period

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/product-pl-explanation` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-marketing-analytics-enablement-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-marketing-analytics-enablement-1` | Are reporting standards Management-approved standards that bind teams, or standards teams agree among themselves (and if so, by what route)? Must a team report to a published standard? | The stages of bss:journey/reporting-standard-lifecycle (stage 4 exists only if Management approval is required) and the outcome of the reporting-standards-definition specification (whether a team's differing report is non-conforming); also the owner of the approval step (mgmt Standards or the teams). |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-marketing-analytics-enablement-1` | bss:subdomain/service-catalog-service-levels | bss:subdomain/business-analytics-methods-training | A standard need taken in through Service request intake (bss:journey/reporting-standard-lifecycle, stage 1). |
| `bss-marketing-analytics-enablement-1` | bss:subdomain/business-analytics-methods-training | mgmt:subdomain/strategy | Common metric definitions used in corporate performance measurement (Management graph: 'source of analytics methods and common metric definitions'); the row to the Management Team carries 'analytics methods, training' only. |
| `bss-marketing-analytics-enablement-1` | bss:subdomain/business-analytics-methods-training | pt:subdomain/business-analytics | Published reporting standards teams report by (graph relates_to 'reporting to the standards'; bss:journey/reporting-standard-lifecycle, stage 6); the row to Product Teams carries 'analytics methods, training' and does not name reporting standards. |
| `bss-marketing-analytics-enablement-1` | bss:subdomain/product-economics-profit-participation | bss:subdomain/business-analytics-methods-training | A standard need or a report of an inconsistency; the context-map row is one-way. |
| `bss-marketing-analytics-enablement-1` | bss:subdomain/business-analytics-methods-training | bss:subdomain/data-governance-stewardship | Diagnosis of an inconsistency whose cause may be a team's data (bss:journey/reporting-inconsistency-resolution, stage 2). |

## Evidence still needed

None reported.

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-marketing-analytics-enablement-1` | pt:catalog/contract/commercial-results-reporting takes the reporting standard 'as adopted by the team' (optional adoption), while bss:journey/reporting-standard-lifecycle stage 6 has teams 'reporting to the standard' and the BSS context map says 'Teams report the same way'. Whether teams must report to the standard is unsettled on both sides (ontologies/product-team/knowledge-catalog/contracts/commercial-results-reporting.md vs ontologies/business-support/domain-models/journey-map.md). Would change a specification outcome; raised under for_steward. |
| `bss-marketing-analytics-enablement-1` | mgmt:catalog/contract/corporate-performance-measurement and mgmt:catalog/contract/company-benchmarking take 'common metric definitions' from Business analytics methods & training, but the BSS and Management context-map rows carry 'analytics methods, training' only. Changes no journey stage or owner; park in ontologies/management/domain-models/domain-map.md (open question 3). |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-marketing-analytics-enablement-1` | In bss:journey/product-pl-explanation the capability is at stage 3, after Cost allocation at stage 2, while the Cost allocation contract names the reporting standards as an input; in a closed-period cycle the stage uses an already published standard. | ontologies/business-support/domain-models/domain-map.md |
| `bss-marketing-analytics-enablement-1` | Whether a reporting standard is published by Reporting standards definition or through the Analytics method library. | ontologies/business-support/domain-models/domain-map.md |
| `bss-marketing-analytics-enablement-1` | Whether Business Support's usage reports (bss:journey/team-usage-reporting, stage 3) follow the reporting standards. | ontologies/business-support/domain-models/domain-map.md |
| `bss-marketing-analytics-enablement-1` | Whether a reporting standard must agree with the accounting policies the Management Team keeps the books by; needs agreement from mgmt-finance-investor-relations. | ontologies/business-support/domain-models/domain-map.md |
| `bss-marketing-analytics-enablement-1` | No reporting standard has content; Product P&L reporting and Cost allocation both wait on one. | ontologies/business-support/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
