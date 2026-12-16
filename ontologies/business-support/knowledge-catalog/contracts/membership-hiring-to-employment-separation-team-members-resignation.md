---
id: bss:catalog/contract/membership-hiring-to-employment-separation-team-members-resignation
status: accepted
steward: bss:role/bss-membership-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/membership-hiring
  to: mgmt:subdomain/employment-separation
  carries: A team member's resignation, passed on for the employment side
  maps: [ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [bss:subdomain/membership-hiring, mgmt:subdomain/employment-separation]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, ontologies/business-support/domain-models/domain-map.md, ontologies/management/domain-models/domain-map.md, bss:catalog/capability/resignation-receipt, bss:catalog/specification/resignation-receipt, bss:catalog/contract/resignation-receipt, mgmt:catalog/contract/offboarding, mgmt:catalog/invariant/only-management-ends-employment]
---

# Membership & hiring to Employment & separation, a team member's resignation: cross-domain contract

Promises Employment & separation (Management Team) that a Business Support Team member's resignation, received in the team, is passed on to it for the employment side; and leaves the employment side to it.

## Context-map link realized

- Business Support context map, Management Team: "Membership & hiring | A team member's resignation, passed on for the employment side | Out to the team" (`ontologies/business-support/domain-models/context-map.md`).
- Management Team context map, Business Support Team: "Business Support Team | Employment & separation | A team member's resignation, passed on for the employment side | Into the Management Team" (`ontologies/management/domain-models/context-map.md`).

The two maps word it the same. The Management map has the same row for the Product Teams and the Technical Team; this contract covers the Business Support Team's row only. The Technical Team's row has its own contract (`tech:catalog/contract/membership-hiring-to-employment-separation-team-members-resignation`), which this one follows.

## Owner

Membership & hiring (Business Support Team, Team Management) owns what is exposed: the resignation as the team received it. Employment & separation (Management Team) receives it and owns everything of the employment side that follows. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The member's resignation | That a Business Support Team member has told the team the member is resigning. *Proposed:* What else it holds is Open (open question 1) | yes; held in Membership & hiring, and in Employment & separation once passed on | Once a person holding the Business Support membership coordinator role has received it in the team. *Proposed:* Any time limit is Open (open question 2) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* Nothing recorded | No source says the team needs anything back from Employment & separation to pass a resignation on. What the team is told afterwards is Open (open question 3) | Open | Open |

## Permitted interactions

This is an **agreed message** from the team to the Management Team. It is not an approval: Employment & separation does not approve or decline a resignation through it, and the team asks no permission to pass it on.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Membership & hiring (Business Support Team) | Receive the member's resignation; pass it to Employment & separation | End, settle or change anything of the member's employment (`mgmt:catalog/invariant/only-management-ends-employment`; Decisions from review, "Where is a team member's resignation handled?") |
| Employment & separation (Management Team) | Take the resignation and handle the employment side (`mgmt:catalog/contract/offboarding`, inputs and guarantee 5) | *Proposed:* Take over the team's side of the departure, which stays with the team (`mgmt:catalog/contract/offboarding`, guarantee 5) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| *Proposed.* Resignation (of a team member) | Technical Team | In the Technical Team glossary (draft); not yet in the Business Support glossary. Whether one definition serves every team is open (open question 6) |
| *Proposed.* Employment side | Management Team | Proposed term; not yet in a glossary. The decision's wording: "passes to Employment & separation for the employment side" |
| Offboarding | Management Team | In the Management glossary: closing out the employment of anyone who leaves, including "by resignation passed on by the member's team" |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A resignation is to be passed on and none has been received in the team | `bss.not-ready.resignation-not-received` | Nothing; nothing is passed |
| The person concerned is not a member of the Business Support Team | `bss.not-found.person-not-a-team-member` | Nothing; the resignation comes from the person's own team |
| The team is asked to handle the employment side | `bss.not-permitted.employment-side-outside-the-team` | Employment & separation handles it |
| *Proposed.* The member withdraws a resignation that has been passed on | `bss.withdrawn.resignation-withdrawn-by-member` | Open: the handling is not recorded (open question 4) |

## Links

- Capability contracts on each side: [`resignation-receipt.md`](resignation-receipt.md); Management Team side: `mgmt:catalog/contract/offboarding`.
- Specifications: [`../specifications/resignation-receipt.feature`](../specifications/resignation-receipt.feature)
- Rules: [`only-management-ends-employment`](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md)
- Decisions: Business Support domain map and Management domain map, Decisions from review, "Where is a team member's resignation handled?"

## Open questions

1. What a resignation passed on holds, and whether the member's reason is ever passed on.
2. Any time within which a resignation is passed on. None is recorded.
3. What Employment & separation tells the team afterwards. No row carries anything back; the offboarding contract leaves "What the person's team is told" open.
4. A resignation withdrawn after it has been passed on.
5. Settled; no longer open: Offboarding takes the resignation in (`bss:journey/member-resignation`, stage 2; Management offboarding entry, Starts when; `offboarding.feature`).
6. Whether the rows of the three teams (Product Team, Business Support, Technical) and the Management Team's own should be one contract written once, with one glossary term.
7. Settled; no longer open: a retirement travels by the resignation route (Management offboarding entry, Exceptions; steward survey, Human Resources 2, as amended).
8. Law on resignation: none is stated. US federal law first, then the states involved, which are not listed; Canada differs by province. The RAG holds no source.
