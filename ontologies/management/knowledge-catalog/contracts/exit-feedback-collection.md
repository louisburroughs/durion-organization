---
id: mgmt:catalog/contract/exit-feedback-collection
status: accepted
steward: mgmt:role/reward-and-retention-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/exit-feedback-collection
graph_nodes: [mgmt:capability/exit-feedback-collection]
sources:
  - mgmt:catalog/capability/exit-feedback-collection
  - mgmt:catalog/specification/exit-feedback-collection
  - mgmt:catalog/contract/offboarding
  - mgmt:catalog/invariant/only-management-ends-employment
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 4)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-047)
---

# Exit feedback collection: capability contract

Promises a person who leaves that only the reasons they give are recorded, that a person is available if they prefer to talk, and that what they said does not leave Human Resources; and promises retention work and Organizational well-being that the reasons gathered reach them, the second in aggregate. It states no law: the RAG holds no source.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The signal of a departure | That a person is leaving. Open: which further facts, and when it is given (entry, open questions 1 and 2) | Employment & separation (offboarding; Employment and separation officer); held there | yes | always |
| The reasons the person gives for leaving | What the person says about why they are leaving. Open: what may be asked and kept (entry, open question 3) | The person who leaves; held in Talent retention | yes | when the person gives them |
| *Proposed.* That the person prefers to talk to a person | A fact about how the person wishes to give reasons | The person who leaves | yes | when the person says so |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The exit feedback | The reasons the person gave, as recorded. *Proposed term.* | Talent retention (retention work; Reward and retention specialist); held there | yes |
| Exit feedback as an engagement signal | The reasons people gave for leaving, in aggregate, never for a group of fewer than 5 (guarantee 10) | Organizational well-being (Well-being and safety coordinator) | no, once aggregate |
| What the leaver's own team learns | Exit feedback in aggregate only, never for a group of fewer than 5 (steward survey Human Resources 4; guarantees 9 and 10); no context-map row carries it | *Proposed:* Open | Open |

## Preconditions

1. A departure of the person has been signalled from offboarding (`mgmt:capability/offboarding`; graph edge "signal of a departure during offboarding"; "No exit feedback is asked for without a departure"). In `mgmt:journey/voluntary-separation`: the member's team has passed the resignation or retirement on to Employment & separation (offboarding contract, guarantee 5).

## Guarantees

1. The reasons a person gives for leaving are recorded in Talent retention and are available to retention work ("The reasons a person gives for leaving are gathered and feed retention work"; graph description).
2. Only reasons the person gave are recorded; none is inferred or added ("Only the reasons a person gives are recorded"; graph description, "the reasons people give").
3. *Proposed.* A person who prefers to talk has a person in Human Resources available to take the reasons in conversation ("A person who prefers to talk has a person to talk to"; graph mode reason, candidate).
4. Exit feedback is passed to Organizational well-being as an engagement signal in aggregate ("Exit feedback reaches well-being as an aggregate signal"; graph edges; context map, engagement signals).
5. What one person said does not leave Human Resources (same scenario; Management domain map, "Personal data stays inside this domain").
6. No person is asked for reasons for leaving unless their departure has been signalled from offboarding; a team's removal of a member alone starts nothing here ("No exit feedback is asked for without a departure"; offboarding contract, guarantee 4).
7. Exit feedback is voluntary; a person who declines has nothing recorded as reasons and the departure goes on ("Exit feedback is voluntary"; steward survey Human Resources 4).
8. The person is asked before access is recovered ("Exit feedback is asked before access is recovered"; steward survey Human Resources 4; offboarding contract, guarantee 10).
9. Teams, the leaver's own included, receive exit feedback in aggregate only ("Teams receive exit feedback in aggregate only"; steward survey Human Resources 4).
10. No exit-feedback aggregate covers fewer than 5 people. Because few people leave in any one period, feedback is merged across periods or teams until a group reaches 5; a group that cannot reach 5 is withheld, and the reason is sent to Enterprise risk (P-15 applies to exit-feedback aggregates: fourth open register, mgmt4-047 (a), settled by consent; third open register, P-15).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Exit feedback is asked for about a person whose departure has not been signalled from offboarding | `mgmt.not-ready.departure-not-signalled-for-exit-feedback` | The person is not asked (guarantee 6) | Waits for the signal from offboarding; for a departure not established see `mgmt.not-ready.departure-not-established` |
| The person gives no reasons | `mgmt.declined.exit-feedback-not-given` | Nothing is recorded as the person's reasons (guarantees 2 and 7). Open: whether the person is asked again | Lets the departure go on (entry, open question 4) |
| *Proposed.* Exit feedback is read and none is recorded for the departure | `mgmt.not-found.exit-feedback-not-recorded` | Nothing is returned | Checks whether the person was asked |
| What one person said is asked for from outside Human Resources | `mgmt.not-permitted.individual-exit-feedback-requested` | Nothing about an individual is returned (guarantee 5) | Asks Organizational well-being for the aggregate signal. Open: what a team may learn |
| *Proposed.* What may be asked or kept, or what a person reviews afterwards, is needed | `mgmt.undecided.exit-feedback-limits-not-set` | Nothing is assumed | Stops and raises the open question (entry, open question 3) |
| *Proposed.* The person leaves by termination or in a collective separation, or has died | `mgmt.undecided.exit-feedback-for-other-departures` | The person is not asked on this contract | Stops and raises the open question (entry, open question 5) |
| An aggregate would still point to one person (fewer than 5 people, P-15) | `mgmt.not-permitted.fact-identifies-a-person` (existing; replaces `mgmt.undecided.exit-feedback-aggregation`, fourth open register, mgmt4-047) | Nothing is passed on that points to one person; the feedback is merged across periods or teams until the group reaches 5, or withheld with the reason sent to Enterprise risk (guarantees 5 and 10) | Works from the merged figure or the stated reason |
| The leaver's own team, or another team, asks for what one person said | `mgmt.not-permitted.individual-exit-feedback-requested` | Nothing about the person is passed to the team; an aggregate may be (guarantee 9) | Asks for the aggregate |
| *Proposed.* What the person says is a complaint about conduct or pay | `mgmt.undecided.complaint-raised-in-exit-feedback` | It is not treated as a complaint received, and is not passed on, on this contract alone | Stops and raises the open question (entry, open question 9) |

