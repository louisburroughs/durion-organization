---
id: bss:catalog/contract/pricing-advice
status: accepted
steward: bss:role/pricing-and-budget-advisor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/pricing-advice
graph_nodes: [bss:capability/pricing-advice]
sources:
  - bss:catalog/capability/pricing-advice
  - bss:catalog/specification/pricing-advice
  - bss:catalog/policy/financial-advice-is-advisory
  - bss:catalog/contract/pricing-budgeting-expense-advisory-to-team-budget-pl-advice
  - bss:catalog/contract/product-p-l-reporting
  - mgmt:catalog/policy/venture-authorization-reserved-to-the-management-team
  - pt:catalog/capability/product-business-model-outline
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 1)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 10)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 7)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-089, Q-053)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (bss3-029, bss3-032, pt3-027, P-31)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-048, pt4-050, pt4-051, P-03)
  - bss:catalog/contract/pricing-budgeting-expense-advisory-to-pricing-subscriptions-pricing-advice
  - bss:catalog/contract/pricing-budgeting-expense-advisory-to-new-product-ontology-proposals-pricing-advice
---

# Pricing advice: capability contract

Promises those who ask for it pricing options and their effect, set out as advice within the published pricing limits. It never promises, and never returns, a price, an approval, a refusal or an authorization of a product. Written for `bss:journey/new-product-economics`, stage 1; the capability's other journeys were not examined (capability entry, "Used by").

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Request for pricing advice | That those who will decide a price ask for pricing advice (entry, "Starts when") | In this journey: New product & ontology proposals (Product Team), where the role Venture proposer (`pt:role/venture-proposer`) sits, on the two-way row "pricing advice for a proposed product, on request, from New product & ontology proposals, and the advice back" (second confirmation cycle, Q-089 a). For an existing product: Pricing & subscriptions (Product Team), from Price setting or Revenue expectation forecasting, on pricing advice's own two-way row (Q-089 b). Both rows are drawn; each has its own cross-domain contract (third open register, bss3-032). When Revenue expectation forecasting asks, the request carries the option whose effect is to be calculated (pt3-027) | no | always |
| The pricing question | What is to be priced and what is being considered for it. In this journey, the proposed business model; *Proposed:* whether the business model outline is what is handed over is Open (entry, open question 6) | With the request, on the same rows (Q-089) | no | always |
| The published team pricing limit | The limit for team pricing, set by the Management Team and published in the service catalog (domain map, Decisions from review; Management glossary, "Delegated limits"); for a proposed product, as it would apply (Financial Advisory 10). Its values are decided (third open register, P-31): a discount of up to 20% off the published price; a credit or refund of up to one month's fees; an upper dollar cap set by rule (P-03), its figure fixed at the first operating budget and reviewed by the Management Team with each yearly budget (K-18). A negotiated discount counts as price against it (P-63) | Service catalog & service levels (Business Support) | no | always; until it is published with its values, see Error behaviour |
| Cost driver analysis | The reviewed analysis of what drives the product's costs, built on the product-level P&L view for a closed period (Cost driver analysis contract) | Product economics & profit participation (Business Support; same domain) | no | for an existing product: always (Financial Advisory 1) |
| Cost estimates and comparable products | Estimated costs of the proposed product and the prices of comparable products (Financial Advisory 10). *Proposed:* Where the estimates come from is Open (entry, open question 3) | *Proposed:* Open | no | for a proposed or pre-profit product with no product results: always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Pricing options | Options for the price, each within the published team pricing limit, as advice (specification, scenario 1). *Proposed:* What an option contains is Open (entry, open question 9) | Those who asked, back on the row the request came on (Q-089): New product & ontology proposals for a proposer, read by `pt:capability/product-business-model-outline` as a `conditional` input, never a precondition of the outline or of `pt:capability/new-venture-proposal` (a), on the event `bss:event/pricing-advice/proposed-product-pricing-options-given` under [`pricing-budgeting-expense-advisory-to-new-product-ontology-proposals-pricing-advice`](pricing-budgeting-expense-advisory-to-new-product-ontology-proposals-pricing-advice.md); Pricing & subscriptions for an existing product, read by `pt:capability/price-setting` on its `conditional` input "Pricing advice" (b; Q-053), on the event `bss:event/pricing-advice/pricing-options-given` under [`pricing-budgeting-expense-advisory-to-pricing-subscriptions-pricing-advice`](pricing-budgeting-expense-advisory-to-pricing-subscriptions-pricing-advice.md) (third open register, bss3-032). The row to Team budget & P&L no longer carries pricing advice: it narrows to "expense, budget and funding advice" | no |
| The effect of each option | *Proposed:* Open: what the effect is measured in is not defined (entry, open question 9). When Revenue expectation forecasting asked, the effect is labelled "effect of a pricing option", never "revenue expectations", goes only to the advice request (never to Operating budget planning or the forecast), and the advice states that it rests on an option not yet agreed (third open register, pt3-027) | As above | no |
| *Proposed.* Record of the advice | Open (entry, open question 10) | Open | Open |

