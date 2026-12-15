---
id: mgmt:catalog/capability/exit-feedback-collection
status: accepted
steward: mgmt:role/reward-and-retention-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/exit-feedback-collection]
sources:
  - ontologies/management/domain-models/domain-map.md (Human Resources, Talent retention and Organizational well-being; "Personal data stays inside this domain"; Decisions from review, "Where is a team member's resignation handled?")
  - ontologies/management/domain-models/context-map.md (Organizational well-being and Talent retention, engagement signals; Organizational well-being to Enterprise risk, aggregate people risk; Human Resources shared kernel)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - mgmt:catalog/capability/offboarding
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 4)
---

# Exit feedback collection

Gathers the reasons people give for leaving and feeds them into retention work.

No law is stated here: the RAG holds no source on asking a person who leaves for their reasons, or on what may be kept of the answer.

## Where it sits

Talent retention subdomain, Human Resources domain, Management Team (graph, `part_of`). A subdomain says where the responsibility lives; it does not act. The domain map's Talent retention row ("Keeping people: pay and reward decisions within the published pay rates ... informed by engagement signals") does not name exit feedback.

From the graph's `relates_to` edges: the signal of a departure comes from Employment & separation during offboarding; the feedback goes on to Organizational well-being as an engagement signal.

## Roles

- Accountable: Reward and retention specialist (`mgmt:role/reward-and-retention-specialist`).
- Contributing: Employment and separation officer ("Signal of each departure during offboarding"); Well-being and safety coordinator ("Use of the feedback as an aggregate engagement signal").

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-autonomous, with an AI-assisted secondary mode. Provider: in-house. Reason given in the graph: AI can gather and summarise leavers' reasons within set limits; a person should be available where a leaver prefers to talk. The "set limits" are not recorded anywhere; see Open questions.

## Starts when

A departure is signalled from offboarding (graph: "signal of a departure during offboarding"). In `mgmt:journey/voluntary-separation` that is a resignation or retirement that the member's team has passed on to Employment & separation; exit feedback is stage 5, before access is recovered at stage 6.

## Ends when

The reasons the person gave are recorded in Talent retention and available to retention work, and they have been passed to Organizational well-being as an aggregate engagement signal (graph description; graph edges; `mgmt:journey/engagement-and-retention-review`, stage 2). In `mgmt:journey/voluntary-separation` the outcome is "exit feedback is captured".

## Exceptions

Settled by a recorded statement:

- What a person said stays inside Human Resources: "Personal data stays inside this domain" (Management domain map). Outside Human Resources, people-risk signals are aggregate only, "never individual data" (domain map, Organizational well-being; context map, Organizational well-being to Enterprise risk).
- Exit feedback is voluntary: the person may decline. It sits beside offboarding, not in it, and is asked before access is recovered. Teams receive aggregates only, never what one person said (steward survey Human Resources 4).
- No aggregate covers fewer than 5 people; feedback is merged across periods or teams until a group reaches 5, else withheld with the reason sent to Enterprise risk (P-15; fourth open register, mgmt4-047 (a)).

Stated in the graph only (candidate):

- A person who prefers to talk has a person to talk to (mode reason).
- The feedback reaches Organizational well-being in aggregate (the Well-being and safety coordinator's contribution).

Not settled; each is an open question:

- Whether a person who declines is asked again.
- The person leaves by termination or in a collective separation, or has died. Only the resignation and retirement journey uses the capability.
- What the person says is a complaint about conduct or pay, which is received in Employment & separation (domain map).

## Rules it depends on

No catalog policy or invariant covers exit feedback. Recorded statements it rests on:

- "Personal data stays inside this domain" (Management domain map, Human Resources). Recorded; no catalog entry.
- "Aggregate people-risk signals for enterprise risk (never individual data)" (Management domain map, Organizational well-being). Recorded; no catalog entry.
- A resignation starts in the member's own team and passes to Employment & separation for the employment side (Management domain map, Decisions from review). Recorded; no catalog rule. Exit feedback is not named in that decision.
- [Only the Management Team ends employment](../invariants/only-management-ends-employment.md) (Management Team, draft): exit feedback is asked for on a departure, and a team's removal of a member is not one.

## Used by

- `mgmt:journey/voluntary-separation`, stage 5, "Exit feedback".
- `mgmt:journey/engagement-and-retention-review`, stage 2, "Gathering of exit feedback".
- The Technical Team's journey map: `tech:journey/departure-during-development`, stage 3, "Learning from the departure", and `tech:journey/member-resignation`, stage 2, "Passing of the resignation to Employment & separation".
- The Business Support and Product Team journey maps name it as what a member's resignation leads to.

This entry was written for the first journey; the others are listed from the graph and the journey maps and not covered in detail.

## Specification

[`../specifications/exit-feedback-collection.feature`](../specifications/exit-feedback-collection.feature)

## Contract

[`../contracts/exit-feedback-collection.md`](../contracts/exit-feedback-collection.md) (draft)

## Open questions

1. **Closed** (steward survey Human Resources 4): beside [Offboarding](offboarding.md), not part of it.
2. **Closed** (steward survey Human Resources 4): asked before access is recovered.
3. The "set limits" within which AI gathers and summarises: what may be asked, what may be kept, and what a person reviews afterwards. Not recorded; the capability's mode rests on them.
4. A person may decline (steward survey Human Resources 4); whether a person is asked again is open.
5. Which departures it covers: a termination, a collective separation and a death are not in any journey that uses it.
6. How feedback is made aggregate. *Settled in part* (fourth open register, mgmt4-047 (a), settled by consent): P-15 applies, so no aggregate covers fewer than 5 people; feedback is merged across periods or teams until a group reaches 5, else withheld with the reason sent to Enterprise risk (contract guarantee 10; code `mgmt.not-permitted.fact-identifies-a-person`). Other levels of aggregation stay open, as for engagement signals.
7. Partly closed (steward survey Human Resources 4): teams receive aggregates only. No context-map row carries the aggregate from Talent retention to a team; the Technical Team's journey (`tech:journey/departure-during-development`, stage 3) must work from aggregates.
8. What "retention work" is as a destination: the graph's Retention risk review and Pay and reward decisions are both in Talent retention; neither names exit feedback as an input in a catalog entry.
9. What happens when the feedback holds a complaint: whether and how it passes to employee relations in Employment & separation, and whether the person is told.
10. How long what a person said is kept. The retention schedule is set in Business Support's Records management & retention; no period is recorded for it. Needs agreement from `bss-data-management-security`.
11. Outside evidence is missing (US federal and the states where people work, which are not listed; then Canada): whether anything limits asking a departing person for reasons or keeping the answers. Listed as evidence needed in the run notes.
