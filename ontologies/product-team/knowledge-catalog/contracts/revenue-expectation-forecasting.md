---
id: pt:catalog/contract/revenue-expectation-forecasting
status: accepted
steward: pt:role/pricing-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/revenue-expectation-forecasting
graph_nodes: [pt:capability/revenue-expectation-forecasting]
sources:
  - pt:catalog/capability/revenue-expectation-forecasting
  - pt:catalog/specification/revenue-expectation-forecasting
  - pt:catalog/contract/revenue-and-cost-forecasting
  - pt:catalog/contract/operating-budget-planning
  - pt:catalog/invariant/consensus-not-voting
  - bss:catalog/policy/financial-advice-is-advisory
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement other 18)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 6)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 7)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-089, confirmed by The Board on 10 December 2026)
---

# Revenue expectation forecasting: capability contract

Promises a Product Team, and Team budget & P&L in particular, that the revenue expectations it uses for its forecast and its budget are calculated from the prices and plans the team has set and from subscription numbers, with assumptions the accountable role has approved, and that revenue expectations decide nothing by themselves. Written for `pt:journey/operating-budget-setting`, stage 1 ("Gathering of revenue expectations and planned spend"); the capability's other five journeys were read for inputs and triggers only. The capability sits in **Pricing & subscriptions** (`pt:subdomain/pricing-subscriptions`). The roles named are accepted (approval round 4a), and the grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Prices and plans | The prices and plans the team has set for the product | Pricing & subscriptions; Pricing steward (same subdomain; set by Price setting and Plan and subscription design) | no | always (spec scenario 1; graph description) |
| Subscription numbers and trends | How many subscriptions the product has on each plan and how that is changing | Business analyst (graph edge "Subscription numbers and trends"; Business analytics, same domain). *Proposed:* Open: where the numbers are read from (open question 5) | no, as counts. *Proposed:* Open: whether they are broken down by customer (open question 3) | always (spec scenario 1; graph description) |
| Sales targets | The sales targets the team has agreed | Sales & customer contracts (same domain; `pt:journey/commercial-goal-setting`, stage 5; description of `pt:journey/revenue-expectation`) | no | when agreed: the single revenue expectation is the only way agreed targets reach Team budget & P&L, and stage 5 of commercial goal setting hands over the forecast, not the targets (steward survey, Marketing & Analytics Enablement other 18). The graph description does not yet name them |
| The approval of the revenue expectations | That the accountable role approves or declines the draft and its assumptions | Pricing steward | no | always, before a draft is the revenue expectations |
| Pricing advice | Business Support's advice on prices, as its own capability gives it | Pricing, budgeting & expense advisory (Business Support Team), on its own two-way row to Pricing & subscriptions, the request out from Price setting and Revenue expectation forecasting and the advice back (second open register, Q-089 b) | no | when the team asks for it |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The revenue expectations | What the product is expected to earn, with the assumptions it rests on | Team budget & P&L; Team finance steward (context-map row "revenue expectations"; cross-domain contract `pt:catalog/contract/pricing-subscriptions-to-team-budget-pl-revenue-expectations`) | no. *Proposed:* Open if broken down by customer (open question 3) |
| The revenue expectations, kept where they were made | The same fact | Pricing & subscriptions; Pricing steward | no |
| The effect of a pricing option | A calculation on a pricing option the team has not agreed, labelled "effect of a pricing option", never "revenue expectations"; it states that it rests on an unagreed option | The advice request only: Pricing, budgeting & expense advisory (Business Support Team), on the two-way row to Pricing & subscriptions (Q-089 b), and Price setting (same subdomain). Never Team budget & P&L (third open register pt3-027, 10 December 2026) | no |

Business Support's journey "Advising a team on pricing" also uses the capability, at stage 4. No context-map row carries revenue expectations to Business Support, so revenue expectations are not an output to it; what goes with an advice request is the effect of a pricing option (guarantee 5; open question 6).

## Preconditions

1. The team has set prices and plans for the product (spec scenario "Revenue expectations are calculated from prices, plans and subscription numbers and approved"; graph description; made true in the same subdomain by Price setting and Plan and subscription design, which are not capabilities of this journey).
2. Subscription numbers and trends have been supplied (same scenario; graph edge from the Business analyst).
3. Before a draft is the revenue expectations: the Pricing steward has approved it and its assumptions (scenario "Drafted revenue expectations do not enter the budget until the Pricing steward has approved them"; steward survey, Finance 7).

## Guarantees

