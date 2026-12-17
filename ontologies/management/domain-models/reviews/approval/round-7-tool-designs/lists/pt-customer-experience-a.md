# Round 7 review list: pt-customer-experience-a

13 tool designs of your own (52 operations); 20 events where you are the other side.

The pre-check columns were computed by script from the accepted contracts and error vocabularies: "Terms cited that are not decided" lists each precondition (P) or guarantee (G) number the operation cites that the contract marks *Proposed* (whole or in part) or no longer has; "Codes not accepted" lists each error code whose status is draft or retired, or that no vocabulary defines. "-" means none.

## Your own

### pt:tools/operations/account-expansion

File: `ontologies/product-team/tools/operations/account-expansion.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/account-expansion.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| account-expansion/record-expansion-opportunity | command | yes | G1 proposed | `pt.undecided.usage-data-for-expansion` draft; `pt.undecided.expansion-handover-not-agreed` draft |
| account-expansion/record-pursuit-decision | command | yes | G1 proposed | `pt.undecided.expansion-beyond-set-plans` draft |
| account-expansion/record-proposal-outcome | command | yes | - | `pt.not-ready.expansion-pursuit-not-decided` draft; `pt.undecided.expansion-beyond-set-plans` draft; `pt.undecided.expansion-handover-not-agreed` draft; `pt.withdrawn.customer-withdrew-expansion` draft |
| account-expansion/read-expansion-opportunity | query | no | - | `pt.not-found.expansion-opportunity-not-found` draft |

### pt:tools/operations/account-health-monitoring

File: `ontologies/product-team/tools/operations/account-health-monitoring.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/account-health-monitoring.md`. Mode ai-autonomous, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| account-health-monitoring/record-account-health | command | yes | P2 proposed; G1 proposed; G2 proposed | `pt.undecided.account-health-criteria` draft; `pt.undecided.customer-data-use-in-analysis` draft; `pt.undecided.account-health-handover-not-agreed` draft |
| account-health-monitoring/read-account-health | query | no | - | `pt.not-found.account-health-not-found` draft; `pt.not-found.subscription-payment-terms-not-found` draft |
| account-health-monitoring/list-account-health | query | yes | G2 proposed | `pt.not-found.account-health-not-found` draft; `pt.undecided.account-health-handover-not-agreed` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/new-account-handover/new-account-handed-over | consumes | The new account and its agreed terms | pt:catalog/contract/sales-customer-contracts-to-customer-success-accounts-new-accounts | pt:subdomain/sales-customer-contracts | - |

### pt:tools/operations/customer-account-reviews

File: `ontologies/product-team/tools/operations/customer-account-reviews.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/customer-account-reviews.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| customer-account-reviews/check-review-evidence | query | yes | G1 proposed | `pt.undecided.account-review-frequency` draft; `pt.undecided.account-review-handover-not-agreed` draft; `pt.undecided.customer-data-use-in-analysis` draft |
| customer-account-reviews/record-review-outcome | command | yes | G1 proposed | `pt.not-permitted.account-review-outcome-without-conversation` draft; `pt.undecided.customer-feedback-personal-data` draft |
| customer-account-reviews/record-diagnosed-cause | command | yes | - | `pt.undecided.customer-feedback-personal-data` draft |
| customer-account-reviews/read-account-review | query | no | - | `pt.not-found.account-review-not-found` draft |

### pt:tools/operations/customer-breach-notice-delivery

