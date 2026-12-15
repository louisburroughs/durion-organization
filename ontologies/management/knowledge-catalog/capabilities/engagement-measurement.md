---
id: mgmt:catalog/capability/engagement-measurement
status: accepted
steward: mgmt:role/well-being-and-safety-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/engagement-measurement]
sources:
  - ontologies/management/domain-models/domain-map.md (Human Resources, Talent retention and Organizational well-being; "Personal data stays inside this domain"; Decisions from review, how a capability's degree of automation is recorded)
  - ontologies/management/domain-models/context-map.md (Organizational well-being and Talent retention, engagement signals; Organizational well-being to Enterprise risk, aggregate people risk; Human Resources shared kernel)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - mgmt:catalog/capability/benefits-programme-design
  - mgmt:catalog/capability/well-being-programmes
  - mgmt:catalog/capability/exit-feedback-collection
  - mgmt:catalog/capability/pay-and-reward-decisions
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 17)
---

# Engagement measurement

Gathers engagement signals across the workforce and shares them with retention.

How engagement is measured is not recorded anywhere, and neither is what counts as a signal. This entry states where the measuring sits, what may leave it and what may not. No law is stated here: the RAG holds no source on surveying employees or on keeping what they answer.

## Where it sits

Organizational well-being subdomain, Human Resources domain, Management Team (graph, `part_of`). A subdomain says where the responsibility lives; it does not act. The domain map's Organizational well-being row names "aggregate people-risk signals for enterprise risk (never individual data)" and does not name engagement measurement.

Engagement signals pass both ways between Organizational well-being and Talent retention ("Well-being and retention inform each other"; Management context map; graph edge to Talent retention, "exchange of engagement signals"). Both subdomains are in Human Resources, which shares a model of person, role and team; "Personal data stays inside this domain" (Management context map, Human Resources shared kernel).

## Roles

- Accountable: Well-being and safety coordinator (`mgmt:role/well-being-and-safety-coordinator`).
- Contributing: Reward and retention specialist (`mgmt:role/reward-and-retention-specialist`; "Use of engagement signals in retention measures").

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-autonomous. Provider: in-house. Reason given in the graph: surveys and signal gathering can run within set privacy limits, with a role reviewing the results afterwards. The "set privacy limits" are not recorded anywhere; see Open questions.

## Starts when

- In `mgmt:journey/benefits-programme-renewal`: a benefits plan comes up for renewal, or the people strategy calls for a change, and the current plans, their take-up and employee signals are reviewed (stage 1).
- In `mgmt:journey/engagement-and-retention-review`: an engagement survey or review point, or a rise in departures.
- In `mgmt:journey/well-being-programme-cycle`: signals are read before a programme is designed (stage 1), and take-up and effect are reviewed in aggregate afterwards (stage 5).

Whether measuring also runs on a schedule of its own is not recorded.

## Ends when

Engagement signals for the workforce are gathered, held in Organizational well-being and shared with Talent retention (graph description), and a person holding the accountable role has reviewed the results afterwards (graph mode reason, candidate). In `mgmt:journey/benefits-programme-renewal` the signals are then an input to [Benefits programme design](benefits-programme-design.md), in aggregate (its contract, Inputs).

## Exceptions

Settled by a recorded statement:

- What one person answered or showed stays inside Human Resources: "Personal data stays inside this domain" (Management domain map). Outside Human Resources, people-risk signals are aggregate only, "never individual data" (domain map, Organizational well-being; context map, Organizational well-being to Enterprise risk).

Settled by a recorded decision (steward survey Human Resources 17):

- Engagement signals come from anonymous surveys and are shared in aggregate only, Talent retention included.
- Patterns from coaching arrive only after a privacy check.
- Benefits advisers receive aggregates only.
- A group of fewer than 5 people is not reported; it is merged or withheld, with the reason sent to Enterprise risk (P-15; mgmt4-047 (a)).

Not settled; each is an open question:

- A person does not answer. Nothing says a person must take part or may be asked again.
- A signal holds a complaint about conduct or pay, which is received in Employment & separation (domain map), or a health and safety report.
- Another team asks for engagement signals about its own members (`tech:journey/talent-practice-review`, stage 2, uses this capability; no context-map row carries engagement signals to a team).
- Signals are wanted and none has been gathered, or those held are old. No source says how long a signal stays current.

