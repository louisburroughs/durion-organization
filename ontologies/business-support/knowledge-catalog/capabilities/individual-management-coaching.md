---
id: bss:catalog/capability/individual-management-coaching
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [bss:capability/individual-management-coaching]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/business-support/domain-models/journey-map.md, ontologies/product-team/domain-models/context-map.md, bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall, bss:catalog/capability/team-coaching, pt:catalog/contract/tmlu-review, mgmt:rag/organizational-operating-model]
---

# Individual management coaching

Coaches a colleague on self-management so they build their own sustainable solutions.

## Where it sits

Team & individual coaching, in the Coaching & Advice domain of the Business Support Team. (A subdomain says where the responsibility lives; it does not act.) The graph relates the capability to Service catalog & service levels for "publication of coaching as a requestable service".

## Roles

Candidates from the graph; none is agreed.

- Accountable: `bss:role/self-management-coach`.
- Contributing: none recorded on the capability. No graph role stands for the colleague who is coached.

## How it is done

Candidate, from the graph: **AI-assisted**, **in-house**. "Coaching rests on trust and confidentiality with a person; AI helps only with preparation and practice material, not the conversation."

## Starts when

A colleague asks for coaching on self-management. Coaching is "requested like any other service" (context map, section 1, "Service catalog & service levels | Team & individual coaching | coaching and conflict coaching services"); for a Product Team the row is "Team & individual coaching | coaching | Two-way" (Business Support context map, section 4), "Responsibilities & TMLUs | coaching | Two-way" in the Product Team's map.

In `bss:journey/quarterly-tmlu-review` that is stage 4, "Coaching where the review shows a self-management need". Who asks there, the member or the team on the member's behalf, is not recorded (open question 2); the scenarios cover a member who asks.

## Ends when

Open (open question 3). The journey *Coaching a colleague on self-management* ends when "the colleague has their own working solution and the coaching engagement is closed, with its content kept confidential"; no source says who says so, or what is kept. The solutions are the colleague's (domain map: "helping them build their own sustainable solutions").

## Exceptions

- The colleague does not ask: there is no coaching, and nothing waits for it. Coaching is a service, never a condition of a review or of anything else (context map, design principle 2; `pt:catalog/contract/tmlu-review`: "Facilitation or coaching that is not asked for, or not available, is not an error").
- The coach, or AI, is asked to decide a solution for the colleague: declined. The colleague builds their own (domain map, Team & individual coaching).
- Somebody outside the engagement, the colleague's team included, asks what was said: not permitted (`bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`). On escalation the Management Team learns only the steps already taken (`bss:capability/escalation-process-history`).
- What was said in a TMLU review is to be passed to the coach by TMLU facilitation, or what is said in coaching to TMLU facilitation: not permitted. Engagement and case notes stay inside each subdomain (context map, section 2).
- Whether the team may be told that the member is being coached at all: open (open question 4).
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

1. How an individual's request arrives: through Service request intake or directly to the coach, to protect confidentiality (gap on `bss:journey/individual-coaching-engagement`, stage 1), and what intake may record of it (`bss.undecided.confidential-request-record`).
2. In the quarterly review, who asks for coaching when the review shows a member's self-management need: only the member, or the team on the member's behalf. If the team may ask, whether the member must agree. No source says; the answer changes who may start this capability.
3. When an engagement ends, who says so, and what Team & individual coaching may keep of it (context map, section 2: engagement and case notes stay in the subdomain; no period is recorded).
4. Whether the fact that a member is being coached may be told to the member's team, for example to the TMLU steward who saw the need in the review. "Agreed outcomes" may cross the wall; what they are is not defined (policy, open question 1).
5. What AI may be given of what the colleague says to prepare practice material (`bss.undecided.coaching-content-given-to-ai`). No law on the point is in the RAG (US federal and the states involved, which are not listed; Canada).
6. Other uses: individual coaching of Technical Team members in placement and mentoring journeys (a different context-map row, "Team & individual coaching | coaching | Two-way" to the Technical Team), of Management Team members (no coaching row) and of Business Support Team members (coach and colleague in one team).
7. Whether a coach's duties of confidentiality have limits in law (for example a reporting duty), US federal and the states involved (not listed), and Canada. Not researched; the gap is already recorded on `bss:journey/complaint-signposting`, stage 3.
