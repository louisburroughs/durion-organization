---
id: pt:catalog/capability/revenue-expectation-forecasting
status: accepted
steward: pt:role/pricing-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/revenue-expectation-forecasting]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/capability/revenue-and-cost-forecasting
  - pt:catalog/capability/operating-budget-planning
  - pt:catalog/invariant/consensus-not-voting
  - bss:catalog/policy/financial-advice-is-advisory
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 6)
---

# Revenue expectation forecasting

Turning prices, plans and subscription numbers into revenue expectations for the team budget. In the journey "Setting the team's operating budget" it supplies, at stage 1, what the product is expected to earn, so that the forecast and the draft budget rest on it.

## Where it sits

Subdomain **Pricing & subscriptions**, in the Product Team's **Go-to-Market** domain (`pt:subdomain/pricing-subscriptions`). The domain map gives the subdomain "Setting prices and plans within the Management Team's pricing limits. Billing runs through the standard billing service embedded in the product; the Management Team collects revenue centrally."

The graph relates the capability to one other subdomain:

- **Team budget & P&L** (Product Team, Finance): "destination of the revenue expectations". The context map carries this as the row "Pricing & subscriptions | Team budget & P&L | revenue expectations | Prices drive revenue expectations", and between the domains as "Go-to-Market → Finance | Customer–supplier | Prices drive revenue expectations and the budget."

Inside Go-to-Market the subdomains share a model ("Customer, lead, plan, price"; context map, Inside each domain), so the subscription numbers and trends from Business analytics and the sales targets from Sales & customer contracts reach this capability without crossing a domain boundary.

## Roles

All roles are candidates from the graph. None is agreed.

- **Accountable:** Pricing steward (`pt:role/pricing-steward`).
- **Contributing:**
  - Team finance steward (`pt:role/team-finance-steward`): "Intake of the revenue expectations into the forecast".
  - Business analyst (`pt:role/business-analyst`): "Subscription numbers and trends".
- **In "Setting the team's operating budget", stage 1:** Pricing steward, beside the Team finance steward, the Site reliability engineer and the Roadmap steward, who work on the stage's other capabilities.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph:

- **Mode:** AI-led and human-approved, with deterministic as the secondary mode.
- **Provider:** in-house.
- **Reason given in the graph:** "The forecast is calculated from prices and subscription counts, with AI choosing assumptions; a role approves it before it enters the budget."

## Starts when

Drawn from the triggers of the journeys that use the capability (candidates):

- A new budget period approaches, or the current budget no longer fits the product's plans (`pt:journey/operating-budget-setting`, stage 1).
- The team's budget or forecast cycle starts, or prices or plans change (`pt:journey/revenue-expectation`, stage 2).
- Budget planning begins, or prices, plans, usage or infrastructure costs change materially (`pt:journey/revenue-and-cost-forecast`, stage 1).
- Agreed prices and plans have gone live and existing subscribers have been handled (`pt:journey/price-and-plan-change`, stage 8, "Update of revenue expectations").
- The team has agreed its sales targets and marketing goals (`pt:journey/commercial-goal-setting`, stage 5, "Use of the targets in the revenue expectation").

## Ends when

- Revenue expectations for the product, with the assumptions they rest on, have been approved by the accountable role and are available to Team budget & P&L for the budget and the forecast (graph mode reason; outcome of `pt:journey/revenue-expectation`: "Finance has the product's revenue expectations to use in the budget and forecast").
- In "Setting the team's operating budget": the revenue expectations are at hand for Revenue and cost forecasting in the same stage. They reach the draft budget only through that forecast, never directly: Operating budget planning requires only the forecast (steward survey, Finance 6).

## Exceptions

- **The draft is not approved.** Drafted revenue expectations the accountable role has not approved do not enter the budget (graph mode reason; candidate).
- **An input is missing.** Without the prices and plans the team has set, or without subscription numbers, there is nothing to calculate from (graph description).
- **Prices or plans change.** A change is a trigger for new revenue expectations (journey triggers). What happens to the earlier approved ones is not recorded (open question 4).
- **Business Support's pricing advice differs from the expectations.** The advice is advice: Business Support advises and the team decides ([`financial-advice-is-advisory`](../../../business-support/knowledge-catalog/policies/financial-advice-is-advisory.md)).
- **Expectations are wanted for prices the team has not agreed.** Business Support's journey "Advising a team on pricing" uses the capability at stage 4, "Preparation of pricing options and their effect". Whether a calculation on a pricing option is "revenue expectations", and whether it needs the accountable role's approval, is not recorded (open question 5).

## Rules it depends on

- [Financial advice is advisory](../../../business-support/knowledge-catalog/policies/financial-advice-is-advisory.md) (`bss`, policy): pricing advice given while the expectations are calculated never becomes an approval or a refusal.
- [Consensus, never voting](../invariants/consensus-not-voting.md) (`pt`, invariant): revenue expectations are not the operating budget; the budget is agreed only by the team's consensus (see [`operating-budget-planning`](operating-budget-planning.md)).

Recorded statements this capability rests on, for which no catalog rule entry exists and which this entry does not turn into rules:

- "Prices drive revenue expectations" (Product Team context map, row Pricing & subscriptions to Team budget & P&L).
- "Setting prices and plans within the Management Team's pricing limits" (Product Team domain map, Pricing & subscriptions). The limits' values are not defined (CLAUDE.md, Known gaps); this capability sets no price and checks no limit.
- "The Management Team collects revenue centrally" and "The Management Team keeps the books" (Product Team domain map, Pricing & subscriptions and Team budget & P&L). Revenue expectations are what the product is expected to earn, not revenue collected or recorded.

No rule is recorded for what revenue expectations must contain, the periods they cover, or how often they are made (open questions 2 and 3).

## Used by

Product Team journeys:

| Journey | Stage |
| --- | --- |
| `pt:journey/operating-budget-setting`, Setting the team's operating budget | 1, Gathering of revenue expectations and planned spend |
| `pt:journey/revenue-expectation`, Forecasting revenue expectations | 2, Calculation of revenue expectations |
| `pt:journey/revenue-and-cost-forecast`, Forecasting the product's revenue and costs | 1, Collection of price, subscription and usage inputs |
| `pt:journey/price-and-plan-change`, Introducing or changing prices and plans | 8, Update of revenue expectations |
| `pt:journey/commercial-goal-setting`, Setting sales and marketing goals | 5, Use of the targets in the revenue expectation |

Other teams' journeys (from their graphs):

| Journey | Stage |
| --- | --- |
| `bss:journey/pricing-advice`, Advising a team on pricing | 4, Preparation of pricing options and their effect |

## Specification

[`../specifications/revenue-expectation-forecasting.feature`](../specifications/revenue-expectation-forecasting.feature)

## Contract

[`../contracts/revenue-expectation-forecasting.md`](../contracts/revenue-expectation-forecasting.md) (draft). The hand-over to Team budget & P&L is in the cross-domain contract [`pricing-subscriptions-to-team-budget-pl-revenue-expectations`](../contracts/pricing-subscriptions-to-team-budget-pl-revenue-expectations.md) (draft).

## Open questions

1. **Approval by the role, or agreement by the team.** The graph's mode reason gives approval to a role holder "before it enters the budget". In "Setting sales and marketing goals" the targets the expectations use are agreed by consensus first (stage 4); no journey puts the revenue expectations themselves to the team. Whether the Pricing steward's approval alone is enough is not recorded; the same question is open for the forecast (`revenue-and-cost-forecasting`, open question 1). For the steward.
2. **The periods revenue expectations cover**, and how they relate to the budget period, are not recorded; the budget period itself is not recorded (`operating-budget-planning`, open question 7).
3. **What revenue expectations must contain.** The graph description names prices, plans and subscription numbers; the journey "Forecasting revenue expectations" adds sales targets and trends. Whether they allow for negotiated discounts, service credits and refunds, cancellations, non-payment or sales tax is not recorded. Whether they are broken down by customer is not recorded either; if they are, and a customer can be a person, the output could be personal data.
4. **What happens to approved revenue expectations when new ones are approved**, and whether earlier ones are kept, is not recorded. The retention schedule reaches "the records each team keeps itself" (Product Team domain map, Decisions from review); no period is set.
5. **Expectations on prices not yet agreed.** `bss:journey/pricing-advice`, stage 4, uses the capability to show the effect of pricing options, with the Business analyst (not the Pricing steward) as the Product Team role. Whether that is this capability, whether its result needs approval, and how it is kept apart from the revenue expectations for the budget, is not recorded. Settled in part (second open register, Q-089 b, confirmed by The Board on 10 December 2026): pricing advice now has its own two-way row to Pricing & subscriptions, with the request out from Price setting and this capability and the advice back, so the row question is answered. Settled (third open register pt3-027, agreed by `bss-financial-advisory`, `pt-finance` and `pt-go-to-market`, 10 December 2026): the calculation on an unagreed option is part of the advice request and needs no approval, on four conditions: it is labelled "effect of a pricing option", never "revenue expectations"; it goes only to the advice request, never to Operating budget planning or the forecast; the contract says so (guarantee 5); and offering it as revenue expectations is declined (`pt.declined.option-effect-not-revenue-expectations`, replacing `pt.undecided.revenue-expectations-for-unagreed-prices`). The advice states that it rests on an unagreed option.
6. **Where subscription numbers come from.** The graph gives "Subscription numbers and trends" to the Business analyst; the context map shows subscriptions and invoices flowing between Pricing & subscriptions and the billing service provider, and billing data going out to the Management Team. Whether the numbers are read from the billing service, from Business analytics or from the Management Team's billing operations is not recorded.
7. **A product with no subscribers yet.** Funding for products that are not yet profitable is open (domain map, open question 4); what revenue expectations for a newly authorized product rest on is not recorded.
8. **How expected revenue relates to revenue as the books record it.** The Management Team keeps the books; no source in the RAG says how revenue is recognized (US accounting standards; Canada may differ), so nothing is stated here.
9. **The role "Pricing steward" is a candidate.** Who holds it is a role question, parked in the Management domain map's open questions.
