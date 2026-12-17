# Round 7 review list: pt-go-to-market-a

16 tool designs of your own (59 operations); 14 events where you are the other side.

The pre-check columns were computed by script from the accepted contracts and error vocabularies: "Terms cited that are not decided" lists each precondition (P) or guarantee (G) number the operation cites that the contract marks *Proposed* (whole or in part) or no longer has; "Codes not accepted" lists each error code whose status is draft or retired, or that no vocabulary defines. "-" means none.

## Your own

### pt:tools/operations/analytics-data-preparation

File: `ontologies/product-team/tools/operations/analytics-data-preparation.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/analytics-data-preparation.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| analytics-data-preparation/record-analysis-question | command | no | - | - |
| analytics-data-preparation/record-prepared-data | command | yes | - | `pt.undecided.customer-data-use-in-analysis` draft; `pt.undecided.analytics-data-source-handover-not-agreed` draft |
| analytics-data-preparation/check-prepared-data | query | no | - | `pt.not-found.analysis-question-not-found` draft |
| analytics-data-preparation/request-data-quality-review | command | yes | - | `pt.undecided.data-quality-report-handover-not-agreed` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/billing-operations/billing-and-revenue-data-made-available | consumes | Billing and revenue data | mgmt:catalog/contract/revenue-collection-billing-operations-to-business-analytics-billing-and-revenue-data | mgmt:subdomain/revenue-collection-billing-operations | - |

### pt:tools/operations/billing-service-configuration

File: `ontologies/product-team/tools/operations/billing-service-configuration.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/billing-service-configuration.md`. Mode ai-led-human-approved, provider in-house, realization buy (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| billing-service-configuration/propose-billing-setup | command | no | G2 proposed | - |
| billing-service-configuration/approve-billing-setup | command | yes | P2 proposed; G2 proposed | `pt.not-found.billing-setup-not-found` draft |
| billing-service-configuration/decline-billing-setup | command | no | G3 proposed | `pt.not-found.billing-setup-not-found` draft; `pt.declined.billing-setup-not-accepted` draft |
| billing-service-configuration/record-handover-acceptance | command | yes | P2 proposed | `pt.not-found.billing-setup-not-found` draft |
| billing-service-configuration/read-billing-setup | query | no | G2 proposed | `pt.not-found.billing-setup-not-found` draft; `pt.not-ready.billing-setup-not-approved` draft |

### pt:tools/operations/campaign-management

File: `ontologies/product-team/tools/operations/campaign-management.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/campaign-management.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| campaign-management/propose-campaign-plan | command | yes | - | `pt.undecided.marketing-compliance-check-before-release` draft; `pt.undecided.product-marketing-disclosure-gate` draft |
| campaign-management/approve-campaign-plan | command | no | - | - |
| campaign-management/hand-over-campaign | command | yes | - | `pt.provider-unavailable.marketing-channel-unavailable` draft |
| campaign-management/propose-campaign-review | command | yes | G6 proposed | - |
| campaign-management/approve-campaign-review | command | no | G6 proposed | `pt.not-ready.campaign-review-not-approved` draft |
| campaign-management/read-campaign | query | no | G6 proposed | `pt.not-found.campaign-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/marketing-fund-allocation/marketing-fund-committed | consumes | The committed marketing fund, available to Marketing | pt:catalog/contract/profit-participation-allocation-to-marketing-marketing-fund | pt:subdomain/profit-participation-allocation | - |

### pt:tools/operations/channel-performance-analysis

File: `ontologies/product-team/tools/operations/channel-performance-analysis.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/channel-performance-analysis.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| channel-performance-analysis/record-channel-findings | command | yes | - | `pt.undecided.sales-partner-channel-analysis` draft; `pt.undecided.customer-data-use-in-analysis` draft |
| channel-performance-analysis/read-channel-findings | query | no | - | `pt.not-found.channel-findings-not-found` draft; `pt.undecided.analysis-findings-handover-not-agreed` draft |

### pt:tools/operations/commercial-results-reporting

