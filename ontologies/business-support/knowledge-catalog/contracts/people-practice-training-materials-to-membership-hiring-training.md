---
id: bss:catalog/contract/people-practice-training-materials-to-membership-hiring-training
status: accepted
steward: bss:role/people-practice-trainer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/people-practice-training-materials
  to: pt:subdomain/membership-hiring
  carries: people-practice training
  maps: [ontologies/business-support/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md]
graph_nodes: [bss:subdomain/people-practice-training-materials, pt:subdomain/membership-hiring]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md, ontologies/business-support/domain-models/domain-map.md, bss:catalog/capability/hiring-and-interviewing-training, bss:catalog/specification/hiring-and-interviewing-training, bss:catalog/capability/role-and-pay-framework-alignment, bss:catalog/policy/people-practice-materials-follow-management-frameworks, pt:catalog/capability/member-selection-and-hiring, ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 5), ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 6), bss:catalog/contract/people-practice-materials-feedback, ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-047)]
---

# People-practice training & materials to Membership & hiring, people-practice training: cross-domain contract

Promises a Product Team training and current materials on people practice, so it can run its own hiring. For this journey it covers hiring and interviewing only; onboarding and feedback training cross the same link and are outside this slice.

## Context-map link realized

- Business Support context map, section 4, Product Teams: "People-practice training & materials | people-practice training; the team's feedback on the materials, and a new or rebuilding team's request for hiring readiness, back | Two-way" (`ontologies/business-support/domain-models/context-map.md`).
- Product Team context map, Business Support Team: "Membership & hiring | people-practice training ⇄ feedback on the materials, a new or rebuilding team's request for hiring readiness | Two-way" (`ontologies/product-team/domain-models/context-map.md`).

The two maps agree.

## Owner

People-practice training & materials (Business Support Team, People Enablement) owns the training and materials. Membership & hiring (Product Team) is its customer. What the materials say about roles and pay is the Management Team's: Business Support applies the frameworks and does not set or reword them. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Hiring and interviewing training | Training of the team's members in how to hire and interview | no | When a team asks |
| Hiring and interviewing materials | The current released materials, whose role and pay wording matches the published frameworks | no | Published; a team may pick them up when it opens a vacancy (stage 3) or interviews (stage 6) |
| Release version and "under revision" mark | Which release is current, and that it is under revision because an obligation it rests on changed (People Enablement 5) | no | With every release; the mark from the moment the obligation changes until the revised release is approved |
| Notice of what changed | What changed in a new release (People Enablement 5) | no | When a revised release is approved |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Request for training | That the team wants training | no | For training; the materials need no request. The team's own event `pt:event/member-selection-and-hiring/training-requested`, from `request-training` (second confirmation cycle, Q-112) |
| Feedback on the materials | What the team found about the materials it used; names no member | no | When the team gives feedback (People Enablement 6) |
| Request for hiring readiness | A new or rebuilding team's request | no | *Proposed:* When a new or rebuilding team asks; the wording beyond the context-map row is open (`bss:journey/new-team-hiring-readiness`) |

## Permitted interactions

This is a **service the team requests**, with materials published for any team to use. It is never a routine approval gate: no source makes training a condition of interviewing (capability entry, open question 2).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Membership & hiring (Product Team) | Ask for training, or not; use the materials; interview and select by consensus | Hand the selection to Business Support |
| People-practice training & materials | Train the team; release materials aligned with the frameworks; refer a suspected fault in a framework to the Management Team | Take part in the selection; state a role or pay rate the framework does not state; make training a condition of hiring |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| People-practice materials | Business Support | The link's own wording, "people-practice training", is not a glossary term |
| Role and pay frameworks | Management | Owned by the Management Team; kept in Talent acquisition |
| Published role | Management | Not a role in a role map |
| Vacancy | Management | A journey term; candidate only |
| Selection (of a member) | Product Team | The team's consensus choice |
| Consensus | Product Team | |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| No framework is published for the role the team is hiring for | `bss.not-ready.frameworks-not-published` | Takes it to Talent acquisition (Management Team) |
| The team asks Business Support to take part in the selection | `bss.declined.selection-stays-with-team` | Selects by consensus itself |
| The materials and a framework differ and the fault looks like the framework's | `bss.declined.framework-fault-referred` | Uses the published framework; waits for the Management Team |
| *Proposed.* A framework changes while the team's vacancy is open | `bss.undecided.framework-change-during-open-vacancy` | Raises the open question |

## Links

- Capability contracts on each side: [`hiring-and-interviewing-training.md`](hiring-and-interviewing-training.md); [`role-and-pay-framework-alignment.md`](role-and-pay-framework-alignment.md); Product Team side: the contract for `pt:capability/member-selection-and-hiring`, written by the Product Team's agent (entry: [`../../../product-team/knowledge-catalog/capabilities/member-selection-and-hiring.md`](../../../product-team/knowledge-catalog/capabilities/member-selection-and-hiring.md)).
- Specifications: [`../specifications/hiring-and-interviewing-training.feature`](../specifications/hiring-and-interviewing-training.feature); [`../specifications/role-and-pay-framework-alignment.feature`](../specifications/role-and-pay-framework-alignment.feature)
- Rules: [`../policies/people-practice-materials-follow-management-frameworks.md`](../policies/people-practice-materials-follow-management-frameworks.md); [`../policies/screening-is-advisory.md`](../policies/screening-is-advisory.md); [`../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md`](../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md)
- Decisions: Business Support domain map, Scope decisions, "People enablement".

## Open questions

1. Whether the people-practice trainer's place at stage 6 means more than equipping the team beforehand (capability entry, open question 1).
2. Whether the aligned materials reach the team at stage 3 through this link, or the team simply relies on materials already aligned (alignment entry, open question 2).
3. *Decided 7 December 2026 (People Enablement 5):* People-practice training & materials publishes and versions its releases, marks a release "under revision" when its obligation changes, and tells teams what changed; the service catalog only lists the service. *Decided 10 December 2026 (open register bss2-047):* a read of a release so marked is not refused; the release comes with its mark (Exposed) and the notice `bss.not-ready.materials-release-under-revision`, listed on the capability's `read-current-materials` operation. No error-behaviour row is written for it here (second open register, points confirmed, point 13).
4. Extending Exposed to onboarding and feedback training is owed (`onboarding-and-feedback-materials` contract, Links).