File: `ontologies/product-team/tools/operations/customer-breach-notice-delivery.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/customer-breach-notice-delivery.md`. Mode ai-led-human-approved, provider in-house, realization not_decided (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| customer-breach-notice-delivery/issue-breach-notice | command | yes | - | `pt.not-ready.breach-notice-row-not-recorded` draft |
| customer-breach-notice-delivery/read-breach-notice-delivery | query | no | - | - |

### pt:tools/operations/customer-discovery-research

File: `ontologies/product-team/tools/operations/customer-discovery-research.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/customer-discovery-research.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| customer-discovery-research/record-research-question | command | yes | G2 part proposed | - |
| customer-discovery-research/record-discovery-findings | command | yes | G2 part proposed; G9 part proposed | `pt.undecided.research-participation-shortfall-or-withdrawal` draft |
| customer-discovery-research/record-new-use-consent | command | yes | G9 part proposed | - |
| customer-discovery-research/read-discovery-findings | query | yes | - | `pt.not-found.discovery-findings-not-found` draft; `pt.undecided.discovery-findings-handover` draft |

### pt:tools/operations/customer-experience-design

File: `ontologies/product-team/tools/operations/customer-experience-design.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/customer-experience-design.md`. Mode ai-assisted, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| customer-experience-design/propose-design | command | yes | G6 proposed | `pt.not-found.customer-experience-design-not-found` draft |
| customer-experience-design/record-agreed-design | command | no | G6 proposed | `pt.not-found.customer-experience-design-not-found` draft |
| customer-experience-design/record-alignment | command | yes | G6 proposed; G7 part proposed | - |
| customer-experience-design/read-design | query | no | - | `pt.not-found.customer-experience-design-not-found` draft |

### pt:tools/operations/customer-need-synthesis

File: `ontologies/product-team/tools/operations/customer-need-synthesis.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/customer-need-synthesis.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| customer-need-synthesis/propose-stated-need | command | yes | G2 proposed | `pt.undecided.stated-need-content` draft; `pt.undecided.customer-feedback-personal-data` draft; `pt.undecided.new-product-scope-boundary` draft |
| customer-need-synthesis/approve-stated-need | command | yes | P2 proposed | `pt.not-ready.drafted-need-not-confirmed` draft; `pt.not-found.stated-need-not-found` draft |
| customer-need-synthesis/decline-stated-need | command | no | G2 proposed; G3 part proposed | `pt.declined.drafted-need-not-accepted` draft; `pt.not-found.stated-need-not-found` draft |
| customer-need-synthesis/list-stated-needs | query | no | G2 proposed | `pt.not-found.stated-need-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/customer-need-synthesis/need-stated | emits | The stated need | pt:catalog/contract/customer-feedback-discovery-to-product-roadmap-improvement-feedback-needs | pt:subdomain/product-roadmap-improvement | - |

### pt:tools/operations/customer-off-boarding

File: `ontologies/product-team/tools/operations/customer-off-boarding.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/customer-off-boarding.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| customer-off-boarding/propose-off-boarding-case | command | yes | G2 proposed | `pt.not-ready.off-boarding-process-not-published` draft; `pt.undecided.customer-data-return-terms` draft; `pt.not-permitted.off-boarding-step-done-where-it-sits` draft |
| customer-off-boarding/approve-off-boarding-case | command | yes | P4 proposed; G2 proposed | `pt.not-found.off-boarding-not-found` draft; `pt.not-permitted.off-boarding-step-done-where-it-sits` draft; `pt.undecided.off-boarding-handover-not-agreed` draft; `pt.withdrawn.customer-withdrew-cancellation` draft |
| customer-off-boarding/decline-off-boarding-case | command | yes | G2 proposed | `pt.not-found.off-boarding-not-found` draft; `pt.declined.off-boarding-case-not-accepted` draft; `pt.withdrawn.customer-withdrew-cancellation` draft |
| customer-off-boarding/record-reasons-for-leaving | command | yes | - | `pt.not-found.off-boarding-not-found` draft |
| customer-off-boarding/record-off-boarding-complete | command | yes | P4 proposed | `pt.not-found.off-boarding-not-found` draft; `pt.not-ready.off-boarding-case-not-approved` draft; `pt.undecided.off-boarding-handover-not-agreed` draft |
| customer-off-boarding/read-off-boarding | query | no | G2 proposed | `pt.not-found.off-boarding-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/customer-off-boarding-automation-tooling/off-boarding-tools-approved | consumes | That approved off-boarding tools are available, and which process they were built to | tech:catalog/contract/automation-agent-tooling-to-customer-success-accounts-tools-that-automate-customer-off-boarding | tech:subdomain/automation-agent-tooling | - |
| bss:event/off-boarding-process-development/published-off-boarding-process | consumes | The off-boarding process | bss:catalog/contract/contract-support-to-customer-success-accounts-customer-off-boarding-process | bss:subdomain/contract-support | - |
| bss:event/subscription-end-data-handling/data-rules-for-customer-off-boarding | consumes | The data rules | bss:catalog/contract/records-management-retention-to-customer-success-accounts-data-rules-for-customer-off-boarding | bss:subdomain/records-management-retention | - |

### pt:tools/operations/customer-onboarding

File: `ontologies/product-team/tools/operations/customer-onboarding.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/customer-onboarding.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| customer-onboarding/record-onboarding-plan | command | yes | - | `pt.undecided.handover-to-onboarding-not-agreed` draft |
| customer-onboarding/request-setup-work | command | yes | - | `pt.undecided.migrated-customer-data-handling-rules` draft |
| customer-onboarding/record-configuration | command | no | - | `pt.not-found.customer-onboarding-not-found` draft |
| customer-onboarding/record-customer-acceptance | command | no | - | - |
| customer-onboarding/hand-over-to-customer-success | command | no | - | `pt.not-found.customer-onboarding-not-found` draft |
| customer-onboarding/read-onboarding | query | no | - | `pt.not-found.customer-onboarding-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/customer-onboarding/setup-request | emits | The setup request | pt:catalog/contract/customer-onboarding-education-to-devops-data-migration-and-environment | pt:subdomain/devops | - |
| pt:event/customer-onboarding/integration-request | emits | The integration request | pt:catalog/contract/customer-onboarding-education-to-product-engineering-integration-work | pt:subdomain/product-engineering | - |

### pt:tools/operations/customer-training-delivery

File: `ontologies/product-team/tools/operations/customer-training-delivery.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/customer-training-delivery.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| customer-training-delivery/propose-course-material | command | yes | G2 proposed | - |
| customer-training-delivery/approve-course-material | command | yes | P3 proposed; G2 proposed; G3 proposed | `pt.declined.course-material-not-accepted` draft; `pt.undecided.publication-outside-the-team` draft |
| customer-training-delivery/record-training-delivered | command | yes | P3 proposed; G4 proposed | `pt.not-ready.course-material-not-approved` draft; `pt.not-found.customer-training-not-found` draft; `pt.undecided.training-attendance-record` draft; `pt.undecided.training-route-to-customers` draft |
| customer-training-delivery/read-training | query | no | G2 proposed | `pt.not-found.customer-training-not-found` draft |

### pt:tools/operations/feedback-collection-and-consolidation

File: `ontologies/product-team/tools/operations/feedback-collection-and-consolidation.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/feedback-collection-and-consolidation.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| feedback-collection-and-consolidation/record-feedback | command | yes | G1 proposed; G2 proposed; G4 proposed | `pt.undecided.feedback-source-not-agreed` draft; `pt.undecided.customer-feedback-personal-data` draft |
| feedback-collection-and-consolidation/list-feedback | query | yes | - | - |
| feedback-collection-and-consolidation/issue-improvement-feedback-evidence | command | yes | G6 part proposed | `pt.undecided.customer-feedback-personal-data` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/feedback-collection-and-consolidation/improvement-feedback-evidence-issued | emits | Feedback evidence on a delivered improvement | pt:catalog/contract/customer-feedback-discovery-to-product-roadmap-improvement-feedback-needs | pt:subdomain/product-roadmap-improvement | - |

### pt:tools/operations/feedback-loop-closure

File: `ontologies/product-team/tools/operations/feedback-loop-closure.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/feedback-loop-closure.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| feedback-loop-closure/propose-feedback-reply | command | yes | G2 proposed | `pt.undecided.feedback-reply-content` draft |
| feedback-loop-closure/approve-feedback-reply | command | yes | P3 proposed; G2 proposed | `pt.not-ready.feedback-reply-not-approved` draft; `pt.not-found.feedback-reply-not-found` draft; `pt.undecided.feedback-reply-content` draft |
| feedback-loop-closure/decline-feedback-reply | command | no | G2 proposed; G5 proposed | `pt.declined.feedback-reply-not-accepted` draft; `pt.not-found.feedback-reply-not-found` draft |
| feedback-loop-closure/list-feedback-replies | query | no | G2 proposed | `pt.not-found.feedback-reply-not-found` draft |

### pt:tools/operations/help-content-currency

File: `ontologies/product-team/tools/operations/help-content-currency.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/help-content-currency.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| help-content-currency/check-content-currency | query | yes | - | `pt.not-ready.currency-signal-not-stated` draft; `pt.not-found.impact-report-not-found` draft; `pt.undecided.release-notice-to-education-not-agreed` draft |
| help-content-currency/list-lagging-content | query | no | G4 proposed | `pt.not-found.content-update-not-found` draft |
| help-content-currency/propose-content-update | command | yes | - | `pt.undecided.publication-outside-the-team` draft |
| help-content-currency/approve-content-update | command | yes | P3 proposed; G4 proposed | `pt.not-ready.content-update-not-approved` draft; `pt.declined.content-update-not-accepted` draft; `pt.not-found.content-update-not-found` draft; `pt.undecided.help-content-accessibility-check` draft; `pt.undecided.help-content-disclosure-gate` draft; `pt.undecided.customers-told-of-corrected-content` draft |

## Other side (flag only what misstates your side)

| Event | Direction (for the home file) | Fact | Contract between domains | Home file | Home agent |
|---|---|---|---|---|---|
| pt:event/service-credit-and-refund-decisions/above-limit-credit-or-refund-requested | consumes | An above-limit credit or refund, for decision | pt:catalog/contract/customer-success-accounts-to-governance-above-limit-credit-or-refund | ontologies/management/tools/operations/above-limit-price-decision.yaml | mgmt-strategy-governance |
| mgmt:event/above-limit-price-decision/price-exception-decided | emits | Governance's answer on an above-limit credit or refund: approved as a recorded exception, or declined with reasons | pt:catalog/contract/customer-success-accounts-to-governance-above-limit-credit-or-refund | ontologies/management/tools/operations/above-limit-price-decision.yaml | mgmt-strategy-governance |
| mgmt:event/above-limit-price-decision/price-exception-decided | emits | Governance's answer on an above-limit credit or refund: approved as a recorded exception, or declined with reasons | pt:catalog/contract/customer-success-accounts-to-governance-above-limit-credit-or-refund | ontologies/management/tools/operations/above-limit-price-decision.yaml | mgmt-strategy-governance |
| mgmt:event/emergency-communications-coordination/emergency-message-approved | emits | The approved outside message | mgmt:catalog/contract/brand-corporate-communications-to-customer-support-emergency-messages | ontologies/management/tools/operations/emergency-communications-coordination.yaml | mgmt-strategy-governance |
| mgmt:event/non-payment-service-stop/service-stopped | emits | The stopped-service status: service stopped for non-payment | mgmt:catalog/contract/revenue-collection-billing-operations-to-customer-support-stopped-service-status | ontologies/management/tools/operations/non-payment-service-stop.yaml | mgmt-finance-investor-relations |
| mgmt:event/non-payment-service-stop/service-resumed | emits | The stopped-service status: service resumed on payment | mgmt:catalog/contract/revenue-collection-billing-operations-to-customer-support-stopped-service-status | ontologies/management/tools/operations/non-payment-service-stop.yaml | mgmt-finance-investor-relations |
| pt:event/service-credit-and-refund-decisions/decided-credit-or-refund | consumes | The decided credit or refund | pt:catalog/contract/customer-success-accounts-to-revenue-collection-billing-operations-service-credits-and-refunds-decided | ontologies/management/tools/operations/refund-and-credit-issuance.yaml | mgmt-finance-investor-relations |
| bss:event/contract-obligation-advice/approved-obligation-advice | emits | The approved written advice on what the customer contract obliges, when a service credit or refund is considered | bss:catalog/contract/contract-support-to-customer-success-accounts-advice-on-what-a-contract-obliges | ontologies/business-support/tools/operations/contract-obligation-advice.yaml | bss-legal |
| bss:event/credit-and-refund-advice/financial-effect-advice | emits | Advice on the financial effect of a service credit or refund the team is considering or has promised | bss:catalog/contract/pricing-budgeting-expense-advisory-to-customer-success-accounts-advice-on-the-financial-effect | ontologies/business-support/tools/operations/credit-and-refund-advice.yaml | bss-financial-advisory |
| bss:event/off-boarding-process-development/published-off-boarding-process | emits | The customer off-boarding process the team carries out, as currently published | bss:catalog/contract/contract-support-to-customer-success-accounts-customer-off-boarding-process | ontologies/business-support/tools/operations/off-boarding-process-development.yaml | bss-legal |
| bss:event/subscription-end-data-handling/data-rules-for-customer-off-boarding | emits | The approved data rules: what customer data is returned, kept as a company record or deleted | bss:catalog/contract/records-management-retention-to-customer-success-accounts-data-rules-for-customer-off-boarding | ontologies/business-support/tools/operations/subscription-end-data-handling.yaml | bss-data-management-security |
| tech:event/customer-off-boarding-automation-tooling/off-boarding-tools-approved | emits | That approved off-boarding tools are available, and which process they were built to | tech:catalog/contract/automation-agent-tooling-to-customer-success-accounts-tools-that-automate-customer-off-boarding | ontologies/technical/tools/operations/customer-off-boarding-automation-tooling.yaml | tech-ai-agent-engineering |
| pt:event/approved-knowledge-publishing/published-language-for-grounded-answers | emits | The published language, and that it has changed | pt:catalog/contract/catalog-stewardship-change-control-to-customer-support-grounded-answers | ontologies/product-team/tools/operations/approved-knowledge-publishing.yaml | pt-product-ontology |
| pt:event/approved-knowledge-publishing/published-language-as-approved-knowledge | emits | The published language, and that it has changed | pt:catalog/contract/catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge | ontologies/product-team/tools/operations/approved-knowledge-publishing.yaml | pt-product-ontology |
| pt:event/customer-onboarding/setup-request | consumes | The setup request | pt:catalog/contract/customer-onboarding-education-to-devops-data-migration-and-environment | ontologies/product-team/tools/operations/customer-environment-and-data-migration.yaml | pt-product-development |
| pt:event/customer-onboarding/integration-request | consumes | The integration request | pt:catalog/contract/customer-onboarding-education-to-product-engineering-integration-work | ontologies/product-team/tools/operations/customer-integration-building.yaml | pt-product-development |
| pt:event/feedback-collection-and-consolidation/improvement-feedback-evidence-issued | consumes | Feedback evidence on a delivered improvement | pt:catalog/contract/customer-feedback-discovery-to-product-roadmap-improvement-feedback-needs | ontologies/product-team/tools/operations/improvement-outcome-review.yaml | pt-product-evolution |
| pt:event/incident-intake-and-reporting/reported-incident | consumes | The reported incident | pt:catalog/contract/customer-support-to-sre-reported-incidents | ontologies/product-team/tools/operations/incident-response.yaml | pt-product-development |
| pt:event/new-account-handover/new-account-handed-over | emits | The new account and its agreed terms | pt:catalog/contract/sales-customer-contracts-to-customer-success-accounts-new-accounts | ontologies/product-team/tools/operations/new-account-handover.yaml | pt-go-to-market |
| pt:event/customer-need-synthesis/need-stated | consumes | The stated need | pt:catalog/contract/customer-feedback-discovery-to-product-roadmap-improvement-feedback-needs | ontologies/product-team/tools/operations/roadmap-prioritization.yaml | pt-product-evolution |
