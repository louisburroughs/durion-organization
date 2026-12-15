---
id: bss:catalog/capability/service-request-intake
status: accepted
steward: bss:role/service-request-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/service-request-intake]
sources:
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/context-map.md
  - mgmt:rag/organizational-operating-model
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 4)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 1)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management other 18)
---

# Service request intake

Receiving a team's request for a service, recording it and routing it to the Business Support domain that provides it. This entry was first written for the journey *Preliminary screening of candidates for a team*. It was decided on 7 December 2026 that a team's screening request does not pass through intake: it goes straight to Candidate screening support, and Service usage recording records the screening after delivery (steward survey, People Enablement 1; Team Management other 18). It was decided on the same day that requests reach Coaching & Advice through intake as catalog services (steward survey, Coaching & Advice 4). The entry now covers that use: requests for consensus facilitation, conflict coaching, individual and team coaching, TMLU facilitation and kaizen and gemba walks.

## Where it sits

Subdomain **Service catalog & service levels**, in the Business Support Team's **Service Management** domain. (A subdomain says where the responsibility sits; it does not act.) The domain map gives the subdomain's responsibility as "The published list of services, how to request them, the service levels teams can expect, and the limits within which a team may buy a service from outside instead".

The graph relates the capability to Service usage & demand reporting ("destination of requests, recorded as usage"), to Team & individual coaching ("destination of coaching requests") and to the Product Team's Purchasing & outside services ("source of service requests"). Coaching & Advice 4 decides that requests reach Coaching & Advice through intake, with a context-map row in both teams' maps; the rows to Consensus facilitation & escalation support, Conflict coaching & advice and TMLU facilitation are in the context map.

## Roles

- **Accountable:** Service request coordinator (`bss:role/service-request-coordinator`): "receiving each team's request for a Business Support service, recording it and routing it to the domain that provides it, as a service to the requesting team and never as an approval gate".
- **Contributing:** Service catalog owner (`bss:role/service-catalog-owner`): "Upkeep of the published request routes".
- **The request itself** is made by a person through the team's own request operation (for a Product Team, `pt:capability/facilitation-and-mediation-requests`); AI may only draft it (Coaching & Advice 4). Who may ask for which service is set by Coaching & Advice 3: any member alone for consensus facilitation or conflict coaching; only the member for individual coaching.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-autonomous**, with a **deterministic** secondary mode; provider **in-house**. Reason given there: "AI reads a request in the team's own terms and routes it; recording is rule-based, and misroutes are reviewed afterwards."

The AI records and routes a request a person has made; it never makes the request (Coaching & Advice 4). *Proposed (shape only):* the review afterwards is the Service request coordinator's, as the accountable role. It is a review of the recording and the routing, never of the team's request.

## Starts when

A person in a team asks Business Support for a listed service through the team's own request operation. A new team's acceptance of the facilitation offered at its start-up is such a request: the team accepts by asking (Coaching & Advice 4).

## Ends when

The request is recorded and has been routed to the Business Support domain that provides the service: Consensus facilitation & escalation support, Conflict coaching & advice, Team & individual coaching (individual and team coaching, walks) or TMLU facilitation. The request is also available to be recorded as service usage (context map: "Requests are recorded as usage"). The request closes with the team when the providing domain reports that the help has ended, so the team's own record closes (Coaching & Advice 4); intake does not close it itself.

## Exceptions

Settled by a recorded source:

- **Intake is not an approval gate.** Interfaces to Product Teams "are services or published constraints with help to meet them, never routine approval gates" (context-map design rules); the accountable role is described "never as an approval gate". A request is not approved or refused at intake.
- **The record of requests is asked for as a basis for charging a team.** It is never used for that ([usage is not a basis for charging](../policies/usage-is-not-a-basis-for-charging.md)).
- **A screening request.** It does not pass through intake; it goes straight to Candidate screening support (People Enablement 1). Intake receives and routes no screening request and holds no candidate data.
- **AI makes the request.** Not accepted: a person asks, and AI may only draft (Coaching & Advice 4).
- **A request for individual coaching made by the team or its TMLU steward on a member's behalf.** Only the member starts individual coaching; the team may only suggest it (Coaching & Advice 3). The check sits in Team & individual coaching, not at intake.

Recorded as the graph's candidate reason for the mode only:

