---
id: mgmt:domain-model/review/survey-knock-on/conflicts/round-1/pt-finance
status: draft
owner: Product Team, Finance (`pt-finance`)
---

# Conflicts between decisions, round 1: `pt-finance`

Sources: `ontologies/management/domain-models/reviews/survey-knock-on/README.md` section 1; `ontologies/product-team/domain-models/decisions-steward-survey.md` (Finance, Management 7, Go-to-Market 1); the Business Support, Management and Technical `decisions-steward-survey.md` files; `pt-finance.md` in the parent folder. Everything labelled Proposal is a design, not a decision.

## Conflict 6

(a) Position: Finance 8 and 10 stand; a reconciliation keeps FA 8's substance. The agreed budget is registered in the books (Accounting & financial reporting). Payables' spend report compares all spend, supplier spend included, against that registered budget, which it reads from the books and does not hold. Context-map row FA 8 should then read "Team budget & P&L to Accounting & financial reporting", with Payables reading the budget from there. The budget planning advice entry's "Ends when" should name the books.
(b) Reasons: the domain map says the Management Team keeps the books and Payables pays. A budget held in Payables would give two registers. FA 8's real aim, that supplier spend is in the comparison, is untouched.
(c) Sources: Product Team Finance 8, 10; Business Support FA 8; Product Team domain map (Finance rows).
(d) Could live with: Payables as a read-only consumer. Could not accept: Payables as the register of the budget, because the actuals come back from the books (Finance 8). Conflict 5 (spend report) is outside my domain and I stand aside on it.

## Conflict 8

(a) Position: reconciliation. Recording stops being a separate act, as Management TM 1 says: the consensus outcome is the record entry, written in the same act. The Team decision record stays as the Product Team's register capability. It still holds received binding decisions, each with a stable id (Management 7). Nothing is retired from the Product Team catalog. Management's graph decides for its own Management Team capability. I take no side on that.
(b) Reasons: Finance 1 and 4 and HR 13 depend on stable decision ids and on the record holding the structure and split. Losing the record would orphan them.
(c) Sources: Management TM 1; Product Team Management 7; Finance 1, 4.
(d) Could live with: folding the act into consensus-decision-making, provided the record and its ids survive. Could not accept: removing the record or the received-decision role.

## Conflict 9

(a) Position: matching approval is outside Finance, so I stand aside, and my reading is withdrawn. Finance 7 covers plans that shape spending. It says nothing about matching a member to a commitment. `pt-finance` should not be cited as the source of "the accountable role approves matching". The member's agreement can stand as the approval, as Technical TM 4 says.
(b) Reasons: Finance 6 and 7 concern the forecast, which the match feeds. They do not concern who approves the match.
(c) Sources: Finance 6, 7; Technical TM 4. `pt-finance.md` line 116 records what I applied.
(d) Could live with: any answer `pt-management` reaches. Could not accept: a Finance decision cited for it.

## Conflict 10

(a) Position: reconciliation (Proposal). For vendor purchases (Finance 11, 12), the single limit check sits in `bss:capability/signature-routing`, and the Product Team side `requires` it (Legal 1, SM 7). The team's `outside-service-contracting` calls that check and does not duplicate it. Customer-contract signature is GTM's own question and I stand aside on it.
(b) Reasons: Finance 11 requires one check against the service catalog value. A check inside a customer-contract capability cannot serve a vendor contract.
(c) Sources: Finance 11, 12; Legal 1; Service Management 7; GTM 1.
(d) Could live with: the check inside GTM's capability, if it is exposed as the one check and called for vendor contracts too. Could not accept: two checks.

## Conflict 16

(a) Position: TM 17 and the Finance 9 pass 2 note stand, and Finance 9 is narrowed. Stage 4 stops using `team-spending-decisions` and `product-results-reporting` and loses its gap. The funding request is a separate request, not a stage of the revision. If stage 4 stays, it uses only `mgmt:capability/capital-allocation`. If a Management capability for the request is named, `investment-case-management` fits better than capital-allocation (Proposal).
(b) Reasons: Finance 9 makes the funding request separate. That matches TM 17 on dropping the Management Team's own-budget capabilities.
(c) Sources: Finance 9; TM 17; `pt-finance.md` line 67 (the "not applied" note).
(d) Could live with: either capability, or a stage removed and the request handed off. Could not accept: `team-spending-decisions`, which covers only the Management Team's own budget.
