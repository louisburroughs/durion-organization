---
id: tech:catalog/contract/learning-effectiveness-review
status: accepted
steward: tech:role/capability-assessor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/learning-effectiveness-review
graph_nodes: [tech:capability/learning-effectiveness-review]
sources:
  - tech:catalog/capability/learning-effectiveness-review
  - tech:catalog/specification/learning-effectiveness-review
  - tech:catalog/contract/development-planning
  - tech:catalog/contract/experiment-based-learning
  - tech:catalog/contract/capability-assessment
  - tech:catalog/contract/mentor-matching
  - tech:catalog/contract/readiness-review
  - bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall
  - mgmt:catalog/invariant/only-management-ends-employment
  - mgmt:catalog/policy/published-roles-and-base-pay
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 8)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-038)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-042)
  - tech:catalog/contract/mentoring-skill-growth-to-people-practice-training-materials-materials-and-training-feedback
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-72, R-48)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-27, P-28)
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
---

# Learning effectiveness review: capability contract

Promises a member in development, the Mentor and development planning that a member's progress finding is the Capability assessor's judgement of the member's growth against the agreed development plan, that an adjustment where growth falls short takes effect only once the Mentor and the member have agreed it, that the review uses nothing said in Business Support coaching, and that a finding changes neither the plan nor the member's employment by itself. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The development plan | The member's agreed development plan | Onboarding & capability assessment (Development planning), by the context-map row "development plans" | yes | always |
| Evidence of growth | The Mentor's evidence of the member's growth from mentoring and experiments | Mentor (role); Mentoring & skill growth (Experiment-based learning) | yes | always |
| The assessment | The member's latest recorded assessment. *Proposed:* Open: whether a periodic assessment is part of the check (entry, open question 4) | Onboarding & capability assessment (Capability assessment) | yes | when one has been recorded |
| *Proposed.* Evidence from training | What a course or certification showed of the member's growth. Open (entry, open question 8) | Mentoring & skill growth (External training and certification) | yes | Open |
| The Capability assessor's judgement | Whether the member is showing the growth set out in the plan | Capability assessor (role) | yes | to record a finding |
| *Proposed.* Why growth stalled | What confidential conversations with the member and the Mentor showed. Open: what may be recorded (entry, open question 5) | Capability assessor and Mentor (roles); the member | yes | when growth falls short; Open |
| Approval of an adjustment | That the Mentor and the member agree or refuse the adjustment (Talent Development 8) | Mentor (role); the member (no role in a graph) | yes | to approve |
| Whose progress is asked about | Which member a finding is read for | Whoever reads; held in Mentoring & skill growth | yes | when a finding is read |
| Member feedback | What the Technical Team's own members say of the team's talent practices (bss-038), with the day each piece is collected; the capability collects it and Business Support provides no capability for it | The members of the Technical Team (no role in a graph) | yes | when feedback is collected for the review of talent practices |
| That a legal hold covers member feedback, or no longer does | A legal hold placed through Records management & retention that covers raw member feedback, or its lifting (P-28) | Records management & retention (Business Support Team), on its Technical hold-notice row, which now lists Mentoring & skill growth among the holders (bss5-056, fifth open register; open question 10) | yes | before raw feedback is deleted |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* A prepared comparison, awaiting judgement | The member's evidence set against the plan, prepared with AI help; not a finding | Capability assessor (role) | yes |
| The progress finding | Whether the member is showing the growth set out in the plan | Mentor (role); Onboarding & capability assessment (Development planning, for a revision of the plan); held in Mentoring & skill growth | yes |
| A proposed adjustment, awaiting approval | A change to the learning approach for the member: the mentoring approach, the choice of experiments, the pairing, training, or a revision of the plan | Mentor (role) and the member | yes |
| The approved adjustment | The change to the learning approach, as approved | Mentor (role); Mentoring & skill growth (Mentor matching for a new pairing); Onboarding & capability assessment (Development planning for a revision) | yes |
| The collected member feedback | The members' feedback on the team's talent practices, collected (bss-038) | Used at stage 2 of `tech:journey/talent-practice-review`, where the Talent pathway steward is accountable and the Capability assessor contributes (R-48); readable by those two roles only (P-72) | yes |
| The unnamed summary of member feedback | What the collected feedback says of the team's talent practices, with no member names, written after the review (P-72) | Talent pathway steward (role); held in Mentoring & skill growth | no |
| That raw feedback has been deleted | That a piece of raw feedback was deleted, *Proposed:* and on what date; not its content | Talent pathway steward (role) | no |
| Technical Team's aggregated feedback on the materials and training | The part of the collected feedback that is about Business Support's people-practice materials and training, aggregated: no member names and no assessment, development-plan or coaching content (bss2-042) | People-practice training & materials (Business Support Team; `bss:capability/people-practice-materials-feedback`), under `tech:catalog/contract/mentoring-skill-growth-to-people-practice-training-materials-materials-and-training-feedback`; on the context-map row drawn in both maps (bss2-042) | no |

