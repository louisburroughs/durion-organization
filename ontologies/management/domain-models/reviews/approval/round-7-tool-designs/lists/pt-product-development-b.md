# Round 7 review list: pt-product-development-b

16 tool designs of your own (76 operations); 0 events where you are the other side.

The pre-check columns were computed by script from the accepted contracts and error vocabularies: "Terms cited that are not decided" lists each precondition (P) or guarantee (G) number the operation cites that the contract marks *Proposed* (whole or in part) or no longer has; "Codes not accepted" lists each error code whose status is draft or retired, or that no vocabulary defines. "-" means none.

## Your own

### pt:tools/operations/plan-service-level-confirmation

File: `ontologies/product-team/tools/operations/plan-service-level-confirmation.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/plan-service-level-confirmation.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| plan-service-level-confirmation/propose-plan-service-level-confirmation | command | no | - | - |
| plan-service-level-confirmation/approve-plan-service-level-confirmation | command | no | - | `pt.not-found.plan-service-level-confirmation-not-found` draft |
| plan-service-level-confirmation/decline-plan-service-level-confirmation | command | no | - | `pt.not-found.plan-service-level-confirmation-not-found` draft |
| plan-service-level-confirmation/read-plan-service-level-confirmation | query | no | - | `pt.not-found.plan-service-level-confirmation-not-found` draft |

### pt:tools/operations/post-incident-review

File: `ontologies/product-team/tools/operations/post-incident-review.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/post-incident-review.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| post-incident-review/propose-review-findings | command | yes | G2 proposed | `pt.undecided.incidents-to-review` draft; `pt.undecided.personal-data-in-incident-record` draft |
| post-incident-review/record-review-findings | command | yes | P2 proposed; G2 proposed | `pt.not-ready.review-findings-not-agreed` draft; `pt.undecided.fix-commitment-decision` draft |
| post-incident-review/hand-over-committed-fixes | command | yes | P2 proposed | `pt.not-found.post-incident-review-not-found` draft; `pt.not-ready.review-findings-not-agreed` draft; `pt.undecided.emergency-lessons-handover-not-agreed` draft |
| post-incident-review/read-reviews | query | no | - | `pt.not-found.post-incident-review-not-found` draft |

### pt:tools/operations/product-design-system-upkeep

File: `ontologies/product-team/tools/operations/product-design-system-upkeep.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/product-design-system-upkeep.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| product-design-system-upkeep/check-design-system-consistency | query | no | G5 proposed | `pt.not-found.product-design-system-not-found` draft |
| product-design-system-upkeep/propose-design-system-change | command | yes | P3 proposed; G5 proposed | `pt.not-found.product-design-system-not-found` draft; `pt.undecided.binding-accessibility-requirements` draft |
| product-design-system-upkeep/approve-design-system-change | command | no | - | `pt.not-found.design-system-change-not-found` draft |
| product-design-system-upkeep/decline-design-system-change | command | no | - | `pt.not-found.design-system-change-not-found` draft |
| product-design-system-upkeep/read-product-design-system | query | no | - | `pt.not-found.product-design-system-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/component-maintenance-and-release/design-system-released | consumes | A released design system version | tech:catalog/contract/design-systems-ux-practices-to-product-design-ux-design-methods-systems | tech:subdomain/design-systems-ux-practices | - |

### pt:tools/operations/product-trade-classification

