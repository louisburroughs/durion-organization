---
id: pt:catalog/contract/membership-hiring-to-employment-separation-team-members-resignation
status: accepted
steward: pt:role/membership-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: pt:subdomain/membership-hiring
  to: mgmt:subdomain/employment-separation
  carries: A team member's resignation, passed on for the employment side
  maps: [ontologies/product-team/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [pt:subdomain/membership-hiring, mgmt:subdomain/employment-separation, pt:capability/member-departure-handling, mgmt:capability/offboarding]
sources: [ontologies/product-team/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, ontologies/product-team/domain-models/domain-map.md, ontologies/management/domain-models/domain-map.md, pt:catalog/capability/member-departure-handling, pt:catalog/specification/member-departure-handling, pt:catalog/contract/member-departure-handling, mgmt:catalog/contract/offboarding, mgmt:catalog/invariant/only-management-ends-employment]
---

# Membership & hiring to Employment & separation, a team member's resignation: cross-domain contract

Promises Employment & separation (Management Team) that a Product Team member's resignation, received in the team, is passed on to it for the employment side; and leaves the employment side to it.

## Context-map link realized

- Product Team context map, section 4, Management Team: "Membership & hiring | A team member's resignation, passed on for the employment side | Out to the Management Team" (`ontologies/product-team/domain-models/context-map.md`).
- Management Team context map, Product Teams: "Product Teams | Employment & separation | A team member's resignation, passed on for the employment side | Into the Management Team" (`ontologies/management/domain-models/context-map.md`).

The two maps word it the same. The Management map has the same row for the Business Support Team and the Technical Team; this contract covers the Product Teams' row only.

## Owner

Membership & hiring (Product Team, Management domain) owns what is exposed: the resignation as the team received it. Employment & separation (Management Team) receives it and owns everything of the employment side that follows. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The member's resignation | That a Product Team member has told the team the member is resigning. *Proposed:* What else it holds is Open (open question 1) | yes; held in Membership & hiring, and in Employment & separation once passed on | Once the Membership coordinator has received it in the team. *Proposed:* Any time limit is Open (open question 2) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* Nothing recorded | No source says the team needs anything back from Employment & separation to pass a resignation on. What the team is told afterwards (for instance when the employment ends) is Open (open question 3) | Open | Open |

## Permitted interactions

This is an **agreed message** from the team to the Management Team. It is not an approval: Employment & separation does not approve or decline a resignation through it, and the team asks no permission to pass it on.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Membership & hiring (Product Team) | Receive the member's resignation; pass it to Employment & separation | End or settle anything of the member's employment; pass a team's removal of a member on as a resignation; pass on the content of the member's TMLU (`mgmt:catalog/invariant/only-management-ends-employment`; `pt:catalog/policy/team-keeps-its-own-tmlu-records`; Decisions from review, "Where is a team member's resignation handled?") |
| Employment & separation (Management Team) | Take the resignation and handle the employment side (`mgmt:catalog/contract/offboarding`, Inputs and precondition 1) | Take over the team's side of the departure, which stays with the team (`mgmt:catalog/contract/offboarding`, guarantee 5) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Resignation (of a team member) | Technical Team | In the Technical glossary as a draft; not yet in the Product Team or Management glossary. The invariant's wording: "A resignation is the member's own act" |
| *Proposed.* Employment side | Management Team | Proposed term; not yet in a glossary. The decision's wording: "passes to Employment & separation for the employment side" |
| Departure | Management Team | In the Management glossary: a resignation passed on by the member's team is one kind; a team's removal of a member is not a departure |
| Team removal | Product Team | In the Product Team glossary: it does not end the member's employment |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A resignation is to be passed on and none has been received in the team | `pt.not-ready.resignation-not-received` | Nothing; nothing is passed |
| The team is asked to handle the employment side | `pt.not-permitted.employment-side-outside-the-team` | Employment & separation handles it |
| A team's removal of a member is offered as a resignation | `pt.not-permitted.team-removal-not-a-resignation` | Nothing; Offboarding starts on no team's removal alone (`mgmt.not-permitted.team-removal-not-a-departure`) |
| *Proposed.* The member withdraws a resignation that has been passed on | `pt.withdrawn.resignation-withdrawn-by-member` | Open: the handling is not recorded (open question 4) |

## Links

- Capability contracts on each side: [`member-departure-handling.md`](member-departure-handling.md); Management Team side: [`offboarding.md`](../../../management/knowledge-catalog/contracts/offboarding.md) (`pt:journey/member-resignation`, stage 2).
- Specifications: [`../specifications/member-departure-handling.feature`](../specifications/member-departure-handling.feature)
- Rules: [`only-management-ends-employment`](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md); [`../policies/team-keeps-its-own-tmlu-records.md`](../policies/team-keeps-its-own-tmlu-records.md)
- Decisions: Product Team domain map and Management domain map, Decisions from review, "Where is a team member's resignation handled?"

## Open questions

1. What a resignation passed on holds, and whether the member's reason is ever passed on.
2. Any time within which a resignation is passed on. None is recorded.
3. What Employment & separation tells the team afterwards. Employment & separation sends the team a notice of any departure on its own row (Product Team Management 15); anything further is open.
4. A resignation withdrawn after it has been passed on.
5. Which Management capability takes the resignation in: the Product Team journey names Offboarding at stage 2, and Offboarding's contract lists the resignation among its inputs; `mgmt:journey/voluntary-separation` names no separate intake capability. Offboarding (Employment & separation) takes it in (offboarding entry, Starts when).
6. Whether the three teams' rows (Product Teams, Business Support, Technical) should be one contract written once. The Technical, Business Support and Management Teams' rows each have their own contract (`tech:catalog/contract/membership-hiring-to-employment-separation-team-members-resignation`, `bss:catalog/contract/membership-hiring-to-employment-separation-team-members-resignation`, `mgmt:catalog/contract/membership-hiring-to-employment-separation-management-team-members-resignation`).
7. Law on resignation: none is stated. US federal law first, then the states involved, which are not listed; Canada differs by province. The RAG holds no source.
