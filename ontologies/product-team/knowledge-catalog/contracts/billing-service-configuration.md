---
id: pt:catalog/contract/billing-service-configuration
status: accepted
steward: pt:role/pricing-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/billing-service-configuration
graph_nodes: [pt:capability/billing-service-configuration]
sources:
  - pt:catalog/capability/billing-service-configuration
  - pt:catalog/specification/billing-service-configuration
  - pt:catalog/policy/prices-and-plans-within-the-team-pricing-limit
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/price-setting
  - pt:catalog/contract/plan-and-subscription-design
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 5)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 6)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 14)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-071)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-030)
  - ontologies/management/domain-models/reviews/open-register-2/register-product-team.md (pt2-035)
---

# Agreed price and plan handover: capability contract

Label: "Agreed price and plan handover" (open register pt-071; the id `pt:capability/billing-service-configuration` is unchanged; older text that calls it "Billing service configuration (Product Team)" means this capability, open register 2 pt2-035).

Promises customers and the team that what the billing service is configured with is what the team agreed: the team hands over its agreed prices and plans, a person approves the hand-over before it goes, and Revenue collection & billing operations (Management Team) configures them as a service without re-checking the price (steward survey, Go-to-Market 5). It states no law. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The product's plans | The plans the team has agreed by consensus and what each includes | Pricing & subscriptions (Plan and subscription design) | no | always |
| The product's prices | The prices the team has agreed by consensus | Pricing & subscriptions (Price setting) | no | always |
| *Proposed.* The configuration as it stands | What is configured in the billing service now | Revenue collection & billing operations (Management Team) | no | when a change is handed over |
| *Proposed.* The approval or the decline | The Pricing steward's decision on a proposed hand-over | Pricing steward | no | for a hand-over to go |
| The acceptance of the hand-over | That Revenue collection & billing operations has configured what was handed over, or has returned it with reasons; it is that the prices and plans are configured, not a re-check of the price (Go-to-Market 5) | Revenue collection & billing operations (Management Team), on the row Pricing & subscriptions to Revenue collection & billing operations, widened to two-way (open register 2 pt2-030) | no | after a hand-over |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The proposed hand-over | The agreed plans and prices, and what would change in the billing service | Pricing steward | no |
| The agreed prices and plans, handed over | What the team agreed, to be configured in the billing service | Revenue collection & billing operations (Management Team; steward survey, Go-to-Market 5), on the row Pricing & subscriptions to the Management Team, "Agreed prices and plans for configuration in central billing, without re-checking the price", widened to two-way (open register 2 pt2-030) | no |
| The acceptance of the hand-over, held | Configured, or returned with reasons, for each hand-over | Sales & customer contracts (`pt:capability/sales-readiness-confirmation` reads it, same domain; open register 2 pt2-030) | no |

## Preconditions

1. The team has agreed the plans and prices to be handed over by consensus (`pt:capability/consensus-decision-making`, on proposals from `pt:capability/price-setting` and `pt:capability/plan-and-subscription-design`; scenario "Agreed plans and prices are handed over for configuration"; steward survey, Go-to-Market 6).
2. *Proposed.* For a hand-over to go: the Pricing steward has approved the proposed hand-over (same scenario).

## Guarantees

1. The plans and prices handed over are the ones the team agreed ("Agreed plans and prices are handed over for configuration").
2. *Proposed.* Nothing is handed over until the Pricing steward approves the proposed hand-over ("A proposed hand-over goes nowhere until it is approved").
3. *Proposed.* A declined proposal is not handed over and does not stand ("A declined hand-over does not stand").
4. Nothing is handed over for a price or plan the team has not agreed; the hand-over sets no price and designs no plan ("Only what the team has agreed is handed over").
5. The team does not configure the billing service itself; Revenue collection & billing operations configures what is handed over as a service and does not re-check the price ("Revenue collection & billing operations configures without re-checking the price"; "The team does not configure the billing service itself"; steward survey, Go-to-Market 5).
6. The acceptance of each hand-over (configured, or returned with reasons) is received here and held for Sales readiness confirmation to read; a hand-over returned with reasons is never held as accepted (open register 2 pt2-030; "The acceptance of the hand-over is received and held").

## Error behaviour

