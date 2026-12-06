---
id: bss:domain-model/review/new-service-introduction
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Introducing a new Business Support service

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/new-service-introduction` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-shared-operations-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-shared-operations-1` | May the agreement for a new Business Support service be agreed before its check against the service standards is finished, or with a gap still open? The Business Support journey has both at stage 5; the Management lifecycle journey checks first (stage 3) and agrees after (stage 4). | The stages of bss:journey/new-service-introduction (stage 5 split into a check and an agreement) and the outcome of the mgmt:catalog/specification/service-standards-alignment scenarios; the parallel_with edge would become precedes. |
| `mgmt-shared-operations-1` | What follows when a new service cannot meet an applicable service standard however its agreement is worded: Business Support changes the service, Business Support asks Standards for an exception (the domain map has Standards decide 'a team's request for an exception'), or the service is not offered? | The outcome of mgmt:catalog/specification/service-standards-alignment, and possibly a stage using mgmt:capability/standards-exception-and-non-conformance-handling in bss:journey/new-service-introduction. |

## Hand-overs with no context-map row

None reported.

## Evidence still needed

None reported.

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `mgmt-shared-operations-1` | ontologies/business-support/domain-models/journey-map.md (Introducing a new Business Support service, stage 5) puts Service standards alignment and Service agreement management in one stage, while ontologies/management/domain-models/journey-map.md (Agreeing and renewing a shared-service agreement, stages 3 and 4) checks against the standards before the agreement. Not resolved; it would change a journey's stages (raised for the steward). |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-shared-operations-1` | Which published service standards apply to which service or team; Standards publication and versioning passes on only whether a standard is one shared services must meet, and no service standard is recorded yet. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | The standards alignment result is not among what the Service agreements cross-domain contract (mgmt:catalog/contract/shared-services-management-to-service-catalog-service-levels-service-agreements) exposes; whether Business Support sees it before agreeing would need that contract extended (the row exists). | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Technical Team services (tech:journey/knowledge-engineering-service-description, stage 4): the Technical Team row 'Service agreements for research, tools and methods' has no cross-domain contract, so this capability covers Business Support's services only. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Re-alignment of agreements in force when a service standard is approved, changed or retired (mgmt:journey/technical-standard-approval stage 7; mgmt:journey/standard-retirement stage 4) and the check before a renewal (mgmt:journey/service-agreement-lifecycle stage 3) are not specified; a Standards publication and versioning 'requires' edge would belong to those journeys. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | The graph's mode reason says 'a role holder approves each change to an agreement'; the approver was taken as the accountable role, Shared services agreement owner (Proposed). Role questions are parked until roles are agreed. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Reusing mgmt.not-ready.standard-not-approved and mgmt.not-found.standard-not-published here widens their raised_by lists to mgmt:catalog/contract/service-standards-alignment. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
