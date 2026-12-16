---
id: mgmt:catalog/contract/payables-to-team-budget-pl-spend-against-budget
status: accepted
steward: mgmt:role/payables-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/payables
  to: pt:subdomain/team-budget-pl
  carries: "Supplier, expense and company-card spend reported against the team's budget"
  maps:
    - ontologies/management/domain-models/context-map.md
    - ontologies/product-team/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/payables
  - pt:subdomain/team-budget-pl
sources:
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - mgmt:catalog/capability/team-spend-reporting
  - mgmt:catalog/specification/team-spend-reporting
  - mgmt:catalog/policy/spend-reported-back-to-each-team
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 5)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 6)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-3-OUTCOME.md (Q-047)
---

# Spend against budget to a Product Team: cross-domain contract

What a Product Team may expect of the spend report the Management Team's Payables issues about it: its expense and company-card spend set against its budget, in agreement with its books, as information and never as an approval.

## Context-map link realized

The two maps carry the same three kinds of spend:

- Management context map, team interfaces: `| Product Teams | Payables | Supplier, expense and company-card spend reported against the team's budget | Out to the team |` (`ontologies/management/domain-models/context-map.md`). This table does not name the Product Team subdomain.
- Product Team context map, "Management Team": `| Team budget & P&L | Expense, company-card and supplier spend reported against the team's budget | Into the Product Team |` (`ontologies/product-team/domain-models/context-map.md`). This table does not name the Management Team subdomain.

The two ends are joined by the identical text and by the graph, which relates `mgmt:capability/team-spend-reporting` to `pt:subdomain/team-budget-pl` ("destination of the Product Team's spend against its budget").

## Owner

**Payables**, Finance & Investor Relations domain, Management Team, owns the meaning of the spend report and so governs this contract. **Team budget & P&L** (Product Team, Finance) is its customer and owns the team's budget and every decision on it. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The spend report | The team's supplier, expense and company-card spend for the period covered, set against its budget (team spend reporting specification, "A team's supplier, expense and company-card spend is reported back to it against its budget") | *Proposed:* Open; flagged yes until decided: whether the report shows which person claimed or spent is not recorded. Held in Payables | Once issued. *Proposed:* The schedule and the period are Open |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Nothing on this row | The row is one-way ("Out to the team"; "Into the Product Team"). The team's purchases cross on the separate row "Purchases the team has made within its limits, for payment" | no | – |
| The team's budget | The report sets spend against the budget the team has registered once in Accounting & financial reporting (conflict 6); Payables reads it there and holds no register. The row from Team budget & P&L is to the books, not to Payables: "The team's agreed budget, registered" (pt2-027) | no | When a report is issued with the comparison. *Proposed:* a team that has not registered one is reported its spend only, with a statement that no agreed budget is registered (Q-047) |

## Permitted interactions

Kind of interface: a **service**: information the team may read. It is not an approval gate (policy `spend-reported-back-to-each-team`, point 4).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Team budget & P&L (Product Team) | Read its own spend report beside its budget, its product results and its forecast; decide for itself what, if anything, to do about the spend | Be required to approve, accept or act on the report |
| Payables (Management Team) | Issue the report from the spend recorded in the team's books | Approve, refuse or change the team's budget or spending through the report; show spend that the books do not hold |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Spend report | mgmt | |
| The books | mgmt | |
| Actuals | mgmt | |
| Operating budget | pt | What the spend is set against |

## Error behaviour

Codes are defined in [`errors.md`](errors.md); raised by the capability contract.

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* The team asks for its spend report and none has been issued for that period | `mgmt.not-found.spend-report-not-issued` | Asks again once the report has been issued |
| A spend report of the team is asked for by someone other than that team | `mgmt.not-permitted.spend-report-to-other-than-the-team` (replaces the retired `mgmt.undecided.spend-report-readers`, conflict 5) | Asks the team, which may share its report; the team's own report stays available to it |

## Links

- Capability contracts on each side: [`team-spend-reporting.md`](team-spend-reporting.md) (Management Team). Product Team side: [`budget-tracking-and-variance`](../../../product-team/knowledge-catalog/contracts/budget-tracking-and-variance.md).
- Specifications: [`../specifications/team-spend-reporting.feature`](../specifications/team-spend-reporting.feature)
- Rules: [`../policies/spend-reported-back-to-each-team.md`](../policies/spend-reported-back-to-each-team.md)
- Decisions: Management domain map, Decisions from review, "Who owns employee expenses, company cards and financial fraud?"

## Open questions

1. *Settled (conflict 6):* the team registers its agreed budget once in Accounting & financial reporting; Payables reads it there, from the row "Product Teams to Accounting & financial reporting: the team's agreed budget, registered". *Proposed:* Before a team has registered one, its report goes out with the spend only and states that no agreed budget is registered (capability contract guarantee 9; Proposal resting on Finance & Investor Relations 1 and conflict 6); `mgmt.undecided.team-budget-not-available-for-spend-report` is retired with no replacement (second confirmation cycle, Q-047, 10 December 2026).
2. Settled: supplier spend is part of the report (team spend reporting specification, first scenario; both context-map rows).
3. The schedule and the period of the report.
4. Whether the report shows which person claimed or spent. If it does, Data Management & Security (Business Support) must review the personal-data cells.
5. *Settled (conflict 5):* Business Support's advisors receive a Product Team's spend report only from the team, with its request for advice; no standing row to Financial Advisory is drawn.
6. The identically worded rows from Payables to the Business Support Team and to the Technical Team (each team's Team budget & profit-share allocation) have no cross-domain contract; this contract covers Product Teams only.
