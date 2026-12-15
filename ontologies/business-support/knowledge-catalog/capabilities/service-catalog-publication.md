---
id: bss:catalog/capability/service-catalog-publication
status: accepted
steward: bss:role/service-catalog-owner
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/service-catalog-publication]
sources:
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/context-map.md
  - bss:catalog/policy/usage-is-not-a-basis-for-charging
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Service Management 6)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 5)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 4)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 10)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-056)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-054)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-036; mgmt4-039; bss4-017)
---

# Service catalog publication

Publishing and maintaining the single list of services that every team can find and use in its own terms. This entry was first written for the journey *Keeping people-practice materials current*. It was decided on 7 December 2026 that People-practice training & materials publishes and versions its own releases and tells teams and screeners, and that Service catalog publication lists the service and changes only if the service changes (steward survey, People Enablement 5). The entry now covers keeping a service's listing, with three decided cases: the people-practice service (People Enablement 5), the Coaching & Advice services and their request routes (Coaching & Advice 4), and the Technical Team's services under service agreements (Shared Operations 10).

## Where it sits

Subdomain **Service catalog & service levels**, in the Business Support Team's **Service Management** domain. (A subdomain says where the responsibility sits; it does not act.) The domain map gives the subdomain's responsibility as "The published list of services, how to request them, the service levels teams can expect, and the limits within which a team may buy a service from outside instead".

The graph relates the capability to Purchasing & outside services in the Product Team ("destination of the service catalog"), to Packaging & dissemination in the Technical Team ("destination and exchange of the service catalog") and to Shared services management in the Management Team ("agreement of the service agreements behind the catalog").

## Roles

- **Accountable:** Service catalog owner (`bss:role/service-catalog-owner`).
- **Contributing:** Service request coordinator (`bss:role/service-request-coordinator`): "Request routes for each listed service". Service demand analyst (`bss:role/service-demand-analyst`): "Usage evidence on which services teams find and use".
- The People-practice trainer (`bss:role/people-practice-trainer`) no longer takes part: a release of the materials does not change the listing (People Enablement 5).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**; provider **in-house**. Reason given there: "AI drafts and keeps entries consistent; a role holder approves each change because the catalog is a published commitment to teams."

*Proposed (shape only):* the entry for one service in the catalog is called a **catalog listing**; how a team asks for the service is its **request route**; a drafted change to the catalog awaiting the Service catalog owner's approval is a **catalog change**. A request route names where a request goes, never a person.

## Starts when

A service, its request route or the service agreement behind it changes: a service is added, changed or withdrawn. A new release of a domain's materials, with the service itself unchanged, does not start it (People Enablement 5).

## Ends when

A catalog change approved by the Service catalog owner is published in the one service catalog, and every team can find the service and how to request it there.

## Exceptions

Settled by a recorded source:

- **The materials themselves.** The catalog lists the service; it does not hold, publish or version the people-practice materials. People-practice training & materials publishes and versions its releases, marks a release "under revision" when its obligation changes, and tells teams and screeners (People Enablement 5).
- **A revised release of the materials with the service unchanged.** The listing does not change (People Enablement 5).
- **A change that is not approved.** It is not published; the catalog teams see stays as it was (graph, reason for the mode).
- **A charge.** No listing states a charge to a team: "Business Support is funded by an agreed percentage of total company profits, so teams are **not charged** for services" (domain map, Service Management; Scope decisions, "Funding").
- **A gate.** Finding or using a listed service needs nobody's approval: every interface to a Product Team is "a service they request or a published constraint with help to meet it" (context map, section 4; design principle 2).
- **A change or withdrawal of a service that the Management Team's agreement owner does not accept** (from `bss:journey/service-change-or-retirement`). The current agreement stays in force and nothing is withdrawn, so the listing stays as last published. A Coaching & Advice member who has no part in the service helps the two sides reach agreement (K-01's facilitation). If they still disagree, the matter takes the Management Team's own route (E-1): the CEO or the CTO, whose answer is direction, then the board of directors. E-2 does not apply, because the Management Team is itself a party (mgmt4-036, option A, fourth open register, 11 December 2026, replacing "escalation (Governance), which returns the matter to the two sides rather than deciding"). A change that would move a responsibility assigned by a decision from review goes to the steward first, with nothing withdrawn before the steward decides (Service Management 6).
- **A Technical Team service.** It is listed in the same catalog, under a service agreement to which the Technical Team is a party; when its agreement is withdrawn, the offering is withdrawn and so is its listing (Shared Operations 10). The Technical party to the "service catalog" row is Packaging & dissemination (`tech:subdomain/packaging-dissemination`), through Technical service offering (`tech:capability/technical-service-offering`) as the single contact point, the same party as for the service agreements; Business Support's side is Service catalog & service levels (open register mgmt-076 and tech-081; second open register bss2-056).

Not settled; each is an open question:

- How teams are told that the catalog changed.
- The Service catalog owner declines a catalog change: what happens next is not recorded.

