---
id: bss:catalog/contract/hiring-and-interviewing-training
status: accepted
steward: bss:role/people-practice-trainer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/hiring-and-interviewing-training
graph_nodes: [bss:capability/hiring-and-interviewing-training]
sources: [bss:catalog/capability/hiring-and-interviewing-training, bss:catalog/specification/hiring-and-interviewing-training, bss:catalog/policy/people-practice-materials-follow-management-frameworks, bss:catalog/policy/screening-is-advisory, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/product-team/domain-models/journey-map.md, ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 3; 4; 5), ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-090), ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-047)]
---

# Hiring and interviewing training and materials: capability contract

Promises a team training in how to hire and interview, and the current materials, so it can run its own hiring. It sits in People-practice training & materials. Business Support takes no part in the selection.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Request for training or materials | That a team wants hiring and interviewing training, or picks up the published materials; a Product Team's request for training is its own event `pt:event/member-selection-and-hiring/training-requested` (second confirmation cycle, Q-112) | Membership & hiring (Product Team) | no | always |
| Published role and pay frameworks | The published roles and base pay rates the materials must match | Talent acquisition (Management Team) | no | always |
| Outside programmes and materials | What training providers offer | Training & coaching providers (external party, through an anti-corruption layer) | no | when an outside programme is used |
| Published obligations register | The employment obligations the materials rest on, and changes to them | Compliance (Management Team), read directly (People Enablement 3) | no | when an obligation changes |
| Explanation of a changed obligation | What a changed obligation means for the materials | Regulatory & compliance advisory, on request only; revision does not wait for it (People Enablement 3) | no | when the trainer asks |
| Published privacy requirements | What the materials must meet on privacy | Privacy & data protection; the Privacy officer helps when the trainer is unsure (People Enablement 4) | no | at approval of a release, where published |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Training delivered | That the team's members have been trained | Membership & hiring (Product Team) | no |
| Current hiring and interviewing materials | The released materials, each release approved by `bss:role/people-practice-trainer` | Membership & hiring (Product Team) | no |
| Screening guides | Guides that follow the same practices as the materials | Candidate screening support | no |
| Release version and "under revision" mark | Which release is current, and that it is under revision because an obligation it rests on changed | Membership & hiring (Product Team); Candidate screening support | no |
| Notice of what changed | What changed in a new release | Teams (Membership & hiring) and screeners (Candidate screening support) | no |

## Preconditions

1. The Management Team has published its role and pay frameworks (scenario "The materials agree with the Management Team's frameworks"; `mgmt:capability/role-and-pay-frameworks`).
2. A team asks for the training or picks up the materials (entry, "Starts when"). *Proposed:* Training is offered, not required before a team may interview: no source makes it a condition (entry, open question 2).

## Guarantees

1. The team's members hold the current materials and the team runs its own interviews (scenario "A team is equipped to interview its own candidates").
2. The selection is made by the team, by consensus; Business Support takes no part in it (scenario "The team selects, Business Support does not").
3. What the materials say about roles and pay matches the frameworks, and each release is approved (scenario "The materials agree with the Management Team's frameworks").
4. Screening guides follow the same practices as the materials (scenario "Screening follows the practices teams are trained in").
5. People-practice training & materials publishes and versions each release itself; Service catalog publication lists the service and changes only if the service changes (scenario "A release is versioned and published by People-practice training & materials"; People Enablement 5).
6. When an employment obligation a current release rests on changes in Compliance's published register, the release is marked "under revision" and stays available until the revised release is approved; revision starts from the register and does not wait for Legal's explanation (scenario "A changed obligation marks the release under revision and revision does not wait"; People Enablement 3 and 5). Every read of a release so marked succeeds and returns the release with its mark; `bss.not-ready.materials-release-under-revision` is returned as a notice, not a refusal (open register bss2-047).
7. Teams and screeners are told what changed when a revised release is approved (scenario "Teams and screeners are told what changed"; People Enablement 5).
8. Each release is checked against Privacy & data protection's published requirements at approval; while none is published, revision goes ahead (scenario "A release is checked against the published privacy requirements at approval"; People Enablement 4).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| No framework is published for the role the materials would describe | `bss.not-ready.frameworks-not-published` | The materials state no role or pay rate the framework does not state | Takes it to Talent acquisition (Management Team) |
| The request asks Business Support to take part in the interviews' outcome or the selection | `bss.declined.selection-stays-with-team` | The team is still trained and holds the materials | Selects by consensus itself |
| *Proposed.* An outside training provider cannot deliver a programme | Open | Open: no source covers it | Open |

## Rules enforced

