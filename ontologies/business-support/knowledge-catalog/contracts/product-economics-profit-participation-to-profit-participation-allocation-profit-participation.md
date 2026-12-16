---
id: bss:catalog/contract/product-economics-profit-participation-to-profit-participation-allocation-profit-participation
status: accepted
steward: bss:role/profit-participation-calculator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/product-economics-profit-participation
  to: pt:subdomain/team-budget-pl
  carries: "team P&L explained, profit participation"
  maps:
    - ontologies/business-support/domain-models/context-map.md
    - ontologies/product-team/domain-models/context-map.md
graph_nodes:
  - bss:subdomain/product-economics-profit-participation
  - pt:subdomain/team-budget-pl
sources:
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-095)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 3)
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/product-team/domain-models/domain-map.md
  - bss:catalog/capability/profit-participation-calculation
  - bss:catalog/specification/profit-participation-calculation
  - mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-021)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-054, Q-089, Q-095)
---

# Profit participation to a Product Team: cross-domain contract

What a Product Team may expect to receive from Business Support as its profit participation, calculated under the Management Team's rules, and what stays the team's own. Both parts are filled in: the profit participation from Profit participation calculation and "team P&L explained" from Product results explanation.

## Context-map link realized

The two maps word the row identically:

- Business Support context map, section 4, "Product Teams": `| Product economics & profit participation | team P&L explained, profit participation, to Team budget & P&L (Profit participation allocation reads it there; Q-089) | Out to the team |` (`ontologies/business-support/domain-models/context-map.md`). This table does not name the Product Team subdomain.
- Product Team context map, section 4, "Business Support Team": `| Team budget & P&L | team P&L explained and the issued profit participation (Profit participation allocation reads them there) (open register 2, bss2-021; Q-089) | Into the Product Team |` (`ontologies/product-team/domain-models/context-map.md`). This table does not name the Business Support subdomain.

**Re-pointed (open register bss-095; Financial Advisory 3):** the row's Product Team end is Team budget & P&L, where Profit participation allocation and Pricing & subscriptions read the message. This contract's front matter is re-pointed to `pt:subdomain/team-budget-pl`; the contract id keeps its old name (ids are stable).

**Decided 10 December 2026 (second confirmation cycle, Q-089):** pricing advice gets its own two-way row to Pricing & subscriptions, so the Business Support row drops "Pricing & subscriptions" as a reader of this message (cartographer); Profit participation allocation reads it in Team budget & P&L.

**Decided 10 December 2026 (open register 2, bss2-021):** the issued profit participation itself, not only the explanation, lands in Team budget & P&L, where Profit participation allocation reads it; the edge `bss:capability/profit-participation-calculation` `relates_to` `pt:subdomain/team-budget-pl` stays. The Business Support row already reads "team P&L explained, profit participation, to Team budget & P&L"; the Product Team row now reads "team P&L explained and the issued profit participation".

The two ends were joined by the identical text and by the graph, which relates `bss:capability/profit-participation-calculation` to `pt:subdomain/profit-participation-allocation` ("destination of the amount allocated there"). At domain level the pattern is **Open host service** in the Business Support map: "Financial Advisory → Product Teams ... each team's P&L explained. The team decides; advice never becomes approval."

Not this link: the Technical Team's row "profit participation" (out to that team; its own contract, Q-054) and the Management Team's rows for the rules and the calculated allocations are separate rows.

## Owner

**Product economics & profit participation**, Financial Advisory domain, Business Support Team, owns the meaning of what is issued (the calculated figure and how it was derived) and so governs this contract. **Team budget & P&L** (Product Team, Finance) is its customer and receives the message; **Profit participation allocation** reads it there and owns every decision on what the team does with its share. The rules the figure is calculated under are owned by neither: they sit in Accounting & financial reporting (Management Team).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The team's profit participation | The team's share as calculated under the profit participation rules in force (capability contract, guarantees 1 and 2), issued itself into Team budget & P&L (open register 2, bss2-021). *Proposed:* The profit participation statement that would carry it is not defined | no: per team. *Proposed:* Open whether it can ever name a member (Open question 4) | Once calculated, reviewed, confirmed against the books in Accounting & financial reporting and approved for issue by a different holder of the Profit participation calculator role (capability contract, guarantees 2, 6 and 9; Financial Advisory 9; R-01). *Proposed:* When and how often: Open (Open question 3) |
| That no figure can be issued, and why | That no rule is in force, or that a case is returned as undecided | no | When it arises (capability contract, guarantees 3 and 4) |
| Team P&L explained | What drove the period's results and how the team's profit participation was derived, as one message that also carries the reviewed cost driver analysis (Product results explanation contract, Outputs and guarantees 1 and 10; Financial Advisory 3) | no. *Proposed:* subject to whether the explanation can name a member (Product results explanation contract, open question 7) | When the period's results are explained; an explanation of figures that feed pay only after a Business Support role has reviewed it (Product results explanation contract, guarantee 6; Financial Advisory 9) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Nothing from the team | The calculation starts from the product-level P&L view and the rules in force, both of which reach Business Support from elsewhere. The row runs one way, out to the team | no | never |

