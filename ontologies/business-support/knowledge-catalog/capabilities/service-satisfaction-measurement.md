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
---

# Service satisfaction measurement

Asking the teams that used a Business Support service how well their request was handled, and reporting the result alongside usage and service level performance. This entry is limited to what the journey *Keeping people-practice materials current* uses of it: the satisfaction results for the people-practice services, as feedback from teams for the review of the materials.

## Where it sits

Subdomain **Service usage & demand reporting**, in the Business Support Team's **Service Management** domain. (A subdomain says where the responsibility sits; it does not act.) The domain map gives the subdomain's responsibility as "What each team uses, reported transparently, to plan Business Support's capacity (not to charge teams)". The capability is a proposal of the domain agent (graph, `basis: proposal`): the domain map does not name satisfaction.

The graph relates the capability to Service catalog & service levels ("source of the requests asked about; destination of the findings for the catalog and service levels"), to Purchasing & outside services in the Product Team ("source of feedback on the services requested") and to Shared services management in the Management Team ("destination of satisfaction results with performance against the service agreements").

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Service demand analyst (`bss:role/service-demand-analyst`).
- **Contributing:** Service request coordinator (`bss:role/service-request-coordinator`): "Satisfaction prompts at the close of each request".
- **In this journey, stage 1:** the People-practice trainer (`bss:role/people-practice-trainer`) and the Candidate screener (`bss:role/candidate-screener`) are named beside the Service demand analyst. The graph has no edge from either role to this capability.

## How it is done

Candidate, from the graph: mode **AI-autonomous**, with **deterministic** as a secondary mode; provider **in-house**. Reason given there: "Surveys are sent by rule and AI summarises free-text answers; a role reviews results afterwards and follows up on poor ones."

*Proposed (shape only):* what a team is asked is the **satisfaction question**; what it gives back is its **satisfaction answer**; what is reported from the answers for a service is the **satisfaction result**.

## Starts when

In `bss:journey/people-practice-materials-upkeep`, stage 1, "Collection of feedback from teams and screeners": a scheduled review of the people-practice materials falls due (journey trigger), and what teams said about the people-practice services they used is collected. The journey map gives no separate trigger for this capability inside the stage. Elsewhere the graph has the question asked "at the close of each request" (`bss:journey/service-request-fulfilment`, stage 8); whether this journey asks afresh or draws on answers already given is not recorded.

## Ends when

The satisfaction result for the people-practice services has been reported alongside usage and service level performance and is available to the review of the materials (stage 1). What the review does with it (stages 2 to 4) is not an outcome of this capability.

## Exceptions

Settled by a recorded source:

- **A team that did not use the service.** Only teams that used a service are asked, about the request they made (graph description).
- **A team that does not answer.** It is served as before. Nothing in the context-map rules lets a satisfaction question become a condition: a Product Team must accept as they are only Management-approved standards, Business Support's security and privacy policies, and legal and financial obligations, and every other interface is a service (context map, design principle 2 and section 4).
- **Charging.** The result is never a basis for charging a team ([usage is not a basis for charging](../policies/usage-is-not-a-basis-for-charging.md), whose scope is this subdomain).
- **Coaching content.** Coaching content stays behind a confidentiality wall (context map, design principle 3). No question, answer or result carries it: "Feedback about coaching must not expose their content" (gap in `bss:journey/service-satisfaction-feedback`, stage 1).
- **The decision on the materials.** The result informs the review. A release of the materials becomes current only when the People-practice trainer approves it (Business Support glossary, "Release (of people-practice materials)").

Not settled; each is an open question:

- Feedback from screeners, which the stage also names: screeners hold a Business Support role and are not a team that used a service.
- When a request counts as handled, so that the team can be asked.
- How coaching services are asked about without exposing content.
- What counts as a poor result, and what the follow-up is.
- No team answered.

## Rules it depends on

- [Usage is not a basis for charging](../policies/usage-is-not-a-basis-for-charging.md) (Business Support Team, draft).
- The confidentiality wall around coaching (context map, design principle 3; domain map, Decisions from review, "What is shared on escalation?"). Recorded, but no catalog entry exists; it belongs to Coaching & Advice.
- "Enable, don't gate" (context map, design principle 2). Recorded, but no catalog entry exists.

