---
id: tech:catalog/capability/learning-effectiveness-review
status: accepted
steward: tech:role/capability-assessor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/learning-effectiveness-review]
sources:
  - ontologies/technical/domain-models/domain-map.md (Talent Development, Mentoring & skill growth)
  - ontologies/technical/domain-models/context-map.md (Onboarding & capability assessment to Mentoring & skill growth, "development plans"; Mentoring & skill growth to Advancement & transfer pathways, "readiness"; Business Support Team, "coaching")
  - ontologies/technical/domain-models/journey-map.md
  - tech:catalog/capability/development-planning
  - tech:catalog/contract/development-planning
  - tech:catalog/contract/capability-assessment
  - tech:catalog/contract/mentor-matching
  - tech:catalog/contract/experiment-based-learning
  - tech:catalog/contract/readiness-review
  - bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall
  - mgmt:catalog/invariant/only-management-ends-employment
  - mgmt:catalog/policy/published-roles-and-base-pay
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 8)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-038)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-042)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-040)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-27, P-28)
---

# Learning effectiveness review

Checks whether mentoring, experiments and training are producing the skill growth set out in members' development plans, and adjusts the approach where they are not.

Widened (bss-038, open register): it also collects the Technical Team's own member feedback on its talent practices, used at stage 2 of `tech:journey/talent-practice-review`. Business Support adds no capability for it. No new capability is added.

Decided (open register 2, bss2-042): the part of that feedback which is about Business Support's people-practice materials and training is handed to People-practice training & materials (`bss:capability/people-practice-materials-feedback`), aggregated, with no member names and no assessment, development-plan or coaching content, under the cross-domain contract [Mentoring & skill growth to People-practice training & materials](../contracts/mentoring-skill-growth-to-people-practice-training-materials-materials-and-training-feedback.md) (draft; its context-map row is proposed and not yet drawn). Feedback on a member's own development stays in the Technical Team; the hand-over is feedback, not a gate. Business Support reads it among the sources of a training gap (bss2-040).

Decided (third open register, The Board, 10 December 2026; draft): raw member feedback on talent practices is read only by the Talent pathway steward and Capability assessor roles, kept apart from progress records, summarised without names after the review, and deleted within 12 months (P-72, marked as needing evidence). At stage 2 of `tech:journey/talent-practice-review` no role is added for a member giving feedback: the Talent pathway steward is accountable, the Capability assessor contributes, and Business Support's trainer leaves the stage (R-48).

Decided (fourth open register, The Board, 11 December 2026; draft, both marked as needing evidence): the 12 months run from the day each piece of raw feedback is collected, so every item has its own fixed deletion date (P-27); a legal hold placed through Records management & retention pauses deletion of the feedback it covers, which stays restricted to the two roles, and deletion goes ahead once the hold is lifted, or at the end of the 12 months if that is later (P-28). Three operations are proposed to write the unnamed summary, record a hold and delete raw feedback (tech4-036; tool design).

The capability is a proposal in the graph (`basis: proposal`). The Technical domain map names mentoring and learning in Mentoring & skill growth and the safeguard that the Technical Team is "neither a second-class team nor a permanent holding area"; it does not name a review of learning.

## Where it sits

Mentoring & skill growth subdomain, Talent Development domain, Technical Team. (A subdomain says where the responsibility lives; it does not act.) The development plans and the assessment method it measures against come from Onboarding & capability assessment in the same domain (graph: "source of the development plans and the assessment method"; context-map row "development plans"). A revision of a plan sits in [Development planning](development-planning.md); a new pairing in [Mentor matching](mentor-matching.md). Coaching from Business Support comes into this subdomain (context-map row "coaching") and stays behind Business Support's confidentiality wall.

## Roles

- Accountable: Capability assessor (`tech:role/capability-assessor`).
- Contributing: Mentor (`tech:role/mentor`; "Evidence of skill growth from mentoring and experiments"); Talent pathway steward (`tech:role/talent-pathway-steward`; "Adjustment of mentoring approach and mentor matching"). Decided that the Talent pathway steward does not approve an adjustment: the Mentor and the member agree it (Talent Development 8).
- The member whose progress is checked takes part, but no role for the person in development is in any graph. No role is added for a member giving feedback on talent practices either (R-48).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted, with AI-led and human-approved as a secondary mode. Provider: in-house. Reason given in the graph: AI can compare progress against plans, but deciding why growth stalled and what to change needs confidential conversations with people.

*Proposed:* the result for a member is a **progress finding**, the Capability assessor's judgement of whether the member is showing the growth set out in the plan; where the member is not, an **adjustment** to the learning approach (the mentoring approach, the choice of experiments, the pairing, training, or a revision of the plan) is proposed. The Mentor and the member agree an adjustment; a plan revision is agreed in Development planning (Talent Development 8).

