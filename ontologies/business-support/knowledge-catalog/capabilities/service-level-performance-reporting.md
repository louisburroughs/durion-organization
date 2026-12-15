---
id: bss:catalog/capability/service-level-performance-reporting
status: accepted
steward: bss:role/service-demand-analyst
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/service-level-performance-reporting]
sources:
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/context-map.md
  - bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Service Management 4)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-06)
---

# Service level performance reporting

Measuring how each service performs against its published service level and reporting the result. This entry is limited to what the journey *Responding to a capacity shortfall* uses of it: the result being to hand when a shortfall is detected.

The graph marks this capability `basis: proposal`: it was proposed by the domain agent and is not named in the domain map. The steward survey decided that it is wanted: "Reporting on how well Business Support meets its service levels sits in Service catalog & service levels, beside defining them, and feeds stage 1 of the shortfall journey" (decisions-steward-survey.md, Service Management 4).

## Where it sits

Subdomain **Service catalog & service levels**, in the Business Support Team's **Service Management** domain, beside Service level definition (decisions-steward-survey.md, Service Management 4). (A subdomain says where the responsibility sits; it does not act.) The domain map gives the subdomain's responsibility as "The published list of services, how to request them, the service levels teams can expect, and the limits within which a team may buy a service from outside instead".
The graph relates the capability to the other subdomain of the domain, where the shared model is "Service, service level, request, usage" (context map, section 2), and to Shared services management in the Management Team ("destination of performance against the service agreements").

## Roles

Candidates from the graph. The Board chose this split on 10 December 2026 (R-06, bss3-074, third open register); the roles stay candidates until agreed.

- **Accountable:** Service demand analyst (`bss:role/service-demand-analyst`).
- **Contributing:** Service request coordinator (`bss:role/service-request-coordinator`): "Request and response records for the measurement". Service catalog owner (`bss:role/service-catalog-owner`): "Published service levels as the measurement baseline".
- **In this journey, stage 1:** the journey map names the Service demand analyst.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **deterministic** (also AI-autonomous); provider **in-house**. Reason given there: "Performance against a published level is computed from request timestamps; AI can summarise misses, reviewed afterwards."

*Proposed (shape only):* the result is called a **service level performance report**: for a service, how it performed against its published service level. What a report holds beyond that, and the period it covers, are not recorded (open questions 3 and 4).

## Starts when

In `bss:journey/capacity-shortfall-response`, stage 1, "Detection of the shortfall" (journey trigger: "Demand for a service exceeds capacity or service levels start to slip"): performance against the published service levels is measured and read beside the demand view. The journey map gives no separate trigger for this capability inside the stage, and no source says how often performance is measured.

## Ends when

The service level performance report for the service is issued and to hand for the Service demand analyst, so that a slipping service level can be seen. Telling the affected teams (stage 2), choosing a remedy by consensus (stage 3) and carrying it out (stages 4 and 5) are outside this capability.

## Exceptions

Settled by a recorded source:

- **A service with no published service level.** Nothing is reported for it as performance: the capability measures "against its published service level" (graph description), and no level is assumed.
- **Coaching content.** Coaching is requested like any other service (context map, row "coaching and conflict coaching services"), so its requests may be measured; a report carries nothing of the content of any coaching ([policy](../policies/coaching-content-stays-behind-confidentiality-wall.md)).
- **The remedy.** A report decides nothing about how a shortfall is closed; that is the team's decision by consensus (journey stage 3; domain map, Team Management, "Making the team's own collective decisions by consensus").

Not settled; each is an open question:

- **No service level has a value** (Business Support glossary, "Service level"). What is measured, and when a service level counts as slipping, is not recorded.
- When a request counts as answered or handled: "no capability covers closing a request" (Service satisfaction measurement, open questions).
- Who, outside the Service Management domain, may read a report: the teams the service is for, Team Management, the Management Team.
- The summary of misses the graph lets AI add, "reviewed afterwards": by whom and against what.
- How the performance of a confidential service is shown beyond "no content".

## Rules it depends on

- [Coaching content stays behind the confidentiality wall](../policies/coaching-content-stays-behind-confidentiality-wall.md) (Business Support Team, draft).
- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, draft), for the decision that follows detection. For the Business Support Team the same rule rests on the domain map ("Making the team's own collective decisions by consensus").
- "One published catalog and set of service levels for every team." (context map, section 2). Recorded, but no catalog entry exists; it is why the baseline is the published service level and no other.
- No rule on what a service level is, or on its values, exists in any catalog.

## Used by

- `bss:journey/capacity-shortfall-response`, "Responding to a capacity shortfall", stage 1, Detection of the shortfall.
- Also, per the graphs (not taken through phase 5): `bss:journey/service-change-or-retirement` stage 1; `bss:journey/service-satisfaction-feedback` stage 2; `bss:journey/service-complaint-resolution` stage 5; `bss:journey/team-work-planning-cycle` stage 4; `bss:journey/team-process-improvement` stage 1; `mgmt:journey/service-agreement-lifecycle` stage 1; `mgmt:journey/service-performance-review` stage 1. Their uses are outside this entry.

## Specification

[`../specifications/service-level-performance-reporting.feature`](../specifications/service-level-performance-reporting.feature)

## Contract

[`../contracts/service-level-performance-reporting.md`](../contracts/service-level-performance-reporting.md) (draft). No cross-domain contract: no context-map row carries a service level performance report out of the Service Management domain.

## Personal data

The sources describe performance by service ("how each service performs"), not by person. Whether a request or response record names the person who asked or the person who answered is not defined; a report is written here as holding no personal data and as never reporting on a named person. Nothing about a person is stored in this repository.

## Open questions

1. **Closed (Service Management 4):** the capability is wanted and sits in Service catalog & service levels, beside Service level definition, feeding stage 1 of the shortfall journey. *(Closed, R-06, bss3-074, The Board, 10 December 2026.)* The accountable role stays the Service demand analyst; the Service catalog owner and the Service request coordinator contribute.
2. **No service level has a value.** Until a level is published, nothing can be measured against it.
3. **What is measured.** The graph's reason speaks of "request timestamps". What a service level promises (a time to respond, a time to finish, something else), per service, is not recorded, so neither is the measurement.
4. **The period a report covers, and how often performance is measured.** Not recorded. The usage report's "reporting period" is also undefined.
5. **When a service level counts as slipping** (the journey's trigger: "service levels start to slip"). No threshold or rule exists. The specification says only that the report is to hand; it does not say what a shortfall is. Team capacity planning records the same gap (`bss.undecided.capacity-shortfall-measure`).
6. **Response records.** Service usage recording records "what each team requests and uses"; no capability records when a request was answered or closed.
7. **Who may read a report outside Service Management.** The graph sends performance "against the service agreements" to the Management Team's Shared services management; the only context-map row with it is "Service catalog & service levels | service agreements | Two-way", from the other subdomain. No row reaches Team Management or the teams the service is for.
8. **Whether teams are shown how a service performed for them.** The domain map says usage is "reported transparently"; nothing says the same of service level performance.
9. **The AI summary of misses** "reviewed afterwards": who reviews, and against what. No scenario is written for it.
10. **How the performance of a confidential service is shown** beyond no content of coaching.
11. **Role question, parked:** who holds the Service demand analyst role is a role question for the Management domain map's open questions.
