---
id: bss:catalog/capability/service-satisfaction-measurement
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [bss:capability/service-satisfaction-measurement]
sources:
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/context-map.md
  - bss:catalog/policy/usage-is-not-a-basis-for-charging
  - ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 6)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 4)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management other 17)
---

# Service satisfaction measurement

Asking the teams that used a Business Support service how well their request was handled, and reporting the result alongside usage and service level performance. This entry was first written for the journey *Keeping people-practice materials current*. It was decided on 7 December 2026 that feedback on the people-practice materials sits in a new capability of People-practice training & materials, that recruiting partner performance review leaves that journey's stage 1, and that the Technical Team collects its own members' feedback (steward survey, People Enablement 6). This capability is no longer used for that feedback, and screeners are not in its scope. The entry now covers what it does for every listed service: asking the teams that used it.

## Where it sits

Subdomain **Service usage & demand reporting**, in the Business Support Team's **Service Management** domain. (A subdomain says where the responsibility sits; it does not act.) The domain map gives the subdomain's responsibility as "What each team uses, reported transparently, to plan Business Support's capacity (not to charge teams)". The capability is a proposal of the domain agent (graph, `basis: proposal`): the domain map does not name satisfaction.

The graph relates the capability to Service catalog & service levels ("source of the requests asked about; destination of the findings for the catalog and service levels"), to Purchasing & outside services in the Product Team ("source of feedback on the services requested") and to Shared services management in the Management Team ("destination of satisfaction results with performance against the service agreements").

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Service demand analyst (`bss:role/service-demand-analyst`).
- **Contributing:** Service request coordinator (`bss:role/service-request-coordinator`): "Satisfaction prompts at the close of each request".
- The People-practice trainer and the Candidate screener no longer take part: feedback on the people-practice materials is collected in People-practice training & materials (People Enablement 6).

## How it is done

Candidate, from the graph: mode **AI-autonomous**, with **deterministic** as a secondary mode; provider **in-house**. Reason given there: "Surveys are sent by rule and AI summarises free-text answers; a role reviews results afterwards and follows up on poor ones."

*Proposed (shape only):* what a team is asked is the **satisfaction question**; what it gives back is its **satisfaction answer**; what is reported from the answers for a service is the **satisfaction result**.

## Starts when

A team's request for a service has been recorded as service usage and handled. The graph has the question asked "at the close of each request" (`bss:journey/service-request-fulfilment`, stage 8). For Coaching & Advice services, a request closes when the providing domain reports that help has ended (Coaching & Advice 4, carried in the Service request intake entry).

## Ends when

The satisfaction result for a service has been reported alongside usage and service level performance and reviewed afterwards by the Service demand analyst.

## Exceptions

Settled by a recorded source:

- **A team that did not use the service.** Only teams that used a service are asked, about the request they made (graph description).
- **A team that does not answer.** It is served as before. Nothing in the context-map rules lets a satisfaction question become a condition: a Product Team must accept as they are only Management-approved standards, Business Support's security and privacy policies, and legal and financial obligations, and every other interface is a service (context map, design principle 2 and section 4).
- **Charging.** The result is never a basis for charging a team ([usage is not a basis for charging](../policies/usage-is-not-a-basis-for-charging.md), whose scope is this subdomain).
- **Coaching content.** Coaching content stays behind a confidentiality wall (context map, design principle 3). No question, answer or result carries it: "Feedback about coaching must not expose their content" (gap in `bss:journey/service-satisfaction-feedback`, stage 1).
- **Feedback on the people-practice materials, and from screeners.** Not collected here: it sits in People-practice training & materials (People Enablement 6). A Candidate screener holds a Business Support role and is not a team that used a service.

Not settled; each is an open question:

- When a request counts as handled, for services outside Coaching & Advice.
- How coaching services are asked about without exposing content.
- What counts as a poor result, and what the follow-up is.
- No team answered.

## Rules it depends on