1. Approved revenue expectations state what the product is expected to earn, are calculated from the team's prices, plans and subscription numbers, and state the assumptions they rest on; they are available to Team budget & P&L for the forecast, and reach the draft budget only through Revenue and cost forecasting, never directly (scenario "Revenue expectations are calculated from prices, plans and subscription numbers and approved"; context-map row "revenue expectations"; steward survey, Finance 6).
2. A draft is never given as the revenue expectations before the Pricing steward has approved it, and a declined draft does not stand; earlier approved revenue expectations are unchanged by a declined draft (scenarios "Drafted revenue expectations do not enter the budget until the Pricing steward has approved them" and "A draft the Pricing steward declines does not stand").
3. Revenue expectations decide nothing: they change no price or plan; they do not change the team's operating budget, which only the team's consensus agrees; and they are not a record of revenue in the books the Management Team keeps (scenario "Approved revenue expectations change neither the prices nor the budget"; `pt:catalog/invariant/consensus-not-voting`; Product Team domain map, Pricing & subscriptions and Team budget & P&L).
4. Pricing advice never approves or refuses the revenue expectations; a draft becomes the revenue expectations only by the Pricing steward's approval (scenario "Pricing advice leaves the revenue expectations with the team"; `bss:catalog/policy/financial-advice-is-advisory`).
5. A calculation on a pricing option the team has not agreed is part of the pricing advice request and needs no approval, from Business Support or from the Pricing steward. It is labelled "effect of a pricing option", never "revenue expectations"; it goes only to the advice request (Pricing, budgeting & expense advisory and Price setting), never to Operating budget planning, Revenue and cost forecasting or the forecast; and the advice given on it states that it rests on an unagreed option. Once the team agrees a price, the normal revenue expectations and their approval apply (third open register pt3-027, settled by consent in round 2, 10 December 2026). Scenarios "The effect of a pricing option stays with the advice request" and "The effect of a pricing option is not taken as revenue expectations".

It promises nothing about which periods the revenue expectations cover, what else they allow for, how close they come to the revenue collected, or whether the prices they rest on are within the Management Team's pricing limits (open questions 2 and 3; the limits' values are not set).

## Error behaviour

Codes are defined in the team's `contracts/errors.md`. No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Revenue expectations are to be drafted and the team has set no prices and plans for the product (precondition 1) | `pt.not-ready.prices-and-plans-not-set` | Nothing is drafted; earlier approved revenue expectations are unchanged | Have the prices and plans set in Pricing & subscriptions, then start again |
| Revenue expectations are to be drafted and no subscription numbers have been supplied (precondition 2) | `pt.not-ready.subscription-numbers-not-available` | Nothing is drafted; earlier approved revenue expectations are unchanged | Have the subscription numbers and trends supplied (Business analyst), then start again |
| The revenue expectations are asked for and only a draft exists that the Pricing steward has not approved (precondition 3) | `pt.not-ready.revenue-expectations-not-approved` | The draft is not given as the revenue expectations (guarantee 2) | Take the draft to the Pricing steward |
| The Pricing steward declines the draft | `pt.declined.revenue-expectations-not-accepted` | The draft does not stand; earlier approved revenue expectations are unchanged (guarantee 2) | Change the draft or its assumptions and propose it again |
| *Proposed.* Revenue expectations, or a draft of them, are looked for and none exists for the product | `pt.not-found.revenue-expectations-not-found` | Nothing is returned as revenue expectations | Have them prepared |
| *Proposed.* The caller asks for revenue expectations for a stated period or budget period | `pt.undecided.revenue-expectation-periods-undefined` | Open: no rule says which periods revenue expectations cover | Stop and raise the open question (open question 2) |
| The effect of a pricing option the team has not agreed is offered to the budget or the forecast as revenue expectations | `pt.declined.option-effect-not-revenue-expectations` (replaces `pt.undecided.revenue-expectations-for-unagreed-prices`, third open register pt3-027) | Nothing is given to Team budget & P&L; the calculation stays with the advice request (guarantee 5) | Use it only in the advice request; draft revenue expectations once the team has agreed the price |

Failures of the pricing advice itself are Business Support's to define, not this contract's. On its own side, Revenue and cost forecasting raises `pt.not-ready.revenue-expectations-not-available` when it finds none.

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: guarantee 3 (revenue expectations are not an agreed budget).
- `bss:catalog/policy/financial-advice-is-advisory` (Business Support's rule; honoured from the team's side): guarantee 4.
- Precondition 3 and guarantee 2 rest on the steward-survey decision Finance 7 and decided scenarios, not on a catalog rule.