## Rules it depends on

- [Usage is not a basis for charging](../policies/usage-is-not-a-basis-for-charging.md) (Business Support Team, draft): it records that teams are not charged for Business Support's services. No separate entry states "no charge" for the catalog itself; the domain map does.
- "One published catalog and set of service levels for every team. Each team uses it in its own terms." (context map, section 2, Service Management → Product Teams, open host service) and "Teams never have to adopt Business Support's internal model to use a service" (context map, design principle 1). Recorded, but no catalog entry exists.
- "Enable, don't gate" (context map, design principle 2). Recorded, but no catalog entry exists.

## Used by

- `bss:journey/people-practice-materials-upkeep` stage 5 no longer uses it (People Enablement 5; the graph change is listed in the People Enablement pass 1 notes). The people-practice service stays listed.
- Per the graphs (not taken through phase 5): `bss:journey/service-request-fulfilment` stage 1; `bss:journey/unlisted-request-handling` stage 2; `bss:journey/new-service-introduction` stages 3 and 8; `bss:journey/service-change-or-retirement` stage 5; `bss:journey/delegated-limits-publication` stage 3; `bss:journey/capacity-shortfall-response` stage 2; `bss:journey/service-satisfaction-feedback` stage 4; `bss:journey/new-team-service-onboarding` stage 2; `bss:journey/technical-offering-listing` stage 2; `bss:journey/contract-template-upkeep` stage 4; `bss:journey/customer-off-boarding-process-development` stage 4; `bss:journey/marketing-method-lifecycle` stage 5; `bss:journey/analytics-method-lifecycle` stage 4; `bss:journey/method-library-review` stage 4; `bss:journey/procurement-guidance-upkeep` stage 3; `bss:journey/buying-rule-change-propagation` stage 3; `bss:journey/responsibility-reallocation` stage 1; `mgmt:journey/delegated-limit-setting` stage 5; `mgmt:journey/service-agreement-lifecycle` stages 2 and 5; `pt:journey/price-and-plan-change` stage 4; `tech:journey/technical-service-offering-cycle` stage 3; `tech:journey/knowledge-engineering-service-description` stage 3.

## Specification

[`../specifications/service-catalog-publication.feature`](../specifications/service-catalog-publication.feature)

## Contract

[`../contracts/service-catalog-publication.md`](../contracts/service-catalog-publication.md) (draft). The context-map row that carries the catalog to Product Teams is realized in [`../contracts/service-catalog-service-levels-to-purchasing-outside-services-service-catalog.md`](../contracts/service-catalog-service-levels-to-purchasing-outside-services-service-catalog.md) (draft).

## Personal data

The catalog describes services, request routes and service levels. No source has it hold anything about a person, and this entry is written with none. Nothing about a person is stored in this repository.

## Open questions

1. *(Closed, People Enablement 5.)* Publishing and versioning the people-practice materials sits in People-practice training & materials, not here.
2. *(Closed, People Enablement 5.)* A revision of the materials does not change the listing when the service stays the same.
3. *(Closed, People Enablement 5.)* Teams reach the released materials through People-practice training & materials, which tells teams and screeners.
4. **Telling teams about a change to the catalog.** "No capability covers announcing catalog changes to teams; publication is assumed to include it" (gap in `bss:journey/new-service-introduction`, stage 8; the journey's stages are unchanged, bss2-054). For the materials it is settled (People Enablement 5); for the catalog it is not.
5. *(Closed, People Enablement 5.)* No notice of a revised release reaches this subdomain, so no context-map row is needed for one.
6. **Where the catalog lands in each team.** The context maps carry the service catalog to the Product Team's Purchasing & outside services and to the Technical Team's Packaging & dissemination; the row with the Management Team carries "service agreements", not the catalog.
7. *(Partly closed, Shared Operations 10.)* The catalog lists the Technical Team's services as well as Business Support's. Whether it also points to Management Team services is not decided (gap in `bss:journey/unlisted-request-handling`, stage 2). *(The Technical party is closed, bss2-056.)* The Technical party to the "service catalog" row is `tech:subdomain/packaging-dissemination`, through `tech:capability/technical-service-offering` as the single contact point (second open register bss2-056, matching open register mgmt-076 and tech-081 for the service agreements).
8. **What happens when a catalog change is declined** is not recorded.
9. **Whether a listing change needs the service agreements to change first** is not stated for a change that leaves the service itself as it was. A withdrawn agreement withdraws the listing (Shared Operations 10), and a change the agreement owner does not accept leaves it as it is (Service Management 6; how such a disagreement ends: mgmt4-036, option A). A realigned agreement is announced by the event `mgmt:event/service-agreement-management/agreement-realigned` (mgmt4-039, Proposed id); this capability does not consume it now, and a `consumes` entry would be a later Proposal, made only if a realignment has to change a listing.
10. **Role question, parked:** who holds the Service catalog owner role is a role question for the Management domain map's open questions.
