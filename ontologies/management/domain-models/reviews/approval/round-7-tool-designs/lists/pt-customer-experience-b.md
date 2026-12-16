# Round 7 review list: pt-customer-experience-b

12 tool designs of your own (50 operations); 0 events where you are the other side.

The pre-check columns were computed by script from the accepted contracts and error vocabularies: "Terms cited that are not decided" lists each precondition (P) or guarantee (G) number the operation cites that the contract marks *Proposed* (whole or in part) or no longer has; "Codes not accepted" lists each error code whose status is draft or retired, or that no vocabulary defines. "-" means none.

## Your own

### pt:tools/operations/incident-intake-and-reporting

File: `ontologies/product-team/tools/operations/incident-intake-and-reporting.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/incident-intake-and-reporting.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| incident-intake-and-reporting/propose-incident-report | command | yes | G2 proposed | `pt.undecided.incident-recognition-criteria` draft; `pt.not-found.reported-incident-not-found` draft |
| incident-intake-and-reporting/approve-incident-report | command | yes | P2 proposed; G1 part proposed; G2 proposed | `pt.not-ready.incident-report-not-confirmed` draft; `pt.not-found.reported-incident-not-found` draft |
| incident-intake-and-reporting/propose-customer-incident-notice | command | yes | P3 part proposed; G5 proposed | `pt.undecided.incident-updates-from-sre-not-agreed` draft |
| incident-intake-and-reporting/approve-customer-incident-notice | command | yes | P3 part proposed; G5 proposed | `pt.not-ready.customer-incident-notice-not-approved` draft; `pt.not-found.reported-incident-not-found` draft |
| incident-intake-and-reporting/issue-emergency-message | command | yes | - | - |
| incident-intake-and-reporting/list-reported-incidents | query | yes | G1 part proposed; G5 proposed | `pt.not-found.reported-incident-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/incident-intake-and-reporting/reported-incident | emits | The reported incident | pt:catalog/contract/customer-support-to-sre-reported-incidents | pt:subdomain/sre | - |
| mgmt:event/emergency-communications-coordination/emergency-message-approved | consumes | The approved outside message | mgmt:catalog/contract/brand-corporate-communications-to-customer-support-emergency-messages | mgmt:subdomain/brand-corporate-communications | - |
| mgmt:event/emergency-declaration-and-coordination/emergency-closed-for-product-team | consumes | The closure of the declared emergency | mgmt:catalog/contract/enterprise-risk-to-pt-consensus-decisions-escalation-emergency-declaration-and-coordination | mgmt:subdomain/enterprise-risk | - |

### pt:tools/operations/ontology-grounded-answering

File: `ontologies/product-team/tools/operations/ontology-grounded-answering.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/ontology-grounded-answering.md`. Mode ai-autonomous, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| ontology-grounded-answering/check-grounding | query | no | G2 part proposed | `pt.not-found.support-request-not-found` draft; `pt.undecided.privacy-request-routing-from-support` draft |
| ontology-grounded-answering/issue-answer | command | yes | G1 part proposed; G2 part proposed; G3 proposed | `pt.undecided.privacy-request-routing-from-support` draft; `pt.undecided.answer-sampling-not-defined` draft |
| ontology-grounded-answering/list-answers-on-entry | query | yes | - | `pt.not-found.reusable-answer-not-found` draft; `pt.undecided.answers-traced-to-customers` draft |
| ontology-grounded-answering/record-reusable-answer | command | yes | G1 part proposed | `pt.not-found.reusable-answer-not-found` draft |
| ontology-grounded-answering/withdraw-reusable-answer | command | no | - | `pt.not-found.reusable-answer-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/approved-knowledge-publishing/published-language-for-grounded-answers | consumes | The published language, and that it has changed | pt:catalog/contract/catalog-stewardship-change-control-to-customer-support-grounded-answers | pt:subdomain/catalog-stewardship-change-control | - |

### pt:tools/operations/renewal-management

File: `ontologies/product-team/tools/operations/renewal-management.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/renewal-management.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| renewal-management/list-upcoming-renewals | query | yes | - | `pt.undecided.renewal-notice-period` draft; `pt.undecided.renewal-handover-not-agreed` draft |
| renewal-management/record-renewal-preparation | command | yes | P2 part proposed; G1 proposed | `pt.not-ready.no-renewal-approaching` draft; `pt.undecided.renewal-notice-period` draft; `pt.undecided.renewal-without-conversation` draft |
| renewal-management/record-renewal-outcome | command | yes | G1 proposed; G2 proposed | `pt.not-ready.no-renewal-approaching` draft; `pt.not-permitted.renewal-outcome-without-conversation` draft; `pt.undecided.non-renewal-by-the-team` draft; `pt.undecided.renewal-handover-not-agreed` draft; `pt.withdrawn.customer-changed-renewal-outcome` draft |
| renewal-management/read-renewal | query | no | - | `pt.not-found.renewal-not-found` draft |

### pt:tools/operations/service-credit-and-refund-decisions

