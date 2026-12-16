---
id: bss:catalog/contract/individual-management-coaching
status: accepted
steward: bss:role/self-management-coach
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/individual-management-coaching
graph_nodes: [bss:capability/individual-management-coaching]
sources: [bss:catalog/capability/individual-management-coaching, bss:catalog/specification/individual-management-coaching, bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall, bss:catalog/contract/team-coaching, bss:catalog/contract/quarterly-tmlu-review-facilitation, pt:catalog/contract/tmlu-review, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/product-team/domain-models/context-map.md, ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 2), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 3), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 4)]
---

# Individual management coaching: capability contract

Promises a colleague who asks for it coaching, by a person, on self-management; and promises every colleague and team that the coaching decides nothing for the colleague, that what is said stays behind the confidentiality wall and inside Team & individual coaching, and that coaching is never a condition of anything. It sits in Team & individual coaching. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Request for individual coaching | That a colleague wants coaching on self-management; only the colleague's own request (steward survey, Coaching & Advice 3) | The colleague, a member of a Product Team (Responsibilities & TMLUs, Product Team, by the context-map row "coaching"), through Service request intake (steward survey, Coaching & Advice 4); no graph role stands for the colleague | yes: it shows that a named colleague asked for coaching | always |
| What the colleague says in coaching | What the colleague brings: the need, the situation, the ideas tried | The colleague; it stays in the engagement, in Team & individual coaching | yes | always |

Nothing from the TMLU review is an input. What the review showed reaches the coach only if the colleague brings it to the coaching.

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The coaching | The coaching sessions themselves | The colleague who asked | no |
| *Proposed.* Session plan and practice material | What the coach prepared, with the help of AI | The colleague who asked; held in Team & individual coaching | Open: whether it draws on what the colleague said (open question 5) |
| That the coaching was given | A fact about the engagement, never anything said | The colleague; held in Team & individual coaching. The team is not told (steward survey, Coaching & Advice 2) | yes |
| That the help has ended | That Business Support's help with the request has ended, so that the record of the request closes (steward survey, Coaching & Advice 4) | The colleague | yes |

The colleague's solutions are **not** an output of this capability. They are the colleague's.

## Preconditions

1. A colleague has asked, on their own behalf, for coaching on self-management (scenarios "A member who asks is coached and builds their own solution" and "The team may suggest coaching but only the member starts it"; steward survey, Coaching & Advice 3).
2. The request has reached Team & individual coaching through Service request intake (context map, section 1, "Coaching is requested like any other service"; steward survey, Coaching & Advice 4). Open: what intake may record (open question 1).

## Guarantees

1. The colleague is coached on self-management, and the solution is the one the colleague builds (scenario "A member who asks is coached and builds their own solution").
2. The coach decides no solution for the colleague; *Proposed:* nor does AI (scenarios "A member who asks is coached and builds their own solution" and "A person coaches and AI only helps to prepare").
3. Nothing that was said, and not that the colleague is being coached, is passed on outside the coaching, the colleague's own team included; only anonymised patterns and, on escalation, the list of steps already taken cross the confidentiality wall (scenarios "What is said in coaching stays behind the confidentiality wall" and "The team is not told that a member is being coached"; steward survey, Coaching & Advice 2).
4. Nothing of a TMLU review is taken in from TMLU facilitation, and nothing said in coaching goes to TMLU facilitation or into the team's TMLU records (scenario "Nothing of the review is handed to the coach, and nothing of the coaching to the review").
5. Coaching is never a condition: where the colleague has not asked, nothing waits for coaching and no approval from Team & individual coaching is needed (scenario "Coaching is not a condition of a review").
6. *Proposed.* The coaching conversation is held by a person; AI only helps to prepare sessions and practice material (scenario "A person coaches and AI only helps to prepare").
7. Coaching starts only on the colleague's own request; a request by the team or its TMLU steward on the colleague's behalf starts nothing (scenario "The team may suggest coaching but only the member starts it"; steward survey, Coaching & Advice 3).
8. Business Support reports to the colleague when its help ends, and records no outcome (scenario "Business Support reports when its help ends"; steward survey, Coaching & Advice 4).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| No colleague has asked for coaching | `bss.not-ready.individual-coaching-not-requested` | Nobody is coached; whatever the team is doing goes on | The colleague asks, or carries on without coaching |
| The coach, or AI, is asked to decide a solution for the colleague | `bss.declined.solutions-stay-with-colleague` | Nothing is decided for the colleague | The colleague decides |
| Somebody outside the coaching, the colleague's team included, asks what was said | `bss.not-permitted.coaching-content-behind-confidentiality-wall` (exists) | Nothing said is passed on | On escalation, asks for the steps already taken (`bss:capability/escalation-process-history`) |
| Something of a TMLU review is to be passed to the coach by TMLU facilitation, or something of the coaching to TMLU facilitation | `bss.not-permitted.engagement-notes-stay-in-subdomain` | Nothing crosses between the two subdomains | The colleague brings to coaching what they choose |
| The team, or its TMLU steward, asks for coaching on a member's behalf | `bss.not-ready.individual-coaching-not-requested` (exists) | No coaching starts on that request (steward survey, Coaching & Advice 3) | The team may suggest coaching to the member; the member may ask |
| The team, or the TMLU steward, asks whether the member is being coached | `bss.not-permitted.coaching-content-behind-confidentiality-wall` (exists) | Nothing is told (steward survey, Coaching & Advice 2) | The member may tell the team themselves |
| *Proposed.* It must be known what may be kept of an engagement beyond that it took place and that help has ended | `bss.undecided.individual-coaching-engagement-end` | Nothing said is recorded as an outcome | Raises the open question (open question 3) |
| *Proposed.* Something the colleague said is to be given to AI to prepare a session | `bss.undecided.coaching-content-given-to-ai` (exists) | Nothing said is given to AI | Raises the open question (open question 5) |
| *Proposed.* The request is to be recorded at intake as a request for a confidential service | `bss.undecided.confidential-request-record` (exists) | As that code states | Raises the open question |
| *Proposed.* The colleague withdraws or changes the request | `bss.undecided.service-request-withdrawn-or-changed` (exists) | As that code states | Raises the open question |