File: `ontologies/product-team/tools/operations/commercial-results-reporting.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/commercial-results-reporting.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| commercial-results-reporting/record-commercial-results-report | command | yes | P2 proposed; G3 proposed | `pt.undecided.commercial-results-content-undefined` draft; `pt.undecided.commercial-results-period-undefined` draft; `pt.undecided.customer-data-use-in-analysis` draft |
| commercial-results-reporting/read-commercial-results-report | query | yes | P2 proposed; G3 proposed | `pt.not-found.commercial-results-report-not-found` draft; `pt.undecided.analysis-findings-handover-not-agreed` draft |

### pt:tools/operations/contract-signature-routing

File: `ontologies/product-team/tools/operations/contract-signature-routing.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/contract-signature-routing.md`. Mode deterministic, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| contract-signature-routing/check-contract-against-signature-limit | query | no | - | - |
| contract-signature-routing/request-delegated-signature | command | no | - | - |
| contract-signature-routing/request-above-limit-signature | command | yes | - | - |
| contract-signature-routing/record-signature-result | command | yes | - | `pt.not-found.signature-route-not-found` draft; `mgmt.declined.contract-returned-with-reasons` draft; `pt.withdrawn.customer-withdrew-before-signature` draft |

### pt:tools/operations/customer-analysis

File: `ontologies/product-team/tools/operations/customer-analysis.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/customer-analysis.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| customer-analysis/record-customer-findings | command | yes | P2 proposed | `pt.undecided.customer-data-use-in-analysis` draft; `pt.undecided.analysis-findings-handover-not-agreed` draft |
| customer-analysis/read-customer-findings | query | yes | P2 proposed | `pt.not-found.customer-findings-not-found` draft; `pt.undecided.analysis-findings-handover-not-agreed` draft |

### pt:tools/operations/customer-contract-register

File: `ontologies/product-team/tools/operations/customer-contract-register.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/customer-contract-register.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| customer-contract-register/propose-register-entry | command | yes | G2 proposed | `pt.undecided.register-entry-content` draft; `pt.undecided.self-service-terms-in-register` draft; `pt.undecided.register-for-partner-contracts` draft |
| customer-contract-register/approve-register-entry | command | no | P2 proposed | - |
| customer-contract-register/decline-register-entry | command | no | G2 proposed | `pt.declined.register-entry-not-accepted` draft |
| customer-contract-register/read-promised-service-levels | query | yes | P2 proposed; G2 proposed | `pt.undecided.register-entry-content` draft |
| customer-contract-register/read-register-entry | query | yes | P2 proposed; G2 proposed | `pt.undecided.register-reading-not-agreed` draft |
| customer-contract-register/check-contract-record-disposal | query | yes | P3 part proposed | `pt.undecided.contract-record-retention-period` draft |
| customer-contract-register/hand-over-chargeback-evidence | command | no | P2 proposed; G2 proposed | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/customer-contract-register/promised-service-levels | emits | The service levels promised to each customer | pt:catalog/contract/sales-customer-contracts-to-sre-service-levels-promised-to-each-customer | pt:subdomain/sre | - |

### pt:tools/operations/customer-dispute-referral

File: `ontologies/product-team/tools/operations/customer-dispute-referral.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/customer-dispute-referral.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| customer-dispute-referral/check-dispute-signals | query | yes | G2 proposed | `pt.undecided.dispute-recognition-criteria` draft |
| customer-dispute-referral/propose-referral | command | yes | G2 proposed | `pt.undecided.dispute-without-register-entry` draft; `pt.undecided.dispute-facts-and-safeguards` draft |
| customer-dispute-referral/hand-over-referral | command | yes | G2 proposed | `pt.not-ready.dispute-referral-not-made` draft; `pt.undecided.dispute-referral-handover-not-agreed` draft; `pt.undecided.team-need-for-legal-hold` draft; `pt.undecided.dispute-facts-and-safeguards` draft |
| customer-dispute-referral/read-referral | query | yes | - | `pt.not-found.dispute-referral-not-found` draft; `pt.undecided.dispute-outcome-return-not-agreed` draft |

### pt:tools/operations/customer-screening-referral

