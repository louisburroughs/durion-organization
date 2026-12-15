---
id: bss:catalog/capability/people-practice-materials-feedback
status: accepted
steward: bss:role/people-practice-trainer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/people-practice-materials-feedback]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 6 and 7), ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-030), ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-038), ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-040), ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-042)]
---

# People-practice materials feedback

Collects feedback on the people-practice materials from teams and screeners, and identifies the training gaps that feedback shows.

## Where it sits

People-practice training & materials, in the People Enablement domain of the Business Support Team. (A subdomain says where the responsibility lives; it does not act.) It is new: decided on 7 December 2026 (steward survey People Enablement 6 and 7) so that collecting feedback no longer sits in Service satisfaction measurement or in Recruiting partner performance review.

## Roles

- Accountable: `bss:role/people-practice-trainer`.
- Contributing: `bss:role/candidate-screener` ("Feedback on the people-practice materials from screeners").

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

**AI-assisted**, **in-house**, no secondary mode (confirmed, open register bss-030). Collecting feedback is routine, but judging what the gap is and what to change in the materials needs the people-practice trainer: AI helps gather and group the feedback and draft the gap, and the role decides.

## Starts when

Teams (through Membership & hiring; the Technical Team through Mentoring & skill growth, as an aggregated report from `tech:capability/learning-effectiveness-review`, open register bss2-042) or screeners (through Candidate screening support) give feedback on the people-practice materials, or the scheduled review of the materials falls due (`bss:journey/people-practice-materials-upkeep`, stage 1). It also starts `bss:journey/external-training-programme-adoption` at stage 1, when a training gap is found.

## Ends when

The feedback is held and grouped, and any training gap it shows is stated for the people-practice trainer. A gap that in-house material does not cover goes to External training programme sourcing (`precedes` edge, People Enablement 7); a change to the materials goes to alignment with the published frameworks (`precedes` Role and pay framework alignment). Feedback is collected here; the materials are revised in the materials capabilities.

## Exceptions

- **The Technical Team collects its own members' feedback.** Business Support adds no capability for it; the Technical Team widens `tech:capability/learning-effectiveness-review` to collect it, used at stage 2 of `tech:journey/talent-practice-review` (open register bss-038; `tech-talent-development` holds that side). Only feedback on Business Support's people-practice materials and training crosses to this capability, aggregated, with no member names and no assessment, development-plan or coaching content, on one cross-domain contract and one context-map row from Mentoring & skill growth (open register bss2-042); feedback on a member's own development stays in the Technical Team.
- **Feedback on the materials, not on people.** It holds nothing about an individual member or how a team's interview or onboarding went. Feedback names no person.
- **No separate hiring-procedure feedback here.** In stage 1 of `mgmt:journey/hiring-procedure-maintenance`, the use of Recruiting partner performance review for "team feedback" is replaced by a use of this capability (open register bss-038).
- **What a training gap is** (decided 10 December 2026, open register bss2-040): "A need for people-practice training, shown by feedback from teams (among them the Technical Team's aggregated report from `tech:capability/learning-effectiveness-review`) or screeners on the materials, that the current in-house people-practice materials do not cover; it is stated by the people-practice trainer and names no member." It is never measured against a member's assessed need.

- **How often feedback is reviewed and how long it is kept** (The Board, 10 December 2026, third open register P-04, bss3-052; draft): feedback is reviewed every quarter and at each scheduled review of the materials. Each piece of feedback is kept 2 years, then deleted. Grouped summaries are kept as long as the materials version they changed. A legal hold pauses the deletion of the pieces it covers (fifth open register, bss5-053; draft). No research behind the period is in the repository.

## Rules it depends on

The review cycle and the keeping period above (third open register, P-04; draft, no policy entry of its own yet). It leans on [`../policies/screening-is-advisory.md`](../policies/screening-is-advisory.md) in spirit only (the materials equip; the team decides).

## Used by

- `bss:journey/people-practice-materials-upkeep`, stage 1
- `bss:journey/external-training-programme-adoption`, stage 1
- `bss:journey/hiring-practice-training`, stage 6
- `mgmt:journey/hiring-procedure-maintenance`, stage 1 (replaces recruiting partner performance review, open register bss-038)

## Specification

[`../specifications/people-practice-materials-feedback.feature`](../specifications/people-practice-materials-feedback.feature)

## Contract

[`../contracts/people-practice-materials-feedback.md`](../contracts/people-practice-materials-feedback.md) (draft)

## Open questions

1. *Decided 10 December 2026 (open register bss2-040):* what a training gap is (Exceptions); `bss.undecided.training-gap-not-defined` is retired from the contract. *Decided 10 December 2026 (third open register, P-04):* feedback is reviewed every quarter and at each scheduled review (Exceptions).
2. Whether screeners' feedback and teams' feedback are kept apart is not stated.
3. *Decided 10 December 2026 (third open register, P-04):* each piece of feedback is kept 2 years, then deleted; grouped summaries are kept as long as the materials version they changed. `dispose-expired-feedback` deletes it (fourth open register, bss4-036). *Decided 11 December 2026 (fifth open register, bss5-053):* a legal hold pauses the deletion; held pieces are skipped. Still open: whether Records management & retention's schedule lists this period (bss5-030, for `bss-data-management-security`).
4. Whether the Management Team's own use of the materials gives feedback here: no context-map row carries it.
