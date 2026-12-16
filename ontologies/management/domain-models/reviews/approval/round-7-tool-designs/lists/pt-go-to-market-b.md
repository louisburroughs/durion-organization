# Round 7 review list: pt-go-to-market-b

15 tool designs of your own (54 operations); 0 events where you are the other side.

The pre-check columns were computed by script from the accepted contracts and error vocabularies: "Terms cited that are not decided" lists each precondition (P) or guarantee (G) number the operation cites that the contract marks *Proposed* (whole or in part) or no longer has; "Codes not accepted" lists each error code whose status is draft or retired, or that no vocabulary defines. "-" means none.

## Your own

### pt:tools/operations/marketing-materials-production

File: `ontologies/product-team/tools/operations/marketing-materials-production.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/marketing-materials-production.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| marketing-materials-production/propose-material | command | yes | - | `pt.undecided.publication-outside-the-team` draft |
| marketing-materials-production/approve-material | command | yes | - | `pt.undecided.marketing-compliance-check-before-release` draft; `pt.undecided.product-marketing-disclosure-gate` draft |
| marketing-materials-production/read-material | query | no | - | `pt.not-found.marketing-material-not-found` draft |

### pt:tools/operations/new-account-handover

File: `ontologies/product-team/tools/operations/new-account-handover.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/new-account-handover.md`. Mode ai-autonomous, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| new-account-handover/hand-over-new-account | command | yes | G3 proposed | `pt.undecided.self-service-terms-in-register` draft; `pt.undecided.handover-to-onboarding-not-agreed` draft |
| new-account-handover/read-new-account-handover | query | yes | - | `pt.not-found.new-account-handover-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/new-account-handover/new-account-handed-over | emits | The new account and its agreed terms | pt:catalog/contract/sales-customer-contracts-to-customer-success-accounts-new-accounts | pt:subdomain/customer-success-accounts | - |

### pt:tools/operations/opportunity-management

File: `ontologies/product-team/tools/operations/opportunity-management.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/opportunity-management.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| opportunity-management/record-lead-qualification | command | yes | - | `pt.undecided.opportunity-qualification-rules` draft; `pt.undecided.prospect-data-safeguards` draft |
| opportunity-management/record-opportunity-outcome | command | yes | - | `pt.not-found.opportunity-not-found` draft; `pt.withdrawn.prospect-withdrew` draft |
| opportunity-management/request-contract-for-deal | command | yes | - | `bss.not-ready.contract-deal-facts-not-given` draft |
| opportunity-management/read-opportunity | query | no | - | `pt.not-found.opportunity-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/opportunity-management/contract-request-and-deal-facts | emits | The contract request and the deal facts | bss:catalog/contract/contract-support-to-sales-customer-contracts-contract-drafts-for-deals | bss:subdomain/contract-support | - |

### pt:tools/operations/payment-terms-and-service-suspension

