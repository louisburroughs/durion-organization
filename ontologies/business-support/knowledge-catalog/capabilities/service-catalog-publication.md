---
id: bss:catalog/capability/service-catalog-publication
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [bss:capability/service-catalog-publication]
sources:
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/context-map.md
  - bss:catalog/policy/usage-is-not-a-basis-for-charging
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Service Management 6)
---

# Service catalog publication

Publishing and maintaining the single list of Business Support services that every team can find and use in its own terms. This entry is limited to what the journey *Keeping people-practice materials current* uses of it: bringing the catalog's listing of the people-practice service up to date once a revised set of materials has been released.

## Where it sits

Subdomain **Service catalog & service levels**, in the Business Support Team's **Service Management** domain. (A subdomain says where the responsibility sits; it does not act.) The domain map gives the subdomain's responsibility as "The published list of services, how to request them, the service levels teams can expect, and the limits within which a team may buy a service from outside instead".

The graph relates the capability to Purchasing & outside services in the Product Team ("destination of the service catalog"), to Packaging & dissemination in the Technical Team ("destination and exchange of the service catalog") and to Shared services management in the Management Team ("agreement of the service agreements behind the catalog").

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Service catalog owner (`bss:role/service-catalog-owner`).
- **Contributing:** Service request coordinator (`bss:role/service-request-coordinator`): "Request routes for each listed service". Service demand analyst (`bss:role/service-demand-analyst`): "Usage evidence on which services teams find and use".
- **In this journey, stage 5:** the People-practice trainer (`bss:role/people-practice-trainer`) is named beside the Service catalog owner. The graph has no edge from that role to this capability; the role approves each release of the materials in People-practice training & materials.

## How it is done

Candidate, from the graph: mode **AI-led and human-approved**; provider **in-house**. Reason given there: "AI drafts and keeps entries consistent; a role holder approves each change because the catalog is a published commitment to teams."

*Proposed (shape only):* the entry for one service in the catalog is called a **catalog listing**; how a team asks for the service is its **request route**; a drafted change to the catalog awaiting the Service catalog owner's approval is a **catalog change**. A request route names where a request goes, never a person.

## Starts when

In `bss:journey/people-practice-materials-upkeep`, stage 5, "Publication of the revised set to teams": the revised hiring, interviewing, onboarding and feedback materials and screening guides have been released (stage 4), and the listing of the people-practice service is to be brought up to date. The journey map gives no separate trigger for this capability inside the stage.

## Ends when

A catalog change approved by the Service catalog owner is published in the one service catalog, and every team can find the people-practice service and how to request it there. Using the materials is then each team's own (journey outcome: "Every team's Membership & hiring: use of the current materials").

## Exceptions

Settled by a recorded source:

- **The materials themselves.** The catalog lists the service; it does not hold, publish or version the people-practice materials. The journey map says so at stage 5: "No capability covers publishing and versioning people-practice materials; the service catalog only lists the service." A release of the materials becomes current only when the People-practice trainer approves it (Business Support glossary, "Release (of people-practice materials)").
- **A change that is not approved.** It is not published; the catalog teams see stays as it was (graph, reason for the mode).
- **A charge.** No listing states a charge to a team: "Business Support is funded by an agreed percentage of total company profits, so teams are **not charged** for services" (domain map, Service Management; Scope decisions, "Funding").
- **A gate.** Finding or using a listed service needs nobody's approval: every interface to a Product Team is "a service they request or a published constraint with help to meet it" (context map, section 4; design principle 2).
- **A change or withdrawal of a service that the Management Team's agreement owner does not accept** (from `bss:journey/service-change-or-retirement`, outside this entry's journey). The current agreement stays in force, so the listing stays as last published; the disagreement goes to escalation (Governance), which returns the matter to the two sides rather than deciding; and a change that would move a responsibility assigned by a decision from review goes to the steward first, with nothing withdrawn before the steward decides (decisions-steward-survey.md, Service Management 6).

Not settled; each is an open question:

- Whether a revision of the materials changes the listing at all, when the service and its request route stay the same.
- How a team gets from the listing to the released materials.
- How teams are told that the catalog, or the materials, changed.
- The Service catalog owner declines a catalog change: what happens next is not recorded.

## Rules it depends on