## Rules enforced

No catalog policy covers exit feedback. Recorded statements that show in this contract:

- "Personal data stays inside this domain" (Management domain map; no catalog entry): guarantee 5 and the error `mgmt.not-permitted.individual-exit-feedback-requested`.
- Aggregate signals, "never individual data" (Management domain map, Organizational well-being; no catalog entry): guarantee 4.
- `mgmt:catalog/invariant/only-management-ends-employment`: guarantee 6 (a team's removal is not a departure).
- `mgmt:catalog/policy/people-risk-reported-in-aggregate-only` (point 5, the P-15 threshold of 5; applied to exit-feedback aggregates by mgmt4-047): guarantee 10.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Exit feedback collection | requires | Offboarding (`mgmt:capability/offboarding`) | Precondition 1 holds only because offboarding signals the departure (graph edge "signal of a departure during offboarding"; journey stages 2 and 6). Offboarding's contract names no such output yet; see Open questions |
| Exit feedback collection | precedes | Employee record keeping (`mgmt:capability/employee-record-keeping`) | Order of `mgmt:journey/voluntary-separation` only (stages 6 and 7) |
| Exit feedback collection | precedes | Retention risk review (`mgmt:capability/retention-risk-review`) | Stage 2 before stage 4 of `mgmt:journey/engagement-and-retention-review` (Management journey map); order only, whether the review draws on exit feedback is open (open question 5) |
| Exit feedback collection | precedes | Access revocation (`bss:capability/access-revocation`) | Exit feedback is asked before access is recovered (Management steward survey, Human Resources 4) |

Human Resources 4 settled the order with access revocation (above). No edge is reported to the other capabilities of stage 5 (joiner and leaver setup, workplace asset register).

## Links

- Capability entry: [`../capabilities/exit-feedback-collection.md`](../capabilities/exit-feedback-collection.md)
- Specification: [`../specifications/exit-feedback-collection.feature`](../specifications/exit-feedback-collection.feature)
- Rules: [`../invariants/only-management-ends-employment.md`](../invariants/only-management-ends-employment.md)
- Decisions: Management domain map, Decisions from review, "Where is a team member's resignation handled?" (does not name exit feedback); Human Resources, "Personal data stays inside this domain"
- Cross-domain contracts it relies on: none. Every hand-over in this contract stays inside Human Resources (shared kernel; the context-map row "Engagement signals" joins two subdomains of one domain). No context-map row carries anything from Talent retention to a team.

## Open questions

1. Exit feedback is beside offboarding and asked before access is recovered (steward survey Human Resources 4; offboarding contract, guarantee 10). Offboarding's contract still has no explicit output that signals a departure to Talent retention; the `requires` edge rests on the graph.
2. Guarantee 3 rests on the graph's candidate mode reason, not on a decision.
3. Which role is "a person available" in guarantee 3: a role question, parked.
4. The Technical Team's journey `tech:journey/departure-during-development` uses this capability at "Learning from the departure"; teams receive aggregates only (guarantee 9), and no context-map row carries the aggregate to a team.
5. What retention work takes from the feedback: no catalog entry for Retention risk review exists, and Pay and reward decisions names no such input.
