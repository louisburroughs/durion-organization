---
id: mgmt:catalog/contract/engagement-measurement
status: accepted
steward: mgmt:role/well-being-and-safety-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/engagement-measurement
graph_nodes: [mgmt:capability/engagement-measurement]
sources:
  - mgmt:catalog/capability/engagement-measurement
  - mgmt:catalog/specification/engagement-measurement
  - mgmt:catalog/contract/benefits-programme-design
  - mgmt:catalog/contract/well-being-programmes
  - mgmt:catalog/contract/exit-feedback-collection
  - mgmt:catalog/contract/pay-and-reward-decisions
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 17)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-047)
---

# Engagement measurement: capability contract

Promises Talent retention and the work inside Organizational well-being that uses them (benefits programme design, well-being programmes) that engagement signals gathered across the workforce reach them, reviewed by a person afterwards; and promises every employee that what one person answered does not leave Human Resources. It states no law: the RAG holds no source.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| What calls for the measuring | That a benefits plan comes up for renewal or the people strategy calls for a change; an engagement survey or review point; a rise in departures; a well-being programme to be designed or reviewed | Well-being and safety coordinator (Organizational well-being); Reward and retention specialist (Talent retention) | no | always. Open: whether measuring also runs on a schedule of its own |
| Anonymous survey answers | What people answer in an anonymous survey, not tied to a person (steward survey Human Resources 17). Open: what is asked, of whom and how often (entry, open question 1) | The workforce; held in Organizational well-being | no, being anonymous | when a survey is run |
| Patterns from coaching | Patterns, after a privacy check (steward survey Human Resources 17) | Team & individual coaching (Business Support, Coaching & Advice); no context-map row names it | no | when available |
| *Proposed.* Exit feedback as an engagement signal | The reasons people gave for leaving, in aggregate | Exit feedback collection (Talent retention) | no, once aggregate | when exit feedback has been passed on (exit feedback contract, guarantee 4) |
| Take-up and effect of well-being programmes | Facts in aggregate about how a programme or support is used | Well-being programmes (Organizational well-being) | no | when a programme is reviewed (`mgmt:journey/well-being-programme-cycle`, stage 5) |
| *Proposed.* Take-up of the benefit plans on offer | Facts in aggregate about how the plans are used. Open: whether this is an engagement signal or a separate input to benefits programme design (entry, open question 10) | Benefits administration (Payroll & benefits) | no | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Engagement signals | Engagement signals (Management glossary), from anonymous surveys | Organizational well-being; held there. The Well-being and safety coordinator reviews them afterwards | no |
| Engagement signals shared with retention | Engagement signals in aggregate only (steward survey Human Resources 17) | Talent retention (Reward and retention specialist) | no |
| Engagement signals for benefits advisers | Aggregates only (steward survey Human Resources 17) | Benefits advisers (no context-map row names them) | no |
| Engagement signals for the review of the benefits programme | Engagement signals in aggregate | Benefits programme design (Organizational well-being) | no. Open where a group is small (entry, open question 4) |
| Engagement signals for a well-being programme | Engagement signals in aggregate | Well-being programmes (Organizational well-being) | no. Open where a group is small |
| *Proposed.* What a team learns about itself | Open (entry, open question 9); no context-map row | Open | Open |

## Preconditions

1. *Proposed.* The privacy limits within which signals are gathered are set (graph mode reason, "within set privacy limits"; candidate). Open: nothing records them or says where they are set (entry, open questions 1 and 2).
2. For signals to be shared or read: engagement signals have been gathered ("Engagement signals are gathered and shared with retention").

## Guarantees

