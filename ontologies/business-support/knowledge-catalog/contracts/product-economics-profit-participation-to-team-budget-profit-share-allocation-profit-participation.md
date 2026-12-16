---
id: bss:catalog/contract/product-economics-profit-participation-to-team-budget-profit-share-allocation-profit-participation
status: accepted
steward: bss:role/profit-participation-calculator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/product-economics-profit-participation
  to: tech:subdomain/team-budget-profit-share-allocation
  carries: "profit participation"
  maps:
    - ontologies/business-support/domain-models/context-map.md
    - ontologies/technical/domain-models/context-map.md
graph_nodes:
  - bss:subdomain/product-economics-profit-participation
  - tech:subdomain/team-budget-profit-share-allocation
sources:
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-054)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-044, P-12)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-12)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-23)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 9)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 10)
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/business-support/domain-models/domain-map.md
  - bss:catalog/capability/profit-participation-calculation
  - bss:catalog/specification/profit-participation-calculation
  - bss:catalog/contract/profit-participation-calculation
  - bss:catalog/contract/product-economics-profit-participation-to-profit-participation-allocation-profit-participation
  - tech:catalog/contract/profit-share-allocation
  - mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support
---

# Profit participation to the Technical Team: cross-domain contract

What the Technical Team may expect to receive from Business Support as its calculated share of company profits for a period, calculated under the Management Team's rules, and what stays the Technical Team's own. Written in the second confirmation cycle (Q-054, 10 December 2026), which settled that the same event, `bss:event/profit-participation-calculation/profit-participation-issued`, is issued for the Technical Team's share, one per team per period, with no second event id. It mirrors the Product Team contract ([`product-economics-profit-participation-to-profit-participation-allocation-profit-participation.md`](product-economics-profit-participation-to-profit-participation-allocation-profit-participation.md)) where nothing differs.

## Context-map link realized

- Business Support context map, section 4, "Technical Team": `| Product economics & profit participation | profit participation | Out to the team |` (`ontologies/business-support/domain-models/context-map.md`).
- Technical Team context map, Business Support table: the mirror row `| Team budget & profit-share allocation | The team's calculated share of company profits for a period, from Profit participation calculation (Q-054) | Into the Technical Team |` (`ontologies/technical/domain-models/context-map.md`).

At domain level the pattern is **Open host service**, as for the Product Teams: the team receives an agreed message and decides what to do with its share.

Not this link: the Product Teams' row (its own contract), the Management Team's rows for the rules and the calculated allocations, and the row "The effect of a profit-rule or pricing-limit change, explained before the effective date" (Financial Advisory 11).

## Owner

**Product economics & profit participation**, Financial Advisory domain, Business Support Team, owns the meaning of what is issued (the calculated figure and how it was derived) and so governs this contract. **Team budget & profit-share allocation** (Technical Team) is its customer: it receives the message and owns every decision on how the team allocates its share. The rules the figure is calculated under are owned by neither: they sit in Accounting & financial reporting (Management Team).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The team's profit participation | The Technical Team's share of company-wide distributable profit for the financial year, measured once before any team's participation is deducted (fourth open register, P-12), as calculated under the profit participation rules in force (capability contract, guarantees 1 and 2; Business Support glossary, "Calculated allocation"; Technical glossary, "Profit share (Technical Team)") | no: per team. *Proposed:* Open whether it can ever name a member (capability contract, open question 6) | Once a year, after the year-end close and the outside audit (P-12; fifth open register, P-23 A); once calculated, approved by a holder of the Profit participation calculator role other than the one who calculated it (R-01) and confirmed against the books by Accounting & financial reporting (Financial Advisory 9). Not before a percentage is set (P-12) |
| That no figure can be issued, and why | That no rule is in force, or that a case is returned as undecided | no | When it arises (capability contract, guarantees 3 and 4) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Nothing from the team | The calculation starts from the rules in force and the figures they apply to, which reach Business Support from elsewhere. The row runs one way, out to the team | no | never |

## Permitted interactions

Kind of interface: an **agreed message** issued to the team as part of a service. It is not an approval gate, and the team's allocation of its share needs nothing from Business Support.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Product economics & profit participation (Business Support) | Calculate the team's profit participation under the rules in force and issue it, on the same event as for every team, one per team per period | Decide, change or supply a rule; allocate the team's share or say how it should be spent; pay anything or record anything in the books (capability contract, guarantees 3 and 5) |
| Team budget & profit-share allocation (Technical Team) | Receive its profit participation and allocate it by the team's own consensus (`tech:operation/profit-share-allocation/record-allocation-proposal` consumes the event, Q-054) | Treat a figure that has not been issued as its profit participation |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Calculated allocation | bss | The share as calculated; not the team's own allocation of it |
| Profit share (Technical Team) | tech | The Technical glossary's term for the same share as received |
| Profit participation rules | mgmt | `mgmt:term/profit-participation-rules` |

## Error behaviour

Codes are raised by the capability contract; the `bss` ones are in [`errors.md`](errors.md), the `mgmt` ones in the Management Team's.

| When | Code | What the other side does next |
| --- | --- | --- |
| No profit participation rule is in force | `mgmt.not-ready.profit-participation-rules-not-in-force` | The team waits; nothing is issued |
| The calculated allocation has not been confirmed by Accounting & financial reporting | `bss.not-ready.allocation-not-confirmed-by-accounting` | Nothing is issued; the team waits for the confirmation |
| *Proposed.* A case arises that no rule in force covers | `bss.undecided.profit-rule-does-not-cover-case` | Open; the case is with the Management Team, not the team |
| *Proposed.* The team asks for a figure that has been calculated and not yet approved | `bss.not-ready.profit-participation-result-not-approved` | Waits for the approval |
| *Proposed.* The team asks for a figure and none has been calculated | `bss.not-found.no-profit-participation-calculated` | Waits for the calculation |

`bss.not-ready.product-has-no-profit` (Financial Advisory 10) is a product's case; whether and how it applies to a team without a product is the capability contract's open question 7.

## Links

- Capability contracts on each side: [`profit-participation-calculation.md`](profit-participation-calculation.md) (Business Support); Technical Team side: [`profit-share-allocation`](../../../technical/knowledge-catalog/contracts/profit-share-allocation.md) (its "The team's calculated share" input).
- Specifications: [`../specifications/profit-participation-calculation.feature`](../specifications/profit-participation-calculation.feature)
- Rules: [`profit-participation-rules-set-by-management-applied-by-business-support`](../../../management/knowledge-catalog/policies/profit-participation-rules-set-by-management-applied-by-business-support.md)
- Decisions: second confirmation cycle, Q-054 (`ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md`); Management domain map, Decisions from review, "Who owns the profit participation rules?"

## Open questions

For the steward:

1. *Decided 11 December 2026 (fourth open register, bss4-044 A):* one `events` entry per contract, same event id, each with its own contract and counterpart. The emitter in `ontologies/business-support/tools/operations/profit-participation-calculation.yaml` now has a second `emits` entry naming this contract and `tech:subdomain/team-budget-profit-share-allocation`.

Parked:

2. *Decided 11 December 2026 (P-12):* the base is company-wide distributable profit for the financial year. Still open: the percentage.
3. *Decided (P-12; fifth open register, P-23 A):* once a year, after the year-end close and the outside audit. Still open: whether the figure can name a member (capability entry, open question 7).
4. The profit participation statement is to be defined as a catalog entry (Business Support context map, "Next steps", 2).