## Related capabilities

Edges within `pt:journey/operating-budget-setting` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/revenue-and-cost-forecasting` | requires | `pt:capability/revenue-expectation-forecasting` | Both in stage 1. That contract's precondition 1 (revenue expectations are available) is "made true by" this capability, over the context-map row "revenue expectations" |
| `pt:capability/revenue-expectation-forecasting` | parallel_with | `pt:capability/capacity-and-cost-planning` | Both in stage 1; no source shows either using the other's output |
| `pt:capability/revenue-expectation-forecasting` | parallel_with | `pt:capability/roadmap-prioritization` | Both in stage 1; no source shows either using the other's output |

The earlier `precedes` edge to `pt:capability/operating-budget-planning` no longer holds (steward survey, Finance 6): the expectations reach the draft budget only through Revenue and cost forecasting, and Operating budget planning requires only the forecast.

Not reported: edges to the capabilities of stages 2, 3, 5 and 6. Nothing but stage order links them to this capability.

## Links

- Capability entry: [`../capabilities/revenue-expectation-forecasting.md`](../capabilities/revenue-expectation-forecasting.md)
- Specification: [`../specifications/revenue-expectation-forecasting.feature`](../specifications/revenue-expectation-forecasting.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md); [`financial-advice-is-advisory`](../../../business-support/knowledge-catalog/policies/financial-advice-is-advisory.md)
- Decisions: Product Team `decisions-steward-survey.md` (Finance 6 and 7); Business Support `decisions-steward-survey.md` (Marketing & Analytics Enablement other 18); second open register Q-053 and Q-089; third open register pt3-027; fourth open register pt4-050
- Cross-domain contracts it relies on: [`pricing-subscriptions-to-team-budget-pl-revenue-expectations`](pricing-subscriptions-to-team-budget-pl-revenue-expectations.md) (written with this contract; carries the revenue expectations to Team budget & P&L).

## Open questions

For the steward:

1. Settled (steward survey, Finance 7): plans that shape spending stand on the accountable role's approval; only the budget and any change to it are agreed by consensus. Revenue expectations stand on the Pricing steward's approval (precondition 3, guarantee 2).

Parked:

2. **The periods revenue expectations cover**, and their relation to the budget period (not recorded either).
3. **What revenue expectations must contain**: agreed sales targets reach the budget only through them (Marketing & Analytics Enablement other 18), but whether they are an input every time is not recorded; whether they allow for negotiated discounts, service credits and refunds, cancellations, non-payment or sales tax; whether they are broken down by customer. If a breakdown can identify a customer who is a person, the tables above change.
4. **What happens to approved revenue expectations when new ones are approved**, and how long they are kept (Records management & retention sets the rules; no period is recorded).
5. **Where subscription numbers are read from**: the billing service, Business analytics or the Management Team's billing operations. The context map shows "subscriptions, invoices" with the billing service provider and "billing data" out to the Management Team; none names subscription numbers coming back. Needs agreement from `mgmt-finance-investor-relations`.
6. **Use for Business Support's pricing advice** (`bss:journey/pricing-advice`, stage 4): whether a calculation on a pricing option is this capability, and whether it needs approval. Settled (second open register, Q-089 b, confirmed by The Board on 10 December 2026): the row that carries pricing advice is its own two-way row to Pricing & subscriptions, with the request out from Price setting and this capability. The consumer of `bss:event/pricing-advice/pricing-options-given` is Price setting (Q-053); none is named here. Settled (third open register pt3-027, 10 December 2026): a calculation on a pricing option is part of the advice request, needs no approval, and is labelled and routed as guarantee 5 says. Settled (fourth open register pt4-050, option (b), 11 December 2026): the effect travels with the advice request event; no query for it is designed in this capability. The request (`pt:operation/price-setting/request-pricing-advice`, event `pt:event/price-setting/pricing-advice-requested`) carries the option whose effect is asked for, and Business Support returns the effect inside `bss:event/pricing-advice/pricing-options-given`, which Price setting consumes.
7. Settled (steward survey, Finance 6): the draft operating budget does not require revenue expectations directly; it requires only the forecast, which requires them.
8. **Revenue expectations for a product with no subscribers yet** (domain map, open question 4).
9. **How expected revenue relates to revenue as the books record it** (US accounting standards; Canada may differ): no source in the RAG; nothing is stated.
