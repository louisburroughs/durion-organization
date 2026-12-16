---
id: bss:catalog/contract/product-economics-profit-participation-to-team-budget-profit-share-allocation-bss-profit-participation
status: accepted
steward: bss:role/profit-participation-calculator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/product-economics-profit-participation
  to: bss:subdomain/team-budget-profit-share-allocation
  carries: "Business Support's own share of company-wide distributable profit, issued once confirmed against the books (P-12)"
  maps:
    - ontologies/business-support/domain-models/context-map.md
graph_nodes:
  - bss:subdomain/product-economics-profit-participation
  - bss:subdomain/team-budget-profit-share-allocation
sources:
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (bss5-051, bss5-052)
  - ontologies/management/domain-models/reviews/open-register-5/ROUND-2-OUTCOME.md (bss5-052)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-28)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-12, C-04, P-37, P-08)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-01)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 9)
  - ontologies/business-support/domain-models/domain-map.md
  - bss:catalog/capability/profit-participation-calculation
  - bss:catalog/specification/profit-participation-calculation
  - bss:catalog/contract/profit-participation-calculation
  - bss:catalog/contract/product-economics-profit-participation-to-team-budget-profit-participation
  - bss:catalog/contract/product-economics-profit-participation-to-team-budget-profit-share-allocation-profit-participation
  - mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support
---

# Profit participation to the Business Support Team's own budget: cross-domain contract

Draft. What the Business Support Team, as a team with its own budget, may expect to receive from Product economics & profit participation as its own share of company profits, and what stays the team's own. Written because the fifth open register (bss5-052, 11 December 2026) decided that Business Support's own share is issued on the same event as every team's, `bss:event/profit-participation-calculation/profit-participation-issued`, with a fourth `events` entry and this contract. It mirrors the Management Team's contract ([`product-economics-profit-participation-to-team-budget-profit-participation.md`](product-economics-profit-participation-to-team-budget-profit-participation.md)) where nothing differs.

## Context-map link realized

Business Support context map, section 1: `| Product economics & profit participation | Team budget & profit-share allocation | Business Support's own share of company-wide distributable profit, issued once confirmed against the books (P-12) | Business Support receives its own share as every team does, once the figure is confirmed against the books (fifth open register, bss5-052) |` (`ontologies/business-support/domain-models/context-map.md`).

Both ends are inside the Business Support Team, in different domains, so only this agreed message crosses. The pattern is **Open host service**, as for the other teams: the team receives an agreed message and decides what to do with its share.

## Owner

**Product economics & profit participation**, Financial Advisory domain, owns the meaning of what is issued (the calculated figure and how it was derived) and so governs this contract. **Team budget & profit-share allocation** (Business Support, Team Management) is its customer: it receives the message and owns every decision on how the team allocates its share. The rules the figure is calculated under sit in Accounting & financial reporting (Management Team).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Business Support's own share | A share of company-wide distributable profit for the financial year: all products' distributable profit minus corporate costs not allocated to a product, measured once, before any team's participation is deducted (fourth open register, P-12: the Business Support share uses the same base as the Management Team's). The base is worked out in Product economics & profit participation from the closed books' total costs and the costs allocated to products, supplied by Accounting & financial reporting (fifth open register, bss5-051) | no: per team. *Proposed:* Open whether it can ever name a member (capability contract, open question 6) | Once a year, after the year-end close and the outside audit (P-12); once calculated, approved by a holder of the Profit participation calculator role other than the one who calculated it (R-01) and confirmed against the books by Accounting & financial reporting (Financial Advisory 9). *Proposed:* Not before a percentage is set (who sets it is not recorded, open question 3): none is proposed until the first audited yearly accounts (P-12) |
| That no figure can be issued, and why | That no rule is in force, that the percentage or the profit definition is not yet in the rules, or that a case is returned as undecided | no | When it arises |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Nothing from the team | The calculation starts from the rules in force and the figures they apply to, which reach Product economics & profit participation from elsewhere. The row runs one way, out to the team | no | never |

## Permitted interactions

Kind of interface: an **agreed message** issued to the team as part of a service. It is not an approval gate, and the team's allocation of its share needs nothing from Financial Advisory.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Product economics & profit participation (Business Support, Financial Advisory) | Calculate Business Support's own share under the rules in force, and issue it once confirmed, on the same event as for every team | Decide, change or supply a rule or a percentage; allocate the team's share or say how it should be spent; recalculate an issued figure because a portion is held back (fifth open register, P-28); pay anything or record anything in the books |
| Team budget & profit-share allocation (Business Support, Team Management) | Receive its share and allocate it by the team's own consensus, under P-08 for a member who leaves within the period; carry a held portion into its next allocation (P-28) | Treat a figure that has not been issued as its share |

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
| *Proposed.* A rule turns on a definition that is not set (the reserve's percentage until the first operating budget, P-37) | `mgmt.undecided.profit-definitions-not-set` | Nothing is calculated on that rule |
| The calculated allocation has not been confirmed by Accounting & financial reporting | `bss.not-ready.allocation-not-confirmed-by-accounting` | Nothing is issued; the team waits for the confirmation |
| The person asked to approve the issue is the one who calculated the figure | `bss.not-permitted.issue-approved-by-calculator` | Another holder of the role approves |
| *Proposed.* A case arises that no rule in force covers | `bss.undecided.profit-rule-does-not-cover-case` | Open; the case is with Accounting & financial reporting |

## Links

- Capability contracts on each side: [`profit-participation-calculation.md`](profit-participation-calculation.md) (sender) and [`profit-share-allocation.md`](profit-share-allocation.md) (receiver, `bss-team-management`).
- Tool design: `ontologies/business-support/tools/operations/profit-participation-calculation.yaml` (the fourth `emits` entry of `profit-participation-issued`, counterpart `bss:subdomain/team-budget-profit-share-allocation`).
- Rules: [`profit-participation-rules-set-by-management-applied-by-business-support`](../../../management/knowledge-catalog/policies/profit-participation-rules-set-by-management-applied-by-business-support.md)

## Open questions

For the steward:

1. *Settled:* the internal context-map row is drawn (see "Context-map link realized"; fifth open register, bss5-052).
2. *Settled:* `profit-share-allocation.yaml` consumes it on this contract.

Parked:

3. No source says who sets Business Support's percentage or when; P-12 says only that none is proposed before the first audited yearly accounts. No error code for "percentage not set" exists on the Business Support side (the Management side has `mgmt.not-ready.management-profit-share-not-calculated`).
4. Whether the figure can name a member; the profit participation statement is not defined (capability contract, open questions 5 and 6).
