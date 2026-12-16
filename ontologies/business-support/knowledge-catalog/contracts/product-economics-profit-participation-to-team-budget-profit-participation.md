---
id: bss:catalog/contract/product-economics-profit-participation-to-team-budget-profit-participation
status: accepted
steward: bss:role/profit-participation-calculator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/product-economics-profit-participation
  to: mgmt:subdomain/team-budget
  carries: "the Management Team's own share of company-wide distributable profit"
  maps:
    - ontologies/business-support/domain-models/context-map.md
    - ontologies/management/domain-models/context-map.md
graph_nodes:
  - bss:subdomain/product-economics-profit-participation
  - mgmt:subdomain/team-budget
sources:
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-044, bss4-047, P-12, C-04, P-37)
  - ontologies/management/domain-models/reviews/open-register-4/ROUND-2.md (bss4-047)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-12, C-04, P-37)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-01, P-42, R-23)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 9)
  - ontologies/business-support/domain-models/domain-map.md
  - bss:catalog/capability/profit-participation-calculation
  - bss:catalog/specification/profit-participation-calculation
  - bss:catalog/contract/profit-participation-calculation
  - bss:catalog/contract/product-economics-profit-participation-to-team-budget-profit-share-allocation-profit-participation
  - mgmt:catalog/contract/profit-share-allocation
  - mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support
---

# Profit participation to the Management Team: cross-domain contract

Draft. What the Management Team's Team budget & profit-share allocation may expect to receive from Business Support as its own share of company profits, and what stays the Management Team's own. Written because the fourth open register (bss4-047, 11 December 2026) decided that the Management Team's share is calculated in Profit participation calculation, like every team's, and issued on the same event, `bss:event/profit-participation-calculation/profit-participation-issued`, with its own `events` entry and this contract (bss4-044). It mirrors the Technical Team's contract ([`product-economics-profit-participation-to-team-budget-profit-share-allocation-profit-participation.md`](product-economics-profit-participation-to-team-budget-profit-share-allocation-profit-participation.md)) where nothing differs.

## Context-map link realized

- Business Support context map: `| Product economics & profit participation | The Management Team's own share of company-wide distributable profit, to Team budget & profit-share allocation, issued once confirmed against the books (fourth open register, bss4-047) | Out to the team |` (`ontologies/business-support/domain-models/context-map.md`).
- Management context map: `| Business Support Team | Team budget & profit-share allocation | The Management Team's own share of company-wide distributable profit, from Product economics & profit participation, issued once confirmed against the books (fourth open register, bss4-047) | Into the Management Team |` (`ontologies/management/domain-models/context-map.md`).

At domain level the pattern is **Open host service**, as for the other teams: the team receives an agreed message and decides what to do with its share.

Not this link: the rows with Accounting & financial reporting (the rules in, the calculated allocations back, the confirmation), the profit participation query row (bss3-035), and the row "The effect of a profit-rule or pricing-limit change, explained before the effective date".

## Owner

**Product economics & profit participation**, Financial Advisory domain, Business Support Team, owns the meaning of what is issued (the calculated figure and how it was derived) and so governs this contract. **Team budget & profit-share allocation** (Management Team) is its customer: it receives the message and owns every decision on how the team allocates its share. The rules the figure is calculated under are owned by neither: they sit in Accounting & financial reporting. The percentage is set by the board (P-42, R-23).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The Management Team's share | A percentage of company-wide distributable profit for the financial year: all products' distributable profit minus corporate costs not allocated to a product, measured once, before any team's participation is deducted (fourth open register, P-12). Each product's distributable profit is the product P&L's operating profit less a reserve share, with losses carried forward (C-04; reserve as P-37) | no: per team. *Proposed:* Open whether it can ever name a member (capability contract, open question 6) | Once a year, after the year-end close and the outside audit (P-12); once calculated, approved by a holder of the Profit participation calculator role other than the one who calculated it (R-01) and confirmed against the books by Accounting & financial reporting (Financial Advisory 9; bss4-047). Not before the board sets the percentage: none is proposed until the first audited yearly accounts (P-12) |
| That no figure can be issued, and why | That no rule is in force, that the percentage or the profit definition is not yet in the rules, or that a case is returned as undecided | no | When it arises |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Nothing from the team | The calculation starts from the rules in force, the percentage the board sets and the figures they apply to, which reach Business Support from elsewhere. The row runs one way, out to the team | no | never |