1. Engagement signals gathered across the workforce are held in Organizational well-being and shared with Talent retention ("Engagement signals are gathered and shared with retention"; graph description; context map, engagement signals).
2. *Proposed.* A person holding the accountable role reviews the results afterwards ("The results are reviewed by a person afterwards"; graph mode reason, candidate).
3. Benefits programme design receives engagement signals in aggregate, with nothing about one person ("The review of the benefits programme uses engagement signals in aggregate"; benefits programme design contract, Inputs).
4. What one person answered or showed does not leave Human Resources ("What one person answered does not leave Human Resources"; Management domain map, "Personal data stays inside this domain").
5. *Proposed.* Nothing is gathered outside the set privacy limits (graph mode reason, candidate; no scenario, because the limits are not recorded).
6. Engagement is gathered by anonymous surveys, and signals leave the gathering in aggregate only, to Talent retention as to anyone else; benefits advisers receive aggregates only ("Engagement signals come from anonymous surveys and are shared in aggregate only"; steward survey Human Resources 17).
7. Patterns from coaching are taken in only after a privacy check ("Coaching patterns arrive only after a privacy check"; steward survey Human Resources 17).
8. No engagement aggregate covers a group of fewer than 5 people. A smaller group is merged with another group or withheld, and the reason is sent to Enterprise risk (P-15 applies to engagement aggregates: fourth open register, mgmt4-047 (a), settled by consent; third open register, P-15; Q-044).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* Signals are to be gathered and what the anonymous survey asks, of whom or how often, is not decided | `mgmt.undecided.engagement-measurement-method` | Nothing is asked of anyone on this contract | Stops and raises the open question (entry, open question 1) |
| *Proposed.* The privacy limits the gathering runs within, or what a person reviews afterwards, are needed | `mgmt.undecided.engagement-privacy-limits-not-set` | Nothing is gathered without a person present (guarantee 5) | Stops and raises the open question (entry, open question 2) |
| *Proposed.* A person does not take part | `mgmt.undecided.engagement-participation` | Nothing is recorded as that person's answer. Open: whether the person is asked again | Stops and raises the open question (entry, open question 7) |
| *Proposed.* Engagement signals are asked for and none has been gathered | `mgmt.not-found.engagement-signals-not-gathered` | Nothing is returned as a signal | Asks for signals to be gathered. Open: how long a signal stays current |
| What one person answered or showed is asked for from outside Human Resources | `mgmt.not-permitted.individual-engagement-data-requested` | Nothing about an individual is returned (guarantee 4) | Asks for the signals in aggregate |
| A group is so small that an aggregate could show one person (fewer than 5 people, P-15) | `mgmt.not-permitted.fact-identifies-a-person` (existing; replaces `mgmt.undecided.engagement-signal-aggregation-level`, fourth open register, mgmt4-047) | No aggregate is returned for that group alone; it is merged with another group or withheld, with the reason sent to Enterprise risk (guarantees 3, 4 and 8) | Works from the merged figure or the stated reason |
| *Proposed.* A team, or a role in another team, asks for engagement signals about its own members | `mgmt.undecided.engagement-signals-to-a-team` | Nothing is passed to the team | Stops and raises the open question (entry, open question 9) |
| *Proposed.* A signal holds a complaint about conduct or pay, or a health and safety report | `mgmt.undecided.complaint-raised-in-engagement-signal` | It is not treated as a complaint or report received, and is not passed on, on this contract alone | Stops and raises the open question (entry, open question 8) |

## Rules enforced

No catalog policy covers engagement measurement. Recorded statements that show in this contract:

- "Personal data stays inside this domain" (Management domain map; no catalog entry): guarantee 4 and the error `mgmt.not-permitted.individual-engagement-data-requested`.
- Aggregate signals, "never individual data" (Management domain map, Organizational well-being; no catalog entry): guarantee 3.
- Engagement signals pass both ways between Organizational well-being and Talent retention (Management context map; no catalog entry): guarantee 1.
- `mgmt:catalog/policy/people-risk-reported-in-aggregate-only` (point 5, the P-15 threshold of 5; applied to engagement aggregates by mgmt4-047): guarantee 8.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Engagement measurement | precedes | Benefits programme design (`mgmt:capability/benefits-programme-design`) | Both are in stage 1 of `mgmt:journey/benefits-programme-renewal`; the design's contract takes engagement signals as an input "when a programme already exists". Not `requires`: no precondition of the design rests on them |
| Engagement measurement | precedes | Retention risk review (`mgmt:capability/retention-risk-review`) | Stage 1 before stage 4 of `mgmt:journey/engagement-and-retention-review` (Management journey map); the shared engagement signals (guarantee 1) are one input that can meet the review's precondition 2, so not `requires` |

No edge is reported to the other capabilities of the journey (obligations register publication, vendor sourcing and selection, corporate purchasing, corporate vendor management, renewal and licence tracking, benefits administration, HR/payroll system configuration, internal corporate announcements): the sources show none. Whether take-up of the benefit plans comes to this capability from benefits administration is open (Inputs, last row).

## Links

- Capability entry: [`../capabilities/engagement-measurement.md`](../capabilities/engagement-measurement.md)
- Specification: [`../specifications/engagement-measurement.feature`](../specifications/engagement-measurement.feature)
- Rules: none in a catalog
- Decisions: none specific to engagement measurement. Management domain map, Human Resources ("Personal data stays inside this domain") and Decisions from review, "How is a capability's degree of automation recorded?"
- Cross-domain contracts it relies on: none. Every hand-over in this contract stays inside Human Resources (shared kernel; the context-map row "Engagement signals" joins two subdomains of one domain). No context-map row carries engagement signals to a team.

## Open questions

1. Preconditions 1 and guarantees 2 and 5 rest on the capability's candidate mode, not on a recorded decision; the limits they name are not recorded.
2. The gathering itself has no scenario and its inputs are open, because how engagement is measured is not decided (entry, open question 1).
3. What Talent retention receives is settled (aggregates only, guarantee 6); what it sends back the other way of the same context-map row is open (entry, open question 6). `mgmt.undecided.engagement-signals-shared-within-human-resources` is no longer used here.
4. The Technical Team's journey `tech:journey/talent-practice-review` uses this capability at "Collection of member feedback"; this contract has no output for it (Outputs, last row).
5. Whether take-up of the benefit plans is an engagement signal (entry, open question 10). If it is, benefits administration's contract needs an aggregate output for it.
6. Aggregate people-risk reporting (`mgmt:capability/aggregate-people-risk-reporting`) has no catalog entry yet; whether it draws on engagement signals is not recorded, and no output is named for it here.
7. The coaching patterns and the aggregates for benefits advisers have no context-map row.
