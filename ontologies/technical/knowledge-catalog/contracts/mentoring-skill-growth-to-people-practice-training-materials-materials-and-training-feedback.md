---
id: tech:catalog/contract/mentoring-skill-growth-to-people-practice-training-materials-materials-and-training-feedback
status: accepted
steward: tech:role/capability-assessor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/mentoring-skill-growth
  to: bss:subdomain/people-practice-training-materials
  carries: "feedback on people-practice materials and training, aggregated"
  maps: [ontologies/technical/domain-models/context-map.md, ontologies/business-support/domain-models/context-map.md]
graph_nodes: [tech:subdomain/mentoring-skill-growth, bss:subdomain/people-practice-training-materials]
sources:
  - ontologies/technical/domain-models/context-map.md
  - ontologies/business-support/domain-models/context-map.md
  - tech:catalog/capability/learning-effectiveness-review
  - tech:catalog/contract/learning-effectiveness-review
  - bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-038)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-061)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-042)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-040)
---

# Mentoring & skill growth to People-practice training & materials, feedback on materials and training: cross-domain contract

Promises People-practice training & materials (Business Support Team) that what the Technical Team tells it about Business Support's people-practice materials and training is feedback on those materials and that training only, aggregated, naming no member and carrying no assessment, development-plan or coaching content; and leaves what Business Support does with the feedback to Business Support. Feedback on a member's own development stays in the Technical Team.

## Context-map link realized

- Technical Team context map, section 4, Business Support Team: "Mentoring & skill growth | Feedback on Business Support's people-practice materials and training, from Learning effectiveness review, to People-practice training & materials, aggregated with no member names and no assessment, development-plan or coaching content; feedback on a member's own development stays in the team; feedback, not a gate (open register 2, bss2-042) | Out to the team"; Business Support Team context map, Technical Team: "People-practice training & materials | Feedback on Business Support's people-practice materials and training, from Mentoring & skill growth (Learning effectiveness review), aggregated with no member names and no assessment, development-plan or coaching content; feedback, not a gate (open register 2, bss2-042) | Into Business Support".
- Pattern: customer-supplier, the Technical Team as customer of Business Support's materials and training (bss2-042; the cartographer to confirm). It is feedback for `bss:capability/people-practice-materials-feedback`, not a gate.

## Owner

Mentoring & skill growth (Technical Team, Talent Development) owns the meaning of the feedback as sent: what the Technical Team's members said of Business Support's people-practice materials and training, aggregated. People-practice training & materials (Business Support Team, People Enablement) is the supplier whose materials the feedback is about, and owns what follows: whether a training gap is stated and whether the materials change. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

Source capability: `tech:capability/learning-effectiveness-review` (operation `hand-over-materials-feedback`, event `tech:event/learning-effectiveness-review/materials-feedback-handed-over`). Receiving capability: `bss:capability/people-practice-materials-feedback` (operation `record-materials-feedback`, input "Technical Team's aggregated feedback on the materials and training").

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Technical Team's aggregated feedback on the materials and training | What the Technical Team's members said of Business Support's people-practice materials and training, put together so that no member can be named; no assessment, development-plan or coaching content (bss2-042; bss-038, bss-061) | no | After the feedback is collected in Learning effectiveness review (`record-member-feedback`) and the Talent pathway steward hands it over |

Nothing else crosses: member feedback on the team's own talent practices, feedback on a member's own development, assessments, development plans, readiness findings, progress findings and anything said in Business Support coaching stay in the Technical Team (`bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`; open register bss-061).

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Nothing | Business Support returns nothing on this link; its materials reach the Technical Team as Business Support publishes them | no | |

## Permitted interactions

Kind of interface: an **agreed message** from the Technical Team to the Business Support Team. It is not an approval gate in either direction: the feedback obliges Business Support to consider it, not to change its materials, and Business Support's receipt approves nothing in the Technical Team.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Mentoring & skill growth (Talent pathway steward role) | Hand over aggregated feedback on Business Support's people-practice materials and training | Name a member; send an assessment, development plan, progress finding or coaching content; send feedback on a member's own development |
| People-practice training & materials (People-practice trainer role) | Record the feedback; read it, with other teams' and screeners' feedback, in stating a training gap (bss2-040) | Ask for a member's name, assessment or development plan; treat the feedback as a measure of any member |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Training gap | Business Support | Defined by bss2-040; the Technical Team's report from Learning effectiveness review is one of its sources; names no member |
| Development plan | Technical Team | Never crosses |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| Feedback to be handed over names a member, or carries assessment, development-plan, progress-finding or coaching content, or is about a member's own development | `tech.declined.outside-learning-effectiveness-review` | Nothing crosses; the feedback is aggregated and stripped first |
| What was said in Business Support coaching is offered as feedback | `tech.not-permitted.coaching-content-not-used` | Nothing of it is used |

## Links

- Capability contracts on each side: [`learning-effectiveness-review.md`](learning-effectiveness-review.md); Business Support Team: [`people-practice-materials-feedback`](../../../business-support/knowledge-catalog/contracts/people-practice-materials-feedback.md).
- Rules: [`coaching-content-stays-behind-confidentiality-wall`](../../../business-support/knowledge-catalog/policies/coaching-content-stays-behind-confidentiality-wall.md)
- Decisions: open register bss-038 and bss-061 (`ontologies/management/domain-models/reviews/open-register/FINAL-SET.md`); open register 2 bss2-042 and bss2-040 (`ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md`).

## Open questions

1. *Closed:* who may read the raw member feedback (the Talent pathway steward and the Capability assessor only), that it is kept apart from progress records, and that each piece is deleted 12 months after collection unless a legal hold covers it, are decided (P-72, P-27, P-28; Learning effectiveness review, guarantees 9 and 10).
2. How small a group of members may be before aggregated feedback could identify one is not stated anywhere; no rule is proposed here.
