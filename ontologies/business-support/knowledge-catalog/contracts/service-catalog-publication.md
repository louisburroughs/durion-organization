---
id: bss:catalog/contract/service-catalog-publication
status: accepted
steward: bss:role/service-catalog-owner
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/service-catalog-publication
graph_nodes: [bss:capability/service-catalog-publication]
sources:
  - bss:catalog/capability/service-catalog-publication
  - bss:catalog/specification/service-catalog-publication
  - bss:catalog/policy/usage-is-not-a-basis-for-charging
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Service Management 6)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 5)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 4)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 10)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-056)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-036; mgmt4-039)
---

# Service catalog publication: capability contract

Promises every team one published service catalog in which each listed service, and how to request it, is shown as the Service catalog owner last approved it; and promises that the catalog never holds another domain's materials, never states a charge and never becomes a gate. Covers the decided cases: the people-practice service (steward survey, People Enablement 5), the Coaching & Advice services (Coaching & Advice 4) and the Technical Team's services (Shared Operations 10).

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The change to the service | That a service is added, changed or withdrawn, or that its service agreement is agreed or withdrawn | The providing domain; for the service agreements, Shared services management (Management Team; graph, "agreement of the service agreements behind the catalog"); for a Technical Team service, the Technical Team as a party, through Packaging & dissemination (`tech:capability/technical-service-offering`, the single contact point; Shared Operations 10; bss2-056) | no | always |
| The request route | How a team asks for the service | Service catalog & service levels (Service request coordinator, `bss:role/service-request-coordinator`: "Request routes for each listed service") | no | always |
| *Proposed.* Usage evidence | Which services teams find and use | Service usage & demand reporting (Service demand analyst, `bss:role/service-demand-analyst`) | no | Open: the graph names the contribution, no source says when it is needed |
| *Proposed.* The service level for the service | What teams can expect of the service | Service catalog & service levels (Service level definition) | no | Open |
| The approval of the catalog change | That the Service catalog owner has approved a drafted catalog change | Service catalog owner (`bss:role/service-catalog-owner`) | no | before the change is published |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The drafted catalog change | A change to a catalog listing, awaiting approval | Service catalog owner | no |
| The published service catalog | The one list of services, with each listing and how to request it | Purchasing & outside services in each Product Team (context-map row "service catalog, service levels"); Packaging & dissemination in the Technical Team, through `tech:capability/technical-service-offering` (context-map row "service catalog"; bss2-056). Open: the Management Team (open question 2) | no |

## Preconditions