File: `ontologies/product-team/tools/operations/payment-terms-and-service-suspension.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/payment-terms-and-service-suspension.md`. Mode deterministic, provider in-house, realization buy (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| payment-terms-and-service-suspension/record-payment-terms | command | no | - | - |
| payment-terms-and-service-suspension/read-payment-terms | query | no | - | `pt.not-found.subscription-payment-terms-not-found` draft |
| payment-terms-and-service-suspension/read-service-stop-status | query | yes | - | `pt.not-found.subscription-payment-terms-not-found` draft |

### pt:tools/operations/plan-and-subscription-design

File: `ontologies/product-team/tools/operations/plan-and-subscription-design.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/plan-and-subscription-design.md`. Mode ai-assisted, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| plan-and-subscription-design/record-plan-definition | command | yes | G4 proposed; G5 proposed | `pt.undecided.plan-definition-content` draft |
| plan-and-subscription-design/publish-agreed-plans | command | no | G5 proposed | `pt.not-found.plan-definition-not-found` draft |
| plan-and-subscription-design/read-plan-definition | query | no | - | `pt.not-found.plan-definition-not-found` draft |

### pt:tools/operations/price-setting

File: `ontologies/product-team/tools/operations/price-setting.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/price-setting.md`. Mode ai-assisted, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| price-setting/record-price-proposal | command | yes | G4 proposed; G5 proposed | `pt.undecided.pricing-inputs-handover-not-agreed` draft |
| price-setting/request-pricing-advice | command | no | - | - |
| price-setting/check-price-against-limit | query | yes | - | `pt.not-found.price-proposal-not-found` draft; `bss.undecided.delegated-limit-values` draft |
| price-setting/request-price-outside-limit | command | no | - | `pt.not-found.price-proposal-not-found` draft |
| price-setting/publish-agreed-prices | command | no | G5 proposed | `pt.not-found.price-proposal-not-found` draft |
| price-setting/read-prices | query | no | - | `pt.not-found.price-proposal-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/price-setting/pricing-advice-requested | emits | The pricing advice request: the pricing question and, where wanted, the option whose effect is asked for | bss:catalog/contract/pricing-budgeting-expense-advisory-to-pricing-subscriptions-pricing-advice | bss:subdomain/pricing-budgeting-expense-advisory | - |
| bss:event/pricing-advice/pricing-options-given | consumes | Pricing options within the published team pricing limit, and the effect of each, as advice | bss:catalog/contract/pricing-budgeting-expense-advisory-to-pricing-subscriptions-pricing-advice | bss:subdomain/pricing-budgeting-expense-advisory | - |

### pt:tools/operations/product-brand-management

File: `ontologies/product-team/tools/operations/product-brand-management.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/product-brand-management.md`. Mode ai-assisted, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| product-brand-management/propose-product-brand | command | yes | - | `mgmt.undecided.corporate-and-product-brand-boundary` draft |
| product-brand-management/record-product-brand | command | yes | - | `pt.undecided.product-marketing-disclosure-gate` draft |
| product-brand-management/request-corporate-brand-change | command | yes | - | `pt.undecided.product-brand-handover-not-agreed` draft |
| product-brand-management/read-product-brand | query | no | - | `pt.not-found.product-brand-not-found` draft |

### pt:tools/operations/product-launch-coordination

File: `ontologies/product-team/tools/operations/product-launch-coordination.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/product-launch-coordination.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| product-launch-coordination/record-launch | command | yes | - | - |
| product-launch-coordination/request-launch-readiness | command | yes | - | `pt.not-found.launch-not-found` draft |
| product-launch-coordination/check-launch-readiness | query | no | G3 proposed | `pt.not-found.launch-not-found` draft |
| product-launch-coordination/record-launch-decision | command | yes | G3 proposed | `pt.undecided.launch-before-deployment` draft; `pt.undecided.product-marketing-disclosure-gate` draft |
| product-launch-coordination/record-launch-review | command | yes | G3 proposed | `pt.not-ready.launch-review-not-recorded` draft |
| product-launch-coordination/read-launch | query | no | G3 proposed | `pt.not-found.launch-not-found` draft; `pt.not-ready.launch-review-not-recorded` draft |

### pt:tools/operations/product-positioning

File: `ontologies/product-team/tools/operations/product-positioning.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/product-positioning.md`. Mode ai-assisted, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| product-positioning/propose-positioning | command | yes | - | - |
| product-positioning/record-positioning | command | yes | - | `pt.undecided.product-marketing-disclosure-gate` draft |
| product-positioning/read-positioning | query | no | - | `pt.not-found.positioning-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/approved-knowledge-publishing/published-language-for-accurate-positioning | consumes | The published language, and that it has changed | pt:catalog/contract/catalog-stewardship-change-control-to-marketing-accurate-positioning | pt:subdomain/catalog-stewardship-change-control | - |

### pt:tools/operations/revenue-expectation-forecasting

File: `ontologies/product-team/tools/operations/revenue-expectation-forecasting.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/revenue-expectation-forecasting.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| revenue-expectation-forecasting/propose-revenue-expectations | command | yes | - | `pt.undecided.revenue-expectation-periods-undefined` draft |
| revenue-expectation-forecasting/approve-revenue-expectations | command | yes | - | `pt.not-found.revenue-expectations-not-found` draft |
| revenue-expectation-forecasting/decline-revenue-expectations | command | no | - | `pt.not-found.revenue-expectations-not-found` draft |
| revenue-expectation-forecasting/read-revenue-expectations | query | yes | - | `pt.not-found.revenue-expectations-not-found` draft; `pt.undecided.revenue-expectation-periods-undefined` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/revenue-expectation-forecasting/revenue-expectations-approved | emits | The approved revenue expectations: what the product is expected to earn, with the assumptions it rests on | pt:catalog/contract/pricing-subscriptions-to-team-budget-pl-revenue-expectations | pt:subdomain/team-budget-pl | - |

### pt:tools/operations/sales-channel-selection

File: `ontologies/product-team/tools/operations/sales-channel-selection.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/sales-channel-selection.md`. Mode ai-assisted, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| sales-channel-selection/propose-sales-channels | command | yes | G4 proposed; G5 proposed | `pt.undecided.sales-partner-channel-selection` draft; `pt.undecided.sales-channel-kinds-undefined` draft |
| sales-channel-selection/publish-agreed-sales-channels | command | yes | - | - |
| sales-channel-selection/read-sales-channels | query | no | - | `pt.not-found.sales-channels-not-found` draft |

### pt:tools/operations/sales-readiness-confirmation

File: `ontologies/product-team/tools/operations/sales-readiness-confirmation.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/sales-readiness-confirmation.md`. Mode ai-assisted, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| sales-readiness-confirmation/record-sales-readiness | command | yes | - | - |
| sales-readiness-confirmation/read-sales-readiness | query | no | - | - |

### pt:tools/operations/sales-target-setting

File: `ontologies/product-team/tools/operations/sales-target-setting.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/sales-target-setting.md`. Mode ai-assisted, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| sales-target-setting/propose-sales-targets | command | yes | G5 proposed | `pt.undecided.commercial-goal-period-undefined` draft; `pt.undecided.goal-measure-definitions-undefined` draft; `pt.undecided.sales-targets-by-named-customer` draft |
| sales-target-setting/publish-agreed-sales-targets | command | no | - | - |
| sales-target-setting/read-sales-targets | query | no | - | `pt.not-found.sales-targets-not-found` draft |

### pt:tools/operations/subscription-order-handling

File: `ontologies/product-team/tools/operations/subscription-order-handling.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/subscription-order-handling.md`. Mode deterministic, provider in-house, realization buy (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| subscription-order-handling/record-subscription-order | command | yes | P1 part proposed | `pt.undecided.self-service-terms-in-register` draft |
| subscription-order-handling/record-subscription-activation | command | no | - | - |
| subscription-order-handling/record-subscription-change | command | no | - | - |
| subscription-order-handling/record-subscription-end | command | yes | - | `pt.undecided.subscription-change-handover-not-agreed` draft |
| subscription-order-handling/read-subscription | query | no | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/subscription-order-handling/billing-data | emits | Billing data | pt:catalog/contract/pricing-subscriptions-to-revenue-collection-billing-operations-billing-data | mgmt:subdomain/revenue-collection-billing-operations | - |

### pt:tools/operations/usage-analysis

File: `ontologies/product-team/tools/operations/usage-analysis.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/usage-analysis.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| usage-analysis/record-usage-insights | command | yes | - | `pt.undecided.customer-data-use-in-analysis` draft; `pt.undecided.analysis-findings-handover-not-agreed` draft |
| usage-analysis/approve-insight-for-decision | command | no | - | `pt.not-found.usage-insights-not-found` draft |
| usage-analysis/read-usage-insights | query | yes | - | `pt.not-found.usage-insights-not-found` draft; `pt.undecided.analysis-findings-handover-not-agreed` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/usage-analysis/usage-insights-reported | emits | Usage insights | pt:catalog/contract/business-analytics-to-product-roadmap-improvement-usage-insights | pt:subdomain/product-roadmap-improvement | - |

