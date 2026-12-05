---
id: bss:domain-model/review/candidate-screening-request
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Preliminary screening of candidates for a team

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/candidate-screening-request` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-service-management-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-service-management-1` | Does a team's screening request pass through Service request intake (as stage 1 of bss:journey/candidate-screening-request has it), or go straight to Candidate screening support (as the cross-domain contract candidate-screening-support-to-membership-hiring-screened-candidates and the Screening criteria definition contract read it), or both? | The journey's stages: stage 1 would be removed or kept; and whether Screening criteria definition requires Service request intake or only follows it. |
| `bss-service-management-1` | May the Service request coordinator's review afterwards hold a request back, or is it only a correction of recording and routing? The specification takes the second reading (intake is never an approval gate). | The specification's outcome for the scenarios 'Intake is a service to the team and never an approval gate' and 'A misrouted request is reviewed afterwards'. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-service-management-1` | pt:subdomain/membership-hiring | bss:subdomain/service-catalog-service-levels | The screening request (a service request) made by the Product Team's Membership coordinator in stage 1. The only Product Team row for Service catalog & service levels is 'service catalog, service levels, Two-way', which the Product Team context map ends at Purchasing & outside services and which names no request. |
| `bss-service-management-1` | bss:subdomain/service-catalog-service-levels | bss:subdomain/candidate-screening-support | The recorded screening request, routed to the providing domain (People Enablement). The only row from Service catalog & service levels to another Business Support domain is to Team & individual coaching. |

## Evidence still needed

None reported.

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-service-management-1` | The graph (bss:capability/service-request-intake relates_to pt:subdomain/purchasing-outside-services, 'source of service requests') and both context maps (row 'service catalog, service levels', ending at Purchasing & outside services in ontologies/product-team/domain-models/context-map.md) place the Product Team side of service requests in Purchasing & outside services; the journey bss:journey/candidate-screening-request has the Membership coordinator (Membership & hiring) make the request. Would change: none of stages, owner or outcome by itself; it decides which context-map row and cross-domain contract carries the request. Park in the Business Support domain map; needs agreement from pt-finance and pt-management. |
| `bss-service-management-1` | ontologies/business-support/knowledge-catalog/contracts/candidate-screening-support-to-membership-hiring-screened-candidates.md (bss-people-enablement) reads the screening request as going from the team directly to Candidate screening support; the journey map routes it through Service request intake first. Would change the journey's stages (see for_steward). Needs agreement from bss-people-enablement. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-service-management-1` | Whether preliminary screening is listed in the service catalog with a request route; the catalog's content is not in the repository, so precondition 2 cannot be checked. | ontologies/business-support/domain-models/domain-map.md |
| `bss-service-management-1` | The context-map design principles 'teams use the catalog in their own terms' and 'never a routine approval gate' have no policy entry in any catalog; the contract cites the context map directly. Whether a Business Support policy should be written for them. | ontologies/business-support/domain-models/domain-map.md |
| `bss-service-management-1` | Whether intake tests any condition of the service asked for (for screening, that the team has an open role). Proposed shape: it does not; bss.not-ready.role-not-open stays with Candidate screening support. | ontologies/business-support/domain-models/domain-map.md |
| `bss-service-management-1` | What the review of a misroute covers, how soon, and what the requesting team is told; no service level is defined for intake. | ontologies/business-support/domain-models/domain-map.md |
| `bss-service-management-1` | Unlisted requests, a providing domain that cannot be determined, a request withdrawn or changed, and closing a request with the team (gap in bss:journey/service-request-fulfilment, stage 6) are unsettled. | ontologies/business-support/domain-models/domain-map.md |
| `bss-service-management-1` | Whether the record of a service request names the person who asked (personal data). If it does, Data Management & Security must review the contract and the tool design. | ontologies/business-support/domain-models/domain-map.md |
| `bss-service-management-1` | Which teams may make a service request (every team or Product Teams only); the glossary term Requesting team leaves it open. | ontologies/business-support/domain-models/domain-map.md |
| `bss-service-management-1` | The entry, specification, contract and tool design are limited to the screening journey; the capability is used by many other request journeys (coaching, financial advice, legal, procurement advice, training, security) whose routing targets and confidential-handling questions are not covered. The context-map row to Team & individual coaching ('coaching and conflict coaching services') has no cross-domain contract; it was not written because this journey does not use it. | ontologies/business-support/domain-models/domain-map.md |
| `bss-service-management-1` | Who holds the Service request coordinator role (a role question). | ontologies/management/domain-models/domain-map.md |
| `bss-service-management-1` | The tool template cannot express a rule-based call with nobody calling it (secondary mode deterministic); the recording is written as unattended with review after effect. | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
