---
id: mgmt:review/open-register-2-confirm-round-1-pt-go-to-market
status: draft
owner: pt-go-to-market
---

# Round 1: pt-go-to-market (Marketing, Sales & customer contracts, Pricing & subscriptions, Business analytics)

Answers to the T items in [`../QUESTIONS.md`](../QUESTIONS.md) that name `pt-go-to-market`, plus Q-014, Q-047, Q-126 and Q-130 as far as they cover Go-to-Market codes. Brief: [`../ROUND-1.md`](../ROUND-1.md). I checked the recorded decisions first: Product Team `decisions-steward-survey.md` (Go-to-Market 1 to 20), Management `decisions-steward-survey.md`, `../../CONFIRMATIONS.md`, `../../FINAL-SET.md` and `../../LEFT-OPEN.md`. Nothing here is policy content: no figures, limits, periods or rule text.

## Q-032 Sanctions-screening events: which Product Team subdomain receives them

**Answer: Sales & customer contracts.** Basis: Go-to-Market 2 (Product Team `decisions-steward-survey.md` line 57: "Sales & customer contracts receives the result"), and the context-map row already drawn in both maps, "Sales & customer contracts | Trade-screening referrals; the result back | Two-way" (Product Team `context-map.md` line 266; Management `context-map.md`, Compliance). The Product engineering row (line 250) stays, but carries only the trade-compliance programme and the product's classification back; it is not where a screening result lands.

Exact changes this implies (none in my files; the Go-to-Market side is already in place):

- Consumer on the Product Team side: `pt:operation/customer-screening-referral/record-screening-result` (`ontologies/product-team/tools/operations/customer-screening-referral.yaml`) consumes `mgmt:event/sanctions-and-export-screening/screening-result` and `mgmt:event/sanctions-and-export-screening/match-decision`, `direction: consumes`, counterpart `mgmt:subdomain/compliance`. That operation already takes "The result of the screening" from Compliance. I add the `consumes` entries in the next apply once the counterpart below is changed.
- **Needs from `mgmt-risk-compliance`:** in `ontologies/management/tools/operations/sanctions-and-export-screening.yaml` (lines 167 and 174), counterpart `pt:subdomain/sales-customer-contracts` instead of `pt:subdomain/product-engineering`, and the open note at line 178 removed. In `mgmt:catalog/contract/compliance-to-product-engineering-trade-compliance-programme-and-screening`, the screening half is realized by the Sales & customer contracts row: either the contract's `context_map_link` is changed to `to: pt:subdomain/sales-customer-contracts` with `carries: "Trade-screening referrals; the result back"` (and its slug, which is the contract's own owner's choice), or the screening half moves to a new contract on that row and this one keeps the programme and classification half. Which of the two is Compliance's choice as the contract's owner; either way open question 1 closes.
- **Needs from `pt-product-development`:** confirmation that Product engineering does not consume either event (its row keeps the programme and the classification).

What would change my mind: a decision that places action on a screening result anywhere but Sales & customer contracts. None exists; Go-to-Market 2 says the opposite.

## Q-066 `pt:capability/price-setting` `precedes` `mgmt:capability/above-limit-price-decision`

**Already settled: kept as it is.** `../../FINAL-SET.md` line 45, row `mgmt2-010`, recorded in Management `decisions-steward-survey.md` line 286 (Option A, by `mgmt-strategy-governance` and `pt-go-to-market`): `precedes`, not `requires`, only for a price, credit or refund outside the team pricing limit, with props `basis` and `condition`. The edge is in the Product Team graph exactly so (`ontologies/product-team/knowledge-graph/graph.yaml`, the edge from `pt:capability/price-setting` to `mgmt:capability/above-limit-price-decision`, `type: precedes`, `basis` naming FINAL-SET pt-022 and open-register-2 mgmt2-010, `condition` "Only for a price, credit or refund outside the team pricing limit; most prices never leave the team"). It does not rest on the old stage order that Confirmation 8 concerns, so nothing is removed or redrawn. `../../LEFT-OPEN.md` line 47 lists it only because the Management steward could not edit a Product Team graph; `pt-finance` is right that it is applied. Closes `LEFT-OPEN.md` item 8 for `mgmt2-010`.

## Q-089 Pricing advice: where it comes from and where it lands

(a) **Stand aside on the Venture proposer half.** When no Product Team exists there is no Pricing & subscriptions to receive it; where the request comes from is for `bss-financial-advisory` and `pt-product-evolution` (New product & ontology proposals).

