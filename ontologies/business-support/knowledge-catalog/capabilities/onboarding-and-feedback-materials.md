---
id: bss:catalog/capability/onboarding-and-feedback-materials
status: accepted
steward: bss:role/people-practice-trainer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/onboarding-and-feedback-materials]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml, bss:catalog/policy/people-practice-materials-follow-management-frameworks, ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 3; 4; 5; 6), ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-031), ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-047)]
---

# Onboarding and feedback training and materials

Trains teams in onboarding new members and giving each other feedback, and publishes the materials they use to do both.

## Where it sits

People-practice training & materials, in the People Enablement domain of the Business Support Team. (A subdomain says where the responsibility lives; it does not act.)

## Roles

- Accountable: `bss:role/people-practice-trainer`.
- Contributing: none recorded in the graph.
- Named beside it in journey stages, without a graph edge to this capability: `bss:role/candidate-screener` (`bss:journey/framework-or-law-change-realignment`, stage 3, for the screening guides updated in the same stage), `bss:role/self-management-coach`, `pt:role/membership-coordinator`, `tech:role/onboarding-guide`.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **AI-led and human-approved**, with **AI-assisted** as a secondary mode; **in-house**. "AI drafts materials and self-serve training; a role approves each release, and feedback practice sessions need a person teams trust."

## Starts when

One of these, each from a journey map (all candidates):

- A team asks for onboarding or feedback training, "for example ahead of a new member joining or after a TMLU review shows a need" (`bss:journey/onboarding-feedback-training`).
- The materials are to be revised: a scheduled review falls due (`bss:journey/people-practice-materials-upkeep`, stage 4), or the Management Team changes its hiring procedures or role and pay frameworks, or Compliance reports a changed employment obligation (`bss:journey/framework-or-law-change-realignment`, stage 3). A changed obligation is read directly from Compliance's published obligations register; Regulatory & compliance advisory is asked only when an explanation is needed, and revision does not wait for one (decided 7 December 2026, steward survey People Enablement 3).
- A team picks up the published materials when it brings in a new member (for example `pt:journey/new-member-integration`, stage 2).

## Ends when

The team has been trained and holds onboarding and feedback materials it uses itself (`bss:journey/onboarding-feedback-training`, outcome); or, for a revision, the released materials reflect the change (`bss:journey/framework-or-law-change-realignment`, outcome). The onboarding and the feedback that follow are the team's own.

## Exceptions

- Business Support does not onboard another team's new member and gives no feedback on a team's behalf. People enablement is "limited to training, materials, preliminary screening and finding recruiting partners" (domain map, Scope decisions); onboarding of a new member sits in the team's own Membership & hiring (glossary, "Onboarding (of a new member)").
- What the materials say about roles and pay follows the Management Team's frameworks; where they differ, `bss:capability/role-and-pay-framework-alignment` corrects them.
- Training and coaching reinforce each other (context map, section 1, "people-practice coaching", both ways). Coaching itself is a separate capability in Team & individual coaching.
- Programmes and materials from outside training providers come through an anti-corruption layer (context map, section 3); adapting them is a separate candidate capability (`bss:capability/external-training-programme-sourcing`).
- The capability holds no record of what members say to each other in feedback, and nothing about an individual: it trains and publishes. (Repository rule: no coaching content or personnel records.)
- Privacy: the people-practice trainer works from Privacy & data protection's published requirements, asks the Privacy officer when unsure, and checks each release against them at approval; revision may go ahead while none is published (People Enablement 4).
- Publication: People-practice training & materials publishes and versions each release, marks a release "under revision" when an obligation it rests on changes, and tells teams and screeners what changed; Service catalog publication only lists the service (People Enablement 5).
- Collecting feedback on the materials from teams and screeners sits in [People-practice materials feedback](people-practice-materials-feedback.md), not here and not in Service satisfaction measurement; the Technical Team collects its own members' feedback (People Enablement 6).

## Rules it depends on

- [`../policies/people-practice-materials-follow-management-frameworks.md`](../policies/people-practice-materials-follow-management-frameworks.md) (bss, draft)
- [`../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md`](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md) (mgmt)

