---
id: tech:catalog/contract/team-budget-profit-share-allocation-to-payroll-benefits-bonus-allocations
status: accepted
steward: tech:role/team-budget-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/team-budget-profit-share-allocation
  to: mgmt:subdomain/payroll-benefits
  carries: Bonus allocations
  maps: [ontologies/technical/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [tech:subdomain/team-budget-profit-share-allocation, mgmt:subdomain/payroll-benefits]
sources:
  - ontologies/technical/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - tech:catalog/capability/profit-share-allocation
  - tech:catalog/specification/profit-share-allocation
  - tech:catalog/contract/profit-share-allocation
  - mgmt:catalog/contract/bonus-payout
  - mgmt:catalog/policy/profit-sharing-follows-team-membership
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 13)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (tech3-040, conflict A10)
  - ontologies/management/domain-models/reviews/open-register-3/CONFIRMATIONS-3.md (K-03, K-06, K-15)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-58)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-044, mgmt4-009, C52)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-08)
---

# Team budget & profit-share allocation to Payroll & benefits, bonus allocations: cross-domain contract

Promises Payroll & benefits (Management Team) that what it receives from the Technical Team is the team's allocation of its profit share for a period, with its stated basis, and nothing else; and leaves paying, withholding and the payroll checks to Payroll & benefits. Written in the fourth open register (mgmt4-009, for the row of tech3-040 and conflict A10), with the basis rule of tech4-044.

## Context-map link realized

- Technical Team context map, section 4, Management Team: "Team budget & profit-share allocation | Bonus allocations | Out to the team" (`ontologies/technical/domain-models/context-map.md`).
- Management Team context map, Technical Team: "Technical Team | Payroll & benefits | Bonus allocations from the team's profit-share allocation | Into the Management Team" (`ontologies/management/domain-models/context-map.md`).

The two maps word it nearly the same; the Management map adds "from the team's profit-share allocation". The Product Team and Business Support rows to Payroll & benefits are not this contract.

## Owner

Team budget & profit-share allocation (Technical Team, Team Management) owns what is exposed: the team's allocation and its basis. Payroll & benefits (Management Team) receives it and owns everything of the payout: the payroll checks, withholding and payment (Human Resources 13; `mgmt:catalog/contract/bonus-payout`). (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The allocation, for payout | For each member allocated a part: the person, the amount and the allocating team, for the period | yes; held in Team budget & profit-share allocation, and in Payroll & benefits once received | Once the team has agreed the allocation by consensus, or the Management Team's binding decision on it has been recorded (below) |
| Its basis | "Team consensus" (the team's recorded consensus decision), or "Management Team decision, K-03, K-06" (the Management Team's binding decision, recorded by the team's Consensus facilitator after the team and Business Support's facilitation both failed) (tech4-044) | no | With the allocation |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Nothing before it is sent | Payroll asks the team for nothing before the allocation is passed on; its own checks (recorded decision, payroll status, total) are on its side (Bonus payout) | no | never |
| *Proposed.* Whether the allocation was paid | Open: the bonus payout contract leaves the receiver open (`profit-share-allocation`, open question 10) | Open | Open |

## Permitted interactions

This is an **agreed message** from the team to the Management Team, by the one route every team's allocation takes (Human Resources 13). It is not an approval: Payroll & benefits does not approve the team's allocation through it; it checks the recorded decision, payroll status and total before paying.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Team budget & profit-share allocation (Technical Team); `tech:operation/profit-share-allocation/hand-over-agreed-allocation`, called by the Team budget steward | Pass on the allocation with its stated basis; *Proposed:* withdraw or change an allocation it has passed on (`mgmt.withdrawn.bonus-allocation-withdrawn`; bonus-payout guarantees 8 and 9: a correction before payment replaces the allocation, after a pay run it is a new record) | Pass on a proposal the team has not agreed and no binding Management Team decision has set; pass on anything while neither exists (guarantee 7 of `profit-share-allocation`); pay anyone or change base pay |
| Payroll & benefits (Management Team); Bonus payout | Check the recorded decision, payroll status and total (a member of the team during the allocation period, on the payroll record; a leaver is paid pro rata (P-58, K-15)), and pay in the normal run with withholding | Change the team's allocation or its basis; treat a proposal as the allocation |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Agreed allocation (of the profit share) | Technical Team | Only an agreed allocation, or one the Management Team set under K-03 and K-06, is passed on |
| Bonus allocation | Management Team | Payroll's term for the same fact as received |

## Events

| Direction | Event | Operation | Note |
| --- | --- | --- | --- |
| Out | `tech:event/profit-share-allocation/bonus-allocations-agreed` | `tech:operation/profit-share-allocation/hand-over-agreed-allocation` | The id named in `bonus-payout.md` open question 7. Bonus payout's `record-bonus-allocations` consumes it (fifth open register, mgmt5-072) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The allocation is to be passed on and the team has not agreed it and no binding Management Team decision exists | `tech.not-ready.profit-share-allocation-not-agreed` | Nothing; nothing is passed on |
| *Proposed.* The team withdraws or changes an allocation it has passed on | `mgmt.withdrawn.bonus-allocation-withdrawn` | As the bonus payout contract says |

## Links

- Capability contracts on each side: [`profit-share-allocation.md`](profit-share-allocation.md); Management Team side: [`bonus-payout`](../../../management/knowledge-catalog/contracts/bonus-payout.md).
- Specifications: [`../specifications/profit-share-allocation.feature`](../specifications/profit-share-allocation.feature)
- Rules: [`profit-sharing-follows-team-membership`](../../../management/knowledge-catalog/policies/profit-sharing-follows-team-membership.md)
- Decisions: Management steward survey, Human Resources 13 (one route); third open register, tech3-040 and conflict A10 (the row); The Board, K-03 and K-06 (the Management Team's binding decision on an allocation); fourth open register, tech4-044 and mgmt4-009 (the basis and this contract); P-58 and K-15 (a leaver is paid pro rata).

## Open questions

1. Whether the team is told that its allocation has been paid (no row carries anything back).
2. Whether the three teams' bonus-allocation contracts (Product Team, Business Support, Technical) should be one contract written once.
3. Law on bonus pay and withholding: US federal first, then the states involved, which are not listed (E-02 parked); Canada differs by province. The Management RAG's research note on bonus pay and withholding is the evidence; nothing is stated here.