(b) **Answer (Proposal): its own row to Pricing & subscriptions.** Pricing advice is asked for and used at stage 3 of `pt:journey/price-and-plan-change` by `pt:capability/price-setting`, which runs `parallel_with` `bss:capability/pricing-advice` (`price-setting` contract, "Related capabilities") and lists "Pricing advice" as an input from `bss:subdomain/pricing-budgeting-expense-advisory` (`price-setting.yaml` line 42). Today the only row lands it in Team budget & P&L ("Team budget & P&L | pricing, expense, budget and funding advice | Two-way", Product Team `context-map.md` line 295), which is why Price setting raises my own `pt.undecided.pricing-inputs-handover-not-agreed`.

- New row, Product Team map, Business Support Team table: `| Pricing & subscriptions | Requests for pricing advice on a proposed price or plan; the advice back | Two-way |`. Mirror in the Business Support map: `Pricing, budgeting & expense advisory | Requests for pricing advice from Pricing & subscriptions; the advice back | Two-way`.
- The existing row at line 295 narrowed to "expense, budget and funding advice".
- Then the advice half of `pt.undecided.pricing-inputs-handover-not-agreed` falls away; the code stays (narrowed) for the published pricing limit, which still has no row into Pricing & subscriptions.

Why not Team budget & P&L, as bss2-021 did for the explained P&L: the explained P&L is a periodic report that several subdomains read, so one landing point fits; pricing advice is a request made for one price decision by the subdomain that makes it. Advice stays advice (`bss:catalog/policy/financial-advice-is-advisory`); the row is a service the team requests, not a gate. Needs agreement from `bss-financial-advisory` (its side of the row) and `pt-finance` (narrowing its row). What would change my mind: `pt-finance` showing that pricing advice is always given together with budget advice in one exchange, in which case Price setting reads it in Team budget & P&L and I would ask only that the row name Pricing & subscriptions as a reader, as bss2-021 does.

## Q-134 What makes a new customer "won" (`pt.undecided.opportunity-won-not-defined`)

**Answer: A, won at signature.** An opportunity is won when the customer contract is signed (within the delegated limit through Contract signature routing, or above it by the Management Team) and recorded in the customer contract register. Basis: Go-to-Market 3 (an order is taken on a signed contract in the register; a customer whose activation fails is still won, so "active subscription" is ruled out); Go-to-Market 15 (an expansion opportunity ends on signature and change); `opportunity-management` guarantee 4 (an opportunity binds nobody, so agreed terms alone cannot make a customer). Consistent with Go-to-Market 2: no contract is signed until the screening result is clear, so "won" also comes after a clear result.

Exact change: in `pt:catalog/contract/opportunity-management` and `pt:catalog/contract/new-account-handover` (and their tool designs), replace `pt.undecided.opportunity-won-not-defined` with the existing `pt.not-found.customer-contract-not-in-register` (an opportunity is to be recorded as won and the register holds no signed contract for it); retire the `undecided` code in `errors.md` with that replacement. No new code. Option B (agreed terms) I object to: it would hand over an account that binds nobody. This item is mine alone; it does not need The Board unless another member objects.

## Q-138 Stage 6 of `pt:journey/price-and-plan-change` and `billing-integration-operation`

**Answer: stop using it.** Remove the edge `pt:journey/price-and-plan-change` `uses` `pt:capability/billing-integration-operation` (stage 6). Basis: Go-to-Market 3 ("Billing integration operation (DevOps) only keeps the integration running") and Go-to-Market 5 (the team hands its agreed prices and plans over and Revenue collection & billing operations configures them); the `billing-integration-operation` contract's own guarantee 5 says no price or plan is configured there and raises `pt.not-permitted.price-and-plan-configuration-sits-in-central-billing` if a change tries. Stage 6 keeps `pt:capability/billing-service-configuration` (label "Agreed price and plan handover") and `mgmt:capability/billing-service-configuration`.