## Starts when

- In `tech:journey/mentoring-and-skill-growth`, stage 4, "Check of progress against the plan": the member has an agreed development plan and the Mentor has given evidence of the member's growth from mentoring and experiments ([Experiment-based learning](experiment-based-learning.md), guarantee 5).
- When a check is due is not recorded (Open questions, 3). Only the check of one member's progress is specified here.

## Ends when

A progress finding is recorded for the member; where growth falls short, an adjustment has been agreed or refused by the Mentor and the member, and a revision of the plan, if needed, passes to Development planning (journey stage 5, "Revision of the development plan"; journey outcome "or the plan has been revised"). Where growth is shown, the evidence can feed a readiness review (journey outcome).

## Exceptions

Settled by the graph's candidate modes:

- A comparison an AI agent prepares is not a progress finding until the Capability assessor has judged it.

Settled by a recorded decision (Technical steward survey, 7 December 2026):

- An adjustment does not take effect until the Mentor and the member have agreed it; no other role approves it, and a revision of the plan is agreed in Development planning (Talent Development 8).

Settled by the catalog:

- What a member says in Business Support coaching is not asked for or used ([Coaching content stays behind the confidentiality wall](../../../business-support/knowledge-catalog/policies/coaching-content-stays-behind-confidentiality-wall.md)). Whether the wall reads the same towards the Technical Team is that policy's open question 2.
- A progress finding does not change the development plan, which stands as agreed until it is revised in Development planning (`tech:catalog/contract/development-planning`, guarantee 2).
- A finding changes nothing about the member's employment, placement, role or base pay ([Only the Management Team ends employment](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md); [Published roles and base pay](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md)).

Not settled; each is an open question:

- The member disagrees with the finding.
- What is recorded of the confidential conversations about why growth stalled.
- The member leaves during development (`tech:journey/departure-during-development`, stage 3, uses this capability to learn from a departure).

## Rules it depends on

- [Coaching content stays behind the confidentiality wall](../../../business-support/knowledge-catalog/policies/coaching-content-stays-behind-confidentiality-wall.md) (Business Support Team, draft).
- [Only the Management Team ends employment](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md) and [Published roles and base pay](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md) (Management Team, draft).
- [Retention schedule and legal holds reach everything](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft): progress findings are records Durion holds.
- The safeguard "so the Technical Team is neither a second-class team nor a permanent holding area" (Technical domain map, Talent Development) has no catalog entry and no measure.
- Who agrees an adjustment is a recorded decision (Technical steward survey, Talent Development 8). No other rule on reviewing learning is stated, and no policy or invariant was written.

## Used by

- `tech:journey/mentoring-and-skill-growth`, stage 4, "Check of progress against the plan".
- `tech:journey/external-training-and-certification`, stage 1, "Identification of the uncovered skill".
- `tech:journey/talent-practice-review`, stage 1, "Review of learning effectiveness"; and stage 2, where the member feedback it collects is used (bss-038; the stage use is a graph change listed in the notes).
- `tech:journey/departure-during-development`, stage 3, "Learning from the departure".

Only the first has been taken through phases 5 to 8; the review across members (the other journeys) is not specified.

## Specification

[`../specifications/learning-effectiveness-review.feature`](../specifications/learning-effectiveness-review.feature)

## Contract

[`../contracts/learning-effectiveness-review.md`](../contracts/learning-effectiveness-review.md) (draft)

## Personal data

A member's progress finding, the evidence it rests on, the reasons growth stalled and any adjustment are facts about an identifiable member. They are held where the work sits, in Mentoring & skill growth, and never in this repository.

## Open questions

1. *Closed (Talent Development 8):* the Mentor and the member agree an adjustment, and a plan revision is agreed in Development planning; the tool design now names the Mentor.
2. What counts as showing the growth set out in a plan, and against what pace. No measure is recorded; the plan's content is itself open (`tech:catalog/capability/development-planning`, open question 4).
3. When a check is due, and who may ask for one.
4. Whether the periodic Capability assessment and this review are one check or two in stage 4, and which feeds which. The assessment contract takes a Mentor's observations for a periodic assessment and leaves when one is due open.
5. What may be recorded of the confidential conversations about why growth stalled, who may read a finding, and for how long it is kept.
6. What follows when the member disagrees with a finding.
7. Whether a progress finding itself passes to Readiness review, or only the Mentor's evidence (context-map row "readiness").
8. Whether evidence from external training reaches the review (graph description: "mentoring, experiments and training"); the same question is [External training and certification](external-training-and-certification.md), open question 7.
9. No outside evidence has been gathered. Whether any law bears on reviewing employees' development or on their access to such records (US federal law and the states involved, which are not listed; then Canada, federal and provincial) is not in the RAG.
