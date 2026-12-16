---
id: pt:catalog/contract/price-setting
status: accepted
steward: pt:role/pricing-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/price-setting
graph_nodes: [pt:capability/price-setting]
sources:
  - pt:catalog/capability/price-setting
  - pt:catalog/specification/price-setting
  - pt:catalog/policy/prices-and-plans-within-the-team-pricing-limit
  - pt:catalog/invariant/consensus-not-voting
  - bss:catalog/contract/pricing-advice
  - bss:catalog/contract/delegated-limits-publication
  - bss:catalog/policy/financial-advice-is-advisory
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 5)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 6)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 7)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 14)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 3)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 10)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-022)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-010)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-058)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-028)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-021)
  - ontologies/management/domain-models/reviews/open-register-2/register-product-team.md (pt2-035)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-053, Q-089, confirmed by The Board on 10 December 2026)
  - bss:catalog/contract/pricing-budgeting-expense-advisory-to-pricing-subscriptions-pricing-advice
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-050, pt4-051, P-03, P-17)
---

# Price setting: capability contract

Promises the team that the product's prices are the ones it has agreed by consensus, and promises the corporation that they are within the team pricing limit, that a price outside it goes to Governance only as a request, and that prices which stood while the limit had no value are re-checked once it has one. It states no law and no value of the limit. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The plans to be priced | The plans and what each includes | Pricing & subscriptions (Plan and subscription design) | no | always |
| Findings for the proposal | Market, customer and usage findings | Business analytics (Business analyst) | no; findings are about the customer base, not a named person | when available |
| Pricing advice | Options and their financial effect, as advice (`bss:event/pricing-advice/pricing-options-given`) | Pricing, budgeting & expense advisory (Business Support Team), on its own two-way row to Pricing & subscriptions: the request out from Price setting, the advice back (second open register, Q-089 b and Q-053) | no | when the team asked for it; never a precondition |
| Team P&L explained | Financial Advisory's explanations and analyses of the team's results, as advice, and the issued profit participation itself (open register 2 bss2-021) | Read in Team budget & P&L, where the one message "team P&L explained" lands (steward survey, Financial Advisory 3; the row is reworded to include the issued profit participation, open register 2 bss2-021) | no | when available |
| The team pricing limit | The limit as published, or that it has no value | Service catalog & service levels (Business Support Team). *Proposed:* Open: no row lands it in Pricing & subscriptions; its value is not defined | no | always |
| The team's agreement | That the team has agreed the proposal by consensus: each plan's prices and the discount range a role may grant on it (steward survey, Legal 10) | Consensus decisions & escalation (team decision record) | no | for prices to stand |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The price proposal | Proposed prices and what they rest on | The team (Consensus decision-making); Pricing steward | no |
| The product's prices | The prices the team has agreed (Product Team glossary, "Plans and prices"), with the discount range the team agreed for each plan (Legal 10), marked for re-check where they stood while the limit had no value | Sales & customer contracts (context map: "plans & prices"); Pricing & subscriptions (Agreed price and plan handover, which hands them over for configuration; Revenue expectation forecasting) | no |
| The pricing advice request | The pricing question: what is to be priced, what is being considered and, where wanted, the option whose effect is asked for (fourth open register pt4-050, pt4-051) | Pricing, budgeting & expense advisory (Business Support Team), on the two-way row to Pricing & subscriptions (Q-089 b), event `pt:event/price-setting/pricing-advice-requested`, cross-domain contract `bss:catalog/contract/pricing-budgeting-expense-advisory-to-pricing-subscriptions-pricing-advice` | no |
| The request for a price outside the limit | The price the team prefers and why | Governance (Management Team; steward survey, Go-to-Market 7), received by `mgmt:capability/above-limit-price-decision`, on the existing two-way row Pricing & subscriptions to the Management Team, "Requests for a price outside the team pricing limit; the answer back" (open register 2 pt2-028) | no |

## Preconditions

1. The plans to be priced are defined (`pt:capability/plan-and-subscription-design`; scenario "The team sets the product's prices within the team pricing limit").
2. The team pricing limit is published (`bss:capability/delegated-limits-publication`; same scenario). While it has no value, prices stand and are marked for re-check (steward survey, Go-to-Market 7).

## Guarantees