No rule is recorded for how often teams are asked, what they are asked, how long answers are kept or what a result must show. Each is an open question below, not an entry.

## Used by

- `bss:journey/people-practice-materials-upkeep`, "Keeping people-practice materials current", stage 1, Collection of feedback from teams and screeners.
- Also, per the graphs (not taken through phase 5): `bss:journey/service-request-fulfilment` stage 8; `bss:journey/service-satisfaction-feedback` stages 1 and 2; `bss:journey/service-complaint-resolution` stage 5; `bss:journey/service-change-or-retirement` stage 1; `bss:journey/procurement-guidance-upkeep` stage 1; `bss:journey/method-library-review` stage 1; `bss:journey/team-process-improvement` stage 1; `bss:journey/hiring-practice-training` stage 6; `bss:journey/legal-awareness-training`, `bss:journey/marketing-training-cycle`, `bss:journey/analytics-training-cycle` and `bss:journey/external-programme-adoption`, each at stage 4; `mgmt:journey/service-performance-review` stage 2. Their uses are outside this entry.

## Specification

[`../specifications/service-satisfaction-measurement.feature`](../specifications/service-satisfaction-measurement.feature)

## Contract

[`../contracts/service-satisfaction-measurement.md`](../contracts/service-satisfaction-measurement.md) (draft)

## Personal data

The sources describe usage by team ("What each team uses"), not by person. A satisfaction answer is nonetheless given by a person on a team, and a free-text answer may say something about the person who handled the request. Whether an answer is kept with the person who gave it, and what a free-text answer may hold, is not defined. This entry therefore flags the **satisfaction answer** as personal data, held in Service usage & demand reporting, and writes the **satisfaction result** as holding none; both are to be reviewed by Privacy & data protection. Nothing about a person is stored in this repository.

## Open questions

1. **Feedback from screeners.** Stage 1 is "Collection of feedback from teams and screeners" and names only this capability and Recruiting partner performance review. This capability asks teams that used a service; a Candidate screener holds a Business Support role and is not such a team. No capability covers collecting screeners' feedback. This entry and its specification take the narrow reading.
2. **No context-map row carries the satisfaction result to People-practice training & materials.** The two subdomains are in different domains of the team, where "only agreed messages cross"; section 1 of the context map has no row between them.
3. **No context-map row carries the question to a team or the answer back.** The only row from this subdomain to Product Teams is "usage reports | Out to the team" (landing in Team budget & P&L in the Product Team's map), which names neither. The graph takes the feedback from Purchasing & outside services.
4. **Whether a satisfaction result is part of the "usage reports"** a team receives is not stated; the graph description says the result is reported "alongside usage and service level performance".
5. **When a request counts as handled.** "No capability covers closing a request with the requesting team" (gap in `bss:journey/service-request-fulfilment`, stage 6).
6. **Coaching services.** "How to ask about those services is not decided" (gap in `bss:journey/service-satisfaction-feedback`, stage 1).
7. **Poor results.** The graph's reason for the mode has a role follow up on poor results; no source says what counts as poor or what the follow-up is. A complaint has its own journey (`bss:journey/service-complaint-resolution`).
8. **What the Service demand analyst's review afterwards covers**, and what happens to a result the review finds wrong, is not recorded.
9. **Personal data** in answers (see above), how long answers are kept (the retention schedule reaches everything Durion holds; no period is recorded), and whether privacy or employment law limits what may be collected: no source in the RAG. United States (federal and the states involved, which are not listed) first, then Canada.
10. **How often and what teams are asked**, and whether this journey asks afresh, are not defined; neither is the period a "scheduled review" covers.
11. **Service level performance reporting** (`bss:capability/service-level-performance-reporting`) and **Team usage reporting** have no catalog entry, so "alongside" has nothing written to stand beside yet.
12. **Role question, parked:** who holds the Service demand analyst role is a role question for the Management domain map's open questions.