1. The change concerns a service a Business Support domain provides, or a Technical Team service under a service agreement (domain map, Service Management; Shared Operations 10).
2. The service itself, its request route or its service agreement has changed; a new release of a domain's materials alone is not such a change (People Enablement 5).
3. How the service is requested is known (domain map: "The published list of services, how to request them"; graph, the Service request coordinator's contribution).
4. A catalog change has been drafted before one is approved (specification, first and second scenarios).

## Guarantees

1. There is one service catalog for every team, and the change is made in it, not in a list of its own ("A listing is brought up to date once the change is approved"; graph description, "the single list"; context map, section 2).
2. *Proposed.* No catalog change is published until the Service catalog owner has approved it; until then every team finds the catalog as it was last published ("A catalog change that is not approved is not published"; graph, mode).
3. A published listing says what the service is and how to request it, in terms a team can use without adopting Business Support's internal model ("A listing is brought up to date once the change is approved"; domain map; context map, design principle 1).
4. The service catalog lists the service only: it never holds, publishes or versions the people-practice materials, and a new release of the materials with the service unchanged leaves the listing as it is ("The catalog lists the service and does not hold the materials"; People Enablement 5).
5. A listing never makes a service a condition or an approval gate: a team needs nobody's approval to use what the listing says ("Finding a listed service needs no approval and carries no charge"; context map, design principle 2 and section 4).
6. No listing states a charge to a team ("Finding a listed service needs no approval and carries no charge"; domain map, Scope decisions, "Funding").
7. When the Management Team's agreement owner does not accept a change or withdrawal of a service that Business Support has decided, the listing stays as last published under the agreement still in force; nothing is withdrawn from the catalog before the steward decides a change that would move a responsibility assigned by a decision from review ("A service change or withdrawal not accepted in the service agreements leaves the listing as it is"; Service Management 6). A Coaching & Advice member who has no part in the service helps the two sides reach agreement (K-01); if they still disagree, the matter takes the Management Team's own route (E-1): the CEO or the CTO, whose answer is direction, then the board of directors. E-2 does not apply, because the Management Team is itself a party; the listing stays as last published until the matter ends ("A service-agreement disagreement that facilitation does not settle takes the Management Team's own route"; mgmt4-036, option A, fourth open register, 11 December 2026; the same wording as guarantee 9 of `mgmt:catalog/contract/service-agreement-management`). No Business Support error code is defined for it; the Management side's is `mgmt.declined.service-agreement-change-not-agreed`, which replaces the retired `mgmt.undecided.service-agreement-disagreement` (mgmt5-029, fifth open register, 11 December 2026).
8. Consensus facilitation, conflict coaching, individual and team coaching, TMLU facilitation and kaizen and gemba walks are listed, each with a request route through Service request intake ("The Coaching & Advice services are listed with their request routes"; Coaching & Advice 4).
9. The Technical Team's services are listed in the same catalog under their service agreements; when a Technical Team service's agreement is withdrawn, its listing is withdrawn ("A Technical Team service is listed under its service agreement"; Shared Operations 10).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A listing is to be published and how the service is requested is not known | `bss.not-ready.request-route-missing` | No listing is published without how to request the service (guarantee 3) | Have the request route supplied (Service request coordinator), then ask again |
| *Proposed.* A catalog change is read or relied on as published and the Service catalog owner has not approved it | `bss.not-ready.catalog-change-not-approved` | The catalog stays as last published (guarantee 2) | Take the catalog change to the Service catalog owner's approval |
| *Proposed.* The Service catalog owner declines a drafted catalog change | `bss.declined.catalog-change-not-accepted` | The draft does not stand; the catalog stays as last published. Open: what happens beyond that | Change the draft and propose it again |
| A catalog change would state a charge to a team for a service | `bss.declined.no-charge-for-services` | No listing states a charge (guarantee 6) | Nothing; teams are not charged for Business Support's services |
| *Proposed.* Teams are to be told that the catalog changed | `bss.undecided.catalog-change-announcement` | The change is published; nothing is promised about a notice | Stops and raises the open question (entry, open question 4) |
| A team looks for a service the catalog does not list | `bss.not-found.service-not-listed` | Nothing is implied about whether Business Support can help | Ask Business Support anyway; an unlisted request has its own journey (`bss:journey/unlisted-request-handling`), outside this contract |

A new release of the people-practice materials is not an error here: it does not reach this capability (guarantee 4).

## Rules enforced

- `bss:catalog/policy/usage-is-not-a-basis-for-charging`: guarantee 6 and the decline (the entry records that teams are not charged for Business Support's services).
- One published catalog for every team, used in each team's own terms (context map, section 2 and design principle 1; no catalog entry yet): guarantees 1 and 3.
- Enable, don't gate (context map, design principle 2; no catalog entry yet): guarantee 5.

## Related capabilities

The typed edges as the graph records them (`ontologies/business-support/knowledge-graph/graph.yaml`); each "Why" is the edge's `note`, with its `basis`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Service level performance reporting (`bss:capability/service-level-performance-reporting`) | precedes | Service catalog publication | Stage 1 comes before stage 2; no precondition of Service catalog publication rests on a report (journey-map.md, stages 1 and 2) |
| Analytics data use guidance (`bss:capability/analytics-data-use-guidance`) | precedes | Service catalog publication | Stage 3 before stage 4; order only (journey-map.md, `bss:journey/analytics-method-lifecycle`) |
| Marketing method library (`bss:capability/marketing-method-library`) | precedes | Service catalog publication | The reviewed offer is reflected in the service catalog at stage 4; not requires or triggers, as no context-map row carries the review outcome (journey-map.md; `bss:catalog/contract/marketing-method-library`) |
| Service level definition (`bss:capability/service-level-definition`) | parallel_with | Service catalog publication | Both are named in stage 4 and service levels are published with the service catalog; no source orders them within the stage (journey-map.md; glossary "Service level"; `bss:catalog/contract/service-level-definition`) |
| Service catalog publication | precedes | Service standards alignment (`mgmt:capability/service-standards-alignment`) | Stage 3 then stage 5 (journey order; whether the check needs the described service is open) (journey-map.md) |

The three edges to and from the People Enablement capabilities that People Enablement 5 removed are no longer in the graph.

## Links

- Capability entry: [`../capabilities/service-catalog-publication.md`](../capabilities/service-catalog-publication.md)
- Specification: [`../specifications/service-catalog-publication.feature`](../specifications/service-catalog-publication.feature)
- Rules: [`../policies/usage-is-not-a-basis-for-charging.md`](../policies/usage-is-not-a-basis-for-charging.md)
- Decisions: Business Support domain map, Scope decisions, "Funding"; Decisions from review, "Who sets the limits for outside buying, delegated signature and team pricing?" (the limits are published in the catalog); steward survey, Service Management 6, People Enablement 5, Coaching & Advice 4 (`ontologies/business-support/domain-models/decisions-steward-survey.md`) and Shared Operations 10 (`ontologies/management/domain-models/decisions-steward-survey.md`).
- Cross-domain contracts it relies on: [`service-catalog-service-levels-to-purchasing-outside-services-service-catalog.md`](service-catalog-service-levels-to-purchasing-outside-services-service-catalog.md) (draft) for the Product Team side. None exists for the Technical Team's row "service catalog" (party: Packaging & dissemination through `tech:capability/technical-service-offering`, bss2-056); the Technical Team's service agreements are in the Management Team's `shared-services-management-to-packaging-dissemination-service-agreements` (draft).

## Open questions

1. *(Party closed, bss2-056.)* The Technical party to the "service catalog" row, as to the service agreements, is `tech:subdomain/packaging-dissemination` through `tech:capability/technical-service-offering`, the single contact point; Business Support's side is `bss:subdomain/service-catalog-service-levels` (second open register bss2-056; open register mgmt-076 and tech-081). Still open: no cross-domain contract is written for the Technical Team's "service catalog" row (the service agreements have `mgmt:catalog/contract/shared-services-management-to-packaging-dissemination-service-agreements`).
2. The Management Team's row carries "service agreements", not the catalog; whether the catalog lands there, and whether it points to Management Team services, is not decided.
3. What happens when a catalog change is declined, beyond the draft not standing, is not recorded; the code rests on the graph's candidate mode only.
4. How teams are told of a change to the catalog (entry, open question 4); no operation announces one.
5. Whether a change to a listing that leaves the service as it was needs a change to the service agreements first (entry, open question 9).