## Preconditions

1. Pricing advice has been asked for. Nothing requires anyone to ask (policy `financial-advice-is-advisory`; entry, open question 7).
2. The pricing question has been stated (specification, Background). In this journey it rests on the proposed business model; no source says which capability hands it over (entry, open question 6).
3. The team pricing limit is published in the service catalog (specification, Background; domain map, Decisions from review, "Who sets the limits ...?"). Publication sits in Service catalog & service levels. Its values are decided (third open register, P-31) but not yet published, and the upper dollar cap is set only at the first operating budget.
4. For an existing product, a reviewed cost driver analysis is available from Product economics & profit participation (Financial Advisory 1; made true by Cost driver analysis, its guarantees 2 and 3). For a proposed or pre-profit product with no product results, cost estimates and comparable products are available instead (Financial Advisory 10).

## Guarantees

1. Pricing options and the effect of each are set out for those who asked, as advice. Scenario: "Pricing options are set out within the published pricing limits".
2. Every option is within the published team pricing limit; the advice never goes beyond the Management Team's limits and never changes them. Same scenario; policy `financial-advice-is-advisory`, "What it does not change".
3. The pricing decision stays with those who asked: a price they settle on within the limit stands, whether or not it was one of the options, and needs no approval from Business Support. Scenario: "The pricing decision stays with those who asked".
4. The advice never authorizes a proposed product and is never presented as the Management Team's decision on it. Scenario: "Pricing advice does not authorize the proposed product".
5. No charge is made for the advice. Scenario: "The advice is not charged"; domain map, scope decision "Funding".
6. It never sets a price, a plan or a subscription anywhere, and records no finance transaction (entry, "Rules it depends on"; domain map, Decisions from review, "Who handles finance transactions?").
7. *Proposed.* Nothing is given as advice until the accountable role has approved the proposed options. This follows the capability's candidate mode in the graph, not a rule; no scenario covers it (entry, open question 11).
8. For a proposed or pre-profit product, the options are grounded in cost estimates and comparable products, checked against the team pricing limit as it would apply, and no profit participation figure is given. Scenario: "Pricing advice for a proposed product rests on cost estimates and comparable products" (Financial Advisory 10).
9. For an existing product, the options are grounded in the reviewed cost driver analysis (precondition 4; Financial Advisory 1). No scenario in this journey.
10. A preferred price outside the published team pricing limit is not settled by the advice and is never offered as an option: those who decide the price send it to Governance (Management Team) as a request, from Price setting (Product Team); the advice never makes the request on their behalf. Scenario: "A preferred price outside the limit goes to Governance as a request" (Product Team decisions, Go-to-Market 7). In `bss:journey/pricing-advice` it is a hand-off out of the journey, with no branch (third open register, bss3-029).
11. When Revenue expectation forecasting asks for the effect of a pricing option, the calculation is part of the advice request and needs no Business Support approval of the request; the effect is labelled "effect of a pricing option", never "revenue expectations"; it goes back only to the advice request, never to Operating budget planning or the forecast; and the advice states that it rests on an option not yet agreed. Scenario: "The effect of a pricing option is given as advice, not as revenue expectations" (third open register, pt3-027).

