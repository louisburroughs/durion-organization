# Round 7 review list: mgmt-strategy-governance-a

24 tool designs of your own (101 operations); 78 events where you are the other side.

The pre-check columns were computed by script from the accepted contracts and error vocabularies: "Terms cited that are not decided" lists each precondition (P) or guarantee (G) number the operation cites that the contract marks *Proposed* (whole or in part) or no longer has; "Codes not accepted" lists each error code whose status is draft or retired, or that no vocabulary defines. "-" means none.

## Your own

### mgmt:tools/operations/above-limit-contract-signature

File: `ontologies/management/tools/operations/above-limit-contract-signature.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/above-limit-contract-signature.md`. Mode ai-led-human-approved, provider in-house, realization buy_and_extend (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| above-limit-contract-signature/propose-contract-review | command | yes | - | `bss.undecided.delegated-limit-values` draft; `mgmt.undecided.above-limit-review-criteria` draft |
| above-limit-contract-signature/approve-signature | command | yes | - | `mgmt.undecided.above-limit-signatory-not-named` draft; `mgmt.undecided.transaction-signatory-not-named` draft; `mgmt.withdrawn.counterparty-withdrew-before-signature` draft |
| above-limit-contract-signature/decline-signature | command | yes | - | `mgmt.declined.contract-returned-with-reasons` draft |
| above-limit-contract-signature/read-signature-decision | query | yes | - | `mgmt.not-found.signature-decision-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/signature-routing/contract-above-delegated-limit | consumes | The contract for signature | bss:catalog/contract/contract-support-to-governance-contracts-above-delegated-limits | bss:subdomain/contract-support | - |

### mgmt:tools/operations/above-limit-price-decision

File: `ontologies/management/tools/operations/above-limit-price-decision.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/above-limit-price-decision.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| above-limit-price-decision/propose-price-review | command | yes | - | - |
| above-limit-price-decision/approve-price-exception | command | no | - | - |
| above-limit-price-decision/decline-price-exception | command | no | - | `mgmt.declined.above-limit-price-not-approved` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/service-credit-and-refund-decisions/above-limit-credit-or-refund-requested | consumes | An above-limit credit or refund, for decision | pt:catalog/contract/customer-success-accounts-to-governance-above-limit-credit-or-refund | pt:subdomain/customer-success-accounts | - |
| mgmt:event/above-limit-price-decision/price-exception-decided | emits | Governance's answer on an above-limit credit or refund: approved as a recorded exception, or declined with reasons | pt:catalog/contract/customer-success-accounts-to-governance-above-limit-credit-or-refund | pt:subdomain/customer-success-accounts | - |
| mgmt:event/above-limit-price-decision/price-exception-decided | emits | Governance's answer on an above-limit credit or refund: approved as a recorded exception, or declined with reasons | pt:catalog/contract/customer-success-accounts-to-governance-above-limit-credit-or-refund | pt:subdomain/customer-success-accounts | - |

### mgmt:tools/operations/above-limit-purchase-decision

File: `ontologies/management/tools/operations/above-limit-purchase-decision.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/above-limit-purchase-decision.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| above-limit-purchase-decision/propose-purchase-review | command | yes | - | - |
| above-limit-purchase-decision/approve-purchase-exception | command | no | - | - |
| above-limit-purchase-decision/decline-purchase-exception | command | no | - | `mgmt.declined.above-limit-purchase-not-approved` draft |

### mgmt:tools/operations/board-membership-changes

File: `ontologies/management/tools/operations/board-membership-changes.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/board-membership-changes.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| board-membership-changes/read-board-change | query | no | - | `mgmt.not-found.board-change-not-found` draft |
| board-membership-changes/propose-board-change | command | yes | - | `mgmt.undecided.board-composition-rules-not-recorded` draft; `mgmt.undecided.nominee-conflict-of-interest-check` draft |
| board-membership-changes/approve-board-change | command | yes | P3 proposed; G3 part proposed | `mgmt.not-ready.board-change-papers-not-approved` draft |
| board-membership-changes/decline-board-change | command | no | - | `mgmt.declined.board-change-papers-not-approved` draft |

### mgmt:tools/operations/board-reporting

File: `ontologies/management/tools/operations/board-reporting.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/board-reporting.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| board-reporting/read-board-decision | query | yes | - | `mgmt.not-found.board-decision-not-found` draft; `mgmt.declined.board-approval-not-given` draft |
| board-reporting/propose-board-pack | command | yes | G2 proposed | `mgmt.undecided.board-pack-with-reporting-missing` draft |
| board-reporting/approve-board-pack | command | no | G2 proposed | `mgmt.declined.board-pack-not-approved` draft |
| board-reporting/issue-board-pack | command | yes | G2 proposed | `mgmt.not-ready.board-pack-not-approved` draft; `mgmt.undecided.board-pack-disclosure-gate` draft |
| board-reporting/record-board-decision | command | yes | - | `mgmt.declined.board-approval-not-given` draft |
| board-reporting/issue-shared-emergency-notice | command | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/risk-appetite-reporting/risk-appetite-reporting | consumes | The approved report of the aggregate risk position against the risk appetite | mgmt:catalog/contract/enterprise-risk-to-governance-risk-appetite-reporting | mgmt:subdomain/enterprise-risk | - |
| mgmt:event/board-reporting/successor-appointed | emits | The board's appointee as successor CEO or CTO, for the usual new-hire intake | mgmt:catalog/contract/governance-to-talent-acquisition-board-appointees | mgmt:subdomain/talent-acquisition | - |

### mgmt:tools/operations/brand-usage-rules

File: `ontologies/management/tools/operations/brand-usage-rules.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/brand-usage-rules.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| brand-usage-rules/record-brand-use-finding | command | yes | P1 proposed; G1 proposed; G2 proposed | `mgmt.not-found.brand-usage-rules-not-found` draft; `mgmt.undecided.corporate-and-product-brand-boundary` draft |
| brand-usage-rules/propose-usage-rules-change | command | yes | G5 proposed | - |
| brand-usage-rules/publish-usage-rules | command | yes | G5 proposed | `mgmt.declined.brand-usage-rules-change-declined` draft |
| brand-usage-rules/read-brand-usage-rules | query | yes | - | `mgmt.not-found.brand-usage-rules-not-found` draft |

### mgmt:tools/operations/business-model-development

File: `ontologies/management/tools/operations/business-model-development.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/business-model-development.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| business-model-development/propose-business-model-revision | command | yes | - | `mgmt.undecided.product-business-model-fit` draft |
| business-model-development/record-approved-business-model | command | no | - | - |
| business-model-development/read-business-model | query | yes | - | `mgmt.not-found.business-model-not-recorded` draft |

### mgmt:tools/operations/code-of-conduct-stewardship

File: `ontologies/management/tools/operations/code-of-conduct-stewardship.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/code-of-conduct-stewardship.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| code-of-conduct-stewardship/propose-code-change | command | yes | - | - |
| code-of-conduct-stewardship/publish-code | command | yes | - | `mgmt.undecided.code-of-conduct-changed-during-investigation` draft |
| code-of-conduct-stewardship/read-code | query | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/code-of-conduct-stewardship/code-in-force-for-investigations | emits | The code of conduct in force | mgmt:catalog/contract/governance-to-employment-separation-code-of-conduct | mgmt:subdomain/employment-separation | - |
| mgmt:event/code-of-conduct-stewardship/code-in-force-for-product-teams | emits | The code of conduct in force | mgmt:catalog/contract/governance-to-pt-consensus-decisions-escalation-code-of-conduct-and-conflict-of-interest-rule | pt:subdomain/consensus-decisions-escalation | - |
| mgmt:event/code-of-conduct-stewardship/code-in-force-for-business-support | emits | The code of conduct in force | mgmt:catalog/contract/governance-to-bss-consensus-decisions-escalation-code-of-conduct-and-conflict-of-interest-rule | bss:subdomain/consensus-decisions-escalation | - |
| mgmt:event/code-of-conduct-stewardship/code-in-force-for-technical-team | emits | The code of conduct in force | mgmt:catalog/contract/governance-to-tech-consensus-decisions-escalation-code-of-conduct-and-conflict-of-interest-rule | tech:subdomain/consensus-decisions-escalation | - |

### mgmt:tools/operations/company-benchmarking

File: `ontologies/management/tools/operations/company-benchmarking.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/company-benchmarking.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| company-benchmarking/read-benchmark-comparison | query | yes | - | `mgmt.not-found.benchmark-comparison-not-made` draft |
| company-benchmarking/propose-benchmark-comparison | command | yes | G4 proposed | `mgmt.undecided.benchmark-comparators-and-measures-not-defined` draft; `mgmt.undecided.benchmark-source-not-agreed` draft |
| company-benchmarking/approve-benchmark-comparison | command | no | G4 proposed | `mgmt.not-found.benchmark-comparison-not-made` draft |
| company-benchmarking/decline-benchmark-comparison | command | no | - | `mgmt.not-found.benchmark-comparison-not-made` draft; `mgmt.declined.benchmark-comparison-returned` draft |

### mgmt:tools/operations/conflict-of-interest-rule-setting

File: `ontologies/management/tools/operations/conflict-of-interest-rule-setting.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/conflict-of-interest-rule-setting.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| conflict-of-interest-rule-setting/propose-rule-change | command | yes | - | - |
| conflict-of-interest-rule-setting/publish-rule | command | yes | - | `mgmt.undecided.conflict-of-interest-rule-changed-mid-decision` draft |
| conflict-of-interest-rule-setting/read-rule | query | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/conflict-of-interest-rule-setting/rule-in-force-for-product-teams | emits | The conflict-of-interest rule in force | mgmt:catalog/contract/governance-to-pt-consensus-decisions-escalation-code-of-conduct-and-conflict-of-interest-rule | pt:subdomain/consensus-decisions-escalation | - |
| mgmt:event/conflict-of-interest-rule-setting/rule-in-force-for-business-support | emits | The conflict-of-interest rule in force | mgmt:catalog/contract/governance-to-bss-consensus-decisions-escalation-code-of-conduct-and-conflict-of-interest-rule | bss:subdomain/consensus-decisions-escalation | - |
| mgmt:event/conflict-of-interest-rule-setting/rule-in-force-for-technical-team | emits | The conflict-of-interest rule in force | mgmt:catalog/contract/governance-to-tech-consensus-decisions-escalation-code-of-conduct-and-conflict-of-interest-rule | tech:subdomain/consensus-decisions-escalation | - |

### mgmt:tools/operations/corporate-bonus-rule-setting

File: `ontologies/management/tools/operations/corporate-bonus-rule-setting.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/corporate-bonus-rule-setting.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| corporate-bonus-rule-setting/propose-bonus-rules | command | yes | - | - |
| corporate-bonus-rule-setting/record-decided-bonus-rules | command | no | - | - |
| corporate-bonus-rule-setting/read-bonus-rules | query | yes | - | - |

### mgmt:tools/operations/corporate-brand-stewardship

File: `ontologies/management/tools/operations/corporate-brand-stewardship.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/corporate-brand-stewardship.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| corporate-brand-stewardship/propose-brand-change | command | yes | G2 proposed | `mgmt.undecided.corporate-and-technical-design-system-relation` draft |
| corporate-brand-stewardship/approve-brand-change | command | yes | G2 proposed | - |
| corporate-brand-stewardship/decline-brand-change | command | yes | G5 part proposed | `mgmt.declined.brand-change-declined` draft |
| corporate-brand-stewardship/publish-brand | command | yes | G2 proposed | - |
| corporate-brand-stewardship/read-corporate-brand | query | no | - | `mgmt.not-found.corporate-brand-element-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/marketing-training-delivery/marketing-training-approved | consumes | Approved marketing training | bss:catalog/contract/marketing-methods-training-to-brand-corporate-communications-marketing-methods-training | bss:subdomain/marketing-methods-training | - |

### mgmt:tools/operations/corporate-communications

File: `ontologies/management/tools/operations/corporate-communications.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/corporate-communications.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| corporate-communications/propose-communication | command | yes | - | - |
| corporate-communications/approve-communication | command | yes | - | `mgmt.undecided.communication-approver-by-kind` draft |
| corporate-communications/decline-communication | command | yes | - | - |
| corporate-communications/publish-communication | command | yes | - | `mgmt.undecided.communication-channel-and-audience` draft |
| corporate-communications/list-communications | query | no | - | `mgmt.not-found.communication-not-found` draft |

### mgmt:tools/operations/corporate-performance-measurement

File: `ontologies/management/tools/operations/corporate-performance-measurement.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/corporate-performance-measurement.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| corporate-performance-measurement/propose-measure | command | yes | - | `mgmt.undecided.corporate-measures-not-chosen` draft; `mgmt.undecided.corporate-measure-and-common-metric-definition` draft |
| corporate-performance-measurement/approve-measure | command | yes | - | `mgmt.undecided.goal-changed-while-measured` draft |
| corporate-performance-measurement/record-measure-value | command | yes | P3 proposed; G2 proposed; G5 proposed | `mgmt.not-found.corporate-measure-not-defined` draft; `mgmt.not-ready.corporate-measure-source-missing` draft; `mgmt.undecided.open-period-figures-in-corporate-measures` draft |
| corporate-performance-measurement/read-measures | query | yes | G2 proposed; G5 proposed | `mgmt.not-found.corporate-measure-not-defined` draft; `mgmt.not-ready.corporate-measure-source-missing` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/goal-and-measure-setting-methods/goal-and-measure-method-approved | consumes | The goal and measure-setting method | bss:catalog/contract/business-analytics-methods-training-to-strategy-analytics-methods-training | bss:subdomain/business-analytics-methods-training | - |

### mgmt:tools/operations/corporate-records-keeping

File: `ontologies/management/tools/operations/corporate-records-keeping.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/corporate-records-keeping.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| corporate-records-keeping/propose-record-entry | command | yes | P1 proposed; G2 proposed | `mgmt.undecided.corporate-record-content-not-defined` draft |
| corporate-records-keeping/approve-record-entry | command | yes | P1 proposed; P3 proposed; G1 proposed; G2 proposed | - |
| corporate-records-keeping/decline-record-entry | command | no | G2 proposed | `mgmt.declined.corporate-record-entry-not-approved` draft |
| corporate-records-keeping/record-official-mail-item | command | yes | - | `mgmt.undecided.official-mail-destination-not-defined` draft |
| corporate-records-keeping/read-corporate-record | query | yes | G2 proposed | `mgmt.not-found.corporate-record-not-found` draft; `mgmt.not-ready.corporate-record-entry-not-approved` draft |

### mgmt:tools/operations/corporate-restructuring-and-transactions

File: `ontologies/management/tools/operations/corporate-restructuring-and-transactions.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/corporate-restructuring-and-transactions.md`. Mode ai-assisted, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| corporate-restructuring-and-transactions/read-corporate-transaction | query | yes | G3 proposed | `mgmt.not-found.corporate-transaction-not-found` draft |
| corporate-restructuring-and-transactions/propose-corporate-transaction-plan | command | yes | G3 proposed | - |
| corporate-restructuring-and-transactions/record-corporate-transaction-decision | command | yes | G3 proposed | - |
| corporate-restructuring-and-transactions/issue-departure-signal | command | yes | - | `mgmt.undecided.departure-signal-not-agreed` draft |
| corporate-restructuring-and-transactions/record-corporate-transaction-outcome | command | yes | P5 part proposed | `mgmt.undecided.transaction-signatory-not-named` draft |

### mgmt:tools/operations/delegated-limit-setting

File: `ontologies/management/tools/operations/delegated-limit-setting.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/delegated-limit-setting.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| delegated-limit-setting/propose-limits | command | yes | - | - |
| delegated-limit-setting/record-decided-limits | command | yes | - | `mgmt.undecided.delegated-limit-change-effect` draft |
| delegated-limit-setting/read-limits | query | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/delegated-limit-setting/limits-set | emits | The delegated limits in force, as set | mgmt:catalog/contract/governance-to-service-catalog-service-levels-delegated-limits | bss:subdomain/service-catalog-service-levels | - |

### mgmt:tools/operations/disclosure-policy

File: `ontologies/management/tools/operations/disclosure-policy.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/disclosure-policy.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| disclosure-policy/propose-policy-change | command | yes | - | - |
| disclosure-policy/publish-policy | command | yes | - | `mgmt.undecided.disclosure-policy-changed-while-relied-on` draft |
| disclosure-policy/read-policy | query | yes | - | - |
| disclosure-policy/check-material | query | yes | G6 proposed | `mgmt.undecided.disclosure-gate-scope` draft |
| disclosure-policy/record-check-outcome | command | yes | G6 proposed | `mgmt.undecided.material-left-without-passing-gate` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/disclosure-policy/disclosure-policy-in-force | emits | The disclosure policy in force | mgmt:catalog/contract/governance-to-existing-investor-relations-disclosure-policy | mgmt:subdomain/existing-investor-relations | - |

### mgmt:tools/operations/emergency-communications-coordination

File: `ontologies/management/tools/operations/emergency-communications-coordination.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/emergency-communications-coordination.md`. Mode ai-assisted, provider in-house, realization buy_and_extend (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| emergency-communications-coordination/propose-emergency-messages | command | yes | G3 part proposed | `mgmt.undecided.emergency-message-inputs-link-not-agreed` draft |
| emergency-communications-coordination/approve-emergency-message | command | yes | G3 part proposed | `mgmt.undecided.communication-approver-by-kind` draft |
| emergency-communications-coordination/decline-emergency-message | command | yes | G3 part proposed | `mgmt.undecided.communication-approver-by-kind` draft |
| emergency-communications-coordination/publish-emergency-message | command | yes | G3 part proposed | `mgmt.undecided.communication-correction-or-withdrawal` draft |
| emergency-communications-coordination/read-emergency-message-record | query | yes | - | `mgmt.not-found.emergency-message-record-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/emergency-communications-coordination/emergency-message-approved | emits | The approved outside message | mgmt:catalog/contract/brand-corporate-communications-to-customer-support-emergency-messages | pt:subdomain/customer-support | - |
| mgmt:event/emergency-declaration-and-coordination/emergency-declared-for-communications | consumes | That an emergency is declared | mgmt:catalog/contract/enterprise-risk-to-brand-corporate-communications-declared-emergencies | mgmt:subdomain/enterprise-risk | - |

### mgmt:tools/operations/escalated-deadlock-resolution

File: `ontologies/management/tools/operations/escalated-deadlock-resolution.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/escalated-deadlock-resolution.md`. Mode human-only, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| escalated-deadlock-resolution/read-escalated-decision | query | yes | - | - |
| escalated-deadlock-resolution/record-steps-already-taken | command | no | - | - |
| escalated-deadlock-resolution/record-resolution | command | no | G5 part proposed | - |
| escalated-deadlock-resolution/hand-over-outcome | command | yes | G5 part proposed | - |
| escalated-deadlock-resolution/issue-stall-notice | command | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/escalated-deadlock-resolution/management-decision-returned | emits | The Management Team's decision on a team's escalated matter, and whether it binds or, on a hiring decision, is input only | pt:catalog/contract/consensus-decisions-escalation-to-governance-escalations | pt:subdomain/consensus-decisions-escalation | - |
| mgmt:event/escalated-deadlock-resolution/management-decision-returned | emits | The Management Team's decision on a team's escalated matter, and whether it binds or, on a hiring decision, is input only | bss:catalog/contract/consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated | bss:subdomain/consensus-decisions-escalation | - |
| mgmt:event/escalated-deadlock-resolution/management-decision-returned | emits | The Management Team's decision on a team's escalated matter, and whether it binds or, on a hiring decision, is input only | tech:catalog/contract/consensus-decisions-escalation-to-governance-hiring-decisions-escalated | tech:subdomain/consensus-decisions-escalation | - |
| mgmt:event/escalated-deadlock-resolution/board-answer-returned | emits | The board's answer on a team's matter the Management Team could not agree, and whether it binds or, on a hiring decision, is input only | pt:catalog/contract/consensus-decisions-escalation-to-governance-escalations | pt:subdomain/consensus-decisions-escalation | - |
| mgmt:event/escalated-deadlock-resolution/board-answer-returned | emits | The board's answer on a team's matter the Management Team could not agree, and whether it binds or, on a hiring decision, is input only | bss:catalog/contract/consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated | bss:subdomain/consensus-decisions-escalation | - |
| mgmt:event/escalated-deadlock-resolution/board-answer-returned | emits | The board's answer on a team's matter the Management Team could not agree, and whether it binds or, on a hiring decision, is input only | tech:catalog/contract/consensus-decisions-escalation-to-governance-hiring-decisions-escalated | tech:subdomain/consensus-decisions-escalation | - |
| mgmt:event/escalated-deadlock-resolution/escalation-stalled | emits | Only that a team's escalated matter has stalled and which step it is at | pt:catalog/contract/consensus-decisions-escalation-to-governance-escalations | pt:subdomain/consensus-decisions-escalation | - |
| mgmt:event/escalated-deadlock-resolution/escalation-stalled | emits | Only that a team's escalated matter has stalled and which step it is at | bss:catalog/contract/consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated | bss:subdomain/consensus-decisions-escalation | - |
| mgmt:event/escalated-deadlock-resolution/escalation-stalled | emits | Only that a team's escalated matter has stalled and which step it is at | tech:catalog/contract/consensus-decisions-escalation-to-governance-hiring-decisions-escalated | tech:subdomain/consensus-decisions-escalation | - |
| mgmt:event/escalated-deadlock-resolution/management-decision-returned | emits | The Management Team's decision on a team's escalated matter, and whether it binds or, on a hiring decision, is input only | bss:catalog/contract/consensus-decisions-escalation-to-governance-escalated-matters | bss:subdomain/consensus-decisions-escalation | - |
| mgmt:event/escalated-deadlock-resolution/management-decision-returned | emits | The Management Team's decision on a team's escalated matter, and whether it binds or, on a hiring decision, is input only | tech:catalog/contract/consensus-decisions-escalation-to-governance-escalated-matters | tech:subdomain/consensus-decisions-escalation | - |
| mgmt:event/escalated-deadlock-resolution/board-answer-returned | emits | The board's answer on a team's matter the Management Team could not agree, and whether it binds or, on a hiring decision, is input only | bss:catalog/contract/consensus-decisions-escalation-to-governance-escalated-matters | bss:subdomain/consensus-decisions-escalation | - |
| mgmt:event/escalated-deadlock-resolution/board-answer-returned | emits | The board's answer on a team's matter the Management Team could not agree, and whether it binds or, on a hiring decision, is input only | tech:catalog/contract/consensus-decisions-escalation-to-governance-escalated-matters | tech:subdomain/consensus-decisions-escalation | - |
| mgmt:event/escalated-deadlock-resolution/escalation-stalled | emits | Only that a team's escalated matter has stalled and which step it is at | bss:catalog/contract/consensus-decisions-escalation-to-governance-escalated-matters | bss:subdomain/consensus-decisions-escalation | - |
| mgmt:event/escalated-deadlock-resolution/escalation-stalled | emits | Only that a team's escalated matter has stalled and which step it is at | tech:catalog/contract/consensus-decisions-escalation-to-governance-escalated-matters | tech:subdomain/consensus-decisions-escalation | - |
| pt:event/deadlock-escalation/issue-escalated | consumes | That a Product Team has an issue it cannot resolve by consensus, what the issue is and which steps have been taken | pt:catalog/contract/consensus-decisions-escalation-to-governance-escalations | pt:subdomain/consensus-decisions-escalation | - |
| tech:event/escalation-to-management/hiring-decision-escalated | consumes | Hiring decisions the Technical Team escalated when consensus is still not reached after facilitation | tech:catalog/contract/consensus-decisions-escalation-to-governance-hiring-decisions-escalated | tech:subdomain/consensus-decisions-escalation | - |
| bss:event/escalation-to-management-team/own-hiring-decision-escalated | consumes | Business Support's own hiring decisions escalated when consensus is still not reached after facilitation | bss:catalog/contract/consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated | bss:subdomain/consensus-decisions-escalation | - |
| tech:event/escalation-to-management/matter-escalated | consumes | A matter other than a hiring decision that the Technical Team still cannot agree after Business Support's facilitation | tech:catalog/contract/consensus-decisions-escalation-to-governance-escalated-matters | tech:subdomain/consensus-decisions-escalation | - |
| pt:event/deadlock-escalation/escalation-withdrawn | consumes | That the Product Team reached consensus itself after escalating, and when; nothing else | pt:catalog/contract/consensus-decisions-escalation-to-governance-escalations | pt:subdomain/consensus-decisions-escalation | - |
| tech:event/escalation-to-management/escalation-withdrawn | consumes | That the Technical Team's escalated matter is settled in the team, and when; nothing more | tech:catalog/contract/consensus-decisions-escalation-to-governance-escalated-matters | tech:subdomain/consensus-decisions-escalation | - |

### mgmt:tools/operations/executive-decision-list

File: `ontologies/management/tools/operations/executive-decision-list.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/executive-decision-list.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| executive-decision-list/check-matter | query | yes | - | `mgmt.undecided.listed-decider-party-to-matter` draft |
| executive-decision-list/read-list | query | yes | - | - |
| executive-decision-list/propose-list-change | command | yes | - | - |
| executive-decision-list/approve-list-change | command | no | G5 proposed | - |
| executive-decision-list/decline-list-change | command | no | - | `mgmt.declined.executive-decision-list-change-not-approved` draft |

### mgmt:tools/operations/industry-and-analyst-relations

File: `ontologies/management/tools/operations/industry-and-analyst-relations.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/industry-and-analyst-relations.md`. Mode human-only, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| industry-and-analyst-relations/record-relationship | command | yes | G3 part proposed | `mgmt.undecided.industry-group-participation-decision` draft |
| industry-and-analyst-relations/propose-briefing | command | no | G3 part proposed | - |
| industry-and-analyst-relations/publish-briefing | command | yes | G3 part proposed | `mgmt.undecided.analyst-briefing-link-not-agreed` draft; `mgmt.undecided.communication-correction-or-withdrawal` draft |
| industry-and-analyst-relations/withdraw-briefing | command | no | - | - |
| industry-and-analyst-relations/record-market-intelligence | command | yes | - | `mgmt.undecided.market-material-licence-terms` draft |
| industry-and-analyst-relations/list-relationships | query | yes | - | `mgmt.not-found.industry-relationship-not-found` draft |

### mgmt:tools/operations/internal-capability-assessment

File: `ontologies/management/tools/operations/internal-capability-assessment.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/internal-capability-assessment.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| internal-capability-assessment/read-capability-assessment | query | yes | - | `mgmt.not-found.capability-assessment-not-made` draft |
| internal-capability-assessment/propose-capability-assessment | command | yes | - | `mgmt.undecided.capability-assessment-source-missing` draft; `mgmt.undecided.capability-assessment-source-not-agreed` draft; `mgmt.undecided.capability-assessment-content-not-defined` draft |
| internal-capability-assessment/approve-capability-assessment | command | yes | - | `mgmt.not-found.capability-assessment-not-made` draft; `mgmt.undecided.capability-assessment-source-missing` draft |
| internal-capability-assessment/decline-capability-assessment | command | no | - | `mgmt.not-found.capability-assessment-not-made` draft |

### mgmt:tools/operations/internal-corporate-announcements

File: `ontologies/management/tools/operations/internal-corporate-announcements.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/internal-corporate-announcements.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| internal-corporate-announcements/propose-announcement | command | yes | P1 proposed; G3 proposed | `mgmt.not-ready.decision-to-announce-not-recorded` draft; `mgmt.undecided.announcement-source-of-record` draft; `mgmt.undecided.announcement-personal-or-restricted-content` draft |
| internal-corporate-announcements/approve-announcement | command | yes | P1 proposed; G3 proposed | `mgmt.undecided.announcement-personal-or-restricted-content` draft; `mgmt.undecided.announcement-audience-and-channel` draft |
| internal-corporate-announcements/decline-announcement | command | yes | - | `mgmt.declined.announcement-not-approved` draft |
| internal-corporate-announcements/list-announcements | query | yes | - | - |

## Other side (flag only what misstates your side)

| Event | Direction (for the home file) | Fact | Contract between domains | Home file | Home agent |
|---|---|---|---|---|---|
| mgmt:event/capital-allocation/funding-envelopes-set | emits | The funding envelope for the portfolio: the capital available for ventures and any conditions on its use (C-08) | mgmt:catalog/contract/capital-planning-to-product-portfolio-management-funding-envelopes | ontologies/management/tools/operations/capital-allocation.yaml | mgmt-finance-investor-relations |
| mgmt:event/capital-allocation/funding-request-part-given | emits | Capital planning's part in the answer on a team's funding request | mgmt:catalog/contract/capital-planning-to-product-portfolio-management-funding-envelopes | ontologies/management/tools/operations/capital-allocation.yaml | mgmt-finance-investor-relations |
| mgmt:event/investment-case-management/investment-case-sent | consumes | The investment case for a product and its Product Team | mgmt:catalog/contract/product-portfolio-management-to-capital-planning-investment-cases | ontologies/management/tools/operations/capital-allocation.yaml | mgmt-finance-investor-relations |
| mgmt:event/strategic-theme-setting/strategic-priorities-published | consumes | The strategic priorities | mgmt:catalog/contract/strategy-to-capital-planning-strategic-priorities | ontologies/management/tools/operations/capital-allocation.yaml | mgmt-finance-investor-relations |
| mgmt:event/code-of-conduct-stewardship/code-in-force-for-investigations | consumes | The code of conduct in force | mgmt:catalog/contract/governance-to-employment-separation-code-of-conduct | ontologies/management/tools/operations/complaint-investigation.yaml | mgmt-human-resources |
| mgmt:event/management-member-complaint-intake/complaint-about-a-management-team-member | consumes | A complaint about a Management Team member below C-level, for investigation | mgmt:catalog/contract/governance-to-employment-separation-complaints-about-management-team-members | ontologies/management/tools/operations/complaint-investigation.yaml | mgmt-human-resources |
| mgmt:event/due-diligence-support/counterparty-financial-findings-handed-over | emits | Financial diligence findings on the counterparty | mgmt:catalog/contract/new-investor-relations-to-strategy-due-diligence-findings-and-answers | ontologies/management/tools/operations/due-diligence-support.yaml | mgmt-finance-investor-relations |
| mgmt:event/due-diligence-support/counterparty-answer-released | emits | The answer released, for the counterparty | mgmt:catalog/contract/new-investor-relations-to-strategy-due-diligence-findings-and-answers | ontologies/management/tools/operations/due-diligence-support.yaml | mgmt-finance-investor-relations |
| mgmt:event/emergency-declaration-and-coordination/emergency-declared-for-communications | emits | That an emergency is declared | mgmt:catalog/contract/enterprise-risk-to-brand-corporate-communications-declared-emergencies | ontologies/management/tools/operations/emergency-declaration-and-coordination.yaml | mgmt-risk-compliance |
| mgmt:event/team-failure-determination/product-and-delivery-risk-passed | consumes | The product and delivery risk | mgmt:catalog/contract/product-portfolio-management-to-enterprise-risk-product-and-delivery-risk | ontologies/management/tools/operations/enterprise-risk-register.yaml | mgmt-risk-compliance |
| mgmt:event/new-venture-authorization/venture-envelope-set | consumes | The venture envelope set at authorization (amount, time box, milestones) | mgmt:catalog/contract/product-portfolio-management-to-accounting-financial-reporting-venture-envelope | ontologies/management/tools/operations/funding-envelope-accounting.yaml | mgmt-finance-investor-relations |
| mgmt:event/investor-feedback-handling/investor-feedback | emits | Investor feedback | mgmt:catalog/contract/existing-investor-relations-to-strategy-investor-feedback | ontologies/management/tools/operations/investor-feedback-handling.yaml | mgmt-finance-investor-relations |
| mgmt:event/disclosure-policy/disclosure-policy-in-force | consumes | The disclosure policy in force | mgmt:catalog/contract/governance-to-existing-investor-relations-disclosure-policy | ontologies/management/tools/operations/investor-reporting.yaml | mgmt-finance-investor-relations |
| mgmt:event/tmlu-procedure-stewardship/tmlu-procedures-in-force | consumes | The TMLU procedures in force and their changes | mgmt:catalog/contract/governance-to-responsibilities-tmlus-tmlu-procedures | ontologies/management/tools/operations/member-tmlu-agreement.yaml | mgmt-team-management |
| mgmt:event/tmlu-procedure-stewardship/tmlu-procedures-in-force | consumes | The version of the TMLU procedures in force when the negotiation opened | mgmt:catalog/contract/governance-to-responsibilities-tmlus-tmlu-procedures | ontologies/management/tools/operations/member-tmlu-agreement.yaml | mgmt-team-management |
| mgmt:event/board-reporting/successor-appointed | consumes | The board's appointee as successor CEO or CTO, for the usual new-hire intake | mgmt:catalog/contract/governance-to-talent-acquisition-board-appointees | ontologies/management/tools/operations/new-hire-intake.yaml | mgmt-human-resources |
| mgmt:event/risk-appetite-reporting/risk-appetite-reporting | emits | The approved report of the aggregate risk position against the risk appetite | mgmt:catalog/contract/enterprise-risk-to-governance-risk-appetite-reporting | ontologies/management/tools/operations/risk-appetite-reporting.yaml | mgmt-risk-compliance |
| mgmt:event/tmlu-procedure-stewardship/original-tmlu-supplied | consumes | The original TMLU, supplied to the case | mgmt:catalog/contract/governance-to-employment-separation-original-tmlus | ontologies/management/tools/operations/termination-decision.yaml | mgmt-human-resources |
| mgmt:event/signing-authority-register/signing-authority-changed | consumes | That the signing authority or the bank mandate has changed | mgmt:catalog/contract/governance-to-capital-planning-signing-authority-and-the-bank-mandate | ontologies/management/tools/operations/treasury-controls-administration.yaml | mgmt-finance-investor-relations |
| mgmt:event/venture-establishment/team-capacity-needs-stated | consumes | Team capacity needs | mgmt:catalog/contract/product-portfolio-management-to-talent-acquisition-team-capacity-needs | ontologies/management/tools/operations/workforce-planning.yaml | mgmt-human-resources |
| bss:event/analytics-method-library/analytics-method-published | emits | Published analytics method | bss:catalog/contract/business-analytics-methods-training-to-strategy-analytics-methods-training | ontologies/business-support/tools/operations/analytics-method-library.yaml | bss-marketing-analytics-enablement |
| mgmt:event/code-of-conduct-stewardship/code-in-force-for-business-support | consumes | The code of conduct in force | mgmt:catalog/contract/governance-to-bss-consensus-decisions-escalation-code-of-conduct-and-conflict-of-interest-rule | ontologies/business-support/tools/operations/consensus-decision-making.yaml | bss-team-management |
| mgmt:event/conflict-of-interest-rule-setting/rule-in-force-for-business-support | consumes | The conflict-of-interest rule in force | mgmt:catalog/contract/governance-to-bss-consensus-decisions-escalation-code-of-conduct-and-conflict-of-interest-rule | ontologies/business-support/tools/operations/consensus-decision-making.yaml | bss-team-management |
| mgmt:event/delegated-limit-setting/limits-set | consumes | The delegated limits in force, as set | mgmt:catalog/contract/governance-to-service-catalog-service-levels-delegated-limits | ontologies/business-support/tools/operations/delegated-limits-publication.yaml | bss-service-management |
| bss:event/escalation-process-history/steps-already-taken | emits | The steps already taken on an escalated issue, never what was said | bss:catalog/contract/consensus-facilitation-escalation-support-to-governance-escalation-steps-already-taken | ontologies/business-support/tools/operations/escalation-process-history.yaml | bss-coaching-advice |
| bss:event/escalation-to-management-team/own-hiring-decision-escalated | emits | Business Support's own hiring decisions escalated when consensus is still not reached after facilitation | bss:catalog/contract/consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated | ontologies/business-support/tools/operations/escalation-to-management-team.yaml | bss-team-management |
| bss:event/escalation-to-management-team/matter-escalated | emits | A matter of the Business Support Team other than a hiring decision (a first TMLU not agreed included) that it cannot resolve by consensus after facilitation, what it is and which steps have been taken | bss:catalog/contract/consensus-decisions-escalation-to-governance-escalated-matters | ontologies/business-support/tools/operations/escalation-to-management-team.yaml | bss-team-management |
| mgmt:event/escalated-deadlock-resolution/management-decision-returned | consumes | The Management Team's decision on an escalated matter, saying whether it binds or, on a hiring decision, is input only | bss:catalog/contract/consensus-decisions-escalation-to-governance-escalated-matters | ontologies/business-support/tools/operations/escalation-to-management-team.yaml | bss-team-management |
| mgmt:event/escalated-deadlock-resolution/management-decision-returned | consumes | The Management Team's decision on an escalated matter, saying whether it binds or, on a hiring decision, is input only | bss:catalog/contract/consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated | ontologies/business-support/tools/operations/escalation-to-management-team.yaml | bss-team-management |
| mgmt:event/escalated-deadlock-resolution/board-answer-returned | consumes | The board of directors' answer on a matter the Management Team could not agree and referred | bss:catalog/contract/consensus-decisions-escalation-to-governance-escalated-matters | ontologies/business-support/tools/operations/escalation-to-management-team.yaml | bss-team-management |
| mgmt:event/escalated-deadlock-resolution/board-answer-returned | consumes | The board of directors' answer on a matter the Management Team could not agree and referred | bss:catalog/contract/consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated | ontologies/business-support/tools/operations/escalation-to-management-team.yaml | bss-team-management |
| mgmt:event/escalated-deadlock-resolution/escalation-stalled | consumes | That the Management Team has not decided an escalated matter, and at which step | bss:catalog/contract/consensus-decisions-escalation-to-governance-escalated-matters | ontologies/business-support/tools/operations/escalation-to-management-team.yaml | bss-team-management |
| mgmt:event/escalated-deadlock-resolution/escalation-stalled | consumes | That the Management Team has not decided an escalated matter, and at which step | bss:catalog/contract/consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated | ontologies/business-support/tools/operations/escalation-to-management-team.yaml | bss-team-management |
| bss:event/goal-and-measure-setting-methods/goal-and-measure-method-approved | emits | The goal and measure-setting method | bss:catalog/contract/business-analytics-methods-training-to-strategy-analytics-methods-training | ontologies/business-support/tools/operations/goal-and-measure-setting-methods.yaml | bss-marketing-analytics-enablement |
| bss:event/ip-assignment-preparation/prepared-ip-assignment-for-approval | emits | The prepared IP assignment | bss:catalog/contract/intellectual-property-support-to-product-portfolio-management-ip-assignments-for-approval | ontologies/business-support/tools/operations/ip-assignment-preparation.yaml | bss-legal |
| mgmt:event/ip-ownership-and-assignment-approval/ip-assignment-decided | consumes | The decision on the assignment: approved, or declined with its reason | bss:catalog/contract/intellectual-property-support-to-product-portfolio-management-ip-assignments-for-approval | ontologies/business-support/tools/operations/ip-assignment-preparation.yaml | bss-legal |
| bss:event/ip-registration-preparation/prepared-ip-registration-for-approval | emits | The prepared IP registration application | bss:catalog/contract/intellectual-property-support-to-product-portfolio-management-ip-assignments-for-approval | ontologies/business-support/tools/operations/ip-registration-preparation.yaml | bss-legal |
| mgmt:event/ip-ownership-and-assignment-approval/ip-registration-decided | consumes | The decision on the registration: approved, or declined with its reason | bss:catalog/contract/intellectual-property-support-to-product-portfolio-management-ip-assignments-for-approval | ontologies/business-support/tools/operations/ip-registration-preparation.yaml | bss-legal |
| bss:event/marketing-training-delivery/marketing-training-approved | emits | Approved marketing training | bss:catalog/contract/marketing-methods-training-to-brand-corporate-communications-marketing-methods-training | ontologies/business-support/tools/operations/marketing-training-delivery.yaml | bss-marketing-analytics-enablement |
| bss:event/signature-routing/contract-above-delegated-limit | emits | The contract for signature | bss:catalog/contract/contract-support-to-governance-contracts-above-delegated-limits | ontologies/business-support/tools/operations/signature-routing.yaml | bss-legal |
| mgmt:event/tmlu-procedure-stewardship/tmlu-procedures-in-force | consumes | The TMLU procedures in force and their changes | mgmt:catalog/contract/governance-to-bss-responsibilities-tmlus-tmlu-procedures | ontologies/business-support/tools/operations/tmlu-negotiation.yaml | bss-team-management |
| mgmt:event/code-of-conduct-stewardship/code-in-force-for-technical-team | consumes | The code of conduct in force | mgmt:catalog/contract/governance-to-tech-consensus-decisions-escalation-code-of-conduct-and-conflict-of-interest-rule | ontologies/technical/tools/operations/conduct-and-conflict-of-interest-application.yaml | tech-team-management |
| mgmt:event/conflict-of-interest-rule-setting/rule-in-force-for-technical-team | consumes | The conflict-of-interest rule in force | mgmt:catalog/contract/governance-to-tech-consensus-decisions-escalation-code-of-conduct-and-conflict-of-interest-rule | ontologies/technical/tools/operations/conduct-and-conflict-of-interest-application.yaml | tech-team-management |
| tech:event/escalation-to-management/hiring-decision-escalated | emits | Hiring decisions escalated when consensus is still not reached after facilitation | tech:catalog/contract/consensus-decisions-escalation-to-governance-hiring-decisions-escalated | ontologies/technical/tools/operations/escalation-to-management.yaml | tech-team-management |
| tech:event/escalation-to-management/matter-escalated | emits | A matter other than a hiring decision that the team still cannot agree after Business Support's facilitation | tech:catalog/contract/consensus-decisions-escalation-to-governance-escalated-matters | ontologies/technical/tools/operations/escalation-to-management.yaml | tech-team-management |
| tech:event/escalation-to-management/escalation-withdrawn | emits | That the escalated matter is settled in the team, and when; nothing more | tech:catalog/contract/consensus-decisions-escalation-to-governance-escalated-matters | ontologies/technical/tools/operations/escalation-to-management.yaml | tech-team-management |
| mgmt:event/escalated-deadlock-resolution/management-decision-returned | consumes | The Management Team's decision on the escalated matter, saying whether it was a hiring decision (input) or not (binding) | tech:catalog/contract/consensus-decisions-escalation-to-governance-escalated-matters | ontologies/technical/tools/operations/escalation-to-management.yaml | tech-team-management |
| mgmt:event/escalated-deadlock-resolution/escalation-stalled | consumes | That the escalated matter has stalled, and which step it is at | tech:catalog/contract/consensus-decisions-escalation-to-governance-escalated-matters | ontologies/technical/tools/operations/escalation-to-management.yaml | tech-team-management |
| mgmt:event/escalated-deadlock-resolution/board-answer-returned | consumes | The board of directors' answer on the team's matter, given on the Management Team's referral | tech:catalog/contract/consensus-decisions-escalation-to-governance-escalated-matters | ontologies/technical/tools/operations/escalation-to-management.yaml | tech-team-management |
| mgmt:event/escalated-deadlock-resolution/management-decision-returned | consumes | The Management Team's input on an escalated hiring decision (K-03), which goes back to the team's own consensus | tech:catalog/contract/consensus-decisions-escalation-to-governance-hiring-decisions-escalated | ontologies/technical/tools/operations/escalation-to-management.yaml | tech-team-management |
| mgmt:event/escalated-deadlock-resolution/escalation-stalled | consumes | That the escalated hiring decision has stalled, and which step it is at | tech:catalog/contract/consensus-decisions-escalation-to-governance-hiring-decisions-escalated | ontologies/technical/tools/operations/escalation-to-management.yaml | tech-team-management |
| mgmt:event/escalated-deadlock-resolution/board-answer-returned | consumes | The board of directors' answer on the escalated hiring decision, given on the Management Team's referral; input too | tech:catalog/contract/consensus-decisions-escalation-to-governance-hiring-decisions-escalated | ontologies/technical/tools/operations/escalation-to-management.yaml | tech-team-management |
| tech:event/research-partnership-coordination/partnership-agreement-requested | emits | Request for the Management Team's agreement to a research partnership | tech:catalog/contract/technology-research-experiments-to-strategy-research-partnership-agreement | ontologies/technical/tools/operations/research-partnership-coordination.yaml | tech-experimentation-innovation |
| mgmt:event/strategic-partnership-planning/research-partnership-decided | consumes | The Management Team's agreement to the partnership | tech:catalog/contract/technology-research-experiments-to-strategy-research-partnership-agreement | ontologies/technical/tools/operations/research-partnership-coordination.yaml | tech-experimentation-innovation |
| tech:event/tmlu-record-keeping/tmlu-original-handed-over | emits | The original of the member's TMLU, handed over when a termination case concerning the member has started; the team keeps a marked copy | tech:catalog/contract/responsibilities-tmlus-to-governance-original-tmlu | ontologies/technical/tools/operations/tmlu-record-keeping.yaml | tech-team-management |
| tech:event/transfer-candidate-availability/members-available-for-forming-or-rebuilding | emits | Members available, for forming or rebuilding a team | tech:catalog/contract/advancement-transfer-pathways-to-product-portfolio-management-members-available-for-forming-or-rebuilding | ontologies/technical/tools/operations/transfer-candidate-availability.yaml | tech-talent-development |
| pt:event/budget-tracking-and-variance/extra-funding-requested | emits | A running team's funding request: the stated need, its cost and the shortfall against the agreed budget (Finance 9; pt-055; pt2-027) | pt:catalog/contract/team-budget-pl-to-product-portfolio-management-funding-requests | ontologies/product-team/tools/operations/budget-tracking-and-variance.yaml | pt-finance |
| mgmt:event/investment-case-management/funding-request-decided | consumes | The decision back on a team's funding request: whether, and how much, extra funding is granted (Finance 9; confirmation 9) | pt:catalog/contract/team-budget-pl-to-product-portfolio-management-funding-requests | ontologies/product-team/tools/operations/budget-tracking-and-variance.yaml | pt-finance |
| mgmt:event/conflict-of-interest-rule-setting/rule-in-force-for-product-teams | consumes | The conflict-of-interest rule in force | mgmt:catalog/contract/governance-to-pt-consensus-decisions-escalation-code-of-conduct-and-conflict-of-interest-rule | ontologies/product-team/tools/operations/conflict-of-interest-handling.yaml | pt-management |
| mgmt:event/code-of-conduct-stewardship/code-in-force-for-product-teams | consumes | The code of conduct in force | mgmt:catalog/contract/governance-to-pt-consensus-decisions-escalation-code-of-conduct-and-conflict-of-interest-rule | ontologies/product-team/tools/operations/consensus-decision-making.yaml | pt-management |
| pt:event/deadlock-escalation/issue-escalated | emits | That the team has an issue it cannot resolve by consensus, set out in P-35's six items | pt:catalog/contract/consensus-decisions-escalation-to-governance-escalations | ontologies/product-team/tools/operations/deadlock-escalation.yaml | pt-management |
| pt:event/deadlock-escalation/escalation-withdrawn | emits | That the escalated matter is settled in the team, and when; nothing more | pt:catalog/contract/consensus-decisions-escalation-to-governance-escalations | ontologies/product-team/tools/operations/deadlock-escalation.yaml | pt-management |
| mgmt:event/escalated-deadlock-resolution/management-decision-returned | consumes | The Management Team's decision on a team's escalated matter, and whether it binds or, on a hiring decision, is input only | pt:catalog/contract/consensus-decisions-escalation-to-governance-escalations | ontologies/product-team/tools/operations/deadlock-escalation.yaml | pt-management |
| mgmt:event/escalated-deadlock-resolution/board-answer-returned | consumes | The board's answer on a team's matter the Management Team could not agree, and whether it binds or, on a hiring decision, is input only | pt:catalog/contract/consensus-decisions-escalation-to-governance-escalations | ontologies/product-team/tools/operations/deadlock-escalation.yaml | pt-management |
| mgmt:event/escalated-deadlock-resolution/escalation-stalled | consumes | Only that a team's escalated matter has stalled and which step it is at | pt:catalog/contract/consensus-decisions-escalation-to-governance-escalations | ontologies/product-team/tools/operations/deadlock-escalation.yaml | pt-management |
| mgmt:event/emergency-communications-coordination/emergency-message-approved | consumes | The approved outside message | mgmt:catalog/contract/brand-corporate-communications-to-customer-support-emergency-messages | ontologies/product-team/tools/operations/incident-intake-and-reporting.yaml | pt-customer-experience |
| pt:event/new-venture-proposal/venture-proposal-submitted | emits | The venture proposal: a proposal for a new ontology or application, with its opportunity assessment, proposed ontology and business model outline | pt:catalog/contract/new-product-ontology-proposals-to-product-portfolio-management-proposals | ontologies/product-team/tools/operations/new-venture-proposal.yaml | pt-product-evolution |
| mgmt:event/new-venture-authorization/venture-decision-returned | consumes | The venture decision | mgmt:catalog/contract/product-portfolio-management-to-new-product-ontology-proposals-venture-decisions | ontologies/product-team/tools/operations/new-venture-proposal.yaml | pt-product-evolution |
| pt:event/operating-budget-planning/extra-funding-requested | emits | A funding request for a new product's first budget: the need for funding beyond what the team holds, with its cost (Finance 9; pt-055; pt2-027) | pt:catalog/contract/team-budget-pl-to-product-portfolio-management-funding-requests | ontologies/product-team/tools/operations/operating-budget-planning.yaml | pt-finance |
| mgmt:event/product-cover-arrangement/cover-arranged | consumes | The cover arranged | mgmt:catalog/contract/product-portfolio-management-to-product-succession-continuity-cover-for-a-product-whose-team-cannot-run-it | ontologies/product-team/tools/operations/product-handover.yaml | pt-product-evolution |
| mgmt:event/product-cover-arrangement/product-returned-to-team | consumes | The return of the product to a team | mgmt:catalog/contract/product-portfolio-management-to-product-succession-continuity-cover-for-a-product-whose-team-cannot-run-it | ontologies/product-team/tools/operations/product-handover.yaml | pt-product-evolution |
| pt:event/product-results-reporting/product-results-reported | emits | The product results report: a product's results, as the Roadmap steward approved them | pt:catalog/contract/product-roadmap-improvement-to-product-portfolio-management-product-results | ontologies/product-team/tools/operations/product-results-reporting.yaml | pt-product-evolution |
| pt:event/product-retirement-execution/retirement-steps-done | emits | The report that the team's steps of a retirement are done, sent once when the last step of the plan is recorded | pt:catalog/contract/product-succession-continuity-to-product-portfolio-management-retirement-completion | ontologies/product-team/tools/operations/product-retirement-execution.yaml | pt-product-evolution |
| mgmt:event/product-succession-and-retirement/retirement-completion-confirmed | consumes | Product portfolio management's confirmation that the retirement is complete (data kept under a legal hold or the retention schedule counted as complete), or which step it does not accept as done | pt:catalog/contract/product-succession-continuity-to-product-portfolio-management-retirement-completion | ontologies/product-team/tools/operations/product-retirement-execution.yaml | pt-product-evolution |
| mgmt:event/strategic-theme-setting/strategic-themes-published | consumes | The strategic themes | mgmt:catalog/contract/strategy-to-product-roadmap-improvement-strategic-themes | ontologies/product-team/tools/operations/roadmap-prioritization.yaml | pt-product-evolution |
| pt:event/service-credit-and-refund-decisions/above-limit-credit-or-refund-requested | emits | An above-limit credit or refund, for decision | pt:catalog/contract/customer-success-accounts-to-governance-above-limit-credit-or-refund | ontologies/product-team/tools/operations/service-credit-and-refund-decisions.yaml | pt-customer-experience |
| mgmt:event/above-limit-price-decision/price-exception-decided | consumes | Governance's answer on an above-limit credit or refund | pt:catalog/contract/customer-success-accounts-to-governance-above-limit-credit-or-refund | ontologies/product-team/tools/operations/service-credit-and-refund-decisions.yaml | pt-customer-experience |
| pt:event/tmlu-record-keeping/tmlu-original-handed-over | emits | The member's original TMLU record, with the fact and date of the hand-over, for a termination case | pt:catalog/contract/responsibilities-tmlus-to-governance-original-tmlu | ontologies/product-team/tools/operations/tmlu-record-keeping.yaml | pt-management |