- **A request routed to the wrong domain.** "Misroutes are reviewed afterwards." What the review must cover, and when, is not recorded.

Not settled; each is an open question:

- The service asked for is not in the catalog (candidate journey `bss:journey/unlisted-request-handling`, with gaps of its own).
- It cannot be told which domain provides the service asked for.
- The team withdraws or changes its request after intake.
- A request that needs confidential handling (coaching): what the intake record may hold about it is not decided (gap in `bss:journey/service-request-fulfilment`, stage 3). A request for conflict coaching or individual coaching shows who asks; Coaching & Advice treats it as personal data.

## Rules it depends on

- [Usage is not a basis for charging](../policies/usage-is-not-a-basis-for-charging.md) (Business Support Team, draft). Written for Demand and capacity planning; its Scope says the same statement governs the recording of requests as usage.
- [Coaching content stays behind the confidentiality wall](../policies/coaching-content-stays-behind-confidentiality-wall.md) (Business Support Team, draft): intake records that a request was made and routed, never coaching content.
- "Product Teams are customers" and "Enable, don't gate" (Business Support context map, design principles 1 and 2): "Teams never have to adopt Business Support's internal model to use a service." Recorded, but no catalog entry exists for either; see open question 6.

## Used by

- Requests for Coaching & Advice services (Coaching & Advice 4): consensus facilitation, conflict coaching, individual and team coaching, TMLU facilitation, kaizen and gemba walks.
- Also, per the journey map (not taken through phase 5): `bss:journey/service-request-fulfilment` stages 2, 3 and 6; `bss:journey/unlisted-request-handling` stage 1; `bss:journey/recruiting-partner-engagement` stage 1 (whether it still uses intake is not decided); and the first stage of other request journeys in the other Business Support domains (financial advice, legal, procurement advice, marketing and analytics training, security). Their uses are outside this entry.
- No longer: `bss:journey/candidate-screening-request` stage 1 (People Enablement 1; the graph change is listed in the People Enablement pass 1 notes).

## Specification

[`../specifications/service-request-intake.feature`](../specifications/service-request-intake.feature)

## Contract

[`../contracts/service-request-intake.md`](../contracts/service-request-intake.md) (draft)

## Personal data

A request for consensus facilitation or for a walk is a team's and is written here as holding no personal data. A request for conflict coaching or for individual coaching shows which people ask; Coaching & Advice's tool designs mark it as personal data. What the intake record may hold of such a request is not decided (open question 7). Intake holds no candidate data (People Enablement 1). Nothing about a person is stored in this repository.

## Open questions

1. *(Closed, People Enablement 1 and Team Management other 18.)* A screening request goes straight to Candidate screening support, not through intake.
2. **Context-map rows.** No cross-domain contract was written for the rows that carry requests to Coaching & Advice.
3. *(Partly closed, Coaching & Advice 4.)* Consensus facilitation, conflict coaching, TMLU facilitation, coaching and walks are listed in the service catalog with a request route; the catalog's content itself is not in the repository.
4. **What intake checks.** *Proposed (shape only):* intake does not test the conditions of the service asked for; those are tested where the service is provided (for individual coaching, that the member asks). No source says so in terms.
5. **Misroutes.** The graph's reason for the mode says they are reviewed afterwards. What the review covers, how soon, and what the requesting team is told are not recorded.
6. **The design principles have no catalog entry.** "Teams use the catalog in their own terms" and "never a routine approval gate" are stated in the context map and in `CLAUDE.md`, not in a policy. Whether a policy should be written for them is for the steward; none was written here.
7. **Unlisted requests, a domain that cannot be determined, a request withdrawn or changed, and what the record may hold of a confidential request** are not settled. Closing a request with the team is settled for Coaching & Advice services (the providing domain reports that help has ended) and open for the other services.
8. **Which teams may ask.** The graph says "a team's request"; the fulfilment journey says "a Product Team's (or another team's)". Coaching & Advice 4 and 6 have every team, the Business Support Team included, use the Coaching & Advice services; for the other services it is not stated.
9. **Service level for intake.** No service level is defined for how soon a request is recorded and routed.
10. **Role question, parked:** who holds the Service request coordinator role is a role question for the Management domain map's open questions.
11. **Recruiting partner engagement.** Stage 1 of `bss:journey/recruiting-partner-engagement` still uses intake; whether it should is not decided.