It does not guarantee that an option within the limit exists (Open question 1).

## Error behaviour

Codes are defined in [`errors.md`](errors.md), or are new and listed in this run's notes for it. No scenario covers any of these; the handling is *Proposed:* shape only, and the `undecided` ones stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* No pricing question has been stated (precondition 2) | `bss.not-ready.pricing-question-not-stated` | No options are worked out; nothing is decided for those who asked | States what is to be priced, then asks again |
| *Proposed.* The team pricing limit is not yet published with its values (precondition 3) | `bss.undecided.delegated-limit-values` (existing) | No option is presented as within the limit | Waits for publication: the values are decided (P-31), the dollar cap is set at the first operating budget (Open question 1) |
| *Proposed.* An existing product has no reviewed cost driver analysis (precondition 4) | `bss.not-found.no-cost-driver-analysis-made` (existing) | No options are worked out as if grounded in an analysis | Waits for the analysis, which needs the view for a closed period |
| *Proposed.* The accountable role does not accept the proposed options | `bss.declined.pricing-options-not-accepted` | Nothing is given as advice (guarantee 7) | The options are prepared again |
| *Proposed.* The request comes from a team that is not a Product Team | `bss.undecided.advice-for-other-teams` (existing) | Open | Open: entry open question 8 |

## Rules enforced

- `bss:catalog/policy/financial-advice-is-advisory`: precondition 1, guarantees 1 and 3, and the limits in guarantee 2.
- `mgmt:catalog/policy/venture-authorization-reserved-to-the-management-team`: guarantee 4. Honoured from this side; the rule is the Management Team's.
- `pt:catalog/invariant/consensus-not-voting`: guarantee 3, where those who decide are a team (its decision is by consensus).
- Business Support domain map, Decisions from review, "Who sets the limits for outside buying, delegated signature and team pricing?" (a decision, not a rule entry): precondition 3 and guarantee 2.

## Related capabilities

Edges within `bss:journey/new-product-economics` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/pricing-advice` | parallel_with | `bss:capability/budget-planning-advice` | Same stage 1; neither is named as the other's input |
| `bss:capability/pricing-advice` | parallel_with | `pt:capability/product-business-model-outline` | Same stage 1. Not `requires`: no source says the outline is handed over as the pricing question (precondition 2; Open question 5) |
| `bss:capability/pricing-advice` | parallel_with | `pt:capability/new-venture-proposal` | Same stage 1; neither is named as the other's input |
| `bss:capability/pricing-advice` | precedes | `mgmt:capability/investment-case-management` | Stage 1 comes before stage 2. Not `requires`: nothing says an investment case cannot be made without the advice (Open question 6) |

No edge is reported to `bss:capability/product-p-l-reporting` (stage 4): for a proposed product the view cannot exist at stage 1, and the advice rests on cost estimates and comparable products (Financial Advisory 10). Outside this journey, for an existing product, this capability `requires` `bss:capability/cost-driver-analysis` (Financial Advisory 1; in the graph).

## Links

- Capability entry: [`../capabilities/pricing-advice.md`](../capabilities/pricing-advice.md)
- Specification: [`../specifications/pricing-advice.feature`](../specifications/pricing-advice.feature)
- Rules: [`../policies/financial-advice-is-advisory.md`](../policies/financial-advice-is-advisory.md); [`venture-authorization-reserved-to-the-management-team`](../../../management/knowledge-catalog/policies/venture-authorization-reserved-to-the-management-team.md); [`consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md)
- Decisions: Business Support domain map, scope decision "Funding" (no charges to teams) and "Decisions from review" (the Management Team sets the limits; Business Support publishes them; credits and refunds fall under the team pricing limit)
- Cross-domain contracts it relies on: [`pricing-budgeting-expense-advisory-to-pricing-subscriptions-pricing-advice.md`](pricing-budgeting-expense-advisory-to-pricing-subscriptions-pricing-advice.md) (existing product; event `pricing-options-given`) and [`pricing-budgeting-expense-advisory-to-new-product-ontology-proposals-pricing-advice.md`](pricing-budgeting-expense-advisory-to-new-product-ontology-proposals-pricing-advice.md) (proposed product; event `proposed-product-pricing-options-given`), one per row (third open register, bss3-032). The row to Team budget & P&L ([`pricing-budgeting-expense-advisory-to-team-budget-pl-advice.md`](pricing-budgeting-expense-advisory-to-team-budget-pl-advice.md)) narrows to "expense, budget and funding advice" (second confirmation cycle, Q-089) and no longer carries pricing advice. Product results and the published limit come over links inside Business Support: the first inside the Financial Advisory domain (a shared model); the second from Service Management, for which no context-map row to this subdomain exists (Open question 7).