- [Usage is not a basis for charging](../policies/usage-is-not-a-basis-for-charging.md) (Business Support Team, draft).
- [Coaching content stays behind the confidentiality wall](../policies/coaching-content-stays-behind-confidentiality-wall.md) (Business Support Team, draft).
- "Enable, don't gate" (context map, design principle 2). Recorded, but no catalog entry exists.

No rule is recorded for how often teams are asked, what they are asked, how long answers are kept or what a result must show. Each is an open question below, not an entry.

## Used by

- No longer: `bss:journey/people-practice-materials-upkeep` stage 1 (People Enablement 6; the graph change is listed in the People Enablement pass 1 notes).
- Per the graphs (not taken through phase 5): `bss:journey/service-request-fulfilment` stage 8; `bss:journey/service-satisfaction-feedback` stages 1 and 2; `bss:journey/service-complaint-resolution` stage 5; `bss:journey/service-change-or-retirement` stage 1; `bss:journey/procurement-guidance-upkeep` stage 1; `bss:journey/method-library-review` stage 1; `bss:journey/team-process-improvement` stage 1; `bss:journey/hiring-practice-training` stage 6; `bss:journey/legal-awareness-training`, `bss:journey/marketing-training-cycle`, `bss:journey/analytics-training-cycle` and `bss:journey/external-programme-adoption`, each at stage 4; `mgmt:journey/service-performance-review` stage 2.

## Specification

[`../specifications/service-satisfaction-measurement.feature`](../specifications/service-satisfaction-measurement.feature)

## Contract

[`../contracts/service-satisfaction-measurement.md`](../contracts/service-satisfaction-measurement.md) (draft)

## Personal data

The sources describe usage by team ("What each team uses"), not by person, and usage reports are counted per team and per service with no named individuals (Team Management other 17). A satisfaction answer is nonetheless given by a person on a team, and a free-text answer may say something about the person who handled the request. Whether an answer is kept with the person who gave it, and what a free-text answer may hold, is not defined. This entry therefore flags the **satisfaction answer** as personal data, held in Service usage & demand reporting, and writes the **satisfaction result** as holding none; both are to be reviewed by Privacy & data protection. Nothing about a person is stored in this repository.

## Open questions

1. *(Closed, People Enablement 6.)* Feedback from screeners and on the people-practice materials is not collected here.
2. *(Closed, People Enablement 6.)* No row to People-practice training & materials is needed: the result no longer goes there.
3. **No context-map row carries the question to a team or the answer back.** The only row from this subdomain to Product Teams is "usage reports | Out to the team" (landing in Team budget & P&L in the Product Team's map), which names neither. The graph takes the feedback from Purchasing & outside services.
4. **Whether a satisfaction result is part of the "usage reports"** a team receives is not stated; the graph description says the result is reported "alongside usage and service level performance".
5. **When a request counts as handled.** For Coaching & Advice services, when the providing domain reports that help has ended (Coaching & Advice 4); for the others, "No capability covers closing a request with the requesting team" (gap in `bss:journey/service-request-fulfilment`, stage 6).
6. **Coaching services.** "How to ask about those services is not decided" (gap in `bss:journey/service-satisfaction-feedback`, stage 1).
7. **Poor results.** The graph's reason for the mode has a role follow up on poor results; no source says what counts as poor or what the follow-up is. A complaint has its own journey (`bss:journey/service-complaint-resolution`).
8. **What the Service demand analyst's review afterwards covers**, and what happens to a result the review finds wrong, is not recorded.
9. **Personal data** in answers (see above), how long answers are kept (the retention schedule reaches everything Durion holds; no period is recorded), and whether privacy or employment law limits what may be collected: no source in the RAG. United States (federal and the states involved, which are not listed) first, then Canada.
10. **How often and what teams are asked** are not defined.
11. **Typed edges left from the people-practice journey.** The graph still has this capability `parallel_with` Recruiting partner performance review (both directions) and `precedes` Role and pay framework alignment, from that journey's stage 1; with the stage use removed they have no basis.
12. **Role question, parked:** who holds the Service demand analyst role is a role question for the Management domain map's open questions.