- `bss:catalog/policy/people-practice-materials-follow-management-frameworks`: precondition 1, guarantee 3.
- `bss:catalog/policy/screening-is-advisory`: guarantee 2 (the same principle: Business Support equips, the team decides).
- `pt:catalog/policy/team-selects-its-own-members` and `pt:catalog/invariant/consensus-not-voting`: guarantee 2 (the Product Team's rules, cited).
- `mgmt:catalog/policy/hiring-within-corporate-procedures` and `mgmt:catalog/policy/published-roles-and-base-pay`: what the materials must reflect (the Management Team's rules, cited). The procedures' content is not yet defined.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/hiring-and-interviewing-training` | requires | `mgmt:capability/role-and-pay-frameworks` | Materials can match the frameworks only once they are published (specification, third scenario) |
| `bss:capability/role-and-pay-framework-alignment` | precedes | `bss:capability/hiring-and-interviewing-training` | Stage 3 before stage 6; alignment corrects the materials where they differ |
| `bss:capability/hiring-and-interviewing-training` | precedes | `pt:capability/member-selection-and-hiring` | Same stage; the entry reads the trainer as equipping the team before it interviews. Not `requires`: training is offered, not a condition |
| `mgmt:capability/obligations-register-publication` | triggers | `bss:capability/hiring-and-interviewing-training` | A changed obligation in the published register starts a revision (People Enablement 3) |
| `bss:capability/hiring-and-interviewing-training` | requires | `mgmt:capability/hiring-procedures` | Training teams receive matches the published procedures (graph note; `mgmt:catalog/specification/hiring-procedures`) |
| `bss:capability/hiring-and-interviewing-training` | parallel_with | `bss:capability/member-selection` | Same stage 6 of `bss:journey/member-hiring`; offered on request, not a condition (graph note) |
| `bss:capability/hiring-and-interviewing-training` | precedes | `mgmt:capability/common-member-selection` | Offered when the team is about to interview; not a condition (graph note) |
| `bss:capability/onboarding-and-feedback-materials` | parallel_with | `bss:capability/hiring-and-interviewing-training` | Both at stage 3 of `bss:journey/framework-or-law-change-realignment`; no source orders them (graph note) |

## Links

- Capability entry: [`../capabilities/hiring-and-interviewing-training.md`](../capabilities/hiring-and-interviewing-training.md)
- Specification: [`../specifications/hiring-and-interviewing-training.feature`](../specifications/hiring-and-interviewing-training.feature)
- Rules: [`../policies/people-practice-materials-follow-management-frameworks.md`](../policies/people-practice-materials-follow-management-frameworks.md); [`../policies/screening-is-advisory.md`](../policies/screening-is-advisory.md); [`../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md`](../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md); [`../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md); [`../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md`](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md); [`../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md`](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md)
- Decisions: Business Support domain map, Scope decisions, "People enablement".
- Cross-domain contracts it relies on: [`people-practice-training-materials-to-membership-hiring-training.md`](people-practice-training-materials-to-membership-hiring-training.md); for the other teams' own hiring (fourth open register, bss4-014), [`people-practice-training-materials-to-bss-membership-hiring-training.md`](people-practice-training-materials-to-bss-membership-hiring-training.md), [`people-practice-training-materials-to-tech-membership-hiring-training.md`](people-practice-training-materials-to-tech-membership-hiring-training.md) and [`people-practice-training-materials-to-mgmt-membership-hiring-training.md`](people-practice-training-materials-to-mgmt-membership-hiring-training.md)

## Open questions

1. Stage 6 of `pt:journey/member-hiring` lists the people-practice trainer among the roles of "Interviewing and selection". This contract follows the entry's reading (the trainer equips the team beforehand); to confirm (entry, open question 1). The answer would change stage 6.
2. Whether training is required or offered (entry, open question 2). This contract treats it as offered.
3. What the materials must say about lawful interviewing and selection: outside sources not in the RAG; depends on the US states involved, which are not listed; Canada after (entry, open question 3).
4. The corporate hiring procedures the training must reflect are not defined (entry, open question 4).
5. *Decided 10 December 2026 (open register bss2-047):* on every read of a release marked "under revision", `bss.not-ready.materials-release-under-revision` is returned as a notice, not a refusal; the read succeeds and returns the release with its mark (guarantee 6; `read-current-materials` lists the code as a notice). No error-behaviour row is written for it: the read is not refused (second open register, points confirmed, point 13). No error code says that a release was relied on without the privacy check at approval; that is listed for the error vocabulary. The operation `record-release-under-revision` now marks a release "under revision" (open register bss-090); none yet sends the notice of what changed, which approval carries (entry, open question 5).
6. *Settled in part 10 December 2026 (third open register, bss3-028):* the Business Support, Technical and Management Teams ask for training as a Product Team does (Q-112), from their own selection capability with their own `request-training` event, on new rows from each team's Membership & hiring to People-practice training & materials; Business Support approves nothing about the request. *Settled in part 11 December 2026 (fourth open register, bss4-014 and mgmt4-043):* the rows are drawn and their cross-domain contracts written; this capability also consumes `bss:event/member-selection/training-requested` (id named in bss4-014) and `mgmt:event/member-selection/training-requested` (mgmt4-043). *Settled 11 December 2026 (fifth open register, tech5-044 A, bss5-026; The Board, R-04):* the Technical Team's event is `tech:event/member-selection/hiring-practice-training-requested`, consumed here, sent by `tech:role/membership-coordinator`.
