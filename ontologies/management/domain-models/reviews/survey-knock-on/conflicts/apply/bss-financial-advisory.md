---
id: mgmt:domain-model/review/survey-knock-on/conflicts/apply/bss-financial-advisory
status: draft
owner: Management Team (Governance)
---

# Applying conflicts 3, 5 and 6: Financial Advisory (Business Support Team)

## Changed

| Conflict | File | What changed |
|---|---|---|
| 6 | `ontologies/business-support/knowledge-catalog/capabilities/budget-planning-advice.md` | "Ends when": the team registers its agreed budget once with Accounting & financial reporting (the books); Payables reads it there and compares all spend against it. Sources gained OUTCOME.md (conflicts 5 and 6). |
| 5 | `ontologies/business-support/knowledge-catalog/capabilities/budget-planning-advice.md` | Sources only: the entry already says the team shares recorded spend with its request and no standing Payables link exists. |
| 3 | None | Financial Advisory stands aside; it keeps no mediation record. |

## Graph changes needed

None.

## Error codes needed

None.

## Context-map links implied

| Conflict | From | To | Message or service | Pattern |
|---|---|---|---|---|
| 6 | Business Support, Pricing, budgeting & expense advisory (row FA 8) | Management, Accounting & financial reporting | Redraw the FA 8 row (table and `.dot`, both teams' sides) from Payables to the books: the team's agreed budget | Redraw an existing row |
| 5 | Management, Payables | Business Support, Pricing, budgeting & expense advisory | No standing row is drawn; a team-triggered service stays Management's to confirm | None added |

## Domain map

None.

## Other domains' files

| Conflict | Agent | File | What it needs |
|---|---|---|---|
| 5 | `mgmt-finance-investor-relations` | `team-spend-reporting` contract (guarantees 7 and 8) | Say the report goes to the team, which shares it with its advisor on request. |
| 6 | `mgmt-finance-investor-relations` | `team-spend-reporting` contract, Payables entries | Payables reads the agreed budget from the books and does not register it. |
| 6 | `pt-finance` | Team budget & P&L entries naming the registrar | Registration once, in Accounting & financial reporting (Finance 8, 10). |

## Open points

| Conflict | Why it could not be carried through |
|---|---|
| 5 | Whether Management keeps a team-triggered service is for `mgmt-finance-investor-relations` to confirm. |
| 6 | The budget-planning-advice contract, specification and tool design do not name Payables as registrar, so nothing there changed. The FA 8 row sits in the context map, which this pass does not edit. |
| 3 | Strategy & Governance preferred B and can live with A; not Financial Advisory's to settle. |