File: `ontologies/product-team/tools/operations/customer-screening-referral.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/customer-screening-referral.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| customer-screening-referral/request-screening | command | yes | - | `pt.undecided.prospect-data-safeguards` draft |
| customer-screening-referral/record-screening-result | command | no | - | `pt.not-found.screening-referral-not-found` draft |
| customer-screening-referral/check-screening-status | query | no | - | `pt.not-found.screening-referral-not-found` draft |
| customer-screening-referral/issue-blocked-prospect-message | command | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/sanctions-and-export-screening/screening-result | consumes | The screening result for a prospective customer a Product Team referred | mgmt:catalog/contract/compliance-to-sales-customer-contracts-trade-screening | mgmt:subdomain/compliance | - |
| mgmt:event/sanctions-and-export-screening/match-decision | consumes | The decision on a match for a prospective customer a Product Team referred | mgmt:catalog/contract/compliance-to-sales-customer-contracts-trade-screening | mgmt:subdomain/compliance | - |

### pt:tools/operations/customer-terms-negotiation

File: `ontologies/product-team/tools/operations/customer-terms-negotiation.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/customer-terms-negotiation.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| customer-terms-negotiation/check-terms-against-plans-and-prices | query | yes | - | `bss.undecided.delegated-limit-values` draft |
| customer-terms-negotiation/record-agreed-terms | command | yes | G2 part proposed | - |
| customer-terms-negotiation/record-negotiation-ended-without-agreement | command | yes | G2 part proposed | `pt.withdrawn.customer-withdrew-from-negotiation` draft |
| customer-terms-negotiation/read-agreed-terms | query | no | - | `pt.not-found.agreed-terms-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/contract-drafting/contract-draft-for-deal | consumes | The approved draft contract | bss:catalog/contract/contract-support-to-sales-customer-contracts-contract-drafts-for-deals | bss:subdomain/contract-support | - |

### pt:tools/operations/lead-generation

File: `ontologies/product-team/tools/operations/lead-generation.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/lead-generation.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| lead-generation/record-lead | command | yes | - | `pt.undecided.lead-scoring-rules` draft; `pt.undecided.prospect-data-safeguards` draft; `pt.undecided.lead-from-outside-marketing` draft |
| lead-generation/hand-over-lead | command | yes | G3 proposed | `pt.not-found.lead-not-found` draft; `pt.undecided.lead-scoring-rules` draft |
| lead-generation/list-leads | query | no | G3 proposed | `pt.not-found.lead-not-found` draft |

### pt:tools/operations/market-and-competitor-analysis

File: `ontologies/product-team/tools/operations/market-and-competitor-analysis.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/market-and-competitor-analysis.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| market-and-competitor-analysis/propose-market-study | command | yes | - | `pt.undecided.market-study-content-undefined` draft; `pt.undecided.market-evidence-sources-undefined` draft |
| market-and-competitor-analysis/approve-market-study | command | yes | - | - |
| market-and-competitor-analysis/read-market-study | query | no | - | `pt.not-found.market-study-not-found` draft |

### pt:tools/operations/marketing-effectiveness-analysis

File: `ontologies/product-team/tools/operations/marketing-effectiveness-analysis.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/marketing-effectiveness-analysis.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| marketing-effectiveness-analysis/record-effectiveness-insights | command | yes | - | `pt.undecided.customer-data-use-in-analysis` draft |
| marketing-effectiveness-analysis/read-effectiveness-insights | query | yes | - | `pt.not-found.marketing-effectiveness-insights-not-found` draft; `pt.undecided.analysis-findings-handover-not-agreed` draft |

### pt:tools/operations/marketing-goal-setting

File: `ontologies/product-team/tools/operations/marketing-goal-setting.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/marketing-goal-setting.md`. Mode ai-assisted, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| marketing-goal-setting/propose-marketing-goals | command | yes | G5 proposed | `pt.undecided.commercial-goal-period-undefined` draft; `pt.undecided.goal-measure-definitions-undefined` draft |
| marketing-goal-setting/publish-agreed-marketing-goals | command | no | G6 proposed | - |
| marketing-goal-setting/read-marketing-goals | query | no | - | `pt.not-found.marketing-goals-not-found` draft |

### pt:tools/operations/marketing-material-compliance-check

