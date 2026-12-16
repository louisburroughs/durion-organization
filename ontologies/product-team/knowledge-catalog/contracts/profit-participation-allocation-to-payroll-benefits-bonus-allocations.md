---
id: pt:catalog/contract/profit-participation-allocation-to-payroll-benefits-bonus-allocations
status: accepted
steward: pt:role/profit-participation-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: pt:subdomain/profit-participation-allocation
  to: mgmt:subdomain/payroll-benefits
  carries: bonus allocations
  maps: [ontologies/product-team/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [pt:subdomain/profit-participation-allocation, mgmt:subdomain/payroll-benefits]
sources: [ontologies/product-team/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, ontologies/product-team/domain-models/domain-map.md, ontologies/management/domain-models/domain-map.md, pt:catalog/capability/bonus-structure-design, pt:catalog/specification/bonus-structure-design, pt:catalog/policy/bonus-structure-within-corporate-rules, "ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 1)", "ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 3)", "ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 4)", "ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 13)", "ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (P-08)", "ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-58)", "ontologies/management/domain-models/reviews/open-register-3/CONFIRMATIONS-3.md (K-15)", mgmt:catalog/contract/bonus-payout]
---

# Profit participation allocation to Payroll & benefits, bonus allocations: cross-domain contract

Promises Payroll & benefits that the bonus allocations a Product Team sends follow by rule from the standing bonus structure the team agreed, so that they can be paid; and promises the team that what it sends is paid as sent, or that only a failing item is returned with reasons, never redecided (steward survey, Finance 1, 3 and 4).

## Context-map link realized

- Product Team context map, Management Team: "Profit participation allocation | bonus allocations | Out to the Management Team" (`ontologies/product-team/domain-models/context-map.md`).
- Management context map, Product Teams: "Product Teams | Payroll & benefits | Bonus allocations from the team's profit participation | Into the Management Team" (`ontologies/management/domain-models/context-map.md`).

The two maps word what crosses differently ("bonus allocations"; "Bonus allocations from the team's profit participation"). The front matter copies the Product Team's row; neither wording is chosen over the other (open question 1).

## Owner

Profit participation allocation (Product Team, Finance) owns the meaning of "bonus allocations": what the team has agreed each member is to be paid as a bonus. Payroll & benefits (Management Team, Human Resources) receives them and pays. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The bonus allocations | The bonus each member covered by the team's standing bonus structure is to be paid, from the bonus portion of the team's profit participation, worked out by rule (Finance 1) | yes; a member's bonus. Held in Profit participation allocation's own record of per-member allocations, and in Payroll & benefits once handed over; never in the team decision record (Finance 4) | When the team has a standing structure and has agreed the bonus portion (`pt:catalog/contract/bonus-structure-design`, preconditions 4 and 5) |
| "Nothing allocated" | That no allocation results for the period; the bonus portion is held (Finance 4) | no | Instead of allocations, for that period |
| A correction or withdrawal before payment | A change to allocations sent and not yet paid; one that changes the split of the profit share is sent only after the team's consensus (Finance 4) | yes | Before payment |
| The team and the period the allocations are for | Which team's profit participation, and for which period | no | With the allocations. *Proposed:* The period is Open (question 3) |
| The recorded consensus decisions they rest on | The ids, in the team decision record, of the team's consensus on its standing bonus structure and on the period's split; Payroll & benefits checks that they are recorded (Human Resources 13) | no | With the allocations. While the team's consensus fails, nothing is sent |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| A failing item | An allocation that failed Payroll & benefits' check of facts (a member of the team during the allocation period, on the payroll record; a leaver is paid pro rata (P-58, K-15); total within the bonus portion), with reasons; only the failing item comes back (Finance 3) | yes; held in Payroll & benefits | When the check fails. *Proposed:* Open: neither map yet shows it coming back (the link is one-way; question 2) |
| *Proposed.* The outcome of the payout | That the allocations were paid | yes; held in Payroll & benefits | Open: not decided (question 2) |
| *Proposed.* When allocations must arrive to be paid in a given payroll | A date or cut-off | no | Open: not recorded (question 3) |

## Permitted interactions

This is an **agreed message**: the team sends what it has decided, and the Management Team carries it out. It is not an approval gate: Payroll & benefits does not approve the team's structure or its allocations (domain map, delegated: "decide its bonus structure within corporate rules").

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Profit participation allocation (Product Team) | Send the bonus allocations that follow from the standing structure, "nothing allocated", or a correction before payment | Send allocations without a standing structure and an agreed bonus portion; send a correction that changes the split before the team's consensus; pay a bonus itself |
| Payroll & benefits (Management Team) | Pay the allocations through payroll as each arrives, by the one route every team uses, with tax withheld. Check only facts: that the consensus decision is recorded; a member of the team during the allocation period, on the payroll record; a leaver is paid pro rata (P-58, K-15); total within the bonus portion; return only a failing item, with reasons (Finance 3; Human Resources 13) | Change who receives what, approve the team's choice, or substitute its judgment for the team's on the structure |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Bonus allocation | Product Team | In the glossary |
| Bonus structure | Product Team | In the glossary |
| Profit participation | Product Team | In the glossary |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The team has no standing structure or has not agreed the bonus portion, or its consensus on either fails | `pt.not-ready.bonus-structure-not-agreed`; `pt.not-ready.bonus-portion-not-agreed` | Nothing: nothing is sent, and nothing is paid while consensus fails (Human Resources 13) |
| Allocations arrive without a recorded consensus decision | `mgmt.not-ready.bonus-allocation-decision-not-recorded` (Management Team) | Payroll pays nothing on them; the team sends the decision's id or reaches consensus first |
| A correction would change the split and the team has not agreed the changed split | `pt.not-ready.profit-share-split-not-agreed` | Nothing: the correction is not sent; the allocations already sent stand |
| An allocation fails Payroll & benefits' check of facts, or cannot be paid | `mgmt.not-ready.bonus-allocation-facts-missing` or `mgmt.not-found.allocated-person-not-on-payroll` (bonus-payout contract, Error behaviour); for a person not in the team or a total over the bonus portion, the code is still to be added there | Payroll returns only the failing item, with reasons; the team corrects it (Finance 3) |

An allocation for a person whose membership changed within the period raises no code: leavers are covered pro rata (P-58, K-15), counted in calendar days (fourth open register, P-08, The Board, 11 December 2026; `bonus-structure-design` guarantee 13). `pt.undecided.bonus-coverage-on-membership-change` is no longer raised here.

## Links

- Capability contracts on each side: [`bonus-structure-design.md`](bonus-structure-design.md); Management side: [`bonus-payout.md`](../../../management/knowledge-catalog/contracts/bonus-payout.md) (Management Team's).
- Specifications: [`../specifications/bonus-structure-design.feature`](../specifications/bonus-structure-design.feature)
- Rules: [`../policies/bonus-structure-within-corporate-rules.md`](../policies/bonus-structure-within-corporate-rules.md); [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md)
- Decisions: steward survey, Finance 1, 3 and 4 (Product Team, `decisions-steward-survey.md`). Management domain map, Human Resources, Payroll & benefits row ("including paying the bonuses teams allocate from their profit participation").

## Open questions

1. The two context maps word what crosses differently; which wording stands is not chosen here.
2. Both maps show the link one-way. A failing item now comes back (Finance 3), so the link needs to be two-way; whether the team is also told that the bonuses were paid is not decided.
3. The period allocations are for, and by when they must arrive, are not recorded.
4. Settled (Finance 3; Human Resources 13; P-58, K-15): Payroll & benefits checks only facts (the recorded consensus decision; a member of the team during the allocation period, on the payroll record; a leaver is paid pro rata; total within the bonus portion) and returns only a failing item, with reasons; no role approves the team's choice.
5. Privacy requirements for a member's bonus crossing this link are not written (Business Support, Privacy & data protection).
6. Settled in part (Human Resources 13): Bonus payout takes every team's allocation by one route and the same checks; whether the other teams' allocations are written as this contract or as their own is for their agents and `mgmt-human-resources`.
