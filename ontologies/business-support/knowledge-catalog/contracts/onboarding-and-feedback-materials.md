---
id: bss:catalog/contract/onboarding-and-feedback-materials
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: bss:capability/onboarding-and-feedback-materials
graph_nodes: [bss:capability/onboarding-and-feedback-materials]
sources: [bss:catalog/capability/onboarding-and-feedback-materials, bss:catalog/specification/onboarding-and-feedback-materials, bss:catalog/policy/people-practice-materials-follow-management-frameworks, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 3; 4; 5), ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-090), ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-047)]
---

# Onboarding and feedback training and materials: capability contract

Promises a team training in onboarding new members and in giving each other feedback, and the current materials for both, so it can do both itself. It sits in People-practice training & materials. Business Support onboards nobody for another team and gives no feedback on a team's behalf.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Request for training or materials | That a team wants onboarding or feedback training, or picks up the published materials | Membership & hiring (Product Team). For the Technical and Management Teams: Open, no context-map row (entry, open question 9) | no | when a team is trained; the materials need no request |
| Published role and pay frameworks | The published roles and base pay rates the materials must match | Talent acquisition (Management Team) | no | always |
| Materials affected by a change | Which onboarding and feedback materials a changed framework touches | People-practice training & materials (from `bss:capability/role-and-pay-framework-alignment`, same subdomain) | no | when a framework changes |
| Published obligations register | The employment obligations the materials rest on, and changes to them | Compliance (Management Team), read directly (People Enablement 3); no context-map row yet | no | when an employment obligation changes |
| Explanation of a changed employment obligation | What a changed obligation means for the materials | Regulatory & compliance advisory, on request only; revision does not wait for it (People Enablement 3). No context-map row yet (entry, open question 2) | no | when the trainer asks |
| Published privacy requirements | What the materials must meet on privacy | Privacy & data protection; the Privacy officer helps when the trainer is unsure (People Enablement 4) | no | at approval of a release, where published |
| Outside programmes and materials | What training providers offer | Training & coaching providers (external party, through an anti-corruption layer) | no | when an outside programme is used |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Training delivered | That the team has been trained; nothing about an individual | Membership & hiring (Product Team) | no |
| Current onboarding and feedback materials | The released materials, each release approved by the candidate role `bss:role/people-practice-trainer` | Membership & hiring (Product Team); other teams: Open (entry, open question 9) | no |
| Practices for coaching to reinforce | The practices the training teaches | Team & individual coaching (context map, section 1, "people-practice coaching") | no |
| Release version and "under revision" mark | Which release is current, and that it is under revision because an obligation it rests on changed | Teams that use the materials | no |
| Notice of what changed | What changed in a new release | Teams and screeners (Candidate screening support) | no |

## Preconditions

1. The Management Team has published its role and pay frameworks (scenario "The materials agree with the Management Team's frameworks"; `mgmt:capability/role-and-pay-frameworks`).
2. One of the entry's starting events has occurred: a team asks for the training or picks up the materials, or the materials are to be revised (entry, "Starts when"). Training is offered, not required before a team onboards a member: no source makes it a condition (entry, open question 5).
3. For a revision after a framework change: the materials the change affects have been identified (scenario "A changed framework is carried into the materials"; `bss:capability/role-and-pay-framework-alignment`).

## Guarantees

1. The team holds the current onboarding and feedback materials and uses them itself (scenario "A team is equipped to onboard its new members and give feedback").
2. Business Support does not onboard the team's new member and gives no feedback on the team's behalf; onboarding stays in the team's own Membership & hiring (scenario "The team onboards and gives feedback, Business Support does not").
3. What the materials say about roles and pay matches the frameworks, and each release is approved by the people-practice trainer (scenario "The materials agree with the Management Team's frameworks").
4. After a framework change, the current materials reflect the changed framework once the revised release is approved (scenario "A changed framework is carried into the materials").
5. A release that is not approved is never the current materials; a team that picks the materials up receives the last approved release (scenario "A release that is not approved is not the current materials").
6. People-practice training & materials publishes and versions each release itself; Service catalog publication lists the service and changes only if the service changes (People Enablement 5; no scenario of its own here, see the hiring and interviewing specification).
7. When an employment obligation a current release rests on changes in Compliance's published register, the release is marked "under revision" and stays available until the revised release is approved; revision starts from the register and does not wait for Legal's explanation (scenario "A changed obligation is read from the register and revision does not wait"; People Enablement 3 and 5). Every read of a release so marked succeeds and carries a notice, never a refusal (scenario "A release under revision is read with a notice, not refused"; open register bss2-047).
8. Teams and screeners are told what changed when a revised release is approved (scenario "Teams and screeners are told what changed"; People Enablement 5).
9. Each release is checked against Privacy & data protection's published requirements at approval; while none is published, revision goes ahead (scenario "A release is checked against the published privacy requirements at approval"; People Enablement 4).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| No framework is published for a role the materials would describe | `bss.not-ready.frameworks-not-published` | The materials state no role or pay rate the framework does not state | Takes it to Talent acquisition (Management Team) |
| Business Support is asked to onboard a team's new member or to give feedback on the team's behalf | `bss.declined.onboarding-and-feedback-stay-with-team` | The team is still trained and holds the materials | Onboards the member and gives the feedback itself; may ask for coaching (Team & individual coaching) |
| A drafted release is to be relied on and the people-practice trainer has not approved it | `bss.not-ready.materials-release-not-approved` | The last approved release stays current | Takes the draft to approval |
| A release marked "under revision" is read (a notice, not a refusal; open register bss2-047) | `bss.not-ready.materials-release-under-revision` | The read succeeds and returns the release with its mark; nothing is withheld | Uses the release knowing it is under revision, or waits for the revised release |
| The people-practice trainer declines a drafted release | `bss.declined.materials-release-not-accepted` | The draft does not stand; the last approved release stays current | Changes the draft and proposes it again |
| A changed employment obligation is to be carried into the materials and neither the register nor an explanation asked of Regulatory & compliance advisory says what the materials must then state | `bss.undecided.changed-obligation-content-for-materials` | The materials are not changed on a guess; the current release stays marked "under revision" | Asks Regulatory & compliance advisory; raises the open question if the content is still not known (entry, open question 2) |
| The request concerns onboarding of technical talent, where the boundary with the Technical Team's own onboarding is not drawn | `bss.undecided.technical-onboarding-boundary` | Nothing is changed in the Technical Team's onboarding | Stops and raises the open question (entry, open question 3) |
| The materials are revised while a team is being trained or is onboarding a member with the earlier release | `bss.undecided.materials-revised-during-use` | The revised release is current once approved; which release applies to the team is not decided | Raises the open question (entry, open question 7) |
| An outside training provider cannot deliver a programme | `bss.undecided.outside-training-programme-not-delivered` | Open: no source covers it | Raises the open question (entry, open question 10) |

