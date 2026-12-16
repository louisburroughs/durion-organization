---
id: bss:catalog/contract/team-coaching
status: accepted
steward: bss:role/self-management-coach
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/team-coaching
graph_nodes: [bss:capability/team-coaching]
sources: [bss:catalog/capability/team-coaching, bss:catalog/specification/team-coaching, bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall, bss:catalog/contract/new-member-onboarding, bss:catalog/contract/service-request-intake, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 2), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 4), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 6), ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 16)]
---

# Team coaching: capability contract

Promises a team that asks for it coaching, by a person, on working without managers; and promises every team that the coaching decides nothing for it, that what is said stays behind the confidentiality wall, and that coaching is never a condition of anything. It sits in Team & individual coaching. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Request for team coaching | That a team wants to be coached on working without managers | The team; routed through Service catalog & service levels (context map, section 1). In `bss:journey/new-member-onboarding`: Membership & hiring (Business Support Team), `bss:role/bss-membership-coordinator`; context-map row "Team & individual coaching \| Membership & hiring \| coaching for a new member, on request" (section 1), with no cross-domain contract yet (open question 1) | no. What intake may record of it is open (open question 4) | always |
| What the team says in coaching | What members say about how the team works | The team's members; it stays in the engagement, in Team & individual coaching | yes | always |
| That a new member is being introduced | That the coaching is asked for as a new member joins | Membership & hiring (Business Support Team), which holds it | yes | when the coaching is part of an onboarding |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The coaching | The coaching sessions themselves | The team that asked | no |
| *Proposed.* Session plan and materials | What the coach prepared for the sessions, with the help of AI | The team that asked; held in Team & individual coaching | Open: whether it draws on what the team said (open question 5) |
| *Proposed.* That the coaching was given | A fact about the engagement, never anything said | The team that asked; held in Team & individual coaching | yes: it is about a named team's members |
| That the help has ended | That Business Support's help with the request has ended, so that the record of the request closes (steward survey, Coaching & Advice 4) | The team that asked | no |

The team's ways of working are **not** an output of this capability. They are the team's.

## Preconditions

1. A team has asked for team coaching (scenario "A team that asks is coached and builds its own ways of working"; entry, "Starts when").
2. The request has been routed to Team & individual coaching (context map, section 1, "Coaching is requested like any other service"; made true by `bss:capability/service-request-intake`). Open: what the routed request may record (open question 4).

## Guarantees

1. The team is coached on working without managers, and the ways of working are those the team builds itself (scenario "A team that asks is coached and builds its own ways of working").
2. The coach decides no way of working for the team, *Proposed:* and AI decides nothing for the team or for the coach (scenarios "A team that asks is coached and builds its own ways of working" and "A person coaches and AI only helps to prepare").
3. Nothing that was said is passed on outside the coaching; only anonymised patterns and, on escalation, the list of steps already taken cross the confidentiality wall (scenario "What is said in coaching stays behind the confidentiality wall"; steward survey, Coaching & Advice 2).
4. Coaching is never a condition: where a team has not asked, nothing waits for coaching and no approval from Team & individual coaching is needed; coaching is offered on request and not built into every new member's introduction (scenario "A new member is introduced to the team's ways of working without coaching being a condition"; Business Support steward survey, Team Management 16).
5. *Proposed.* The coaching itself is given by a person; AI only helps to prepare sessions and materials (scenario "A person coaches and AI only helps to prepare").
6. The Business Support Team's own coaching proceeds, given by a Coaching & Advice member who is not party to the matter, or by an outside coach the team buys within its limits (scenario "The Business Support Team is coached by a member who is not party to the matter"; steward survey, Coaching & Advice 6).
7. Business Support reports to the team when its help ends, and records no outcome (scenario "Business Support reports when its help ends"; steward survey, Coaching & Advice 4).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| No team has asked for coaching | `bss.not-ready.team-coaching-not-requested` | Nobody is coached; whatever the team is doing goes on | The team asks, or carries on without coaching |
| *Proposed.* The coach, or AI, is asked to decide a way of working for the team | `bss.declined.ways-of-working-stay-with-team` | Nothing is decided for the team | The team decides itself |
| Somebody outside the coaching asks what was said | `bss.not-permitted.coaching-content-behind-confidentiality-wall` | Nothing said is passed on | On escalation, asks for the steps already taken (`bss:capability/escalation-process-history`) |
| *Proposed.* It must be known what may be kept of a coaching engagement beyond that it was given and that help has ended | `bss.undecided.team-coaching-engagement-end` | Nothing said is recorded as an outcome | Raises the open question (open question 3) |
| *Proposed.* Something the team said is to be given to AI to prepare a session | `bss.undecided.coaching-content-given-to-ai` | Nothing said is given to AI | Raises the open question (open question 5) |
| *Proposed.* The request is to be recorded at intake as a request for a confidential service | `bss.undecided.confidential-request-record` (exists) | As that code states | Raises the open question |
| *Proposed.* The team withdraws or changes its request | `bss.undecided.service-request-withdrawn-or-changed` (exists) | As that code states | Raises the open question |