## Permitted interactions

Kind of interface: an **agreed message** issued to the team as part of a service. It is not an approval gate, and the team's allocation of its share needs nothing from Business Support.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Product economics & profit participation (Business Support) | Calculate the Management Team's share under the rules in force and the percentage the board set, and issue it once confirmed, on the same event as for every team | Decide, change or supply a rule or a percentage; allocate the team's share or say how it should be spent; pay anything or record anything in the books |
| Team budget & profit-share allocation (Management Team) | Receive its share and allocate it by the team's own consensus (`mgmt:catalog/contract/profit-share-allocation`, its input "The Management Team's share of corporate profits for the period") | Treat a figure that has not been issued as its share |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Calculated allocation | bss | The share as calculated; not the team's own allocation of it |
| Profit participation rules | mgmt | `mgmt:term/profit-participation-rules` |
| Company-wide distributable profit | none | Defined by P-12 (fourth open register); in no glossary |

## Error behaviour

Codes are raised by the capability contract; the `bss` ones are in [`errors.md`](errors.md), the `mgmt` ones in the Management Team's.

| When | Code | What the other side does next |
| --- | --- | --- |
| No profit participation rule is in force | `mgmt.not-ready.profit-participation-rules-not-in-force` | The team waits; nothing is issued |
| The percentage is not set, or the rules do not yet carry the profit definition (P-42, P-12, C-04) | `mgmt.not-ready.management-profit-share-not-calculated` (Management side, bss4-047) | Nothing is allocated; the team waits |
| *Proposed.* A rule turns on a definition that is not set (the reserve's percentage until the first operating budget, P-37) | `mgmt.undecided.profit-definitions-not-set` | Nothing is calculated on that rule |
| The calculated allocation has not been confirmed by Accounting & financial reporting | `bss.not-ready.allocation-not-confirmed-by-accounting` | Nothing is issued; the team waits for the confirmation |
| The person asked to approve the issue is the one who calculated the figure | `bss.not-permitted.issue-approved-by-calculator` | Another holder of the role approves |
| *Proposed.* A case arises that no rule in force covers | `bss.undecided.profit-rule-does-not-cover-case` | Open; the case is with Accounting & financial reporting |

## Links

- Capability contracts on each side: [`profit-participation-calculation.md`](profit-participation-calculation.md) (Business Support); Management Team side: [`profit-share-allocation`](../../../management/knowledge-catalog/contracts/profit-share-allocation.md).
- Tool design: `ontologies/business-support/tools/operations/profit-participation-calculation.yaml` (the third `emits` entry of `profit-participation-issued`, counterpart `mgmt:subdomain/team-budget`).
- Rules: [`profit-participation-rules-set-by-management-applied-by-business-support`](../../../management/knowledge-catalog/policies/profit-participation-rules-set-by-management-applied-by-business-support.md)

## Open questions

For the steward:

1. *Settled:* the row is drawn in both maps (see "Context-map link realized").
2. *Settled:* `mgmt:operation/profit-share-allocation/record-allocation-decision` consumes it (Management tool design, `profit-share-allocation.yaml`).

Parked:

3. *Decided 11 December 2026 (fifth open register, bss5-051):* the company-wide base is worked out in Product economics & profit participation; Accounting & financial reporting supplies the closed books' total costs and the costs allocated to products on the existing row, widened to "team and corporate books & actuals".
4. Whether the figure can name a member; the profit participation statement is not defined (capability contract, open questions 5 and 6).
