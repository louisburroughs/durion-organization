---
id: bss:catalog/capability/team-coaching
status: accepted
steward: bss:role/self-management-coach
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/team-coaching]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/business-support/domain-models/journey-map.md, bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall, ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 2), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 4), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 6), ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 16)]
---

# Team coaching

Coaches a whole team on working without managers, helping it build its own sustainable ways of working.

## Where it sits

Team & individual coaching, in the Coaching & Advice domain of the Business Support Team. (A subdomain says where the responsibility lives; it does not act.)

## Roles

- Accountable: `bss:role/self-management-coach`.
- Contributing: `bss:role/consensus-facilitator` ("Coaching on the team's consensus practice alongside facilitated decisions"); `bss:role/tmlu-facilitator` ("Coaching on how commitments and responsibilities work without managers").

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **AI-assisted**, **in-house**. "A person must read the team's dynamics and hold its trust; AI helps prepare sessions and materials."

## Starts when

A team asks for coaching. Coaching is "requested like any other service" (context map, section 1, "Service catalog & service levels | Team & individual coaching | coaching and conflict coaching services").

In `bss:journey/new-member-onboarding` that is stage 2, "Introduction to the team's ways of working", where the team coached is the Business Support Team itself (the graph relates this capability to `bss:domain/team-management` as "recipient of coaching on self-management"). The coaching proceeds: it is given by a Coaching & Advice member who is not party to the matter, or by an outside coach the team buys within its limits (steward survey, Coaching & Advice 6). Whether the team asks for coaching each time a member joins is not recorded (open question 2).

## Ends when

Business Support reports to the team when its help ends, so that the record of the request closes (steward survey, Coaching & Advice 4). What else is kept is Open (open question 3). The ways of working are the team's own: the domain map has coaching "helping them build their own sustainable solutions".

## Exceptions

- The team does not ask: there is no coaching, and nothing waits for it. Coaching is a service, never a condition of onboarding or of anything else (context map, design principle 2; `bss:catalog/contract/new-member-onboarding` has no precondition on coaching).
- The coach is asked to decide a way of working for the team: declined. The team builds its own solutions (domain map, Team & individual coaching; context map, section 2, "Business Support supports the process only").
- Somebody outside the engagement asks what was said: not permitted (`bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`). Anonymised patterns are a separate candidate capability (`bss:capability/anonymised-pattern-sharing`); the steps already taken, on escalation, are `bss:capability/escalation-process-history`.
- The matter is a disagreement between people: that is Conflict coaching & advice, another subdomain. Business Support is never a neutral go-between within a team (domain map, Decisions from review).
- A conduct or wage concern is raised in coaching: the graph has a separate candidate capability (`bss:capability/complaint-route-signposting`); this entry states nothing about it.
- The need exceeds in-house coaching: the graph has a separate candidate capability (`bss:capability/external-coach-engagement`).

## Rules it depends on

- [`../policies/coaching-content-stays-behind-confidentiality-wall.md`](../policies/coaching-content-stays-behind-confidentiality-wall.md) (`bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`).
- Context-map design principle 2, "Enable, don't gate" (`ontologies/business-support/domain-models/context-map.md`). Not a catalog entry of its own.

## Used by

- `bss:journey/new-member-onboarding`, stage 2, "Introduction to the team's ways of working"
- `bss:journey/team-coaching-engagement`, stages 2, 3 and 5
- `bss:journey/new-team-self-management-start`, stages 1 and 6
- `bss:journey/quarterly-tmlu-review`, stage 4
- `bss:journey/onboarding-feedback-training`, stage 4
- `pt:journey/team-process-improvement`, stage 1
- `pt:journey/member-removal`, stage 1
- `pt:journey/member-disagreement-resolution`, stage 2
- `tech:journey/mentoring-and-skill-growth`, stage 3
- `tech:journey/mentor-development`, stage 2

This entry, its specification and its contract were written for the first of these. The others are not covered where they differ (open question 6).

## Specification

[`../specifications/team-coaching.feature`](../specifications/team-coaching.feature)

## Contract

[`../contracts/team-coaching.md`](../contracts/team-coaching.md) (draft). No cross-domain contract was written: in this journey the coaching goes to the Business Support Team's own Team Management, and the context-map row to Membership & hiring has no cross-domain contract yet (open question 1).

## Open questions

1. The context map now has the row "Team & individual coaching | Membership & hiring | coaching for a new member, on request" (section 1); no cross-domain contract is written for it. That the coach is a member of the team coached is settled: a Coaching & Advice member who is not party to the matter coaches, or the team buys an outside coach within its limits (steward survey, Coaching & Advice 6).
2. Closed (Business Support steward survey, Team Management 16): coaching is offered on request, not built into every new member's introduction. The journey's stage 2 still lists it; the scenarios follow the decision.
3. What is kept of a coaching engagement. Business Support reports when its help ends (steward survey, Coaching & Advice 4). The context map keeps engagement and case notes inside the subdomain; it does not say what they hold or for how long (the retention schedule reaches them; no period is recorded).
4. How a request for a confidential service is recorded at intake (`bss.undecided.confidential-request-record`), in service usage and in usage reports (existing undecided codes of Service Management).
5. What AI may be given of what the team says. The graph has AI helping to prepare sessions and materials; no source says what it may read, and no law on the point is in the RAG (US federal and the states involved, which are not listed; Canada).
6. Other uses: coaching before a member's removal (`pt:journey/member-removal`), in a disagreement (`pt:journey/member-disagreement-resolution`), of mentors in the Technical Team, and the kaizen and gemba walks (a separate responsibility of the same subdomain). None is covered here.
7. Whether coaching a new member individually (`bss:capability/individual-management-coaching`) rather than the whole team is what stage 2 of the journey needs. The journey names team coaching only.
