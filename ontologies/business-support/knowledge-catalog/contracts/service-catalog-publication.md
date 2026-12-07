---
id: bss:catalog/contract/service-catalog-publication
status: draft
steward: TBD
version: 0.1.0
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
---

# Service catalog publication: capability contract

Promises every team one published service catalog in which the people-practice service, and how to request it, is listed as the Service catalog owner last approved it; and promises that the catalog never holds the materials, never states a charge and never becomes a gate. Limited to the journey *Keeping people-practice materials current* (`bss:journey/people-practice-materials-upkeep`, stage 5).

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Notice of a revised release | That a revised release of the people-practice materials has been approved and is current | People-practice training & materials (People-practice trainer, `bss:role/people-practice-trainer`). Open: no context-map row carries it (open question 1) | no | always, in this journey |
| The request route | How a team asks for the service | Service catalog & service levels (Service request coordinator, `bss:role/service-request-coordinator`: "Request routes for each listed service") | no | always |
| Usage evidence | Which services teams find and use | Service usage & demand reporting (Service demand analyst, `bss:role/service-demand-analyst`) | no | Open: the graph names the contribution, no source says when it is needed |
| The service level for the service | What teams can expect of the service | Service catalog & service levels (Service level definition; no catalog entry yet) | no | Open (outside this journey) |
| The approval of the catalog change | That the Service catalog owner has approved a drafted catalog change | Service catalog owner (`bss:role/service-catalog-owner`) | no | before the change is published |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The drafted catalog change | A change to a catalog listing, awaiting approval | Service catalog owner | no |
| The published service catalog | The one list of Business Support services, with the listing of the people-practice service and how to request it | Purchasing & outside services in each Product Team (context-map row "service catalog, service levels"); Packaging & dissemination in the Technical Team (context-map row "service catalog"). Open: the Management Team, and each team's Membership & hiring, which the journey names (open question 2) | no |

## Preconditions

