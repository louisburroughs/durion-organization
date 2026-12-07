---
id: pt:catalog/contract/profit-participation-allocation-to-payroll-benefits-bonus-allocations
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: cross-domain
context_map_link:
  from: pt:subdomain/profit-participation-allocation
  to: mgmt:subdomain/payroll-benefits
  carries: bonus allocations
  maps: [ontologies/product-team/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [pt:subdomain/profit-participation-allocation, mgmt:subdomain/payroll-benefits]
sources: [ontologies/product-team/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, ontologies/product-team/domain-models/domain-map.md, ontologies/management/domain-models/domain-map.md, pt:catalog/capability/bonus-structure-design, pt:catalog/specification/bonus-structure-design, pt:catalog/policy/bonus-structure-within-corporate-rules, "ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 1)", "ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 3)", "ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 4)"]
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
| The team and the period the allocations are for | Which team's profit participation, and for which period | no | With the allocations. The period is Open (question 3) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| A failing item | An allocation that failed Payroll & benefits' check of facts (current employee, member of the team, total within the bonus portion), with reasons; only the failing item comes back (Finance 3) | yes; held in Payroll & benefits | When the check fails. Open: neither map yet shows it coming back (the link is one-way; question 2) |
| The outcome of the payout | That the allocations were paid | yes; held in Payroll & benefits | Open: not decided (question 2) |
| When allocations must arrive to be paid in a given payroll | A date or cut-off | no | Open: not recorded (question 3) |

## Permitted interactions

This is an **agreed message**: the team sends what it has decided, and the Management Team carries it out. It is not an approval gate: Payroll & benefits does not approve the team's structure or its allocations (domain map, delegated: "decide its bonus structure within corporate rules").

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Profit participation allocation (Product Team) | Send the bonus allocations the team agreed by consensus | Send allocations the team has not agreed; pay a bonus itself |
| Payroll & benefits (Management Team) | Pay the allocations through payroll, with tax withheld. What it checks before paying is Open (gap on stage 3 of `mgmt:journey/profit-share-bonus-payout`) | Change who receives what, or substitute its judgment for the team's on the structure |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Bonus allocation | Product Team | Proposed term; not yet in a glossary |
| Bonus structure | Product Team | Proposed term; not yet in a glossary |
| Profit participation | Product Team | In the glossary |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The team has not agreed the allocations by consensus | `pt.not-ready.bonus-allocations-not-agreed` | Nothing: nothing is sent |
| An allocation is for a person whose membership changed within the period, or who is no longer a member or an employee | `pt.undecided.bonus-coverage-on-membership-change` | Nothing until the open question is answered |
| Payroll & benefits cannot pay an allocation it has received | Open: the code belongs to `mgmt:catalog/contract/bonus-payout` (expected id) | Open |

## Links

- Capability contracts on each side: [`bonus-structure-design.md`](bonus-structure-design.md); Management side: the contract for `mgmt:capability/bonus-payout`, written by the Management Team's agent (expected: `../../../management/knowledge-catalog/contracts/bonus-payout.md`).
- Specifications: [`../specifications/bonus-structure-design.feature`](../specifications/bonus-structure-design.feature)
- Rules: [`../policies/bonus-structure-within-corporate-rules.md`](../policies/bonus-structure-within-corporate-rules.md); [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md)
- Decisions: none on bonus allocations. Management domain map, Human Resources, Payroll & benefits row ("including paying the bonuses teams allocate from their profit participation").

## Open questions

1. The two context maps word what crosses differently; which wording stands is not chosen here.
2. Both maps show the link one-way. Whether the team is told that the bonuses were paid, or that one could not be, has no row.
3. The period allocations are for, and by when they must arrive, are not recorded.
4. What Payroll & benefits checks before paying (for example that the people are current employees) is not decided (Management journey gap). A check there must not become an approval of the team's decision.
5. Privacy requirements for a member's bonus crossing this link are not written (Business Support, Privacy & data protection).
6. The Management map's row names "Product Teams" as a whole; whether the other teams' bonus allocations cross to Payroll & benefits under the same contract is not recorded.
