---
id: bss:domain-model/review/hiring-practice-training
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Equipping a team to hire and interview

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/hiring-practice-training` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-service-management-1`, `bss-service-management-pass2-bss`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-service-management-1` | Is service usage recorded when a team asks (with intake), when the service has been delivered, or both? This journey records it at stage 1 before any training is given; bss:journey/service-request-fulfilment records it at stage 7 after delivery; the graph says 'requests and uses', the context map 'Requests are recorded as usage'. | The stage of bss:journey/hiring-practice-training (and other request journeys) at which Service usage recording is used, and the first scenario of its specification (a second scenario for delivery would be added). |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-service-management-1` | bss:subdomain/service-usage-demand-reporting | mgmt:subdomain/shared-services-management | Recorded service usage, read at stage 1 of mgmt:journey/service-performance-review; the only row between the two carries 'Service agreements'. Outside this journey. |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-service-management-1` | Whether a usage record that names the person who asked, or the members trained, is personal information subject to privacy law, and what that requires | United States (federal and the states involved, which are not listed), then Canada (federal and provincial) | Regulator guidance on employee and business-contact personal information; only relevant if the usage record is decided to name a person |
| `bss-service-management-1` | Whether service usage records are company records with a required retention period | United States (Delaware and federal), then Canada | Durion's retention schedule (not in the repository) and the record-keeping rules it rests on |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-service-management-1` | The fixed rules usage is captured under and the shape of the usage record (the Service demand analyst's contribution) are not recorded. | ontologies/business-support/domain-models/domain-map.md |
| `bss-service-management-1` | Which teams' requests are recorded as usage: the domain map says 'each team'; the context maps carry rows to Product Teams only; this journey takes requests from all four teams. | ontologies/business-support/domain-models/domain-map.md |
| `bss-service-management-1` | Whether hiring and interviewing training is listed in the service catalog with a request route; the catalog's content is not in the repository. | ontologies/business-support/domain-models/domain-map.md |
| `bss-service-management-1` | Who may read recorded service usage outside the Service Management domain (the Management Team's service performance review uses the capability). | ontologies/business-support/domain-models/domain-map.md |
| `bss-service-management-1` | What may be recorded as usage for a confidential service, and whether unlisted or withdrawn requests count as usage. | ontologies/business-support/domain-models/domain-map.md |
| `bss-service-management-1` | Whether a usage record holds personal data, and its retention; to be reviewed by Privacy & data protection and Records management & retention. | ontologies/business-support/domain-models/domain-map.md |
| `bss-service-management-1` | The policy bss:catalog/policy/usage-is-not-a-basis-for-charging names Service usage recording in its Scope but not in graph_nodes; its Scope sentence 'which have no catalog entry yet' is now out of date. Not edited (another run's file). | ontologies/business-support/domain-models/domain-map.md |
| `bss-service-management-1` | Reused error codes whose recorded meaning and raised_by do not yet name this contract: bss.not-found.no-service-request-recorded, bss.not-ready.service-usage-not-recorded, bss.undecided.service-request-withdrawn-or-changed, bss.declined.usage-not-a-basis-for-charging. errors.md needs bss:catalog/contract/service-usage-recording added to raised_by. | ontologies/business-support/domain-models/domain-map.md |
| `bss-service-management-1` | The contracts for Team usage reporting, Demand and capacity planning and Service satisfaction measurement say Service usage recording 'is not used by this journey, so no edge is reported'; for journeys that use both, a requires edge now applies (reported here only for satisfaction measurement, within this journey). | ontologies/business-support/domain-models/domain-map.md |
| `bss-service-management-1` | Role question: who holds the Service request coordinator role. | ontologies/management/domain-models/domain-map.md |
| `bss-service-management-pass2-bss` | Stage 6 needs to know the request 'has been handled' (satisfaction contract, precondition 2), and nothing Service usage recording records says so; a request never served, or an undelivered training, counts as usage in reporting, planning and satisfaction measurement. A consequence of the question already with the steward (usage recorded at the request, at delivery, or both), not a new one. | ontologies/business-support/domain-models/domain-map.md |
| `bss-service-management-pass2-bss` | The tool design for Service usage recording defines no event and no operation of intake is tied to record-service-usage, so what starts the recording once intake has recorded a request is not designed. | ontologies/business-support/domain-models/domain-map.md |
| `bss-service-management-pass2-bss` | No state model names the states of a service request or a usage record (recorded, delivered, withdrawn), and no operation corrects or withdraws a usage record. | ontologies/business-support/domain-models/domain-map.md |
| `bss-service-management-pass2-bss` | Guarantee 3 ('asks nothing of the team') rests on the context map's design principle 2, which has no catalog entry and no rule node, so no governed_by edge carries it. | ontologies/business-support/domain-models/domain-map.md |
| `bss-service-management-pass2-bss` | The journey's stage roles are listed per stage, not per capability: stage 1 names the Product Team's Membership coordinator, who has no part in recording usage and is a caller of neither operation. | ontologies/business-support/domain-models/domain-map.md |
| `bss-service-management-pass2-bss` | A team reads its own usage only in its usage report, which is issued for Product Teams; this journey also takes requests from the Business Support, Management and Technical Teams, which have no way to read theirs. | ontologies/business-support/domain-models/domain-map.md |
| `bss-service-management-pass2-bss` | Question ids use the journey word 'usage-recording' (bss-usage-recording-01 to 03) because 'bss-usage-NN' is already taken by another journey's questions; appended after the capacity-review section, which was the end of the file when read. | ontologies/business-support/domain-models/reviews/hiring-practice-training.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: passed
- `generate_catalog_index --check`: passed
- `validate_tools`: passed
- `generate_tools --check`: passed