1. The change concerns a service a Business Support domain provides; in this journey, people-practice training and materials (domain map, People Enablement; entry, "Starts when").
2. The revised release of the people-practice materials has been approved by the People-practice trainer and is current (specification, first scenario; `bss:capability/hiring-and-interviewing-training` and `bss:capability/onboarding-and-feedback-materials`, where each release is approved; journey stage 4 before stage 5).
3. How the service is requested is known (domain map: "The published list of services, how to request them"; graph, the Service request coordinator's contribution).
4. A catalog change has been drafted before one is approved (specification, first and second scenarios).

## Guarantees

1. There is one service catalog for every team, and the change is made in it, not in a list of its own ("The listing of the people-practice service is brought up to date once the change is approved"; graph description, "the single list"; context map, section 2).
2. No catalog change is published until the Service catalog owner has approved it; until then every team finds the catalog as it was last published ("A catalog change that is not approved is not published"; graph, mode).
3. A published listing says what the service is and how to request it, in terms a team can use without adopting Business Support's internal model ("The listing of the people-practice service is brought up to date once the change is approved"; domain map; context map, design principle 1).
4. The service catalog lists the service only: it never holds, publishes or versions the people-practice materials, and each release of the materials is still approved by the People-practice trainer ("The catalog lists the service and does not hold the materials"; journey map, stage 5 gap).
5. A listing never makes a service a condition or an approval gate: a team needs nobody's approval to use what the listing says ("Finding a listed service needs no approval and carries no charge"; context map, design principle 2 and section 4).
6. No listing states a charge to a team ("Finding a listed service needs no approval and carries no charge"; domain map, Scope decisions, "Funding").
7. When the Management Team's agreement owner does not accept a change or withdrawal of a service that Business Support has decided, the listing stays as last published under the agreement still in force; nothing is withdrawn from the catalog before the steward decides a change that would move a responsibility assigned by a decision from review ("A service change or withdrawal not accepted in the service agreements leaves the listing as it is"; decisions-steward-survey.md, Service Management 6). Outside this contract's journey (`bss:journey/service-change-or-retirement`); no error code is defined for it yet.

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A catalog change for the revised materials is drafted or approved and the release of the materials has not been approved | `bss.not-ready.materials-release-not-approved` | The listing does not present a release that is not current (precondition 2) | Take the release to the People-practice trainer's approval, then ask again |
| A listing is to be published and how the service is requested is not known | `bss.not-ready.request-route-missing` | No listing is published without how to request the service (guarantee 3) | Have the request route supplied (Service request coordinator), then ask again |
| A catalog change is read or relied on as published and the Service catalog owner has not approved it | `bss.not-ready.catalog-change-not-approved` | The catalog stays as last published (guarantee 2) | Take the catalog change to the Service catalog owner's approval |
| The Service catalog owner declines a drafted catalog change | `bss.declined.catalog-change-not-accepted` | The draft does not stand; the catalog stays as last published. Open: what happens beyond that | Change the draft and propose it again |
| A catalog change would state a charge to a team for a service | `bss.declined.no-charge-for-services` | No listing states a charge (guarantee 6) | Nothing; teams are not charged for Business Support's services |
| The catalog is asked to hold, publish or version the people-practice materials themselves | `bss.undecided.materials-publication-and-versioning` | The catalog lists the service only (guarantee 4) | Stops and raises the open question (entry, open question 1). The release itself stays in People-practice training & materials |
| Teams are to be told that the catalog, or the materials, changed | `bss.undecided.catalog-change-announcement` | The change is published; nothing is promised about a notice | Stops and raises the open question (entry, open question 4) |
| The notice of a revised release is to reach Service catalog & service levels as an agreed message | `bss.undecided.listing-change-notice-message` | Open: no context-map row and no cross-domain contract carries it | Stops and raises the open question (open question 1) |
| A team looks for a service the catalog does not list | `bss.not-found.service-not-listed` | Nothing is implied about whether Business Support can help | Ask Business Support anyway; an unlisted request has its own journey (`bss:journey/unlisted-request-handling`), outside this contract |

## Rules enforced

- `bss:catalog/policy/usage-is-not-a-basis-for-charging`: guarantee 6 and the decline (the entry records that teams are not charged for Business Support's services).
- One published catalog for every team, used in each team's own terms (context map, section 2 and design principle 1; no catalog entry yet): guarantees 1 and 3.
- Enable, don't gate (context map, design principle 2; no catalog entry yet): guarantee 5.

## Related capabilities

Edges inside `bss:journey/people-practice-materials-upkeep` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Service catalog publication | requires | Hiring and interviewing training and materials (`bss:capability/hiring-and-interviewing-training`) | Precondition 2 holds only because the release of the hiring and interviewing materials was approved there (its contract, guarantee 3; stage 4) |
| Service catalog publication | requires | Onboarding and feedback training and materials (`bss:capability/onboarding-and-feedback-materials`) | Precondition 2 holds only because the release of the onboarding and feedback materials was approved there (glossary, "Release (of people-practice materials)"; stage 4) |
| Screening criteria definition (`bss:capability/screening-criteria-definition`) | precedes | Service catalog publication | Stage 4 comes before stage 5 in the journey map; no precondition here rests on it |

## Links

- Capability entry: [`../capabilities/service-catalog-publication.md`](../capabilities/service-catalog-publication.md)
- Specification: [`../specifications/service-catalog-publication.feature`](../specifications/service-catalog-publication.feature)
- Rules: [`../policies/usage-is-not-a-basis-for-charging.md`](../policies/usage-is-not-a-basis-for-charging.md)
- Decisions: Business Support domain map, Scope decisions, "Funding" and "People enablement"; Decisions from review, "Who sets the limits for outside buying, delegated signature and team pricing?" (the limits are published in the catalog; outside this journey).
- Cross-domain contracts it relies on: [`service-catalog-service-levels-to-purchasing-outside-services-service-catalog.md`](service-catalog-service-levels-to-purchasing-outside-services-service-catalog.md) (draft, written with this contract) for the Product Team side. None exists for the Technical Team's row "service catalog" or for the notice from People-practice training & materials.

## Open questions

1. No context-map row carries the notice of a revised release from People-practice training & materials (People Enablement) to Service catalog & service levels (Service Management); between domains only agreed messages cross. No cross-domain contract was written for it.
2. The journey hands on to "Every team's Membership & hiring", and the context maps land the service catalog in Purchasing & outside services (Product Team) and Packaging & dissemination (Technical Team); the Management Team's row carries "service agreements". Which of the two the journey means is not decided.
3. Where publishing and versioning the materials sits (entry, open question 1). Guarantee 4 follows the journey map's own gap.
4. Whether a revision of the materials changes the listing at all (entry, open question 2). If it does not, this capability has nothing to do at stage 5.
5. What happens when a catalog change is declined, beyond the draft not standing, is not recorded; the code rests on the graph's candidate mode only.
6. How teams are told of a change (entry, open question 4); no operation announces one.
7. Whether a change to a listing needs a change to the service agreements first (entry, open question 9).
