---
id: mgmt:catalog/contract/talent-acquisition-to-people-practice-training-materials-role-and-pay-frameworks
status: accepted
steward: mgmt:role/people-and-pay-framework-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/talent-acquisition
  to: bss:subdomain/people-practice-training-materials
  carries: "Role and pay frameworks out; people-practice training, candidate screening and recruiting-partner support back. Hiring decisions stay with the team that hires."
  maps:
    - ontologies/management/domain-models/context-map.md
    - ontologies/business-support/domain-models/context-map.md
graph_nodes: [mgmt:subdomain/talent-acquisition, bss:subdomain/people-practice-training-materials]
sources:
  - ontologies/management/domain-models/context-map.md
  - ontologies/business-support/domain-models/context-map.md
  - mgmt:catalog/policy/published-roles-and-base-pay
  - bss:catalog/policy/people-practice-materials-follow-management-frameworks
  - bss:catalog/capability/role-and-pay-framework-alignment
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 12)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-050)
---

# Talent acquisition to People-practice training & materials, role and pay frameworks: cross-domain contract

Promises Business Support's People Enablement the Management Team's role and pay frameworks as they are published, so that what a team reads about roles and pay when it hires says the same as the frameworks. This contract covers the frameworks only; see Open questions for what the two maps disagree on.

## Context-map link realized

The two maps word the link differently, and differ in direction and in what comes back; both are quoted and neither is chosen.

- Management context map, "Other Durion teams" (`ontologies/management/domain-models/context-map.md`): Business Support Team | Talent acquisition | "Role and pay frameworks out; people-practice training, candidate screening and recruiting-partner support back. Hiring decisions stay with the team that hires." | Two-way.
- Business Support context map, section 4, Management Team (`ontologies/business-support/domain-models/context-map.md`): People-practice training & materials | "role & pay frameworks" | Into Business Support.

## Owner

Talent acquisition (Human Resources, Management Team) owns the meaning of the role and pay frameworks. People-practice training & materials (People Enablement, Business Support Team) applies them and does not set or reword them (`bss:catalog/policy/people-practice-materials-follow-management-frameworks`).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The role and pay frameworks | The published roles and their base pay rates | no | Once published on the company intranet; again after each revision and after the yearly inflation adjustment |
| The role competencies | The competencies of each role, published with the role (steward survey Human Resources 12; open register mgmt-050); People-practice training & materials reads them, with the frameworks, for its hiring-practice materials and does not set or reword them | no | With each published role |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| A difference that looks like a fault in a framework | What the materials and the framework say differently | no | When Business Support finds one (Business Support entry, Exceptions: it is referred to the Management Team) |

Nothing else is required for the frameworks to be exposed. The training, screening and recruiting-partner support that the Management row names as coming "back" are not inputs to the frameworks; see Open questions.

## Permitted interactions

An agreed message that carries a rule Business Support applies: the Business Support context map lists the role and pay frameworks among "the rules Business Support applies".

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Talent acquisition | Determine, publish and revise the roles, their base pay rates and their competencies | *Proposed:* Open: nothing recorded |
| People-practice training & materials | Align training and materials to the current frameworks; refer a suspected fault back | Set or reword a framework; make materials say something the framework does not; make or gate a hiring decision (it stays with the team that hires) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Role and pay frameworks | Management | Cited by the Business Support glossary under People-practice materials |
| Published role; Base pay; Published pay rate; Pay benchmark | Management | South Carolina market in the US; the corporate headquarters' market in each other country or region |
| People-practice materials | Business Support | "aligned with the Management Team's role and pay frameworks" |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* A framework has changed and People Enablement has not been told | `mgmt.undecided.framework-change-notice` | Open: no agreed message tells People Enablement of a change (gap in `bss:journey/framework-or-law-change-realignment`). Raises the open question |
| A role named in the materials is not in the published frameworks | `mgmt.not-found.role-not-published` | Does not put the role in the materials; refers the difference to the Management Team |

## Links

- Capability contracts on each side: [role-and-pay-frameworks](role-and-pay-frameworks.md); Business Support: [`bss:catalog/contract/role-and-pay-framework-alignment`](../../../business-support/knowledge-catalog/contracts/role-and-pay-framework-alignment.md)
- Specifications: [`../specifications/role-and-pay-frameworks.feature`](../specifications/role-and-pay-frameworks.feature), [`../../../business-support/knowledge-catalog/specifications/role-and-pay-framework-alignment.feature`](../../../business-support/knowledge-catalog/specifications/role-and-pay-framework-alignment.feature)
- Rules: [`../policies/published-roles-and-base-pay.md`](../policies/published-roles-and-base-pay.md), [`../../../business-support/knowledge-catalog/policies/people-practice-materials-follow-management-frameworks.md`](../../../business-support/knowledge-catalog/policies/people-practice-materials-follow-management-frameworks.md)
- Decisions: Management domain map, Decisions from review, "How are roles and base pay set?"; steward survey Human Resources 12; open register mgmt-050

## Open questions

1. The maps disagree. The Management row is two-way and names people-practice training, candidate screening and recruiting-partner support coming "back"; the Business Support row is one-way, into People-practice training & materials only, and its map shows training and screened candidates flowing to the Product Teams. This contract covers only the part both rows share.
2. The hiring procedures: the hiring-procedures specification has People Enablement align training and screening criteria to them, but neither map's row carries the hiring procedures to Business Support. No contract is written for that hand-over.
3. Applicant and non-hire records: the selected person's applicant record goes from Candidate screening support to Talent acquisition on the team's hand-over notice (Management 3; BSS context map). No cross-domain contract is written for it yet; non-hire records stay in Candidate screening support (People Enablement 2), and no row carries anything about them.
4. Pay wording in hiring materials may be bound by pay-disclosure and equal-pay rules (US federal and the states involved, which are not listed; then Canada). No source is in the RAG.