- [Usage is not a basis for charging](../policies/usage-is-not-a-basis-for-charging.md) (Business Support Team, draft): it records that teams are not charged for Business Support's services. No separate entry states "no charge" for the catalog itself; the domain map does.
- "One published catalog and set of service levels for every team. Each team uses it in its own terms." (context map, section 2, Service Management → Product Teams, open host service) and "Teams never have to adopt Business Support's internal model to use a service" (context map, design principle 1). Recorded, but no catalog entry exists.
- "Enable, don't gate" (context map, design principle 2). Recorded, but no catalog entry exists.
- For the materials the listing refers to: [People-practice materials follow the Management Team's frameworks](../policies/people-practice-materials-follow-management-frameworks.md) (Business Support Team, draft). It governs the materials, not the catalog; cited because the catalog must not restate what the materials say.

## Used by

- `bss:journey/people-practice-materials-upkeep`, "Keeping people-practice materials current", stage 5, Publication of the revised set to teams.
- Also, per the graphs (not taken through phase 5): `bss:journey/service-request-fulfilment` stage 1; `bss:journey/unlisted-request-handling` stage 2; `bss:journey/new-service-introduction` stages 3 and 7; `bss:journey/service-change-or-retirement` stage 5; `bss:journey/delegated-limits-publication` stage 3; `bss:journey/capacity-shortfall-response` stage 2; `bss:journey/service-satisfaction-feedback` stage 4; `bss:journey/new-team-service-onboarding` stage 2; `bss:journey/technical-offering-listing` stage 2; `bss:journey/contract-template-upkeep` stage 4; `bss:journey/customer-off-boarding-process-development` stage 4; `bss:journey/marketing-method-lifecycle` stage 5; `bss:journey/analytics-method-lifecycle` stage 4; `bss:journey/method-library-review` stage 4; `bss:journey/procurement-guidance-upkeep` stage 3; `bss:journey/buying-rule-change-propagation` stage 3; `bss:journey/responsibility-reallocation` stage 1; `mgmt:journey/delegated-limit-setting` stage 5; `mgmt:journey/service-agreement-lifecycle` stages 2 and 5; `pt:journey/price-and-plan-change` stage 4; `tech:journey/technical-service-offering-cycle` stage 3; `tech:journey/knowledge-engineering-service-description` stage 3. Their uses (a new or retired service, service levels, the delegated limits, the Technical Team's offerings) are outside this entry.

## Specification

[`../specifications/service-catalog-publication.feature`](../specifications/service-catalog-publication.feature)

## Contract

[`../contracts/service-catalog-publication.md`](../contracts/service-catalog-publication.md) (draft). The context-map row that carries the catalog to Product Teams is realized in [`../contracts/service-catalog-service-levels-to-purchasing-outside-services-service-catalog.md`](../contracts/service-catalog-service-levels-to-purchasing-outside-services-service-catalog.md) (draft).

## Personal data

The catalog describes services, request routes and service levels. No source has it hold anything about a person, and this entry is written with none. Nothing about a person is stored in this repository.

## Open questions

1. **Where publishing and versioning the people-practice materials sits.** The journey's stage 5 is "Publication of the revised set to teams" and names only this capability, yet its gap says the catalog "only lists the service". Whether that work belongs here, in People-practice training & materials (where each release is approved), or in a capability that does not exist yet is not decided. This entry and its specification take the narrow reading: the catalog lists the service. A wider reading would move work between two domains of the team.
2. **Whether stage 5 changes the catalog when only the materials changed.** No source says what a listing holds beyond the service and how to request it, so it cannot be told whether a revised set of materials alters the listing.
3. **How a team reaches the released materials from the listing** is not recorded.
4. **Telling teams about a change.** "No capability covers announcing catalog changes to teams; publication is assumed to include it" (gap in `bss:journey/new-service-introduction`, stage 7); the People Enablement entries record the same gap for the materials.
5. **No context-map row carries the notice of a revised release** from People-practice training & materials to Service catalog & service levels. Section 1 of the context map has no row between the two subdomains, and they are in different domains, where "only agreed messages cross".
6. **Where the catalog lands in each team.** The journey hands on to "Every team's Membership & hiring". The context maps carry the service catalog to the Product Team's Purchasing & outside services and to the Technical Team's Packaging & dissemination; the row with the Management Team carries "service agreements", not the catalog. No row reaches any team's Membership & hiring from this subdomain.
7. **Whether the catalog lists only Business Support services** or also points to Technical Team and Management Team services is not decided (gap in `bss:journey/unlisted-request-handling`, stage 2).
8. **What happens when a catalog change is declined** is not recorded.
9. **Whether a listing change needs the service agreements to change first** (graph: "agreement of the service agreements behind the catalog") is not stated for a change that leaves the service itself as it was.
10. **Role question, parked:** who holds the Service catalog owner role is a role question for the Management domain map's open questions.