## Permitted interactions

Kind of interface: an **agreed message** issued to the team as part of a service (open host service). It is not an approval gate, and the team's use of its share needs nothing from Business Support.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Product economics & profit participation (Business Support) | Calculate the team's profit participation under the rules in force and issue it | Decide, change or supply a rule; allocate the team's share or say how it should be spent; pay anything or record anything in the books (capability contract, guarantees 3 and 5) |
| Team budget & P&L and Profit participation allocation (Product Team) | Receive its profit participation (in Team budget & P&L, read by Profit participation allocation); allocate its share to marketing, bonuses or R&D and set its bonus structure within corporate rules (Product Team domain map) | Treat a figure that has not been issued as its profit participation |

A team's disagreement with a figure goes first to Product economics & profit participation (Open question 2), on the row "Dispute of a figure in an explained P&L, from Team budget & P&L", which covers every figure of an explained P&L (second confirmation cycle, Q-095).

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Profit participation | pt | "The agreed percentage of a product's net subscription profits that its team receives on top of its operating budget". Profit is as C-04 defines it (fourth open register) |
| Calculated allocation | bss | The same share as returned to Accounting & financial reporting. Not the team's own allocation of that share |
| Product-level P&L view | bss | What the calculation starts from |
| *Proposed.* Profit participation rules | mgmt | `mgmt:term/profit-participation-rules`; their content is set only in part |
| *Proposed.* Profit participation statement | bss | Named in the Business Support context map ("Next steps") as a message still to define; it has no content yet |

## Error behaviour

Codes are raised by the capability contract; the `bss` ones are in [`errors.md`](errors.md), the `mgmt` ones in the Management Team's.

| When | Code | What the other side does next |
| --- | --- | --- |
| No profit participation rule is in force | `mgmt.not-ready.profit-participation-rules-not-in-force` | The team waits; nothing is issued |
| The team's product still runs on a funding envelope, before any profit | `bss.not-ready.product-has-no-profit` (replaces `bss.undecided.profit-participation-of-product-on-funding-envelope`, Financial Advisory 10) | No figure is issued until the product has profit |
| The calculated allocation has not been confirmed by Accounting & financial reporting | `bss.not-ready.allocation-not-confirmed-by-accounting` (open register bss-081; Financial Advisory 9) | Nothing is issued; the team waits for the confirmation |
| *Proposed.* A case arises that no rule in force covers | `bss.undecided.profit-rule-does-not-cover-case` | Open; the case is with the Management Team, not the team |
| *Proposed.* The team asks for a figure that has been calculated and not yet approved | `bss.not-ready.profit-participation-result-not-approved` | Waits for the approval |
| *Proposed.* The team asks for a figure and none has been calculated | `bss.not-found.no-profit-participation-calculated` | Waits for the calculation |

## Links

- Capability contracts on each side: [`profit-participation-calculation.md`](profit-participation-calculation.md) (Business Support). Product Team side: the capability in Profit participation allocation is `pt:capability/profit-share-allocation`, contract [`profit-share-allocation.md`](../../../product-team/knowledge-catalog/contracts/profit-share-allocation.md). Product results explanation: [`product-results-explanation.md`](product-results-explanation.md).
- Specifications: [`../specifications/profit-participation-calculation.feature`](../specifications/profit-participation-calculation.feature)
- Rules: [`profit-participation-rules-set-by-management-applied-by-business-support`](../../../management/knowledge-catalog/policies/profit-participation-rules-set-by-management-applied-by-business-support.md); [`bonus-structure-within-corporate-rules`](../../../product-team/knowledge-catalog/policies/bonus-structure-within-corporate-rules.md)
- Decisions: Management domain map, Decisions from review, "Who owns the profit participation rules?"; Business Support domain map, Decisions from review, "Who handles finance transactions?"

## Open questions

For the steward:

1. *Decided 7 December 2026 (Financial Advisory 10):* nothing is issued until the product has profit (`bss.not-ready.product-has-no-profit`).
2. *Decided 7 and 9 December 2026 (Financial Advisory 9; open register bss-027):* Accounting & financial reporting confirms the figures (`mgmt:capability/calculated-allocation-confirmation`) before they are issued to the team; a disagreement goes first to Product economics & profit participation, then to Accounting & financial reporting on the rules (capability contract, guarantees 2 and 7; `bss:journey/profit-participation-query`).

Parked:

3. When and how often the profit participation is issued (capability entry, open question 5).
4. Whether the figure can name a member (capability entry, open question 7).
5. *Settled:* "Team P&L explained" is filled in from the Product results explanation contract (Exposed).
6. The profit participation statement is to be defined as a catalog entry (Business Support context map, "Next steps", 2).
7. *Decided 10 December 2026 (second confirmation cycle, Q-054):* the same message goes to the Technical Team on the same event, one per team per period, under its own contract ([`product-economics-profit-participation-to-team-budget-profit-share-allocation-profit-participation.md`](product-economics-profit-participation-to-team-budget-profit-share-allocation-profit-participation.md)). The Business Support Team's own share and the Management Team's have no context-map row.
