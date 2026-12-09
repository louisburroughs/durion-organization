---
id: bss:catalog/capability/people-practice-materials-feedback
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [bss:capability/people-practice-materials-feedback]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 6 and 7), ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-030), ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-038)]
---

# People-practice materials feedback

Collects feedback on the people-practice materials from teams and screeners, and identifies the training gaps that feedback shows.

## Where it sits

People-practice training & materials, in the People Enablement domain of the Business Support Team. (A subdomain says where the responsibility lives; it does not act.) It is new: decided on 7 December 2026 (steward survey People Enablement 6 and 7) so that collecting feedback no longer sits in Service satisfaction measurement or in Recruiting partner performance review.

## Roles

Candidates from the graph; none is agreed.

- Accountable: `bss:role/people-practice-trainer`.
- Contributing: `bss:role/candidate-screener` ("Feedback on the people-practice materials from screeners").

## How it is done

**AI-assisted**, **in-house**, no secondary mode (confirmed, open register bss-030). Collecting feedback is routine, but judging what the gap is and what to change in the materials needs the people-practice trainer: AI helps gather and group the feedback and draft the gap, and the role decides.

## Starts when

Teams (through Membership & hiring) or screeners (through Candidate screening support) give feedback on the people-practice materials, or the scheduled review of the materials falls due (`bss:journey/people-practice-materials-upkeep`, stage 1). It also starts `bss:journey/external-training-programme-adoption` at stage 1, when a training gap is found.

## Ends when

The feedback is held and grouped, and any training gap it shows is stated for the people-practice trainer. A gap that in-house material does not cover goes to External training programme sourcing (`precedes` edge, People Enablement 7); a change to the materials goes to alignment with the published frameworks (`precedes` Role and pay framework alignment). Feedback is collected here; the materials are revised in the materials capabilities.

## Exceptions

- **The Technical Team collects its own members' feedback.** Business Support adds no capability for it; the Technical Team widens `tech:capability/learning-effectiveness-review` to collect it, used at stage 2 of `tech:journey/talent-practice-review` (open register bss-038; `tech-talent-development` holds that side).
- **Feedback on the materials, not on people.** It holds nothing about an individual member or how a team's interview or onboarding went. Feedback names no person.
- **No separate hiring-procedure feedback here.** In stage 1 of `mgmt:journey/hiring-procedure-maintenance`, the use of Recruiting partner performance review for "team feedback" is replaced by a use of this capability (open register bss-038).
- A gap is stated as the people-practice trainer judged it; what counts as a training gap is not defined by any source (open question 1).

## Rules it depends on

No rule entry of People Enablement's own. It leans on [`../policies/screening-is-advisory.md`](../policies/screening-is-advisory.md) in spirit only (the materials equip; the team decides).

## Used by

- `bss:journey/people-practice-materials-upkeep`, stage 1
- `bss:journey/external-training-programme-adoption`, stage 1
- `mgmt:journey/hiring-procedure-maintenance`, stage 1 (replaces recruiting partner performance review; graph change listed, open register bss-038)

## Specification

[`../specifications/people-practice-materials-feedback.feature`](../specifications/people-practice-materials-feedback.feature)

## Contract

[`../contracts/people-practice-materials-feedback.md`](../contracts/people-practice-materials-feedback.md) (draft)

## Open questions

1. What a training gap is, and how often the feedback is grouped and reviewed, are not defined (`bss.undecided.training-gap-not-defined` stays for this contract).
2. Whether screeners' feedback and teams' feedback are kept apart is not stated.
3. How long feedback is kept: the retention schedule sets no period any source records.
4. Whether the Management Team's own use of the materials gives feedback here: no context-map row carries it.