## Rules enforced

- `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`: guarantee 3; error `bss.not-permitted.coaching-content-behind-confidentiality-wall`.
- Context-map design principle 2, "Enable, don't gate" (context map; `CLAUDE.md`, context-map design rules): guarantee 4. Not a catalog entry of its own.
- Domain map, Team & individual coaching, "helping them build their own sustainable solutions": guarantees 1 and 2; error `bss.declined.ways-of-working-stay-with-team`. Not a catalog entry of its own; the error's name is *Proposed* shape.
- Steward survey, Coaching & Advice 4 and 6: guarantees 6 and 7.

## Related capabilities

Edges to capabilities of `bss:journey/new-member-onboarding` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/team-coaching` | parallel_with | `bss:capability/new-member-onboarding` | Both are in stage 2, "Introduction to the team's ways of working" (journey map); neither produces a precondition of the other (guarantee 4; the onboarding contract has no precondition on coaching) |
| `bss:capability/team-coaching` | parallel_with | `bss:capability/onboarding-and-feedback-materials` | Both are in stage 2; the context map links the two subdomains both ways ("people-practice coaching": "People-practice training and coaching reinforce each other") |

No edge to the capabilities of stages 1, 3, 4 or 5 is reported: only the order of the stages links them.

## Links

- Capability entry: [`../capabilities/team-coaching.md`](../capabilities/team-coaching.md)
- Specification: [`../specifications/team-coaching.feature`](../specifications/team-coaching.feature)
- Rules: [`../policies/coaching-content-stays-behind-confidentiality-wall.md`](../policies/coaching-content-stays-behind-confidentiality-wall.md)
- Decisions: Business Support domain map, Decisions from review, "What is shared on escalation?", "Does Business Support act as a neutral go-between (a mediator) inside a team?" and "Where does one of the team's own hiring decisions go when the team cannot reach consensus on it?" (for the parked point only).
- Cross-domain contracts it relies on: none exists, and none was written. The row "Team & individual coaching | Membership & hiring | coaching for a new member, on request" has no cross-domain contract yet. The rows "Team & individual coaching | coaching | Two-way" to Product Teams and to the Technical Team are not used by this journey; their contract waits for a journey that crosses them.

## Open questions

1. The context map now has the row "Team & individual coaching | Membership & hiring | coaching for a new member, on request" (section 1); no cross-domain contract is written for it (entry, open question 1). Who coaches the team's own members is settled (steward survey, Coaching & Advice 6).
2. Closed (Business Support steward survey, Team Management 16): coaching is offered on request, not built into every introduction (entry, open question 2).
3. What is kept of an engagement; Business Support reports when help ends (entry, open question 3).
4. What intake, service usage and usage reports may record of a request for a confidential service (entry, open question 4).
5. What AI may be given of what the team says (entry, open question 5; policy, open question 4).
6. Closed (steward survey, Coaching & Advice 2): no outcome crosses the wall.
7. The other journeys that use this capability are not covered where they differ (entry, open question 6).