File: `ontologies/product-team/tools/operations/service-credit-and-refund-decisions.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/service-credit-and-refund-decisions.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| service-credit-and-refund-decisions/propose-credit-or-refund-decision | command | yes | G2 proposed; G13 part proposed | `pt.not-ready.no-credit-or-refund-case` draft; `pt.undecided.credit-or-refund-against-pricing-limit` draft; `pt.undecided.credit-or-refund-handover-not-agreed` draft; `pt.undecided.credit-or-refund-at-ending-or-wind-down` draft |
| service-credit-and-refund-decisions/approve-credit-or-refund-decision | command | yes | P2 proposed; P3 part proposed; G2 proposed | `pt.not-found.credit-or-refund-case-not-found` draft; `pt.undecided.credit-or-refund-against-pricing-limit` draft; `pt.undecided.credit-or-refund-handover-not-agreed` draft; `pt.undecided.credit-or-refund-at-ending-or-wind-down` draft |
| service-credit-and-refund-decisions/request-above-limit-credit-or-refund | command | yes | P2 proposed | `pt.not-found.credit-or-refund-case-not-found` draft; `pt.undecided.credit-or-refund-against-pricing-limit` draft |
| service-credit-and-refund-decisions/decline-credit-or-refund-recommendation | command | no | G2 proposed | `pt.not-found.credit-or-refund-case-not-found` draft; `pt.declined.credit-or-refund-recommendation-not-accepted` draft |
| service-credit-and-refund-decisions/read-credit-or-refund-case | query | no | G2 proposed | `pt.not-found.credit-or-refund-case-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/service-credit-and-refund-decisions/decided-credit-or-refund | emits | The decided credit or refund | pt:catalog/contract/customer-success-accounts-to-revenue-collection-billing-operations-service-credits-and-refunds-decided | mgmt:subdomain/revenue-collection-billing-operations | - |
| pt:event/service-credit-and-refund-decisions/above-limit-credit-or-refund-requested | emits | An above-limit credit or refund, for decision | pt:catalog/contract/customer-success-accounts-to-governance-above-limit-credit-or-refund | mgmt:subdomain/governance | - |
| mgmt:event/above-limit-price-decision/price-exception-decided | consumes | Governance's answer on an above-limit credit or refund | pt:catalog/contract/customer-success-accounts-to-governance-above-limit-credit-or-refund | mgmt:subdomain/governance | - |
| bss:event/contract-obligation-advice/approved-obligation-advice | consumes | Advice on what the contract obliges | bss:catalog/contract/contract-support-to-customer-success-accounts-advice-on-what-a-contract-obliges | bss:subdomain/contract-support | - |
| bss:event/credit-and-refund-advice/financial-effect-advice | consumes | Advice on the financial effect | bss:catalog/contract/pricing-budgeting-expense-advisory-to-customer-success-accounts-advice-on-the-financial-effect | bss:subdomain/pricing-budgeting-expense-advisory | - |

### pt:tools/operations/stopped-service-customer-handling

File: `ontologies/product-team/tools/operations/stopped-service-customer-handling.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/stopped-service-customer-handling.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| stopped-service-customer-handling/read-stopped-service-status | query | yes | - | `pt.not-found.subscription-payment-terms-not-found` draft; `pt.provider-unavailable.stopped-service-status-unreadable` draft |
| stopped-service-customer-handling/issue-stopped-service-answer | command | yes | G1 part proposed; G6 part proposed | `pt.not-found.subscription-payment-terms-not-found` draft; `pt.provider-unavailable.stopped-service-status-unreadable` draft; `pt.undecided.restoration-steps-not-published` draft; `pt.undecided.credit-or-refund-for-stopped-account` draft; `pt.undecided.plan-state-handover-not-agreed` draft |
| stopped-service-customer-handling/hand-over-disputed-enquiry | command | no | G3 part proposed | `pt.not-found.support-request-not-found` draft |
| stopped-service-customer-handling/notify-stopped-account | event | yes | G4 part proposed | `pt.not-found.subscription-payment-terms-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/non-payment-service-stop/service-stopped | consumes | The stopped-service status: service stopped for non-payment | mgmt:catalog/contract/revenue-collection-billing-operations-to-customer-support-stopped-service-status | mgmt:subdomain/revenue-collection-billing-operations | - |
| mgmt:event/non-payment-service-stop/service-resumed | consumes | The stopped-service status: service resumed on payment | mgmt:catalog/contract/revenue-collection-billing-operations-to-customer-support-stopped-service-status | mgmt:subdomain/revenue-collection-billing-operations | - |

### pt:tools/operations/support-demand-planning

