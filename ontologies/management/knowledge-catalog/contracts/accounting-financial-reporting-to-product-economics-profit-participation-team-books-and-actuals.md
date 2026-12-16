---
id: mgmt:catalog/contract/accounting-financial-reporting-to-product-economics-profit-participation-team-books-and-actuals
status: accepted
steward: mgmt:role/financial-controller
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/accounting-financial-reporting
  to: bss:subdomain/product-economics-profit-participation
  carries: "Team and corporate books and actuals, so Business Support can explain each team's numbers"
  maps:
    - ontologies/management/domain-models/context-map.md
    - ontologies/business-support/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/accounting-financial-reporting
  - bss:subdomain/product-economics-profit-participation
  - mgmt:capability/team-and-consolidated-bookkeeping
sources:
  - ontologies/management/domain-models/context-map.md (Business Support Team and Accounting & financial reporting, "Out to the team")
  - ontologies/business-support/domain-models/context-map.md (Management Team; Product economics & profit participation, "team and corporate books & actuals", "Into Business Support")
  - ontologies/business-support/domain-models/domain-map.md (Financial Advisory, Product economics & profit participation)
  - mgmt:catalog/capability/team-and-consolidated-bookkeeping
  - mgmt:catalog/specification/team-and-consolidated-bookkeeping
  - mgmt:catalog/policy/books-kept-per-team-and-consolidated
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (bss5-051)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-12)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-29, P-33)
---

# Team books and actuals: cross-domain contract

Accounting & financial reporting makes each team's books and actuals available to Business Support's Product economics & profit participation, so that Business Support can explain each team's numbers. Business Support reads; it does not keep or change the books.

## Context-map link realized

| Map | Row |
| --- | --- |
| [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md) | Business Support Team, Accounting & financial reporting: "Team and corporate books and actuals, so Business Support can explain each team's numbers" (Out to the team) |
| [`ontologies/business-support/domain-models/context-map.md`](../../../business-support/domain-models/context-map.md) | Management Team; Product economics & profit participation: "team and corporate books & actuals" (Into Business Support) |

The two maps word the row differently only in length; both are quoted.

## Owner

Accounting & financial reporting subdomain, Finance & Investor Relations domain, Management Team. It owns the meaning of the books and of actuals (Management glossary). Product economics & profit participation (Financial Advisory, Business Support Team) is its customer. A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capability: `mgmt:capability/team-and-consolidated-bookkeeping`.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| A team's books | The revenue, payments and payroll costs recorded in that team's accounts | *Proposed:* Open; flagged yes until decided: whether a team's books can show one person's pay or one person's expenses (capability entry, Personal data) | When the team has accounts and entries in the books (capability contract, precondition 3) |
| A team's actuals | Spending and results as recorded in the books; final for a period once it is closed (Management glossary) | *Proposed:* as above | For a closed period. *Proposed:* Open: whether actuals of a period that is not closed may be given |
| The corporate costs for the shares' base | The closed books' total costs and the costs allocated to products, from which Product economics & profit participation works out "corporate costs not allocated to a product", the base of the Management, Business Support and Technical Team shares (fifth open register, bss5-051, by consent, draft; P-12, P-33). Under P-29 only direct costs are allocated to products | no: totals only | For a closed financial year, after the year-end close (P-12) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Which team and which period | The team whose numbers are to be explained, and the period | no | When the books are read |

Nothing else is required. No source says Business Support returns anything over this row; the calculated allocations come back over the profit participation rules row, which has its own contract.

## Permitted interactions

Kind of interface. *Proposed:* a service: the Management Team makes the books and actuals available, and Business Support reads them. The maps give only the direction.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Accounting & financial reporting | Make each team's books and actuals available | Give out, as a team's actuals, figures that are not in the books |
| Product economics & profit participation | Read each team's books and actuals to build the product-level P&L and explain the team's numbers (Business Support domain map) | Record, change or correct an entry in the books; the books are kept by the Management Team (policy, points 1 and 4) |
| Product economics & profit participation | | Pass a team's books on to a party no context-map row names. *Proposed:* Open: whether the team itself receives them through Business Support |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| The books | mgmt | "The per-team and consolidated accounts kept in Accounting & financial reporting" |
| Actuals | mgmt | Final for a period once that period is closed |
| Closed period | mgmt | |
| Team books | none | Used in both context maps; in no glossary (reported for the Management glossary) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The team has no accounts in the books | `mgmt.not-ready.team-accounts-not-opened` | Business Support explains nothing from the books for that team and waits |
| The team or the period asked for has no entries | `mgmt.not-found.team-books-not-found` | Business Support checks the team and the period |
| *Proposed.* Actuals are asked for a period that is not closed | `mgmt.undecided.open-period-team-actuals` | Business Support builds nothing from that period (Financial Advisory 1); whether such actuals may be given stays the Management Team's open question |

## Links

- Capability contracts on each side: Accounting & financial reporting: [`team-and-consolidated-bookkeeping`](team-and-consolidated-bookkeeping.md). Product economics & profit participation: [`product-p-l-reporting`](../../../business-support/knowledge-catalog/contracts/product-p-l-reporting.md), [`cost-allocation`](../../../business-support/knowledge-catalog/contracts/cost-allocation.md), [`cost-driver-analysis`](../../../business-support/knowledge-catalog/contracts/cost-driver-analysis.md) and, for the corporate costs, [`profit-participation-calculation`](../../../business-support/knowledge-catalog/contracts/profit-participation-calculation.md).
- Specifications: [`../specifications/team-and-consolidated-bookkeeping.feature`](../specifications/team-and-consolidated-bookkeeping.feature)
- Rules: [`../policies/books-kept-per-team-and-consolidated.md`](../policies/books-kept-per-team-and-consolidated.md)
- Decisions: Management domain map, Responsibilities confirmed in review ("The books ...", Accounting & financial reporting)

## Open questions

1. Whether actuals of a period that is not closed may be given to Business Support, and how they are marked.
2. Whether a team's books, as given to Business Support, can show one person's pay or expenses, and which safeguard applies. For Business Support's Data Management & Security to say.
3. Whether the books given are those of Product Teams only, or of every team (the map says "each team's numbers").
4. *Settled.* The row is widened to "team and corporate books & actuals" (fifth open register, bss5-051); the cartographer drew the wider row in both maps, and this contract's `carries` line now follows it (stage 2).
5. Whether a team receives its own books and actuals directly. No context-map row runs from Accounting & financial reporting to a Product Team; the Product Team's map shows the product P&L and advice coming from Business Support.
