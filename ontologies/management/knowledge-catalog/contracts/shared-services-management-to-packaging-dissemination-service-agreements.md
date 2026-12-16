---
id: mgmt:catalog/contract/shared-services-management-to-packaging-dissemination-service-agreements
status: accepted
steward: mgmt:role/shared-services-agreement-owner
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/shared-services-management
  to: tech:subdomain/packaging-dissemination
  carries: "Service agreements (research, tools and methods)"
  maps:
    - ontologies/management/domain-models/context-map.md
    - ontologies/technical/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/shared-services-management
  - tech:subdomain/packaging-dissemination
  - mgmt:capability/service-agreement-management
  - tech:capability/technical-service-offering
sources:
  - ontologies/management/domain-models/context-map.md (Technical Team and Shared services management, "Service agreements")
  - ontologies/technical/domain-models/context-map.md (Management Team, Shared services management, "service agreements")
  - ontologies/management/domain-models/domain-map.md (Shared services management row)
  - mgmt:catalog/capability/service-agreement-management
  - mgmt:catalog/contract/service-agreement-management
  - mgmt:catalog/contract/shared-services-management-to-service-catalog-service-levels-service-agreements
  - tech:catalog/contract/technical-service-offering
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 10)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-076)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-081)
---

# Technical Team service agreements: cross-domain contract

*Proposed shape.* The service agreement for each Technical Team service is agreed in Shared services management with the Technical Team, through Packaging & dissemination. The Technical party to the row is `tech:subdomain/packaging-dissemination`, through `tech:capability/technical-service-offering`, as a single contact point (decided 9 December 2026, mgmt-076 with tech-081, Board choice). The agreement names the subdomain that provides each service. Business Support's side of the other service-agreements row stays `bss:subdomain/service-catalog-service-levels` (see the contract with Service catalog & service levels).

## Context-map link realized

- Management context map, Other Durion teams: "Technical Team | Shared services management | Service agreements for research, tools and methods, through Packaging & dissemination (Technical service offering) as the single contact point; the agreement names the subdomain that provides each service (the Technical Team runs nothing in production) | Two-way".
- Technical context map, Management Team: "Packaging & dissemination | service agreements: research, tools, methods, with Packaging & dissemination (Technical service offering) as the single contact point; the agreement names the subdomain that provides each service | Two-way".

The Management map named no Technical subdomain before the decision; both maps now name Packaging & dissemination as the party (the context-map rows are the cartographer's).

## Owner

Shared services management subdomain, Shared Operations domain, Management Team: it owns the meaning of the agreement (Management domain map). The Technical Team owns what it exposes: the approved description of each Technical Team service, sent through `tech:capability/technical-service-offering`. A subdomain says where the responsibility lives; the accountable role is a separate question.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The service agreement in force for a Technical Team service | The last agreement both sides agreed, naming the subdomain that provides the service | no | Once both sides have agreed it |
| The changed or withdrawn agreement | The agreement as both sides agreed it after a change, or that it has ended by agreement (a withdrawn agreement withdraws the offering) | no | Once both sides have agreed it |

A draft, or a change only one side has agreed, is never exposed as the agreement in force.

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The technical service offering description | The approved description of a Technical Team service (research, tools or methods), passed on only once the Technical Team has approved it | no | Before an agreement is drafted or renewed |
| The providing subdomain | Which Technical Team subdomain provides the service (for example technology research & experiments, tools-development sandboxes, or the subdomain that owns a method) | no | Named in the agreement |
| The Technical Team's service levels | The levels the Technical Team drafts and is a party to (Shared Operations 10) | no | Before the agreement is agreed |

## Permitted interactions

An agreed message between two parties to an agreement (open host service with an anti-corruption layer at each team boundary, Management context map, section 2). It is not a Product Team interface, and the Technical Team demonstrates rather than polices.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Shared services management | Hold the agreement; draft a changed or withdrawn agreement; record it once both sides agree; make the agreement in force available | Set the Technical Team's service levels for it; decide its services; make a Technical Team service run anything in production |
| Packaging & dissemination (Technical Team), through Technical service offering | Send the approved description of each service; agree or not agree the drafted agreement; read the agreement in force | Treat a draft or a one-sided change as the agreement in force; describe a service that the providing subdomain does not offer |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Service agreement | Management (draft); Business Support (draft) | Management glossary, Service agreement |
| *Proposed.* Technical service offering description | Technical (draft) | *Proposed* term |
| *Proposed.* Service level | Business Support | Whether an agreement states levels itself or refers to the published ones is open |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A change or withdrawal is asked for a service with no agreement recorded | `mgmt.not-found.service-agreement-not-found` | Checks which service is meant |
| A change is to be recorded with only one side's agreement | `mgmt.not-ready.service-agreement-not-agreed-by-both-sides` | Continues the agreement |
| *Proposed.* A description not approved by the Technical Team is put forward | `tech.not-ready.offering-description-not-approved` | Has the description approved first |

## Links

- Capability contracts on each side: Management: [`service-agreement-management`](service-agreement-management.md). Technical: `tech:catalog/contract/technical-service-offering`.
- Related cross-domain contract: [`shared-services-management-to-service-catalog-service-levels-service-agreements`](shared-services-management-to-service-catalog-service-levels-service-agreements.md).
- Specifications: [`../specifications/service-agreement-management.feature`](../specifications/service-agreement-management.feature)
- Decisions: Management Shared Operations 10; open register mgmt-076 and tech-081 (9 December 2026).

## Open questions

1. Which simple measures a Technical Team service is reviewed on (`mgmt:catalog/capability/service-performance-review`, open question 4).
2. What an agreement contains, and whether it states the service levels or refers to the published ones (`mgmt:catalog/capability/service-agreement-management`, open question 6).
3. Whether the Technical Team's agreement for a service names a single role on its side; roles are not agreed.