## Rules it depends on

No catalog policy or invariant covers engagement measurement. Recorded statements it rests on:

- "Personal data stays inside this domain" (Management domain map, Human Resources; Management context map, shared kernel). Recorded; no catalog entry.
- "Aggregate people-risk signals for enterprise risk (never individual data)" (Management domain map, Organizational well-being); "HR sends aggregates only" (Management context map, All domains to Risk & Compliance). Recorded; no catalog entry.
- Pay and reward decisions are "informed by engagement signals" (Management domain map, Talent retention). Recorded; no catalog rule says how.

## Used by

- `mgmt:journey/benefits-programme-renewal`, stage 1, "Review of the current plans, take-up and employee signals".
- `mgmt:journey/engagement-and-retention-review`, stage 1, "Gathering of engagement signals".
- `mgmt:journey/well-being-programme-cycle`, stages 1 ("Reading of engagement and people-risk signals") and 5 ("Review of take-up and effect in aggregate").
- The Technical Team's journey map: `tech:journey/talent-practice-review`, stage 2, "Collection of member feedback".

This entry was written for the first journey; the others are listed from the graphs and not covered in detail.

## Specification

[`../specifications/engagement-measurement.feature`](../specifications/engagement-measurement.feature)

## Contract

[`../contracts/engagement-measurement.md`](../contracts/engagement-measurement.md) (draft)

## Open questions

1. Partly closed (steward survey Human Resources 17): engagement is measured by anonymous surveys, so answers are not tied to a person. What is asked, of whom and how often is not recorded.
2. The "set privacy limits" the AI works within, and what the accountable role reviews afterwards. Not recorded; the capability's mode rests on them. Needs agreement from `bss-data-management-security` (privacy policies sit in Business Support).
3. What an engagement signal is in kind. The sources name as signals, or feed into them: exit feedback in aggregate ([Exit feedback collection](exit-feedback-collection.md)), take-up of well-being programmes in aggregate ([Well-being programmes](well-being-programmes.md) contract, Outputs), and, in `mgmt:journey/benefits-programme-renewal`, "take-up and employee signals" about the benefit plans. Whether themes from employees' HR enquiries count is open in that entry too.
4. The level of aggregation. *Settled in part* (fourth open register, mgmt4-047 (a), settled by consent): P-15 applies, so no group of fewer than 5 people is reported; a smaller group is merged or withheld, with the reason sent to Enterprise risk (contract guarantee 8; code `mgmt.not-permitted.fact-identifies-a-person`). The same applies to exit feedback. Other levels (by team, period or kind of signal) stay open, as they do for well-being take-up and health and safety trends.
5. **Closed** (steward survey Human Resources 17): Talent retention receives aggregates only.
6. What Talent retention sends back, the other way of the same row, besides exit feedback.
7. Whether a person may decline to take part, and whether a person is asked again.
8. What happens when a signal holds a complaint or a health and safety report: whether and how it passes to employee relations in Employment & separation or to workplace health and safety, and whether the person is told.
9. Whether signals are broken down by team, and what a team learns about itself. The Technical Team's journey uses this capability to collect its members' feedback on their development; no context-map row carries anything from Organizational well-being to a team, and Product Teams have no manager to receive it. Needs agreement from `tech-talent-development`, `tech-team-management`, `pt-management`, `bss-team-management` and `mgmt-team-management`.
10. How take-up of benefit plans reaches the review in `mgmt:journey/benefits-programme-renewal`, stage 1: it is held in Payroll & benefits ([Benefits administration](benefits-administration.md)); whether it is an engagement signal or a separate input to benefits programme design is not recorded.
11. How long gathered answers and signals are kept. The retention schedule is set in Business Support's Records management & retention; no period is recorded. Needs agreement from `bss-data-management-security`.
12. Outside evidence is missing (US federal and the states where people work, which are not listed; then Canada): whether anything limits surveying employees about engagement, monitoring signals about them, or keeping the answers. Listed as evidence needed in the run notes.
13. No state model is written: the states of a round of measuring are not recorded.
