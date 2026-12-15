---
id: bss:catalog/capability/individual-management-coaching
status: accepted
steward: bss:role/self-management-coach
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/individual-management-coaching]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/business-support/domain-models/journey-map.md, ontologies/product-team/domain-models/context-map.md, bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall, bss:catalog/capability/team-coaching, pt:catalog/contract/tmlu-review, mgmt:rag/organizational-operating-model, ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 2), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 3), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 4)]
---

# Individual management coaching

Coaches a colleague on self-management so they build their own sustainable solutions.

## Where it sits

Team & individual coaching, in the Coaching & Advice domain of the Business Support Team. (A subdomain says where the responsibility lives; it does not act.) The graph relates the capability to Service catalog & service levels for "publication of coaching as a requestable service".

## Roles

- Accountable: `bss:role/self-management-coach`.
- Contributing: none recorded on the capability. No graph role stands for the colleague who is coached.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **AI-assisted**, **in-house**. "Coaching rests on trust and confidentiality with a person; AI helps only with preparation and practice material, not the conversation."

## Starts when

A colleague asks for coaching on self-management. Coaching is "requested like any other service" (context map, section 1, "Service catalog & service levels | Team & individual coaching | coaching and conflict coaching services"); for a Product Team the row is "Team & individual coaching | coaching | Two-way" (Business Support context map, section 4), "Responsibilities & TMLUs | coaching | Two-way" in the Product Team's map.

In `bss:journey/quarterly-tmlu-review` that is stage 4, "Coaching where the review shows a self-management need". Individual coaching starts only on the member's own request; the team or its TMLU steward may only suggest it (steward survey, Coaching & Advice 3). The request reaches Business Support through Service request intake as a catalog service (steward survey, Coaching & Advice 4).

## Ends when

The journey *Coaching a colleague on self-management* ends when "the colleague has their own working solution and the coaching engagement is closed, with its content kept confidential". Business Support reports to the colleague when its help ends, so that the record of the request closes (steward survey, Coaching & Advice 4). What else is kept is Open (open question 3). The solutions are the colleague's (domain map: "helping them build their own sustainable solutions").

## Exceptions

- The colleague does not ask: there is no coaching, and nothing waits for it. Coaching is a service, never a condition of a review or of anything else (context map, design principle 2; `pt:catalog/contract/tmlu-review`: "Facilitation or coaching that is not asked for, or not available, is not an error").
- The coach, or AI, is asked to decide a solution for the colleague: declined. The colleague builds their own (domain map, Team & individual coaching).
- Somebody outside the engagement, the colleague's team included, asks what was said: not permitted (`bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`). On escalation the Management Team learns only the steps already taken (`bss:capability/escalation-process-history`).
- What was said in a TMLU review is to be passed to the coach by TMLU facilitation, or what is said in coaching to TMLU facilitation: not permitted. Engagement and case notes stay inside each subdomain (context map, section 2).
- The team, or its TMLU steward, asks for coaching on the member's behalf: no coaching starts on that request; the team may suggest coaching to the member, and the member may ask (steward survey, Coaching & Advice 3).
- The team, or its TMLU steward, asks whether the member is being coached: not told. The member may tell the team themselves (steward survey, Coaching & Advice 2).
- The matter is a disagreement between people: that is Conflict coaching & advice. A commitment that is not being met follows `bss:journey/unfulfilled-commitment-resolution`.
- A conduct or wage concern is raised in coaching: a separate candidate capability (`bss:capability/complaint-route-signposting`); this entry states nothing about it.
- The need exceeds in-house coaching: a separate candidate capability (`bss:capability/external-coach-engagement`).

## Rules it depends on

- [`../policies/coaching-content-stays-behind-confidentiality-wall.md`](../policies/coaching-content-stays-behind-confidentiality-wall.md) (`bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`).
- Context-map design principle 2, "Enable, don't gate", and section 2, "Engagement and case notes stay inside each subdomain". Not catalog entries of their own.

No new rule is written for this capability.

## Used by

- `bss:journey/quarterly-tmlu-review`, stage 4, "Coaching where the review shows a self-management need"
- `bss:journey/individual-coaching-engagement`, stages 2, 3 and 6
- `pt:journey/tmlu-review`, stage 2
- `tech:journey/developing-employee-placement`, stage 5
- `tech:journey/mentoring-and-skill-growth`, stage 3
- `tech:journey/unselected-ready-member`, stage 4

This entry, its specification and its contract were written for the first of these, for a member of a Product Team. The others are not covered where they differ (open question 6).

## Specification

[`../specifications/individual-management-coaching.feature`](../specifications/individual-management-coaching.feature)

## Contract

[`../contracts/individual-management-coaching.md`](../contracts/individual-management-coaching.md) (draft). The link to the Product Team is in [`../contracts/team-individual-coaching-to-responsibilities-tmlus-coaching.md`](../contracts/team-individual-coaching-to-responsibilities-tmlus-coaching.md) (draft).

## Open questions

1. Partly closed (steward survey, Coaching & Advice 4): an individual's request arrives through Service request intake. What intake may record of it is still open (`bss.undecided.confidential-request-record`).
2. Closed (steward survey, Coaching & Advice 3): only the member starts individual coaching; the team or its TMLU steward may suggest it.
3. Partly closed (steward survey, Coaching & Advice 4): Business Support reports when its help ends. What Team & individual coaching may keep of an engagement, and for how long, is not recorded (context map, section 2).
4. Closed (steward survey, Coaching & Advice 2): the team is not told that a member is being coached; the member may tell it.
5. What AI may be given of what the colleague says to prepare practice material (`bss.undecided.coaching-content-given-to-ai`). No law on the point is in the RAG (US federal and the states involved, which are not listed; Canada).
6. Other uses: individual coaching of Technical Team members in placement and mentoring journeys (a different context-map row, "Team & individual coaching | coaching | Two-way" to the Technical Team), of Management Team members (no coaching row) and of Business Support Team members (coach and colleague in one team).
7. Whether a coach's duties of confidentiality have limits in law (for example a reporting duty), US federal and the states involved (not listed), and Canada. Not researched; the gap is already recorded on `bss:journey/complaint-signposting`, stage 3.