## Open questions

For the steward (the answer would change a stage or a specification outcome):

1. The team pricing limit is not yet published (entry, open question 1). Its values are decided (third open register, P-31); the dollar cap is a rule (fourth open register, P-03: the lower of 10% of the team's yearly budget and half of the board line, also capping one discount's value), with no dollar amount until the first operating budget. Whether it applies to a proposed product is decided: as it would apply (Financial Advisory 10).
2. *Decided 7 December 2026 (Financial Advisory 10):* without product results the advice rests on cost estimates and comparable products (guarantee 8). Where the estimates come from is still open (entry, open question 3).
3. *Decided 10 December 2026 (second confirmation cycle, Q-089):* a Venture proposer's request comes from, and the advice returns to, New product & ontology proposals, as a `conditional` input to the business model outline and never a precondition of it or of the venture proposal (a); for an existing product, pricing advice has its own two-way row to Pricing & subscriptions (b). Both rows are drawn (Business Support context map).
4. *Decided 7 December 2026 (Product Team, Go-to-Market 7):* a preferred price outside the limit goes from Price setting to Governance as a request (guarantee 10); it is not an error of this capability. *Decided 10 December 2026 (third open register, bss3-029; R-31):* the advice journey hands off to the above-limit price decision with no branch; the CEO decides and the Corporate secretary records the exception and returns it to the team.

Parked:

5. Whether the business model outline is the pricing question handed over (entry, open question 6). If it is, the edge to Product business model outline becomes `requires`.
6. Whether asking is required before the investment decision (entry, open question 7).
7. No context-map row carries the published limits from Service catalog & service levels to Pricing, budgeting & expense advisory; the graph relates the capability to that subdomain ("publication of the pricing limits"). Needs agreement from `bss-service-management`.
8. What a pricing option and its effect contain; the record of the advice; the service level; teams other than Product Teams; the candidate mode (entry, open questions 8 to 11).
9. The cross-domain contract's "Pricing advice" rows (Exposed, Required, Error behaviour) are still Open there; they were not edited in this run.
10. Legal constraints on pricing (US federal and state; Canada) have no source in the RAG (entry, open question 12).
11. *Decided 10 December 2026 (third open register, bss3-032):* one contract per row; written (Links).
12. *Decided 11 December 2026 (fourth open register, bss4-048 B):* `bss.undecided.pricing-advice-for-proposed-product` retires with no replacement; the row is drawn in both maps (bss3-032), so the case can no longer arise. Its Error behaviour row is removed.
13. *Decided 11 December 2026 (fourth open register, pt4-051 a, pt4-050 b):* the request arrives on `pt:event/price-setting/pricing-advice-requested` (existing product, from `pt:operation/price-setting/request-pricing-advice`) and on `pt:event/product-business-model-outline/proposed-product-pricing-advice-requested` (proposed product); the tool design consumes both on `propose-pricing-options`. The effect of a pricing option travels with the request and comes back inside `pricing-options-given`, which Price setting consumes; no separate query.
