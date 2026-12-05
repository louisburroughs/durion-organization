---
id: bss:catalog/capability/service-request-intake
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [bss:capability/service-request-intake]
sources:
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/context-map.md
  - mgmt:rag/organizational-operating-model
---

# Service request intake

Receiving a team's request for a service, recording it and routing it to the Business Support domain that provides it. This entry is limited to what the journey *Preliminary screening of candidates for a team* uses of it: the intake of a team's screening request, which is routed to Candidate screening support in People Enablement.

## Where it sits

Subdomain **Service catalog & service levels**, in the Business Support Team's **Service Management** domain. (A subdomain says where the responsibility sits; it does not act.) The domain map gives the subdomain's responsibility as "The published list of services, how to request them, the service levels teams can expect, and the limits within which a team may buy a service from outside instead".

The graph relates the capability to Service usage & demand reporting ("destination of requests, recorded as usage"), to Team & individual coaching ("destination of coaching requests") and to the Product Team's Purchasing & outside services ("source of service requests"). It holds no edge to Candidate screening support or to any team's Membership & hiring; see open questions 1 and 2.

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Service request coordinator (`bss:role/service-request-coordinator`): "receiving each team's request for a Business Support service, recording it and routing it to the domain that provides it, as a service to the requesting team and never as an approval gate".
- **Contributing:** Service catalog owner (`bss:role/service-catalog-owner`): "Upkeep of the published request routes".
- **In the screening journey, stage 1:** the Membership coordinator of the Product Team (`pt:role/membership-coordinator`) makes the screening request.

## How it is done

Candidate, from the graph: mode **AI-autonomous**, with a **deterministic** secondary mode; provider **in-house**. Reason given there: "AI reads a request in the team's own terms and routes it; recording is rule-based, and misroutes are reviewed afterwards."

*Proposed (shape only):* the review afterwards is the Service request coordinator's, as the accountable role. It is a review of the recording and the routing, never of the team's request.

## Starts when

A team asks Business Support for a service. In `bss:journey/candidate-screening-request`, stage 1, "Intake of the screening request": "A team with an open role asks Business Support to screen candidates" (journey trigger).

## Ends when

The request is recorded and has been routed to the Business Support domain that provides the service. In the screening journey that is Candidate screening support (People Enablement), where the screening criteria are then agreed with the team (stage 2). The request is also available to be recorded as service usage (context map: "Requests are recorded as usage").

## Exceptions

Settled by a recorded source:

- **Intake is not an approval gate.** Interfaces to Product Teams "are services or published constraints with help to meet them, never routine approval gates" (context-map design rules); the accountable role is described "never as an approval gate". A request is not approved or refused at intake.
- **The record of requests is asked for as a basis for charging a team.** It is never used for that ([usage is not a basis for charging](../policies/usage-is-not-a-basis-for-charging.md)).
- **No request, no screening.** Screening is done only when a team asks for it ([screening is advisory](../policies/screening-is-advisory.md), point 1); intake is where that request is received in this journey.

Recorded as the graph's candidate reason for the mode only:

- **A request routed to the wrong domain.** "Misroutes are reviewed afterwards." What the review must cover, and when, is not recorded.

Not settled; each is an open question:

- The service asked for is not in the catalog (candidate journey `bss:journey/unlisted-request-handling`, with gaps of its own).
- It cannot be told which domain provides the service asked for.
- The team withdraws or changes its request after intake.
- A request that needs confidential handling (coaching): what the intake record may hold about it is not decided (gap in `bss:journey/service-request-fulfilment`, stage 3). It does not arise in the screening journey.

## Rules it depends on

- [Usage is not a basis for charging](../policies/usage-is-not-a-basis-for-charging.md) (Business Support Team, draft). Written for Demand and capacity planning; its Scope says the same statement governs the recording of requests as usage.
- [Screening is advisory](../policies/screening-is-advisory.md) (Business Support Team, draft): point 1, at a team's request; point 3, not a gate.
- "Product Teams are customers" and "Enable, don't gate" (Business Support context map, design principles 1 and 2): "Teams never have to adopt Business Support's internal model to use a service." Recorded, but no catalog entry exists for either; see open question 6.

## Used by

- `bss:journey/candidate-screening-request`, "Preliminary screening of candidates for a team", stage 1, Intake of the screening request.
- Also, per the journey map (not taken through phase 5): `bss:journey/service-request-fulfilment` stages 2, 3 and 6; `bss:journey/unlisted-request-handling` stage 1; and the first stage of many request journeys in the other Business Support domains (coaching, financial advice, legal, procurement advice, marketing and analytics training, security). Their uses are outside this entry.

## Specification

[`../specifications/service-request-intake.feature`](../specifications/service-request-intake.feature)

## Contract

[`../contracts/service-request-intake.md`](../contracts/service-request-intake.md) (draft)

## Personal data

The sources describe a request as a team's ("a team's request for a service"). A screening request states that a team has an open role and asks for screening; it holds nothing about a candidate. Whether the record of a request names the person who made it is not defined; the request is written here as holding no personal data. Nothing about a person is stored in this repository.

## Open questions

1. **Does a screening request pass through Service request intake, or go straight to Candidate screening support?** The journey's stage 1 uses this capability. The cross-domain contract [`candidate-screening-support-to-membership-hiring-screened-candidates`](../contracts/candidate-screening-support-to-membership-hiring-screened-candidates.md) reads the context-map row "screened candidates, Two-way" as the request going in to Candidate screening support directly, and the contract for Screening criteria definition takes the screening request from the requesting team's Membership & hiring. The sources do not say which holds, or whether both do. The answer would change stage 1 of the journey. Needs agreement from `bss-people-enablement`.
2. **No context-map row carries the request in or out.** The only row between Service catalog & service levels and a Product Team is "service catalog, service levels, Two-way", which the Product Team context map ends at Purchasing & outside services; the journey has the Membership coordinator (Membership & hiring) ask. No row links Service catalog & service levels to Candidate screening support; the only row to another Business Support domain is to Team & individual coaching ("Coaching is requested like any other service"). No cross-domain contract was written.
3. **Is preliminary screening listed in the service catalog, with a request route?** The catalog's content is not in the repository. The contract's precondition 2 rests on it.
4. **What intake checks.** *Proposed (shape only):* intake does not test the conditions of the service asked for (for screening, that the team has an open role); those are tested where the service is provided. No source says so in terms.
5. **Misroutes.** The graph's reason for the mode says they are reviewed afterwards. What the review covers, how soon, and what the requesting team is told are not recorded.
6. **The design principles have no catalog entry.** "Teams use the catalog in their own terms" and "never a routine approval gate" are stated in the context map and in `CLAUDE.md`, not in a policy. Whether a policy should be written for them is for the steward; none was written here.
7. **Unlisted requests, a domain that cannot be determined, a request withdrawn or changed, and closing a request with the team** (gap in `bss:journey/service-request-fulfilment`, stage 6: "No capability covers closing a request with the requesting team") are not settled.
8. **Which teams may ask.** The graph says "a team's request"; the fulfilment journey says "a Product Team's (or another team's)". The glossary term Requesting team leaves it open whether it covers every team.
9. **Service level for intake.** No service level is defined for how soon a request is recorded and routed.
10. **Role question, parked:** who holds the Service request coordinator role is a role question for the Management domain map's open questions.