File: `ontologies/product-team/tools/operations/support-demand-planning.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/support-demand-planning.md`. Mode ai-autonomous, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| support-demand-planning/record-forecast | command | yes | G1 part proposed | `pt.not-ready.support-request-volume-not-available` draft; `pt.undecided.support-forecast-periods-undefined` draft; `pt.undecided.analysis-findings-handover-not-agreed` draft |
| support-demand-planning/record-comparison | command | no | - | `pt.not-ready.support-request-volume-not-available` draft; `pt.not-found.support-demand-forecast-not-found` draft |
| support-demand-planning/record-effort-needed | command | yes | G1 part proposed; G2 proposed | `pt.not-found.support-demand-forecast-not-found` draft; `pt.undecided.support-effort-basis-undefined` draft; `pt.undecided.support-effort-to-project-management-handover-not-agreed` draft; `pt.undecided.support-effort-review-not-defined` draft |
| support-demand-planning/list-forecasts | query | yes | - | `pt.not-found.support-demand-forecast-not-found` draft |

### pt:tools/operations/support-issue-pattern-capture

File: `ontologies/product-team/tools/operations/support-issue-pattern-capture.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/support-issue-pattern-capture.md`. Mode ai-autonomous, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| support-issue-pattern-capture/record-pattern | command | yes | G2 proposed; G3 proposed | `pt.undecided.pattern-form-not-agreed` draft; `pt.undecided.customer-feedback-personal-data` draft |
| support-issue-pattern-capture/list-patterns | query | yes | - | `pt.not-found.support-issue-pattern-not-found` draft |
| support-issue-pattern-capture/list-unanswered-questions | query | yes | G3 proposed | `pt.not-found.support-issue-pattern-not-found` draft; `pt.undecided.customer-details-in-competency-questions` draft |
| support-issue-pattern-capture/issue-suspected-catalog-error | command | yes | - | `pt.not-found.support-issue-pattern-not-found` draft |

### pt:tools/operations/support-launch-readiness-confirmation

File: `ontologies/product-team/tools/operations/support-launch-readiness-confirmation.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/support-launch-readiness-confirmation.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| support-launch-readiness-confirmation/record-support-readiness-checks | command | no | - | - |
| support-launch-readiness-confirmation/approve-support-launch-readiness | command | no | - | - |

### pt:tools/operations/support-performance-measurement

File: `ontologies/product-team/tools/operations/support-performance-measurement.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/support-performance-measurement.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| support-performance-measurement/record-satisfaction-response | command | yes | - | `pt.not-found.support-request-not-found` draft |
| support-performance-measurement/record-results | command | yes | G6 part proposed | `pt.not-ready.support-records-not-available` draft; `pt.undecided.customer-feedback-personal-data` draft; `pt.undecided.support-data-to-business-analytics-handover-not-agreed` draft |
| support-performance-measurement/list-results | query | no | - | `pt.not-found.support-performance-results-not-found` draft |
| support-performance-measurement/propose-improvement | command | yes | - | `pt.not-found.support-performance-results-not-found` draft; `pt.undecided.analysis-findings-handover-not-agreed` draft |

### pt:tools/operations/support-request-handling

File: `ontologies/product-team/tools/operations/support-request-handling.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/support-request-handling.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| support-request-handling/record-request | command | yes | - | `pt.undecided.privacy-request-routing-from-support` draft |
| support-request-handling/record-resolution | command | no | - | - |
| support-request-handling/hand-over-case | command | no | - | `pt.not-found.support-request-not-found` draft |
| support-request-handling/list-requests | query | yes | - | `pt.not-found.support-request-not-found` draft |

### pt:tools/operations/support-service-design

File: `ontologies/product-team/tools/operations/support-service-design.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/support-service-design.md`. Mode ai-assisted, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| support-service-design/propose-design | command | yes | - | `pt.undecided.support-escalation-alignment-with-sre-not-agreed` draft; `pt.undecided.support-service-design-content-undefined` draft; `pt.undecided.support-design-to-team-decision-handover-not-agreed` draft |
| support-service-design/record-agreed-design | command | yes | - | `pt.undecided.support-design-to-team-decision-handover-not-agreed` draft |
| support-service-design/read-design | query | no | - | `pt.not-found.support-service-design-not-found` draft |

### pt:tools/operations/user-guide-and-help-content-authoring

File: `ontologies/product-team/tools/operations/user-guide-and-help-content-authoring.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/user-guide-and-help-content-authoring.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| user-guide-and-help-content-authoring/propose-content | command | yes | G3 proposed | `pt.not-ready.help-content-need-not-stated` draft; `pt.undecided.publication-outside-the-team` draft; `pt.undecided.release-notice-to-education-not-agreed` draft |
| user-guide-and-help-content-authoring/approve-content | command | yes | P3 part proposed; G3 proposed; G4 proposed | `pt.declined.help-content-not-accepted` draft; `pt.undecided.help-content-accessibility-check` draft; `pt.undecided.help-content-disclosure-gate` draft |
| user-guide-and-help-content-authoring/notify-content-published | event | no | P3 part proposed | - |
| user-guide-and-help-content-authoring/read-content | query | no | G3 proposed | `pt.not-found.help-content-not-found` draft |
| user-guide-and-help-content-authoring/check-release-content-readiness | query | no | - | `pt.not-found.help-content-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/approved-knowledge-publishing/published-language-as-approved-knowledge | consumes | The published language, and that it has changed | pt:catalog/contract/catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge | pt:subdomain/catalog-stewardship-change-control | - |

