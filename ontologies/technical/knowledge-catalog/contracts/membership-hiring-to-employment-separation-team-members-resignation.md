---
id: tech:catalog/contract/membership-hiring-to-employment-separation-team-members-resignation
status: accepted
steward: tech:role/membership-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/membership-hiring
  to: mgmt:subdomain/employment-separation
  carries: A team member's resignation, passed on for the employment side
  maps: [ontologies/technical/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [tech:subdomain/membership-hiring, mgmt:subdomain/employment-separation, tech:capability/membership-change-handling]
sources: [ontologies/technical/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, ontologies/technical/domain-models/domain-map.md, ontologies/management/domain-models/domain-map.md, tech:catalog/capability/membership-change-handling, tech:catalog/specification/membership-change-handling, tech:catalog/contract/membership-change-handling, mgmt:catalog/invariant/only-management-ends-employment, mgmt:catalog/contract/offboarding]
---

# Membership & hiring to Employment & separation, a team member's resignation: cross-domain contract

Promises Employment & separation (Management Team) that a Technical Team member's resignation, received in the team, is passed on to it for the employment side; and leaves the employment side to it.

## Context-map link realized

- Technical Team context map, section 4, Management Team: "Membership & hiring | A team member's resignation, passed on for the employment side | Out to the team" (`ontologies/technical/domain-models/context-map.md`).
- Management Team context map, Technical Team: "Technical Team | Employment & separation | A team member's resignation, passed on for the employment side | Into the Management Team" (`ontologies/management/domain-models/context-map.md`).

The two maps word it the same. The Management map has the same row for the Product Teams and the Business Support Team; this contract covers the Technical Team's row only.

## Owner

Membership & hiring (Technical Team, Team Management) owns what is exposed: the resignation as the team received it. Employment & separation (Management Team) receives it and owns everything of the employment side that follows. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The member's resignation | That a Technical Team member has told the team the member is resigning. *Proposed:* What else it holds is Open (open question 1) | yes; held in Membership & hiring, and in Employment & separation once passed on | Once the Membership coordinator has received it in the team. *Proposed:* Any time limit is Open (open question 2) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* Nothing recorded | No source says the team needs anything back from Employment & separation to pass a resignation on. What the team is told afterwards (for instance when the employment ends, which the team's membership follows) is Open (open question 3) | Open | Open |

## Permitted interactions

This is an **agreed message** from the team to the Management Team. It is not an approval: Employment & separation does not approve or decline a resignation through it, and the team asks no permission to pass it on.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Membership & hiring (Technical Team) | Receive the member's resignation; pass it to Employment & separation; adjust the team's own membership | End, settle or change anything of the member's employment (`mgmt:catalog/invariant/only-management-ends-employment`; Decisions from review, "Where is a team member's resignation handled?") |
| Employment & separation (Management Team) | Take the resignation and handle the employment side | *Proposed:* Open: nothing recorded |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Resignation (of a team member) | Technical Team | Draft. The invariant's wording: "A resignation is the member's own act" |
| Employment side | Management Team | Draft. The decision's wording: "passes to Employment & separation for the employment side" |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A resignation is to be passed on and none has been received in the team | `tech.not-ready.resignation-not-received` | Nothing; nothing is passed |
| The team is asked to handle the employment side | `tech.not-permitted.employment-side-outside-the-team` | Employment & separation handles it |
| *Proposed.* The member withdraws a resignation that has been passed on | `tech.withdrawn.resignation-withdrawn-by-member` | Open: the handling is not recorded (open question 4) |

## Links

- Capability contracts on each side: [`membership-change-handling.md`](membership-change-handling.md); Management Team side: [`offboarding`](../../../management/knowledge-catalog/contracts/offboarding.md) (`tech:journey/member-resignation`, stage 2).
- Specifications: [`../specifications/membership-change-handling.feature`](../specifications/membership-change-handling.feature)
- Rules: [`only-management-ends-employment`](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md)
- Decisions: Technical Team domain map and Management domain map, Decisions from review, "Where is a team member's resignation handled?"

## Open questions

1. What a resignation passed on holds, and whether the member's reason is ever passed on.
2. Any time within which a resignation is passed on. None is recorded.
3. What Employment & separation tells the team afterwards. No row carries anything back.
4. A resignation withdrawn after it has been passed on.
5. *Closed (Management side: offboarding entry, Starts when; offboarding.feature):* Offboarding takes the resignation in.
6. Whether the three teams' rows (Product Team, Business Support, Technical) should be one contract written once. The Product Team and Business Support rows each have their own contract.
7. Law on resignation: none is stated. US federal law first, then the states involved, which are not listed; Canada differs by province. The RAG holds no source.
