---
id: mgmt:domain-model/review/survey-knock-on/conflicts/round-1/mgmt-finance-investor-relations
status: draft
owner: Management Team (Governance)
---

# Conflicts round 1: Finance & Investor Relations (`mgmt-finance-investor-relations`)

All reconciliations below are Proposals for the team's consensus, not decisions.

## Conflict 5

(a) Position (Proposal): reconciliation. Payables produces one spend report (supplier, expense, card spend) addressed to the team only. Financial Advisory sees it only when the team passes it on with its request for advice (FA 7 stands). F&IR 1 and other 17 then say "to the team, which shares it with its advisor". Remove the standing output of `team-spend-reporting` to `bss:subdomain/pricing-budgeting-expense-advisory` (guarantees 7, 8), and the Payables to advisory context-map row becomes a team-triggered service. Needs agreement from `bss-financial-advisory`.
(b) Reasons: the Product Team is the customer and owns its data; other 17 asks for the minimum personal data passed on; advice is requested, not standing. No other domain depends on a standing link.
(c) Sources: Management decisions F&IR 1, other 17; Business Support decisions FA 7, FA 8; principle 3.
(d) Could live with: F&IR 1 standing (aggregates only, no personal data). Could not live with: both applied, which makes the same report both pushed and forbidden.

## Conflict 6

(a) Position (Proposal): both hold. The team registers its agreed budget in the books (Accounting & financial reporting holds the record, Finance 8, 10). Payables reads it from there and reports all spend, supplier spend included, against it (the substance of FA 8). The FA 8 row is not drawn Team budget & P&L to Payables; Payables' "Ends when" in budget planning advice says "compared against the budget held in the books".
(b) Reasons: Accounting owns the books and the actuals return from them, so one authoritative record. Payables needs the figure only to compare.
(c) Sources: Product Team Finance 8, 10; Business Support FA 8; Management domain map (Accounting, Payables rows).
(d) Could live with: Payables holding a read-only copy. Could not live with: two registers that may differ.

## Conflict 15

(a) Position (Proposal): reconciliation. SO 15 governs AI acting without a person. A self-service first fee, by card on file or prepayment, is a rule-driven charge the customer authorised when buying, within the approved offering, so GTM 4, 5 stand. A person confirms what is irreversible or outward beyond that: discretionary credits, refunds outside the rule, supplier payments (already a released run). `billing-service-configuration` and `billing-operations` keep unattended first-fee collection; SO 15 is named in their notes.
(b) Reasons: SO 15 itself allows action within approved limits. Card-on-file billing is Durion's central model.
(c) Sources: SO 15; GTM 4, 5; F&IR 4, 9.
(d) Could live with: a stated cap on unattended charge amounts. Could not live with: a person confirming every first fee.

## Conflict 16

(a) Position (Proposal): Team Management 17 stands for the Management side. `team-spending-decisions` covers only Management's own budget, so stage 4 uses only `capital-allocation`. Extra funding goes as a request to Product portfolio management, decided with Capital planning (Finance 9, already in `capital-allocation`). Whether `investment-case-management` joins is for `pt-finance`; I stand aside.
(b) Reasons: Capital planning must not be bypassed by a Management-only capability.
(c) Sources: Team Management 17; Finance 9.
(d) Could live with: either side on the rest of stage 4. Could not live with: team-spending-decisions in a Product Team journey.

## Conflict 26

(a) Position (Proposal): no true conflict. RC 14 covers disputes and inquiries only, so financing and offering-filing counsel need a separate route. Outside counsel is an external party, not a role: engaged through Corporate purchasing (the RC 14 route), instructed by New investor relations or Capital planning, with Compliance leading regulator inquiries. Needs agreement from `mgmt-risk-compliance`, `mgmt-shared-operations`, `bss-legal`. No role id is needed, and the capital-raise stage 5 `contract-counsel` use stays until then.
(b) Reasons: reuses an existing purchase route and keeps fraud cases with Disputes & claims.
(c) Sources: F&IR 2, 14; RC 14; SO 7.
(d) Could live with: counsel instructed through Disputes & claims. Could not live with: no named route.