File: `ontologies/product-team/tools/operations/marketing-material-compliance-check.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/marketing-material-compliance-check.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| marketing-material-compliance-check/propose-compliance-check-result | command | yes | - | `pt.undecided.marketing-compliance-check-before-release` draft |
| marketing-material-compliance-check/approve-compliance-check-result | command | no | - | - |
| marketing-material-compliance-check/decline-compliance-check-result | command | yes | - | - |
| marketing-material-compliance-check/read-compliance-check-result | query | no | - | - |

## Other side (flag only what misstates your side)

| Event | Direction (for the home file) | Fact | Contract between domains | Home file | Home agent |
|---|---|---|---|---|---|
| mgmt:event/billing-operations/billing-and-revenue-data-made-available | emits | Billing and revenue data | mgmt:catalog/contract/revenue-collection-billing-operations-to-business-analytics-billing-and-revenue-data | ontologies/management/tools/operations/billing-operations.yaml | mgmt-finance-investor-relations |
| pt:event/subscription-order-handling/billing-data | consumes | Billing data | pt:catalog/contract/pricing-subscriptions-to-revenue-collection-billing-operations-billing-data | ontologies/management/tools/operations/billing-operations.yaml | mgmt-finance-investor-relations |
| mgmt:event/sanctions-and-export-screening/screening-result | emits | The screening result for a prospective customer a Product Team referred | mgmt:catalog/contract/compliance-to-sales-customer-contracts-trade-screening | ontologies/management/tools/operations/sanctions-and-export-screening.yaml | mgmt-risk-compliance |
| mgmt:event/sanctions-and-export-screening/match-decision | emits | The decision on a match for a prospective customer a Product Team referred | mgmt:catalog/contract/compliance-to-sales-customer-contracts-trade-screening | ontologies/management/tools/operations/sanctions-and-export-screening.yaml | mgmt-risk-compliance |
| pt:event/opportunity-management/contract-request-and-deal-facts | consumes | The contract request and the deal facts | bss:catalog/contract/contract-support-to-sales-customer-contracts-contract-drafts-for-deals | ontologies/business-support/tools/operations/contract-drafting.yaml | bss-legal |
| bss:event/contract-drafting/contract-draft-for-deal | emits | The approved draft contract | bss:catalog/contract/contract-support-to-sales-customer-contracts-contract-drafts-for-deals | ontologies/business-support/tools/operations/contract-drafting.yaml | bss-legal |
| bss:event/pricing-advice/pricing-options-given | emits | Pricing options within the published team pricing limit, and the effect of each, as advice, for an existing product | bss:catalog/contract/pricing-budgeting-expense-advisory-to-pricing-subscriptions-pricing-advice | ontologies/business-support/tools/operations/pricing-advice.yaml | bss-financial-advisory |
| pt:event/price-setting/pricing-advice-requested | consumes | A request for pricing advice on an existing product, with the pricing question (and, when asked, the option whose effect is wanted); asking is never a gate | bss:catalog/contract/pricing-budgeting-expense-advisory-to-pricing-subscriptions-pricing-advice | ontologies/business-support/tools/operations/pricing-advice.yaml | bss-financial-advisory |
| pt:event/new-account-handover/new-account-handed-over | consumes | The new account and its agreed terms | pt:catalog/contract/sales-customer-contracts-to-customer-success-accounts-new-accounts | ontologies/product-team/tools/operations/account-health-monitoring.yaml | pt-customer-experience |
| pt:event/approved-knowledge-publishing/published-language-for-accurate-positioning | emits | The published language, and that it has changed | pt:catalog/contract/catalog-stewardship-change-control-to-marketing-accurate-positioning | ontologies/product-team/tools/operations/approved-knowledge-publishing.yaml | pt-product-ontology |
| pt:event/marketing-fund-allocation/marketing-fund-committed | emits | The committed marketing fund, available to Marketing | pt:catalog/contract/profit-participation-allocation-to-marketing-marketing-fund | ontologies/product-team/tools/operations/marketing-fund-allocation.yaml | pt-finance |
| pt:event/customer-contract-register/promised-service-levels | consumes | The service levels promised to each customer | pt:catalog/contract/sales-customer-contracts-to-sre-service-levels-promised-to-each-customer | ontologies/product-team/tools/operations/reliability-monitoring.yaml | pt-product-development |
| pt:event/revenue-expectation-forecasting/revenue-expectations-approved | consumes | The approved revenue expectations: what the product is expected to earn, with the assumptions it rests on | pt:catalog/contract/pricing-subscriptions-to-team-budget-pl-revenue-expectations | ontologies/product-team/tools/operations/revenue-and-cost-forecasting.yaml | pt-finance |
| pt:event/usage-analysis/usage-insights-reported | consumes | Usage insights | pt:catalog/contract/business-analytics-to-product-roadmap-improvement-usage-insights | ontologies/product-team/tools/operations/roadmap-prioritization.yaml | pt-product-evolution |