## Rules enforced

- `bss:catalog/policy/people-practice-materials-follow-management-frameworks`: precondition 1, guarantees 3 and 4.
- `mgmt:catalog/policy/published-roles-and-base-pay`: precondition 1 (the Management Team's rule, cited, not restated).
- Guarantee 2 rests on the Business Support domain map, Scope decisions, "People enablement" ("limited to training, materials, preliminary screening and finding recruiting partners"); no policy entry states it for onboarding and feedback yet.

## Related capabilities

Edges within `bss:journey/framework-or-law-change-realignment`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/onboarding-and-feedback-materials` | requires | `mgmt:capability/role-and-pay-frameworks` | Materials can match the frameworks only once they are published (precondition 1) |
| `bss:capability/role-and-pay-framework-alignment` | precedes | `bss:capability/onboarding-and-feedback-materials` | Stage 2 (assessment of the materials affected) before stage 3 (update) |
| `bss:capability/legal-constraint-explanation` | precedes | `bss:capability/onboarding-and-feedback-materials` | Stage 2 before stage 3. Not `requires`. *Decided 7 December 2026 (People Enablement 3):* the explanation is on request and revision does not wait for it, so this order no longer holds; the edge's removal is listed for the graph |
| `mgmt:capability/obligations-register-publication` | triggers | `bss:capability/onboarding-and-feedback-materials` | *Proposed for the graph (People Enablement 3):* a changed obligation in the published register starts a revision. Not yet a graph edge |
| `bss:capability/onboarding-and-feedback-materials` | parallel_with | `bss:capability/hiring-and-interviewing-training` | Both at stage 3; no source orders them |
| `bss:capability/onboarding-and-feedback-materials` | parallel_with | `bss:capability/screening-criteria-definition` | Both at stage 3; no source orders them |

## Links

- Capability entry: [`../capabilities/onboarding-and-feedback-materials.md`](../capabilities/onboarding-and-feedback-materials.md)
- Specification: [`../specifications/onboarding-and-feedback-materials.feature`](../specifications/onboarding-and-feedback-materials.feature)
- Rules: [`../policies/people-practice-materials-follow-management-frameworks.md`](../policies/people-practice-materials-follow-management-frameworks.md); [`../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md`](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md)
- Decisions: Business Support domain map, Scope decisions, "People enablement".
- Cross-domain contracts it relies on: [`people-practice-training-materials-to-membership-hiring-training.md`](people-practice-training-materials-to-membership-hiring-training.md). That contract realizes the row "people-practice training", Out to the team, and at present exposes hiring and interviewing only; its open question 4 says the same link carries onboarding and feedback training. It is to be extended, not duplicated. The row "role & pay frameworks", Into Business Support, is the Management Team's to write.

## Open questions

1. How People Enablement learns of a changed framework or procedure: no agreed message (entry, open question 1). For an employment obligation it reads Compliance's published register (People Enablement 3).
2. What the materials must say after a change in employment law (entry, open question 2). United States federal and state law first, the states not listed; Canada after. Legal's explanation is on request (People Enablement 3).
3. The boundary with the Technical Team's onboarding of technical talent (entry, open question 3).
4. *Decided 7 December 2026 (People Enablement 5):* teams and screeners are told what changed (guarantee 8). The operation `record-release-under-revision` marks a release "under revision" (open register bss-090); approval carries the notice of what changed. *Decided 10 December 2026 (open register bss2-047):* on every read of a release marked "under revision", `bss.not-ready.materials-release-under-revision` is returned as a notice, not a refusal (error behaviour).
5. Whether training is required or offered (entry, open question 5). This contract treats it as offered.
6. Which release applies to a team mid-training or mid-onboarding when the materials are revised (entry, open question 7).
7. People-practice training for the Technical and Management Teams has no context-map row (entry, open question 9).