## Preconditions

1. The member has an agreed development plan (`tech:catalog/contract/development-planning`, guarantee 3; specification, first scenario).
2. The Mentor has given evidence of the member's growth from mentoring and experiments (`tech:catalog/contract/experiment-based-learning`, guarantee 5; graph edge from `tech:role/mentor`; first scenario).
3. *Proposed.* To record a finding: the Capability assessor has judged the comparison ("A comparison an AI agent prepares is not a progress finding"). Rests on the candidate mode reason.
4. To propose or approve an adjustment: a progress finding records that the member is not showing the growth set out in the plan ("An adjustment where growth falls short does not take effect until it is approved").

## Guarantees

1. A progress finding states whether the member is showing the growth set out in the agreed development plan, and is available to the Mentor and to the revision of the plan ("A member's progress is checked against the development plan").
2. *Proposed.* A progress finding is the judgement of a person holding the Capability assessor role; a comparison an AI agent prepares is not given as a finding ("A comparison an AI agent prepares is not a progress finding"). Rests on the candidate mode.
3. An adjustment to the learning approach takes effect only once the Mentor and the member have agreed it; no other role approves it, and a revision of the plan is agreed in Development planning; until then the approach stays as it was ("An adjustment where growth falls short does not take effect until it is agreed"; Talent Development 8).
4. A progress finding does not change the development plan or the pairing: the plan stands as agreed until it is revised in Development planning, and a new pairing is made only in Mentor matching ("A progress finding changes neither the plan nor the member's employment by itself"; `tech:catalog/contract/development-planning`, guarantee 2; `tech:catalog/contract/mentor-matching`, guarantee 2).
5. Nothing said in Business Support coaching is asked for or used ("What a member says in Business Support coaching is not used in the review"; `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`).
6. A finding or an adjustment never makes, changes or ends the member's employment or placement, sets no published role and no base pay, and is not a readiness finding (fourth scenario).
7. The Technical Team's own member feedback on its talent practices is collected here and not in a capability of Business Support; collecting it judges no member, changes no plan and is not a progress finding ("Member feedback is collected here"; bss-038).
8. Only feedback on Business Support's people-practice materials and training is handed to People-practice training & materials, aggregated, with no member names and no assessment, development-plan or coaching content; feedback on a member's own development stays in the Technical Team. The hand-over is feedback, not a gate ("Feedback on Business Support's materials is handed over aggregated"; bss2-042).
9. Raw member feedback on talent practices is read only by the Talent pathway steward and Capability assessor roles, and is kept apart from progress records; after the review it is summarised without names, and the raw feedback is deleted within 12 months (P-72, The Board, third open register, 10 December 2026; draft policy content, marked as needing evidence; "Raw member feedback is read only by two roles and deleted within 12 months"). The 12 months run from the day each piece of raw feedback is collected, so every item has its own fixed deletion date (P-27, The Board, fourth open register, 11 December 2026; draft, the agent's flag "needs evidence" kept; "Each piece of raw feedback is deleted 12 months after it was collected").
10. A legal hold placed through Records management & retention pauses the deletion of the raw feedback it covers. While the hold lasts, the feedback stays restricted to the Talent pathway steward and the Capability assessor. Deletion goes ahead once the hold is lifted, or at the end of the 12 months if that is later (P-28, The Board, fourth open register, 11 December 2026; draft, "needs evidence" kept; `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`; "A legal hold pauses the deletion of raw feedback").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Progress is to be checked for a member whose development plan is not agreed | `tech.not-ready.development-plan-not-agreed` (existing) | No finding is recorded | Has the plan agreed (`tech:capability/development-planning`) |
| The Mentor has given no evidence of the member's growth | `tech.not-ready.mentoring-evidence-not-given` (existing) | No finding is recorded | Asks the Mentor for the evidence |
| *Proposed.* A prepared comparison is to stand, or be read, as a finding and the Capability assessor has not judged it | `tech.not-ready.progress-not-judged-by-assessor` | No finding is given (guarantee 2) | Puts the comparison to the Capability assessor |
| A finding is asked for and none has been recorded for the member | `tech.not-found.no-progress-finding` | Nothing is given | Asks for a check of progress |
| An adjustment is proposed or approved and no finding records that growth falls short | `tech.not-ready.progress-finding-not-recorded` | Nothing is proposed or approved | Records the finding first |
| An adjustment is to take effect and the Mentor and the member have not agreed it | `tech.not-ready.adjustment-not-approved` | The learning approach stays as it was (guarantee 3) | Puts the adjustment to the Mentor and the member |
| The Mentor or the member refuses the adjustment | `tech.declined.adjustment-not-accepted` | The learning approach stays as it was | Changes the adjustment and proposes it again |
| What was said in Business Support coaching is asked for or offered as evidence | `tech.not-permitted.coaching-content-not-used` | Nothing of it is used (guarantee 5) | Works from the Mentor's evidence and the member's own account |
| The review is asked to revise the plan, make a pairing, judge readiness, or change the member's TMLU, role, pay or employment | `tech.declined.outside-learning-effectiveness-review` | Nothing of it is done (guarantees 4 and 6) | Development planning, Mentor matching, Readiness review or the Management Team, as the case is |
| *Proposed.* A check is asked for and no rule says when one is due, or what counts as showing the planned growth | `tech.undecided.progress-review-measure-not-defined` | Open | Stops and raises the open question (entry, open questions 2 and 3) |
| *Proposed.* Reasons why growth stalled are to be recorded, and no rule says what may be recorded of confidential conversations | `tech.undecided.stalled-growth-record-not-defined` | Nothing of the conversations is recorded on an assumption | Stops and raises the open question (entry, open question 5) |
| *Proposed.* The member disagrees with the finding | `tech.undecided.progress-finding-disputed` | The finding stands as recorded | Stops and raises the open question (entry, open question 6) |
| Feedback to be handed to Business Support names a member, carries assessment, development-plan, progress-finding or coaching content, or is about a member's own development | `tech.declined.outside-learning-effectiveness-review` | Nothing crosses (guarantee 8) | Aggregates the feedback and keeps only what is about Business Support's materials and training |
| *Proposed.* The member or the Mentor leaves, or the placement ends, during the review | `tech.withdrawn.person-left-during-development` (existing) | Open; guarantee 6 still holds | Open (`tech:journey/departure-during-development`) |
| The unnamed summary is to name a member or carry anything from which a member is named | `tech.not-permitted.feedback-summary-names-member` | The summary is not written with the name (guarantee 9) | Removes the name and writes the summary again |
| Raw feedback is to be deleted and a legal hold covers it | `tech.declined.member-feedback-under-legal-hold` | The feedback is kept, restricted to the two roles (guarantee 10) | Waits for Records management & retention to lift the hold |
| Raw feedback is to be deleted before 12 months have passed since it was collected | `tech.not-ready.member-feedback-retention-period-not-passed` | The feedback is kept | Waits until its deletion date |

## Rules enforced

- `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`: guarantee 5 and the not-permitted error.
- `mgmt:catalog/invariant/only-management-ends-employment`: guarantee 6.
- `mgmt:catalog/policy/published-roles-and-base-pay`: point 1 (guarantee 6).
- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: guarantee 10 and `tech.declined.member-feedback-under-legal-hold`.
- P-72 (third open register), P-27 and P-28 (fourth open register), The Board's policy answers, draft: guarantees 9 and 10.
- No policy or invariant on reviewing learning exists. Guarantee 2 rests on the candidate mode only; guarantee 3 on the Technical steward survey decision of 7 December 2026, Talent Development 8.

## Related capabilities

Edges to other capabilities of `tech:journey/mentoring-and-skill-growth` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Learning effectiveness review | requires | Development planning (`tech:capability/development-planning`) | Precondition 1 holds only because an agreed plan was made there (its guarantee 3; graph: Onboarding & capability assessment is "source of the development plans") |
| Learning effectiveness review | requires | Experiment-based learning (`tech:capability/experiment-based-learning`) | Precondition 2 holds only because the Mentor's evidence of growth was recorded there (its guarantee 5; stages 2 and 4) |
| Learning effectiveness review | parallel_with | Capability assessment (`tech:capability/capability-assessment`) | Both in stage 4, "Check of progress against the plan". Not `requires`: whether a periodic assessment is part of the check is open (entry, open question 4) |

The order stage 4, then stage 5 ("Revision of the development plan") is not reported as a second edge to Development planning, which this review already `requires`; no source says which findings start a revision, so no `triggers` edge is reported either.

No edge is reported to Business Support's coaching (stage 3): the review uses nothing said in coaching (guarantee 5), and coaching is at the member's request.

## Links

- Capability entry: [`../capabilities/learning-effectiveness-review.md`](../capabilities/learning-effectiveness-review.md)
- Specification: [`../specifications/learning-effectiveness-review.feature`](../specifications/learning-effectiveness-review.feature)
- Rules: [`coaching-content-stays-behind-confidentiality-wall`](../../../business-support/knowledge-catalog/policies/coaching-content-stays-behind-confidentiality-wall.md), [`only-management-ends-employment`](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md), [`published-roles-and-base-pay`](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md)
- Decisions: Technical steward survey, 7 December 2026, Talent Development 8 (who agrees an adjustment and a plan revision).
- Cross-domain contracts it relies on: [`mentoring-skill-growth-to-people-practice-training-materials-materials-and-training-feedback.md`](mentoring-skill-growth-to-people-practice-training-materials-materials-and-training-feedback.md) (draft, open register 2, bss2-042), for the aggregated feedback on Business Support's materials only. Its other inputs and outputs stay inside Talent Development, whose subdomains may share a model; coaching does not reach it.

## Open questions

1. *Closed (Talent Development 8):* the Mentor and the member agree an adjustment; a plan revision is agreed in Development planning; the Talent pathway steward does not approve.
2. What counts as showing the planned growth, and when a check is due (entry, open questions 2 and 3). `tech.undecided.progress-review-measure-not-defined` stands in for the answer.
3. Whether a periodic Capability assessment is part of the check (entry, open question 4).
4. What may be recorded of confidential conversations, who may read a finding and for how long (entry, open question 5).
5. What follows when the member disagrees (entry, open question 6).
6. Whether the finding passes to Readiness review (entry, open question 7). Not promised; only the Mentor's evidence crosses by the row "readiness".
7. The review across members (`tech:journey/talent-practice-review` and others) is not covered, except for the member feedback it uses at stage 2 (guarantee 9; R-48: no new role for a member giving feedback; the Talent pathway steward is accountable, the Capability assessor contributes, and Business Support's trainer leaves the stage).
8. Whether any law bears on development reviews or employees' access to them (entry, open question 9). No source is in the RAG.
9. *Closed (P-72, third open register):* who may read member feedback and for how long it is kept (guarantee 9). *Closed (P-27 and P-28, fourth open register, 11 December 2026):* the 12 months run from collection, and a legal hold pauses deletion (guarantees 9 and 10). The figures and rules are marked "needs evidence": the research note on retaining employee information (E-05) waits for its licence check, and state law is parked (E-02). Every statement here is US federal only; Canada federal and provincial law may differ, and neither is checked.
10. *Closed (bss5-056, fifth open register, 11 December 2026):* the hold notice reaches Talent Development on Business Support's existing Technical hold-notice row ("one list of holders per team"), to which Mentoring & skill growth is added; the Technical row names `record-feedback-legal-hold` as the consumer, and the notice is personal data where it names a member. Whether a hold names whose feedback it covers is still not stated.