1. The product's prices are within the team pricing limit; a price outside it is not the product's price, and may go to Governance as a request ("The team sets the product's prices within the team pricing limit"; "A price outside the team pricing limit goes to Governance as a request"; steward survey, Go-to-Market 7).
2. A price is the product's price only once the team has agreed it by consensus; a proposal is not, and every new price and price change needs that consensus ("A proposed price is not the product's price until the team has agreed it"; "Every price change is agreed by the team's consensus"; Go-to-Market 6).
3. Pricing advice remains advice; the decision is the team's ("Pricing advice remains advice").
4. *Proposed.* A price proposal is prepared with a person: an AI agent analyses options and checks them against the limit, and never sets a price alone (rests on the candidate mode; no scenario).
5. *Proposed.* Price setting changes nothing in the billing service and agrees no terms with a customer (entry, "Ends when"; no scenario).
6. While the limit has no value, agreed prices stand and are re-checked once Governance publishes a value ("Prices stand while the limit has no value and are re-checked once it has one"; Go-to-Market 7).
7. A revised price leaves existing customers on their terms until renewal ("A revised price leaves existing customers on their terms until renewal"; Go-to-Market 14).
8. Each plan's prices are agreed together with the discount range a role may grant on them, both by the team's consensus; a discount range stands only once agreed, and Customer terms negotiation grants nothing outside it without consensus ("Prices and the discount range are agreed together by consensus"; steward survey, Legal 10).
9. Governance's answer to a request for a price outside the limit approves that one price (or credit or refund) as a recorded exception and does not change the team pricing limit. A change of the limit is a separate act under reserved authority (`mgmt:capability/delegated-limit-setting`), published through `bss:capability/delegated-limits-publication`, after which prices are re-checked ("Governance's answer to a price request approves one price only"; open register pt-022). The decision is taken in `mgmt:capability/above-limit-price-decision` (Governance).
10. Pricing & subscriptions records no count of exceptions to the team pricing limit and owes no report of them: each above-limit price decision is already recorded once, as an exception, in `mgmt:capability/above-limit-price-decision`, from which Governance reads the number of exceptions when it reviews the limit (open register 2 mgmt2-058). No scenario.
11. Asking Business Support for pricing advice is the team's choice and never a gate: no proposal waits for a request or an answer (`bss:catalog/policy/financial-advice-is-advisory`). The request carries, where wanted, the option whose effect is asked for; the effect comes back labelled "effect of a pricing option" inside `bss:event/pricing-advice/pricing-options-given`, which Price setting consumes, and is never passed on as revenue expectations (fourth open register pt4-050 and pt4-051; third open register pt3-027). Scenario "Pricing advice is never a gate".
12. A discount's value is capped by the same dollar figure that caps one purchase a team makes alone (the lower of 10% of the team's yearly budget and 2.5% of the company's annual operating budget), which the Management Team reviews with each yearly budget; no dollar figure is set until the first operating budget (fourth open register P-03, mgmt4-063, The Board, 11 December 2026; draft; the agents' figures are not checked against a Durion number). Scenario "A discount's value is capped by the one-purchase dollar figure".

## Error behaviour

`bss.undecided.delegated-limit-values` and `bss.not-found.limit-not-published` exist; the other codes are new with this contract. By decision (steward survey, Go-to-Market 7) the route for a price outside the limit and the treatment of a limit with no value are no longer undecided. `pt.undecided.price-request-to-governance-handover-not-agreed` is no longer used: the existing two-way row carries the request (open register 2 pt2-028); it is retired under the first-register mgmt-099 rule once no contract or tool design uses it.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A price is to be proposed and the plans to be priced are not defined | `pt.not-ready.plans-not-defined` | No proposal is recorded | Has the plans defined (Plan and subscription design) |
| The product's prices are asked for, or are to be passed on, and the team has not agreed them | `pt.not-ready.prices-and-plans-not-agreed` | A proposal is not given as the product's prices (guarantee 2) | Takes the proposal to the team's consensus decision |
| *Proposed.* A price proposal or the product's prices are looked for and none is recorded | `pt.not-found.price-proposal-not-found` | Nothing is returned | Has a proposal prepared |
| A proposed price falls outside the published team pricing limit | `pt.declined.price-outside-team-pricing-limit` | The price is not the product's price (guarantee 1) | Changes the proposal, or sends the price to Governance as a request |
| No team pricing limit is published | `bss.not-found.limit-not-published` | No check result is given; an agreed price stands and is marked for re-check (guarantee 6) | Re-checks once Service catalog & service levels publishes the limit |
| *Proposed.* The limit has no value, or nothing says what it measures | `bss.undecided.delegated-limit-values` | No price is recorded as within the limit; an agreed price stands and is marked for re-check (guarantee 6) | Re-checks once Governance publishes a value |
| *Proposed.* The published team pricing limit is to arrive in Pricing & subscriptions and no context-map row carries it there | `pt.undecided.pricing-inputs-handover-not-agreed` (narrowed to the published limit: pricing advice has its own row, second open register Q-089 b) | Nothing is assumed | Stops and raises the open question (entry, open question 4) |

## Rules enforced

- `pt:catalog/policy/prices-and-plans-within-the-team-pricing-limit`: precondition 2, guarantees 1 and 3, the declined error.
- `pt:catalog/invariant/consensus-not-voting`: guarantee 2 (steward survey, Go-to-Market 6).
- Product Team steward-survey decisions, Go-to-Market 7 (guarantees 1 and 6) and 14 (guarantee 7). Not yet catalog rules.
- `bss:catalog/policy/financial-advice-is-advisory`: guarantees 3 and 11.
- Management Team policy content P-03 (fourth open register, draft): guarantee 12, cited by reference. Not yet a catalog rule.
- Guarantee 4 rests on the graph's mode (candidate).

## Related capabilities