**Proposal** (follows from the same decisions; the stage's roles and name are a journey change, so for confirmation): stage 6 roles become `pt:role/pricing-steward` and `mgmt:role/billing-operations-specialist` (drop `pt:role/delivery-engineer`, who was there only for the integration); stage name "Hand-over of agreed prices and plans for configuration in central billing", in place of "Configuration in the billing service".

Needs agreement from `pt-product-development` (owns Billing integration operation and the Delivery engineer). What would change my mind: `pt-product-development` showing that a new plan can require a change to the product's connection to the billing service (for example a new plan the product must recognise). Then I would keep the edge only as a conditional use for that case, with a `condition` prop saying so, rather than as an unconditional step.

## Q-130 Doubtful Go-to-Market codes kept open (stage3-product-team.md, Not applied)

My codes kept open in my step 2 note (`../pt-go-to-market.md`, Point 16), each with one answer:

| Code | Answer |
| --- | --- |
| `pt.undecided.contract-measure-against-signature-limit` | **Not a team question (P).** What about a contract is compared with the signature limit is limit content for Governance (Management open question 13). Keep until Governance publishes it. |
| `pt.undecided.negotiated-term-against-pricing-limit` | **Not a team question (P).** Whether a discount or non-standard term counts against the pricing limit depends on what the limit measures; Governance's limit content. Keep. |
| `pt.undecided.opportunity-won-not-defined` | **Answer:** see Q-134 (replace with `pt.not-found.customer-contract-not-in-register`, retire). |
| `pt.undecided.customer-data-use-in-analysis` | **Not a team question (E, with P).** Marketing & Analytics Enablement 11 sets the de-identified default; which US states (and Canadian provinces) apply, and whether a finding may name a customer who is a person, need evidence and Business Support's privacy policy (`bss-data-management-security`). Keep. |
| `pt.undecided.subscription-change-handover-not-agreed` | **Answer (Proposal).** Widen the row "Customer success & accounts → Pricing & subscriptions" (Product Team `context-map.md` line 112) to "Requests to change or end a subscription, including moving an existing customer at renewal after a price, plan or channel change"; add a row "Product succession & continuity → Pricing & subscriptions: subscriptions to end or transfer at a product's retirement or transfer". Retire the code once both rows are drawn. Needs agreement from `pt-customer-experience` and `pt-product-evolution`. |
| `pt.undecided.subscription-change-outside-plan-rules` | **Answer (Proposal).** Any change outside the plan's rules (a downgrade, pause or other change, not only an expansion) goes through Sales & customer contracts as a negotiated change, as Go-to-Market 15 sets for expansions; Subscription order handling carries out only changes within the plan's rules or a signed change. Both sides are in my domain. Replace the code in `subscription-order-handling` with a new `pt.not-permitted.change-outside-plan-rules-goes-through-sales` (Proposal; name for the steward to confirm), and retire it. |
| `pt.undecided.billing-and-revenue-data-source-undefined` | **Answer (Proposal).** Business analytics reads revenue actuals where they land, in Team budget & P&L, as bss2-021 does for the explained P&L: new row "Team budget & P&L → Business analytics: revenue actuals for the commercial results report". Subscription facts already sit in Pricing & subscriptions, in this domain. Retire the code once the row is drawn. Needs agreement from `pt-finance`. |
| `pt.undecided.launch-handover-not-agreed` (narrowed) | **Answer (Proposal).** Two rows: "Product roadmap & improvement → Marketing: what is released and when" and "Marketing → Product roadmap & improvement: the launch review". Retire the code once both are drawn. Needs agreement from `pt-product-evolution`. |
| `pt.undecided.marketing-compliance-check-before-release` (settled list, kept) | **Not a team question (E).** The advertising and marketing-consent rules (US federal, then the states involved, then Canada) need evidence; it is Q-131. Keep, with the narrowed meaning in my step 2 note. |

## Q-014, Q-047, Q-126

**Stand aside.** None covers a Go-to-Market code: Q-014 is `mgmt.undecided.personal-stake-in-decision` (Management and Technical profit-share and conflict capabilities), Q-047 lists Management codes, Q-126 Technical codes.

## Cross-team conflicts

- Q-032: the Management cross-domain contract and tool design name Product engineering; Go-to-Market 2 and both graphs name Sales & customer contracts (`ontologies/management/knowledge-catalog/contracts/compliance-to-product-engineering-trade-compliance-programme-and-screening.md`, open question 1; `ontologies/management/tools/operations/sanctions-and-export-screening.yaml`). What it changes: a specification's outcome only in where the result is recorded; no journey stage or capability owner. Left for `mgmt-risk-compliance` to change its side.
- Q-089: the Business Support row "Pricing, budgeting & expense advisory | pricing, expense, budget and funding advice" names no Product Team subdomain; the Product Team map lands it in Team budget & P&L. What it changes: none of a journey's stages, a capability's owner or a specification's outcome (only which row carries the advice). If not settled this round, park it in the Product Team domain map's open questions.

## Open questions and knock-on effects

- If Q-134 A is agreed: `opportunity-management` and `new-account-handover` contracts and tool designs, and Product Team `errors.md`.
- If Q-138 is agreed: the Product Team graph (one `uses` edge removed; stage 6 roles and name if the Proposal is confirmed), then `generate_capability_maps.py` for `journey-map.md`.
- If Q-089 (b) is agreed: both teams' context maps and diagrams (`generate_diagrams.py`), the `price-setting` contract's Inputs and open question 4, and the narrowed `pt.undecided.pricing-inputs-handover-not-agreed`.
- Q-131 (advertising and marketing-consent rules) remains evidence for `bss-legal` and `bss-marketing-analytics-enablement`; not in this round.