No rule is recorded for what onboarding must cover, how feedback is to be given, or what the materials must say about employment law. Each is an open question below, not an entry.

## Used by

- `bss:journey/framework-or-law-change-realignment`, stages 3 ("Update of training, materials and screening guides") and 5
- `bss:journey/onboarding-feedback-training`, stages 2 and 3
- `bss:journey/people-practice-materials-upkeep`, stages 4 and 5
- `bss:journey/new-team-hiring-readiness`, stage 2
- `bss:journey/new-member-onboarding`, stage 2
- `bss:journey/individual-coaching-engagement`, stage 5
- `bss:journey/tmlu-procedure-change-rollout`, stage 3
- `bss:journey/legal-awareness-training`, stage 2
- `bss:journey/anonymised-pattern-sharing`, stage 3
- `pt:journey/new-member-integration`, stage 2
- `mgmt:journey/operating-rule-revision`, stage 6
- `mgmt:journey/mgmt-new-member-onboarding`, stage 1
- `tech:journey/new-hire-onboarding-and-assessment`, stage 3
- `tech:journey/mentor-development`, stage 2

## Specification

[`../specifications/onboarding-and-feedback-materials.feature`](../specifications/onboarding-and-feedback-materials.feature)

## Contract

[`../contracts/onboarding-and-feedback-materials.md`](../contracts/onboarding-and-feedback-materials.md) (draft)

## Open questions

1. No agreed message tells People Enablement when a framework or a hiring procedure changes (gap in `bss:journey/framework-or-law-change-realignment`, stage 1). *Decided 7 December 2026 (People Enablement 3)* for employment obligations: People-practice training & materials reads Compliance's published register directly; the context-map row for it is still to be added.
2. What the materials must say after a change in employment law (United States, federal and the states involved, which are not listed; Canada after) has no source in the RAG. The explanation comes from Legal (`bss:capability/legal-constraint-explanation`) on request only, and revision does not wait for it (People Enablement 3); no context-map row yet carries the request and the explanation.
3. The boundary between this training and the Technical Team's onboarding of technical talent "is not drawn in either domain map" (gap in `bss:journey/onboarding-feedback-training`, stage 2). No context-map row links this subdomain to the Technical Team.
4. *Decided 7 December 2026 (People Enablement 5):* publishing, versioning, the "under revision" mark and telling teams and screeners what changed sit in People-practice training & materials (stage 5 of `bss:journey/framework-or-law-change-realignment` and of `bss:journey/people-practice-materials-upkeep`). The operation `record-release-under-revision` sets the mark (open register bss-090) and approval carries the notice. *Decided 10 December 2026 (open register bss2-047):* every read of a release marked "under revision" succeeds and returns the release with its mark, with `bss.not-ready.materials-release-under-revision` as a notice, not a refusal.
5. Is the training required before a team onboards a member, or offered? No source makes it a condition, and a condition would be an approval gate, which the context-map rules exclude. This entry treats it as offered.
6. What onboarding must cover and when it has ended are not defined (glossary, "Onboarding (of a new member)"), so the materials have no agreed content to teach. The same holds for feedback: no source states a feedback practice.
7. A revision that falls while a team's training is under way, or while a team is onboarding a member with the earlier materials: no source says which version applies.
8. `tech:journey/talent-practice-review`, stage 2, uses this capability for "Collection of member feedback". *Decided 7 December 2026 (People Enablement 6):* the Technical Team collects its own member feedback, so that stage should not use this capability. The Technical graph no longer has that `uses` edge. *Decided 10 December 2026 (third open register, R-48):* no new role at that stage; the Talent pathway steward is accountable, the Capability assessor contributes, and `bss:role/people-practice-trainer` is removed from the stage's roles (a Technical graph change for the Technical steward).
9. The Management and Technical Teams use this capability in their own journeys, and no context-map row carries people-practice training to either (the Business Support map has the row for Product Teams only; the Management map's Talent acquisition row names "people-practice training ... back", the Business Support map's matching row is "role & pay frameworks", Into Business Support).
10. What happens when an outside training provider cannot deliver a programme: no source covers it.