A need that exceeds in-house coaching, or a conduct or wage concern raised in coaching, is not an error of this capability: each has its own candidate capability (`bss:capability/external-coach-engagement`, `bss:capability/complaint-route-signposting`).

## Rules enforced

- `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`: guarantees 3 and 4; errors `bss.not-permitted.coaching-content-behind-confidentiality-wall` and `bss.not-permitted.engagement-notes-stay-in-subdomain` (context map, section 2, "Engagement and case notes stay inside each subdomain").
- Steward survey, Coaching & Advice 3 and 4: guarantees 7 and 8.
- Context-map design principle 2, "Enable, don't gate": guarantee 5. Not a catalog entry of its own.
- Domain map, Team & individual coaching, "helping them build their own sustainable solutions": guarantees 1 and 2; error `bss.declined.solutions-stay-with-colleague`. Not a catalog entry of its own; the error's name is *Proposed* shape.

## Related capabilities

Edges to capabilities of `bss:journey/quarterly-tmlu-review` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/individual-management-coaching` | parallel_with | `bss:capability/team-coaching` | Both are in stage 4, "Coaching where the review shows a self-management need"; each starts on its own request and neither produces a precondition of the other |
| `bss:capability/quarterly-tmlu-review-facilitation` | precedes | `bss:capability/individual-management-coaching` | Stage 2 before stage 4. Mere order: nothing of the review is an input here (guarantee 4) |
| `pt:capability/tmlu-review` | precedes | `bss:capability/individual-management-coaching` | Stage 2 before stage 4; the stage's name says the review shows the need. Mere order: coaching needs the colleague's own request, and the review's result is not an input |

No edge to `pt:capability/tmlu-record-keeping` (stage 5): nothing of the coaching goes into the team's records (guarantee 4).

## Links

- Capability entry: [`../capabilities/individual-management-coaching.md`](../capabilities/individual-management-coaching.md)
- Specification: [`../specifications/individual-management-coaching.feature`](../specifications/individual-management-coaching.feature)
- Rules: [`../policies/coaching-content-stays-behind-confidentiality-wall.md`](../policies/coaching-content-stays-behind-confidentiality-wall.md)
- Decisions: Business Support domain map, Decisions from review, "What is shared on escalation?" and "Does Business Support act as a neutral go-between (a mediator) inside a team?".
- Cross-domain contracts it relies on: [`team-individual-coaching-to-responsibilities-tmlus-coaching.md`](team-individual-coaching-to-responsibilities-tmlus-coaching.md) (written with this contract) realizes the row "coaching" to a Product Team. The row "Team & individual coaching | coaching | Two-way" to the Technical Team is not used by this journey.

## Open questions

1. What intake may record of an individual's request; the route is Service request intake (entry, open question 1).
2. Closed (steward survey, Coaching & Advice 3): only the member starts coaching.
3. What is kept of an engagement; Business Support reports when help ends (entry, open question 3).
4. Closed (steward survey, Coaching & Advice 2): the team is not told.
5. What AI may be given of what the colleague says (entry, open question 5).
6. Other journeys and teams are not covered where they differ (entry, open question 6).
7. Limits in law to a coach's confidentiality (entry, open question 7).