`pt.not-ready.prices-and-plans-not-agreed` is defined with the Price setting contract; the other codes are new with this contract. The undecided codes for the split with central billing and for existing subscribers are no longer used here (steward survey, Go-to-Market 5 and 14).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A hand-over is asked for a price or plan the team has not agreed | `pt.not-ready.prices-and-plans-not-agreed` | Nothing is handed over (guarantee 4) | Takes the price or plan to the team's consensus decision |
| *Proposed.* A hand-over is to go, or is relied on, and the Pricing steward has not approved it | `pt.not-ready.billing-setup-not-approved` | Nothing is handed over (guarantee 2) | Takes the proposed hand-over to the Pricing steward |
| *Proposed.* The Pricing steward declined the proposed hand-over | `pt.declined.billing-setup-not-accepted` | Nothing is handed over (guarantee 3) | Corrects the proposal and proposes it again |
| *Proposed.* A proposed hand-over is looked for and none is recorded | `pt.not-found.billing-setup-not-found` | Nothing is returned | Has a hand-over proposed |
| The hand-over is asked to set or change a price, or to define a plan | `pt.not-permitted.billing-setup-sets-no-prices` | No price or plan is set here (guarantee 4) | Takes it to Price setting or Plan and subscription design |

## Rules enforced

- `pt:catalog/policy/prices-and-plans-within-the-team-pricing-limit` (point 1): precondition 1, guarantees 1 and 4.
- `pt:catalog/invariant/consensus-not-voting`: precondition 1 (every new price, plan and price change is agreed by consensus; steward survey, Go-to-Market 6).
- Product Team steward-survey decision, Go-to-Market 5: guarantee 5. Not yet a catalog rule.
- Guarantees 2 and 3 rest on the graph's mode (candidate).

## Related capabilities

Edges to capabilities of `pt:journey/price-and-plan-change`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Agreed price and plan handover | requires | Consensus decision-making (`pt:capability/consensus-decision-making`) | Only plans and prices the team has agreed are handed over (precondition 1) |
| Billing service configuration (`mgmt:capability/billing-service-configuration`) | requires | Agreed price and plan handover (`pt:capability/billing-service-configuration`) | Revenue collection & billing operations configures what the team hands over (steward survey, Go-to-Market 5). Replaces the earlier `parallel_with` |
| Subscription order handling (`pt:capability/subscription-order-handling`) | requires | Billing service configuration (`mgmt:capability/billing-service-configuration`) | An order is activated only on a plan and price configured in the billing service. Replaces the earlier `requires` on this capability |
| Agreed price and plan handover | precedes | Revenue expectation forecasting (`pt:capability/revenue-expectation-forecasting`) | Stage 6 before stage 8; the forecast rests on the prices and plans the team set, not on the configuration |

The earlier `requires` edge to Billing integration operation (`pt:capability/billing-integration-operation`) no longer holds: the team does not configure through the integration (steward survey, Go-to-Market 5).

## Links

- Capability entry: [`../capabilities/billing-service-configuration.md`](../capabilities/billing-service-configuration.md)
- Specification: [`../specifications/billing-service-configuration.feature`](../specifications/billing-service-configuration.feature)
- Rules: [`../policies/prices-and-plans-within-the-team-pricing-limit.md`](../policies/prices-and-plans-within-the-team-pricing-limit.md), [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md)
- Decisions: Product Team steward-survey decisions, Go-to-Market 5, 6 and 14.
- Cross-domain contracts it relies on: none written. The row from Pricing & subscriptions to Revenue collection & billing operations exists ("Agreed prices and plans for configuration in central billing, without re-checking the price") and is widened to two-way to carry the acceptance back (open register 2 pt2-030); no cross-domain contract is written for it yet; the billing data that follows from subscriptions crosses under [`pricing-subscriptions-to-revenue-collection-billing-operations-billing-data`](pricing-subscriptions-to-revenue-collection-billing-operations-billing-data.md).

## Open questions

1. Settled (open register 2 pt2-030): the row Pricing & subscriptions to Revenue collection & billing operations carries the hand-over and, widened to two-way, the acceptance back (configured, or returned with reasons). Still open: the cross-domain contract and an event for the row.
2. A configuration found wrong after billing (entry, open question 4).
3. Settled (open register pt-071; open register 2 pt2-035): the graph carries the label "Agreed price and plan handover", the description and the mode reason.