Edges to capabilities of `pt:journey/price-and-plan-change`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Price setting | requires | Plan and subscription design (`pt:capability/plan-and-subscription-design`) | Prices are proposed for defined plans (precondition 1) |
| Delegated limits publication (`bss:capability/delegated-limits-publication`) | triggers | Price setting | Prices stand while the limit has no value, and a published value starts their re-check (precondition 2; steward survey, Go-to-Market 7). Replaces the earlier `requires` from Price setting |
| Price setting | parallel_with | Pricing advice (`bss:capability/pricing-advice`) | Both are stage 3; advice is given while the proposal is prepared and binds nothing |
| Price setting | precedes | Consensus decision-making (`pt:capability/consensus-decision-making`) | The proposal comes before the team's agreement (stages 3 and 5) |
| Price setting | precedes | Above-limit price decision (`mgmt:capability/above-limit-price-decision`) | Only for a price, credit or refund outside the team pricing limit, sent as a request (guarantee 9). Not `requires`: most prices never leave the team (open register 2 mgmt2-010; basis FINAL-SET pt-022) |

## Links

- Capability entry: [`../capabilities/price-setting.md`](../capabilities/price-setting.md)
- Specification: [`../specifications/price-setting.feature`](../specifications/price-setting.feature)
- Rules: [`../policies/prices-and-plans-within-the-team-pricing-limit.md`](../policies/prices-and-plans-within-the-team-pricing-limit.md), [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md), [`../../../business-support/knowledge-catalog/policies/financial-advice-is-advisory.md`](../../../business-support/knowledge-catalog/policies/financial-advice-is-advisory.md)
- Decisions: Product Team domain map, "What the team decides, and what is reserved"; Decisions from review, "Is there a separate delegated limit for service credits and refunds?"; Product Team `decisions-steward-survey.md` (Go-to-Market 5, 6, 7 and 14); Business Support `decisions-steward-survey.md` (Financial Advisory 3, Legal 10); open register pt-022; open register 2 mgmt2-010, mgmt2-058, pt2-028, bss2-021, Q-053, Q-089; open register 4 pt4-050, pt4-051, P-03, P-17
- Cross-domain contracts it relies on: [`pricing-budgeting-expense-advisory-to-pricing-subscriptions-pricing-advice`](../../../business-support/knowledge-catalog/contracts/pricing-budgeting-expense-advisory-to-pricing-subscriptions-pricing-advice.md) for the request out and the advice back (Q-089 b; bss3-032; pt4-051). None carries the limit to Pricing & subscriptions.

## Open questions

1. Settled in content (third open register P-31, P-63 and P-64, The Board, 10 December 2026, draft): a discount counts as price, and the limit allows a discount up to 20% off the published price and a credit or refund up to one month's fees (measured over the last 12 months for the same customer); The Management Team sets the upper dollar cap at the first operating budget (K-18). Still open: Governance has not set the limit and Business Support has not published it, so `bss.undecided.delegated-limit-values` and `bss.not-found.limit-not-published` still apply (entry, open question 1). In Governance the chief executive officer decides an above-limit request and the Corporate secretary records the exception and returns it (R-31); this changes nothing in this contract's guarantees.
2. Settled (steward survey, Go-to-Market 7; open register pt-022): a price outside the limit goes to Governance as a request, and Governance's answer approves that one price as a recorded exception without changing the limit (guarantee 9). Settled (open register 2 pt2-028): no new row; the existing two-way row Pricing & subscriptions to the Management Team, "Requests for a price outside the team pricing limit; the answer back" (Management map: Product Teams to Governance), carries the request from this capability to `mgmt:capability/above-limit-price-decision`. Pricing & subscriptions records no count of exceptions (guarantee 10; open register 2 mgmt2-058).
3. Settled (steward survey, Go-to-Market 6): every new price and price change needs the team's consensus.
4. Settled for the advice (second open register, Q-089 b and Q-053, confirmed by The Board on 10 December 2026): pricing advice has its own two-way row to Pricing & subscriptions, and `record-price-proposal` consumes `bss:event/pricing-advice/pricing-options-given` on its conditional input. Still open: no row lands the published limit in Pricing & subscriptions (entry, open question 4); needs agreement from `bss-service-management`. `pt.undecided.pricing-inputs-handover-not-agreed` stays, narrowed to the limit. Settled (fourth open register pt4-050 and pt4-051, 11 December 2026): the request has its own operation, `request-pricing-advice`, emitting `pt:event/price-setting/pricing-advice-requested` (guarantee 11).
5. Settled (steward survey, Go-to-Market 14): existing customers keep their terms until renewal. The law on price changes is not stated (entry, open question 5).
6. The upper dollar cap is now a rule (fourth open register P-03): the lower of 10% of the team's yearly budget and 2.5% of the company's annual operating budget caps one discount's value (guarantee 12) and one customer's credits and refunds over 12 months. "One month's fees" in the credit and refund limit means the customer's current recurring fee for one month (P-17); credits and refunds are decided in Customer success & accounts, not here. Neither figure exists until the first operating budget.