File: `ontologies/product-team/tools/operations/product-trade-classification.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/product-trade-classification.md`. Mode ai-led-human-approved, provider in-house, realization not_decided (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| product-trade-classification/propose-classification | command | yes | P1 part proposed; P4 proposed; G6 proposed | `pt.undecided.classification-guidance-not-published` draft; `pt.undecided.reclassification-triggers-not-defined` draft; `bss.undecided.trade-advice-handover-message` draft |
| product-trade-classification/approve-classification | command | yes | P3 proposed; G2 proposed; G6 proposed | `pt.not-ready.product-classification-not-approved` draft |
| product-trade-classification/decline-classification | command | no | G2 proposed | `pt.declined.product-classification-not-accepted` draft |
| product-trade-classification/hand-over-classification | command | yes | P3 proposed | `pt.not-ready.product-classification-not-approved` draft; `pt.undecided.classification-review-by-compliance` draft; `pt.undecided.classification-handback-not-agreed` draft |
| product-trade-classification/read-classification | query | yes | G2 proposed | `pt.not-found.product-classification-not-found` draft; `pt.not-ready.product-classification-not-approved` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/trade-compliance-programme/programme-version-published | consumes | That a new or changed version of the trade-compliance programme and its classification guidance has been published | mgmt:catalog/contract/compliance-to-product-engineering-trade-compliance-programme-and-classification | mgmt:subdomain/compliance | - |

### pt:tools/operations/production-ai-agent-oversight

File: `ontologies/product-team/tools/operations/production-ai-agent-oversight.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/production-ai-agent-oversight.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| production-ai-agent-oversight/propose-agent-control-change | command | yes | G2 proposed | `pt.undecided.agent-automatic-halt-rules` draft; `pt.undecided.approved-standards-not-written` draft |
| production-ai-agent-oversight/approve-agent-control-change | command | no | P1 proposed; G2 proposed | `pt.not-found.agent-control-change-not-found` draft |
| production-ai-agent-oversight/decline-agent-control-change | command | no | G2 proposed | `pt.not-found.agent-control-change-not-found` draft |
| production-ai-agent-oversight/dispose-agent-action-trail | command | yes | - | `pt.undecided.product-records-retention-period` draft; `bss.undecided.retention-schedule-handover-message` draft; `bss.undecided.disposal-evidence-from-holder` draft |
| production-ai-agent-oversight/issue-agent-risk-report | command | yes | - | `pt.undecided.agent-risk-report-content` draft |
| production-ai-agent-oversight/issue-periodic-agent-risk-input | command | yes | - | - |
| production-ai-agent-oversight/read-agent-action-trail | query | no | - | `pt.not-found.agent-action-trail-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/production-ai-agent-oversight/ai-agent-risk-reported | emits | The report of the agent's risk | pt:catalog/contract/sre-to-enterprise-risk-risk-from-own-ai-agents | mgmt:subdomain/enterprise-risk | - |
| tech:event/agent-action-observability/agent-observability-tooling-offered | consumes | Offered agent observability tooling | tech:catalog/contract/reliability-observability-practices-to-sre-observability-practices-tooling | tech:subdomain/reliability-observability-practices | - |

### pt:tools/operations/production-infrastructure-operation

File: `ontologies/product-team/tools/operations/production-infrastructure-operation.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/production-infrastructure-operation.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| production-infrastructure-operation/propose-production-change | command | no | - | - |
| production-infrastructure-operation/approve-production-change | command | yes | P2 proposed; G3 part proposed | `pt.not-found.production-change-not-found` draft; `pt.provider-unavailable.cloud-or-technology-provider-unavailable` draft; `pt.undecided.production-access-and-accounts-on-product-transfer` draft |
| production-infrastructure-operation/decline-production-change | command | no | G3 part proposed | `pt.not-found.production-change-not-found` draft |
| production-infrastructure-operation/request-production-access | command | yes | P2 proposed; P3 proposed; G3 part proposed; G4 proposed | `bss.undecided.access-policy-not-defined` draft; `pt.undecided.production-access-and-accounts-on-product-transfer` draft |
| production-infrastructure-operation/read-production-state | query | no | - | `pt.not-found.production-change-not-found` draft |

### pt:tools/operations/recovery-exercising

File: `ontologies/product-team/tools/operations/recovery-exercising.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/recovery-exercising.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| recovery-exercising/propose-recovery-result | command | yes | G4 part proposed | `pt.undecided.recovery-rehearsal-against-production` draft |
| recovery-exercising/approve-recovery-result | command | no | - | - |
| recovery-exercising/decline-recovery-result | command | no | - | `pt.declined.recovery-result-not-accepted` draft |
| recovery-exercising/read-recovery-results | query | no | - | `pt.not-found.recovery-result-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/recovery-exercising/recovery-results-reported | emits | The team's recovery results, as a report | pt:catalog/contract/sre-to-enterprise-risk-recovery-results | mgmt:subdomain/enterprise-risk | - |

### pt:tools/operations/release-deployment

File: `ontologies/product-team/tools/operations/release-deployment.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/release-deployment.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| release-deployment/check-release-ready | query | yes | - | `pt.not-found.release-not-found` draft; `pt.undecided.release-approval-not-defined` draft |
| release-deployment/publish-release-to-production | command | yes | P1 part proposed | `pt.provider-unavailable.cloud-or-technology-provider-unavailable` draft; `pt.undecided.failed-deployment-state` draft; `pt.undecided.mandatory-change-progress-handover` draft |
| release-deployment/notify-deployment | event | no | - | - |
| release-deployment/read-deployment-record | query | no | - | `pt.not-found.release-not-found` draft |

### pt:tools/operations/release-planning-and-rollback

File: `ontologies/product-team/tools/operations/release-planning-and-rollback.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/release-planning-and-rollback.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| release-planning-and-rollback/propose-release-plan | command | yes | G1 proposed | `pt.not-found.release-not-found` draft; `pt.undecided.release-approval-not-defined` draft |
| release-planning-and-rollback/approve-release-plan | command | yes | P2 proposed; G1 proposed | `pt.not-ready.release-risk-not-accepted` draft; `pt.not-found.release-plan-not-found` draft; `pt.undecided.release-approval-not-defined` draft |
| release-planning-and-rollback/decline-release-plan | command | no | G1 proposed | `pt.declined.release-plan-not-accepted` draft; `pt.not-found.release-plan-not-found` draft |
| release-planning-and-rollback/propose-roll-back | command | yes | - | `pt.not-found.release-not-found` draft; `pt.undecided.failed-deployment-state` draft |
| release-planning-and-rollback/approve-roll-back | command | no | - | `pt.provider-unavailable.cloud-or-technology-provider-unavailable` draft |
| release-planning-and-rollback/issue-release-notice | command | yes | P2 proposed | `pt.not-ready.release-risk-not-accepted` draft; `pt.undecided.release-notice-to-customers` draft; `pt.undecided.release-notice-handover-not-agreed` draft |
| release-planning-and-rollback/issue-periodic-delivery-risk-input | command | yes | - | - |
| release-planning-and-rollback/read-release-plans | query | no | G1 proposed | `pt.not-found.release-plan-not-found` draft |

### pt:tools/operations/reliability-monitoring

File: `ontologies/product-team/tools/operations/reliability-monitoring.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/reliability-monitoring.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| reliability-monitoring/record-reliability-measurement | command | yes | P2 part proposed; G1 part proposed | `pt.not-ready.operational-signals-not-available` draft; `pt.undecided.register-entry-content` draft; `pt.provider-unavailable.cloud-or-technology-provider-unavailable` draft |
| reliability-monitoring/record-detected-degradation | command | yes | - | `pt.not-ready.operational-signals-not-available` draft; `pt.provider-unavailable.cloud-or-technology-provider-unavailable` draft |
| reliability-monitoring/record-reliability-review | command | yes | G2 proposed | `pt.not-found.reliability-record-not-found` draft; `pt.undecided.reliability-report-against-promised-levels` draft |
| reliability-monitoring/read-reliability-record | query | no | G1 part proposed | `pt.not-found.reliability-record-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/customer-contract-register/promised-service-levels | consumes | The service levels promised to each customer | pt:catalog/contract/sales-customer-contracts-to-sre-service-levels-promised-to-each-customer | pt:subdomain/sales-customer-contracts | - |
| tech:event/monitoring-tooling-provision/monitoring-tooling-version-offered | consumes | An offered version of the monitoring tooling | tech:catalog/contract/reliability-observability-practices-to-sre-observability-practices-tooling | tech:subdomain/reliability-observability-practices | - |
| tech:event/observability-pattern-adoption/observability-practice-offered | consumes | An offered observability practice | tech:catalog/contract/reliability-observability-practices-to-sre-observability-practices-tooling | tech:subdomain/reliability-observability-practices | - |

### pt:tools/operations/sandbox-environment-provisioning

File: `ontologies/product-team/tools/operations/sandbox-environment-provisioning.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/sandbox-environment-provisioning.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| sandbox-environment-provisioning/publish-sandbox-template | command | yes | - | - |
| sandbox-environment-provisioning/issue-sandbox | command | yes | P1 proposed; P2 proposed; G1 proposed; G2 proposed | `pt.not-ready.sandbox-template-not-defined` draft; `pt.declined.sandbox-request-outside-limits` draft; `pt.undecided.sandbox-use-outside-the-team` draft; `pt.provider-unavailable.cloud-or-technology-provider-unavailable` draft |
| sandbox-environment-provisioning/dispose-sandbox | command | yes | - | `pt.not-found.sandbox-not-found` draft; `pt.undecided.sandbox-retirement-and-cost` draft; `pt.provider-unavailable.cloud-or-technology-provider-unavailable` draft |
| sandbox-environment-provisioning/hand-over-product-material | command | yes | G8 part proposed | `pt.not-ready.product-material-not-masked` draft; `pt.declined.product-material-outside-sandbox-copy-conditions` draft |
| sandbox-environment-provisioning/list-sandboxes | query | no | - | `pt.not-found.sandbox-not-found` draft |

### pt:tools/operations/secure-coding

File: `ontologies/product-team/tools/operations/secure-coding.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/secure-coding.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| secure-coding/propose-security-change | command | yes | - | `bss.undecided.security-test-findings-handover-message` draft; `pt.undecided.vulnerability-notice-handover-not-agreed` draft |
| secure-coding/check-security-change | query | yes | - | `pt.undecided.security-policy-content-not-recorded` draft; `pt.undecided.approved-standards-not-written` draft |
| secure-coding/approve-security-change | command | no | - | `pt.not-found.security-change-not-found` draft |
| secure-coding/decline-security-change | command | no | - | `pt.declined.security-change-not-accepted` draft; `pt.not-found.security-change-not-found` draft |
| secure-coding/read-security-changes | query | no | - | `pt.not-found.security-change-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/security-policy-and-standards/security-policy-published | consumes | That a security policy, or its revision, has been published | bss:catalog/contract/security-policy-risk-to-product-engineering-security-policies | bss:subdomain/security-policy-risk | - |
| bss:event/security-policy-and-standards/security-policy-retired | consumes | That a published security policy has been retired | bss:catalog/contract/security-policy-risk-to-product-engineering-security-policies | bss:subdomain/security-policy-risk | - |

### pt:tools/operations/shipped-component-inventory

File: `ontologies/product-team/tools/operations/shipped-component-inventory.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/shipped-component-inventory.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| shipped-component-inventory/record-shipped-components | command | yes | - | - |
| shipped-component-inventory/check-component-shipped | query | yes | - | - |
| shipped-component-inventory/read-shipped-component-inventory | query | no | - | - |

### pt:tools/operations/usability-testing

File: `ontologies/product-team/tools/operations/usability-testing.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/usability-testing.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| usability-testing/propose-usability-session-plan | command | yes | - | `pt.undecided.usability-participant-recruitment` draft |
| usability-testing/record-usability-findings | command | yes | - | `pt.undecided.research-participation-shortfall-or-withdrawal` draft |
| usability-testing/record-new-use-consent | command | yes | G8 part proposed | - |
| usability-testing/dispose-research-material | command | yes | - | `pt.not-ready.research-material-retention-period-not-passed` draft; `pt.declined.research-material-under-legal-hold` draft |
| usability-testing/read-usability-findings | query | no | - | `pt.not-found.usability-findings-not-found` draft |

### pt:tools/operations/user-experience-design

File: `ontologies/product-team/tools/operations/user-experience-design.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/user-experience-design.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| user-experience-design/propose-design | command | yes | - | `pt.undecided.discovery-findings-handover` draft |
| user-experience-design/record-feasibility-input | command | no | G4 proposed | - |
| user-experience-design/record-design | command | yes | G1 part proposed | - |
| user-experience-design/read-design | query | no | G1 part proposed | `pt.not-ready.design-not-recorded` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/design-method-guidance/design-method-offered | consumes | An offered design method | tech:catalog/contract/design-systems-ux-practices-to-product-design-ux-design-methods-systems | tech:subdomain/design-systems-ux-practices | - |

### pt:tools/operations/vendor-data-recovery

File: `ontologies/product-team/tools/operations/vendor-data-recovery.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/vendor-data-recovery.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| vendor-data-recovery/propose-vendor-data-recovery | command | yes | - | - |
| vendor-data-recovery/approve-vendor-data-recovery | command | yes | - | `pt.not-found.vendor-data-recovery-not-found` draft |
| vendor-data-recovery/decline-vendor-data-recovery | command | no | - | `pt.not-found.vendor-data-recovery-not-found` draft |
| vendor-data-recovery/read-vendor-data-recovery | query | no | - | `pt.not-found.vendor-data-recovery-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/team-vendor-exit-planning/vendor-exit-plan-approved | consumes | The decision to leave the vendor: the team vendor and the exit plan the Product Team agreed by consensus | pt:catalog/contract/purchasing-outside-services-to-devops-vendor-exit-plan | pt:subdomain/purchasing-outside-services | - |

