# Round 7 review list: mgmt-risk-compliance-a

14 tool designs of your own (69 operations); 47 events where you are the other side.

The pre-check columns were computed by script from the accepted contracts and error vocabularies: "Terms cited that are not decided" lists each precondition (P) or guarantee (G) number the operation cites that the contract marks *Proposed* (whole or in part) or no longer has; "Codes not accepted" lists each error code whose status is draft or retired, or that no vocabulary defines. "-" means none.

## Your own

### mgmt:tools/operations/continuity-plan-exercising

File: `ontologies/management/tools/operations/continuity-plan-exercising.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/continuity-plan-exercising.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| continuity-plan-exercising/propose-exercise | command | yes | P1 proposed; G3 proposed; G7 proposed | `mgmt.not-ready.continuity-plan-not-approved` draft; `mgmt.undecided.exercise-schedule-and-scope-not-defined` draft |
| continuity-plan-exercising/record-findings | command | yes | P1 proposed; G3 proposed; G7 proposed | `mgmt.not-ready.continuity-plan-not-approved` draft; `mgmt.not-permitted.exercise-only-by-the-people-who-would-act` draft; `mgmt.undecided.corporate-emergency-review-not-assigned` draft |
| continuity-plan-exercising/read-findings | query | no | P3 proposed | `mgmt.not-found.exercise-findings-not-found` draft |

### mgmt:tools/operations/control-remediation-follow-up

File: `ontologies/management/tools/operations/control-remediation-follow-up.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/control-remediation-follow-up.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| control-remediation-follow-up/record-control-shortfall | command | yes | - | `mgmt.undecided.operating-domain-of-control-not-recorded` draft |
| control-remediation-follow-up/propose-control-fix | command | yes | - | `mgmt.not-found.control-shortfall-not-found` draft; `mgmt.undecided.operating-domain-of-control-not-recorded` draft; `mgmt.undecided.working-standard-update-link-not-agreed` draft |
| control-remediation-follow-up/approve-control-fix | command | yes | - | `mgmt.not-found.control-shortfall-not-found` draft |
| control-remediation-follow-up/decline-control-fix | command | no | - | `mgmt.declined.control-fix-not-accepted` draft; `mgmt.not-found.control-shortfall-not-found` draft |
| control-remediation-follow-up/record-shortfall-closure | command | yes | - | `mgmt.not-found.control-shortfall-not-found` draft |
| control-remediation-follow-up/list-open-shortfalls | query | yes | - | `mgmt.undecided.remediation-time-limit-not-defined` draft |

### mgmt:tools/operations/control-testing

File: `ontologies/management/tools/operations/control-testing.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/control-testing.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| control-testing/propose-control-test-result | command | yes | G2 proposed | `mgmt.undecided.control-test-method-not-defined` draft; `mgmt.undecided.control-evidence-link-not-agreed` draft |
| control-testing/record-auditor-test-result | command | yes | - | `mgmt.provider-unavailable.auditor-test-result-not-delivered` draft |
| control-testing/approve-control-test-result | command | yes | P3 proposed; G2 proposed | `mgmt.not-found.control-test-result-not-found` draft |
| control-testing/decline-control-test-result | command | no | G2 proposed | `mgmt.declined.control-test-result-not-accepted` draft; `mgmt.not-found.control-test-result-not-found` draft |
| control-testing/read-control-status | query | no | P3 proposed; G2 proposed | `mgmt.not-ready.control-test-result-not-approved` draft |

### mgmt:tools/operations/controller-fraud-outside-investigation

File: `ontologies/management/tools/operations/controller-fraud-outside-investigation.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/controller-fraud-outside-investigation.md`. Mode human-only, provider third-party, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| controller-fraud-outside-investigation/hand-over-engagement-request | command | yes | - | - |
| controller-fraud-outside-investigation/issue-investigator-instruction | command | yes | G7 proposed | `mgmt.provider-unavailable.outside-investigator-not-delivering` draft |
| controller-fraud-outside-investigation/record-investigation-findings | command | yes | G7 proposed | `mgmt.provider-unavailable.outside-investigator-not-delivering` draft; `mgmt.not-found.controller-fraud-investigation-not-found` draft; `mgmt.undecided.fraud-report-to-authorities` draft |
| controller-fraud-outside-investigation/hand-over-investigation-findings | command | yes | - | - |
| controller-fraud-outside-investigation/read-investigation | query | yes | P4 proposed | `mgmt.not-found.controller-fraud-investigation-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/controller-fraud-outside-investigation/records-to-preserve-named | emits | Which records must be preserved under the legal hold Compliance requested and the Records manager places; never the hold notice and never who is implicated | mgmt:catalog/contract/compliance-to-records-management-retention-records-to-preserve | bss:subdomain/records-management-retention | - |

### mgmt:tools/operations/corporate-continuity-planning

File: `ontologies/management/tools/operations/corporate-continuity-planning.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/corporate-continuity-planning.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| corporate-continuity-planning/propose-continuity-plan | command | yes | G7 proposed | `mgmt.undecided.continuity-plan-content-not-defined` draft |
| corporate-continuity-planning/approve-continuity-plan | command | yes | G1 proposed | `mgmt.undecided.continuity-plan-approver-not-set` draft; `mgmt.not-found.continuity-plan-not-found` draft |
| corporate-continuity-planning/decline-continuity-plan | command | yes | G2 proposed | `mgmt.declined.continuity-plan-declined` draft; `mgmt.undecided.continuity-plan-approver-not-set` draft |
| corporate-continuity-planning/read-continuity-plan | query | yes | P3 proposed; G1 proposed; G2 proposed | `mgmt.not-ready.continuity-plan-not-approved` draft; `mgmt.not-found.continuity-plan-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/recovery-exercising/recovery-results-reported | consumes | A Product Team's recovery results, reported from SRE; a report, never a gate on the team | pt:catalog/contract/sre-to-enterprise-risk-recovery-results | pt:subdomain/sre | - |

### mgmt:tools/operations/defence-direction

File: `ontologies/management/tools/operations/defence-direction.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/defence-direction.md`. Mode ai-assisted, provider third-party, realization provider_handover (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| defence-direction/hand-over-case-direction | command | yes | - | `mgmt.undecided.settlement-decision-authority` draft; `mgmt.undecided.insurer-control-of-defence` draft; `mgmt.undecided.jurisdictions-not-listed` draft |
| defence-direction/record-counsel-report | command | yes | - | `mgmt.provider-unavailable.outside-counsel-not-delivering` draft; `mgmt.undecided.claim-exposure-handover-to-accounting-not-agreed` draft |
| defence-direction/request-case-support | command | yes | - | `mgmt.undecided.case-records-handover-not-agreed` draft |
| defence-direction/read-case | query | yes | - | - |

### mgmt:tools/operations/dispute-settlement-and-resolution

File: `ontologies/management/tools/operations/dispute-settlement-and-resolution.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/dispute-settlement-and-resolution.md`. Mode human-only, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| dispute-settlement-and-resolution/record-settlement-decision | command | yes | - | `mgmt.undecided.settlement-decision-authority` draft; `mgmt.undecided.settlement-signature-route` draft; `mgmt.undecided.insurer-control-of-defence` draft; `mgmt.undecided.jurisdictions-not-listed` draft |
| dispute-settlement-and-resolution/hand-over-above-limit-settlement | command | yes | - | `mgmt.not-ready.settlement-awaits-ceo-decision` draft; `mgmt.undecided.settlement-decision-authority` draft |
| dispute-settlement-and-resolution/request-service-credit-decision | command | yes | - | `mgmt.not-ready.service-credit-not-decided` draft |
| dispute-settlement-and-resolution/record-dispute-outcome | command | yes | - | `mgmt.undecided.claim-exposure-handover-to-accounting-not-agreed` draft; `mgmt.undecided.dispute-outcome-to-governance-not-agreed` draft; `mgmt.undecided.judgment-appeal-decision` draft; `mgmt.undecided.legal-hold-release-not-defined` draft |
| dispute-settlement-and-resolution/read-dispute-outcome | query | yes | - | `mgmt.not-found.dispute-outcome-not-recorded` draft |

### mgmt:tools/operations/emergency-declaration-and-coordination

File: `ontologies/management/tools/operations/emergency-declaration-and-coordination.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/emergency-declaration-and-coordination.md`. Mode human-only, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| emergency-declaration-and-coordination/record-emergency-declaration | command | yes | G1 part proposed | `mgmt.not-permitted.emergency-decision-only-by-a-person` draft; `mgmt.undecided.emergency-declaration-criteria` draft; `mgmt.undecided.emergency-referral-route-not-agreed` draft; `mgmt.undecided.personal-data-in-emergency-record` draft |
| emergency-declaration-and-coordination/decline-emergency-referral | command | yes | G1 part proposed | `mgmt.not-permitted.emergency-decision-only-by-a-person` draft; `mgmt.undecided.emergency-declaration-criteria` draft |
| emergency-declaration-and-coordination/record-binding-decision | command | yes | G1 part proposed | `mgmt.not-permitted.emergency-decision-only-by-a-person` draft; `mgmt.undecided.emergency-binding-decision-scope` draft; `mgmt.undecided.personal-data-in-emergency-record` draft |
| emergency-declaration-and-coordination/record-joined-referral | command | yes | - | `mgmt.not-permitted.emergency-decision-only-by-a-person` draft |
| emergency-declaration-and-coordination/record-emergency-closure | command | yes | - | `mgmt.not-permitted.emergency-decision-only-by-a-person` draft |
| emergency-declaration-and-coordination/record-binding-decision-review | command | yes | G1 part proposed; G12 part proposed | `mgmt.not-permitted.emergency-decision-only-by-a-person` draft |
| emergency-declaration-and-coordination/hand-over-emergency-loss-notice | command | yes | - | `mgmt.not-permitted.emergency-decision-only-by-a-person` draft; `mgmt.undecided.emergency-loss-notice-content` draft |
| emergency-declaration-and-coordination/read-declared-emergency | query | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/emergency-declaration-and-coordination/emergency-declared-for-communications | emits | That an emergency is declared | mgmt:catalog/contract/enterprise-risk-to-brand-corporate-communications-declared-emergencies | mgmt:subdomain/brand-corporate-communications | - |
| mgmt:event/emergency-declaration-and-coordination/emergency-declared-for-product-team | emits | That the referred incident is declared an emergency, coordinated from Enterprise risk | mgmt:catalog/contract/enterprise-risk-to-pt-consensus-decisions-escalation-emergency-declaration-and-coordination | pt:subdomain/consensus-decisions-escalation | - |
| mgmt:event/emergency-declaration-and-coordination/emergency-declared-for-security-operations | emits | That the referred incident is declared an emergency, coordinated from Enterprise risk | mgmt:catalog/contract/enterprise-risk-to-security-operations-incident-response-emergency-declaration-and-coordination | bss:subdomain/security-operations-incident-response | - |
| mgmt:event/emergency-declaration-and-coordination/emergency-declared-for-technical-team | emits | That the referred matter is declared an emergency, coordinated from Enterprise risk | mgmt:catalog/contract/enterprise-risk-to-tech-consensus-decisions-escalation-emergency-declaration-and-coordination | tech:subdomain/consensus-decisions-escalation | - |
| mgmt:event/emergency-declaration-and-coordination/emergency-closed-for-product-team | emits | That the emergency the Product Team referred is closed in Enterprise risk, so its binding decisions no longer prevail | mgmt:catalog/contract/enterprise-risk-to-pt-consensus-decisions-escalation-emergency-declaration-and-coordination | pt:subdomain/consensus-decisions-escalation | - |
| pt:event/emergency-referral-and-response/emergency-referred | consumes | That a Product Team has a situation that crosses teams or cannot wait for consensus, and what is known of it | mgmt:catalog/contract/enterprise-risk-to-pt-consensus-decisions-escalation-emergency-declaration-and-coordination | pt:subdomain/consensus-decisions-escalation | - |
| bss:event/security-incident-escalation/emergency-referral | consumes | That a security incident crosses teams or cannot wait for consensus, and what is known of it | mgmt:catalog/contract/enterprise-risk-to-security-operations-incident-response-emergency-declaration-and-coordination | bss:subdomain/security-operations-incident-response | - |
| tech:event/emergency-referral-and-response/emergency-referral | consumes | An emergency referral from the Technical Team, for an incident in its own tooling | mgmt:catalog/contract/enterprise-risk-to-tech-consensus-decisions-escalation-emergency-declaration-and-coordination | tech:subdomain/consensus-decisions-escalation | - |
| bss:event/escalation-to-management-team/emergency-referred | consumes | That the Business Support Team has an issue that crosses teams or cannot wait for consensus, and what is known of it | bss:catalog/contract/consensus-decisions-escalation-to-enterprise-risk-emergency-referral | bss:subdomain/consensus-decisions-escalation | - |

### mgmt:tools/operations/enterprise-risk-register

File: `ontologies/management/tools/operations/enterprise-risk-register.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/enterprise-risk-register.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| enterprise-risk-register/record-risk-report | command | yes | G3 proposed | `mgmt.undecided.risk-taxonomy-not-defined` draft; `mgmt.undecided.risk-register-review-not-defined` draft; `mgmt.undecided.financial-exposure-content-not-defined` draft |
| enterprise-risk-register/record-team-report-overdue | command | yes | - | - |
| enterprise-risk-register/read-risk-register | query | yes | - | - |
| enterprise-risk-register/list-entries-awaiting-review | query | yes | G3 proposed | `mgmt.undecided.risk-register-review-not-defined` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/customer-data-loss-handling/report-of-actions-taken | consumes | The report of the actions taken after customer data was lost or corrupted without a security breach | pt:catalog/contract/sre-to-enterprise-risk-report-of-actions-after-customer-data-loss | pt:subdomain/sre | - |
| pt:event/production-ai-agent-oversight/ai-agent-risk-reported | consumes | A Product Team's report of its own AI agent's risk | pt:catalog/contract/sre-to-enterprise-risk-risk-from-own-ai-agents | pt:subdomain/sre | - |
| tech:event/technical-risk-reporting/technical-risk-reported | consumes | The Technical Team's technical risk, reported | tech:catalog/contract/architecture-decision-practice-adrs-to-enterprise-risk-technical-risk | tech:subdomain/architecture-decision-practice-adrs | - |
| mgmt:event/cash-flow-and-treasury-management/financial-exposure-reported | consumes | Financial exposure | mgmt:catalog/contract/capital-planning-to-enterprise-risk-financial-exposure | mgmt:subdomain/capital-planning | - |
| mgmt:event/aggregate-people-risk-reporting/aggregate-people-risk-reported | consumes | The approved people-risk report | mgmt:catalog/contract/organizational-well-being-to-enterprise-risk-aggregate-people-risk | mgmt:subdomain/organizational-well-being | - |
| mgmt:event/team-failure-determination/product-and-delivery-risk-passed | consumes | The product and delivery risk | mgmt:catalog/contract/product-portfolio-management-to-enterprise-risk-product-and-delivery-risk | mgmt:subdomain/product-portfolio-management | - |
| bss:event/policy-non-conformance-handling/open-risk-reported | consumes | The risk a team's shortfall against a security or privacy policy leaves open, as rated in an approved assessment | bss:catalog/contract/security-policy-risk-to-enterprise-risk-security-risk | bss:subdomain/security-policy-risk | - |
| bss:event/security-risk-assessment/security-risk-rated | consumes | That a security risk has been rated and its assessment approved | bss:catalog/contract/security-policy-risk-to-enterprise-risk-security-risk | bss:subdomain/security-policy-risk | - |
| mgmt:event/financial-fraud-investigation/fraud-loss-and-risk-entry-reported | consumes | The loss and the risk entry from a fraud investigation, for Enterprise risk | mgmt:catalog/contract/accounting-financial-reporting-to-enterprise-risk-fraud-loss-and-risk-entry | mgmt:subdomain/accounting-financial-reporting | - |
| mgmt:event/standards-exception-and-non-conformance-handling/exception-risk-reported | consumes | The risk of an accepted exception or an open shortfall | mgmt:catalog/contract/standards-to-enterprise-risk-exception-and-shortfall-risk | mgmt:subdomain/standards | - |
| mgmt:event/standards-exception-and-non-conformance-handling/exception-lapse-reviewed | consumes | The outcome of the review at lapse of an exception | mgmt:catalog/contract/standards-to-enterprise-risk-exception-and-shortfall-risk | mgmt:subdomain/standards | - |
| bss:event/team-risk-reporting/team-risk-report-approved | consumes | The approved report of the Business Support Team's delivery and budget risks for the quarter, or 'no risk', in the team's own terms | mgmt:catalog/contract/enterprise-risk-to-bss-project-management-team-risk-report | bss:subdomain/project-management | - |
| tech:event/team-risk-reporting/team-risk-report-approved | consumes | The approved report of the Technical Team's risks for the quarter, or 'no risk', in the team's own terms | mgmt:catalog/contract/enterprise-risk-to-tech-project-management-team-risk-report | tech:subdomain/project-management | - |

### mgmt:tools/operations/escalated-chargeback-takeover

File: `ontologies/management/tools/operations/escalated-chargeback-takeover.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/escalated-chargeback-takeover.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| escalated-chargeback-takeover/propose-takeover | command | yes | G7 proposed | `mgmt.undecided.customer-account-history-link-not-agreed` draft; `mgmt.undecided.jurisdictions-not-listed` draft |
| escalated-chargeback-takeover/approve-takeover | command | no | - | `mgmt.not-permitted.chargeback-takeover-only-by-a-person` draft |
| escalated-chargeback-takeover/decline-takeover | command | yes | - | `mgmt.not-permitted.chargeback-takeover-only-by-a-person` draft |
| escalated-chargeback-takeover/read-taken-over-claim | query | no | - | - |

### mgmt:tools/operations/fraud-prevention-strategy

File: `ontologies/management/tools/operations/fraud-prevention-strategy.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/fraud-prevention-strategy.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| fraud-prevention-strategy/record-fraud-prevention-strategy | command | yes | G1 part proposed; G7 proposed | `mgmt.undecided.fraud-prevention-strategy-agreement-not-set` draft; `mgmt.undecided.fraud-prevention-strategy-content-not-defined` draft; `mgmt.undecided.fraud-control-change-authority` draft |
| fraud-prevention-strategy/publish-fraud-prevention-strategy | command | yes | - | - |
| fraud-prevention-strategy/read-fraud-prevention-strategy | query | no | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/fraud-prevention-strategy/strategy-published | emits | The fraud-prevention strategy, or its revision | mgmt:catalog/contract/compliance-to-accounting-financial-reporting-fraud-prevention-strategy | mgmt:subdomain/accounting-financial-reporting | - |

### mgmt:tools/operations/government-inquiry-response

File: `ontologies/management/tools/operations/government-inquiry-response.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/government-inquiry-response.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| government-inquiry-response/record-inquiry | command | yes | - | `mgmt.undecided.routine-notice-or-inquiry` draft |
| government-inquiry-response/request-legal-hold | command | yes | - | - |
| government-inquiry-response/request-legal-hold-widening | command | yes | - | - |
| government-inquiry-response/request-legal-hold-release | command | yes | - | - |
| government-inquiry-response/request-inquiry-counsel | command | yes | - | - |
| government-inquiry-response/request-facts-and-records | command | yes | - | `mgmt.undecided.inquiry-facts-handover-not-agreed` draft |
| government-inquiry-response/issue-response | command | yes | - | `mgmt.undecided.jurisdictions-not-listed` draft; `mgmt.undecided.disclosure-gate-scope` draft |
| government-inquiry-response/record-inquiry-outcome | command | yes | - | `mgmt.undecided.inquiry-turned-litigation` draft |
| government-inquiry-response/read-inquiry | query | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/tax-assessment-handling/facts-and-records-for-a-government-inquiry | consumes | Facts and records for a government inquiry | mgmt:catalog/contract/tax-statutory-filings-to-compliance-facts-and-records-for-a-government-inquiry | mgmt:subdomain/tax-statutory-filings | - |
| mgmt:event/tax-assessment-handling/need-for-a-legal-hold | consumes | The need for a legal hold | mgmt:catalog/contract/tax-statutory-filings-to-compliance-the-need-for-a-legal-hold | mgmt:subdomain/tax-statutory-filings | - |

### mgmt:tools/operations/health-and-safety-obligation-tracking

File: `ontologies/management/tools/operations/health-and-safety-obligation-tracking.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/health-and-safety-obligation-tracking.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| health-and-safety-obligation-tracking/notify-health-and-safety-obligations | event | yes | G5 proposed | `mgmt.undecided.jurisdictions-not-listed` draft |
| health-and-safety-obligation-tracking/propose-health-and-safety-content | command | yes | G5 proposed | `mgmt.undecided.jurisdictions-not-listed` draft; `mgmt.undecided.workers-compensation-claim` draft |
| health-and-safety-obligation-tracking/approve-health-and-safety-content | command | yes | - | `mgmt.undecided.filing-signatory-not-named` draft |
| health-and-safety-obligation-tracking/check-health-and-safety-obligations | query | no | G5 proposed | `mgmt.undecided.jurisdictions-not-listed` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/health-and-safety-obligation-tracking/health-and-safety-obligations-published | emits | The health and safety obligations, as published | mgmt:catalog/contract/compliance-to-organizational-well-being-health-and-safety-obligations | mgmt:subdomain/organizational-well-being | - |

### mgmt:tools/operations/insurance-programme-management

File: `ontologies/management/tools/operations/insurance-programme-management.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/insurance-programme-management.md`. Mode ai-assisted, provider third-party, realization provider_handover (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| insurance-programme-management/hand-over-claim-notification | command | yes | G4 proposed; G5 proposed | `mgmt.provider-unavailable.insurer-or-broker-not-reached` draft; `mgmt.undecided.insurer-notification-timing` draft; `mgmt.undecided.personal-data-to-insurer` draft; `mgmt.undecided.workers-compensation-claim` draft |
| insurance-programme-management/record-insurer-answer | command | yes | G5 proposed | `mgmt.undecided.insurer-control-of-defence` draft; `mgmt.undecided.claim-not-covered-or-declined` draft |
| insurance-programme-management/record-coverage-in-force | command | yes | G5 proposed | `mgmt.undecided.insurance-cover-binding-authority` draft |
| insurance-programme-management/hand-over-condition-required | command | yes | - | - |
| insurance-programme-management/read-insurance-claim | query | no | G4 proposed; G5 proposed | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/conditions-of-employment-publication/condition-required-by-insurer-or-risk-position | emits | A condition insurers or the risk position require, with its source | mgmt:catalog/contract/enterprise-risk-to-talent-acquisition-conditions-required | mgmt:subdomain/talent-acquisition | - |
| mgmt:event/financial-fraud-investigation/fraud-loss-and-risk-entry-reported | consumes | The loss and the risk entry from a fraud investigation; a loss that may be insured is also notice to Insurance programme management | mgmt:catalog/contract/accounting-financial-reporting-to-enterprise-risk-fraud-loss-and-risk-entry | mgmt:subdomain/accounting-financial-reporting | - |

## Other side (flag only what misstates your side)

| Event | Direction (for the home file) | Fact | Contract between domains | Home file | Home agent |
|---|---|---|---|---|---|
| mgmt:event/aggregate-people-risk-reporting/aggregate-people-risk-reported | emits | The approved people-risk report | mgmt:catalog/contract/organizational-well-being-to-enterprise-risk-aggregate-people-risk | ontologies/management/tools/operations/aggregate-people-risk-reporting.yaml | mgmt-human-resources |
| mgmt:event/risk-appetite-reporting/risk-appetite-reporting | consumes | The approved report of the aggregate risk position against the risk appetite | mgmt:catalog/contract/enterprise-risk-to-governance-risk-appetite-reporting | ontologies/management/tools/operations/board-reporting.yaml | mgmt-strategy-governance |
| mgmt:event/cash-flow-and-treasury-management/financial-exposure-reported | emits | Financial exposure | mgmt:catalog/contract/capital-planning-to-enterprise-risk-financial-exposure | ontologies/management/tools/operations/cash-flow-and-treasury-management.yaml | mgmt-finance-investor-relations |
| mgmt:event/conditions-of-employment-publication/condition-required-by-insurer-or-risk-position | consumes | A condition insurers or the risk position require, with its source | mgmt:catalog/contract/enterprise-risk-to-talent-acquisition-conditions-required | ontologies/management/tools/operations/conditions-of-employment-publication.yaml | mgmt-human-resources |
| mgmt:event/corporate-vendor-management/contract-facts-handed-over | emits | Contract facts for a vendor claim | mgmt:catalog/contract/procurement-to-disputes-claims-contract-facts-for-a-vendor-claim | ontologies/management/tools/operations/corporate-vendor-management.yaml | mgmt-shared-operations |
| mgmt:event/emergency-declaration-and-coordination/emergency-declared-for-communications | consumes | That an emergency is declared | mgmt:catalog/contract/enterprise-risk-to-brand-corporate-communications-declared-emergencies | ontologies/management/tools/operations/emergency-communications-coordination.yaml | mgmt-strategy-governance |
| mgmt:event/controller-fraud-outside-investigation/records-to-preserve-named | consumes | Which records Accounting & financial reporting must preserve under the legal hold Compliance requested | mgmt:catalog/contract/compliance-to-accounting-financial-reporting-records-to-preserve | ontologies/management/tools/operations/finance-system-configuration.yaml | mgmt-finance-investor-relations |
| mgmt:event/fraud-prevention-strategy/strategy-published | consumes | The fraud-prevention strategy, or its revision | mgmt:catalog/contract/compliance-to-accounting-financial-reporting-fraud-prevention-strategy | ontologies/management/tools/operations/financial-fraud-controls.yaml | mgmt-finance-investor-relations |
| mgmt:event/financial-fraud-investigation/fraud-loss-and-risk-entry-reported | emits | The loss and the risk entry, for Enterprise risk | mgmt:catalog/contract/accounting-financial-reporting-to-enterprise-risk-fraud-loss-and-risk-entry | ontologies/management/tools/operations/financial-fraud-investigation.yaml | mgmt-finance-investor-relations |
| mgmt:event/financial-fraud-investigation/fraud-loss-reported-for-claim | emits | A report of a failure by a supplier or another party | mgmt:catalog/contract/accounting-financial-reporting-to-disputes-claims-fraud-finding-that-caused-a-loss | ontologies/management/tools/operations/financial-fraud-investigation.yaml | mgmt-finance-investor-relations |
| mgmt:event/payment-dispute-handling/chargeback-handed-back | emits | A chargeback handed back, with its evidence | mgmt:catalog/contract/revenue-collection-billing-operations-to-disputes-claims-chargebacks-the-billing-provider-hands-back | ontologies/management/tools/operations/payment-dispute-handling.yaml | mgmt-finance-investor-relations |
| mgmt:event/shared-vendor-contract-ownership/contract-facts-handed-over | emits | Contract facts for a vendor claim | mgmt:catalog/contract/procurement-to-disputes-claims-contract-facts-for-a-vendor-claim | ontologies/management/tools/operations/shared-vendor-contract-ownership.yaml | mgmt-shared-operations |
| mgmt:event/standards-exception-and-non-conformance-handling/exception-risk-reported | emits | The risk of an accepted exception or an open shortfall | mgmt:catalog/contract/standards-to-enterprise-risk-exception-and-shortfall-risk | ontologies/management/tools/operations/standards-exception-and-non-conformance-handling.yaml | mgmt-shared-operations |
| mgmt:event/standards-exception-and-non-conformance-handling/exception-lapse-reviewed | emits | The outcome of the review at lapse | mgmt:catalog/contract/standards-to-enterprise-risk-exception-and-shortfall-risk | ontologies/management/tools/operations/standards-exception-and-non-conformance-handling.yaml | mgmt-shared-operations |
| mgmt:event/tax-assessment-handling/facts-and-records-for-a-government-inquiry | emits | Facts and records for a government inquiry | mgmt:catalog/contract/tax-statutory-filings-to-compliance-facts-and-records-for-a-government-inquiry | ontologies/management/tools/operations/tax-assessment-handling.yaml | mgmt-finance-investor-relations |
| mgmt:event/tax-assessment-handling/need-for-a-legal-hold | emits | The need for a legal hold | mgmt:catalog/contract/tax-statutory-filings-to-compliance-the-need-for-a-legal-hold | ontologies/management/tools/operations/tax-assessment-handling.yaml | mgmt-finance-investor-relations |
| mgmt:event/team-failure-determination/product-and-delivery-risk-passed | emits | The product and delivery risk | mgmt:catalog/contract/product-portfolio-management-to-enterprise-risk-product-and-delivery-risk | ontologies/management/tools/operations/team-failure-determination.yaml | mgmt-strategy-governance |
| mgmt:event/health-and-safety-obligation-tracking/health-and-safety-obligations-published | consumes | The health and safety obligations, as published | mgmt:catalog/contract/compliance-to-organizational-well-being-health-and-safety-obligations | ontologies/management/tools/operations/workplace-health-and-safety.yaml | mgmt-human-resources |
| bss:event/dispute-case-support/case-support-handed-over | emits | The legal analysis, contract history and earlier advice found for a dispute or claim Disputes & claims runs | bss:catalog/contract/regulatory-compliance-advisory-to-disputes-claims-legal-advice-and-case-support | ontologies/business-support/tools/operations/dispute-case-support.yaml | bss-legal |
| bss:event/escalation-to-management-team/emergency-referred | emits | That the Business Support Team has an issue that crosses teams or cannot wait for consensus, and what is known of it | bss:catalog/contract/consensus-decisions-escalation-to-enterprise-risk-emergency-referral | ontologies/business-support/tools/operations/escalation-to-management-team.yaml | bss-team-management |
| mgmt:event/obligations-register-publication/register-version-published | consumes | That a new version of the obligations register has been published | mgmt:catalog/contract/compliance-to-regulatory-compliance-advisory-legal-obligations | ontologies/business-support/tools/operations/legal-awareness-training.yaml | bss-legal |
| mgmt:event/controller-fraud-outside-investigation/records-to-preserve-named | consumes | Which records must be preserved under a legal hold on finance records that the Records manager places; never the hold notice and never who is implicated | mgmt:catalog/contract/compliance-to-records-management-retention-records-to-preserve | ontologies/business-support/tools/operations/legal-hold-handling.yaml | bss-data-management-security |
| bss:event/legal-obligation-tracking/new-or-changed-obligation | emits | A new or changed obligation Business Support has come to know of, and where it comes from | mgmt:catalog/contract/compliance-to-regulatory-compliance-advisory-legal-obligations | ontologies/business-support/tools/operations/legal-obligation-tracking.yaml | bss-legal |
| mgmt:event/obligations-register-publication/register-version-published | consumes | That a new version of the obligations register has been published | mgmt:catalog/contract/compliance-to-regulatory-compliance-advisory-legal-obligations | ontologies/business-support/tools/operations/marketing-compliance-guidance.yaml | bss-marketing-analytics-enablement |
| bss:event/policy-non-conformance-handling/open-risk-reported | emits | The risk a team's shortfall against a security or privacy policy leaves open, as rated in an approved assessment | bss:catalog/contract/security-policy-risk-to-enterprise-risk-security-risk | ontologies/business-support/tools/operations/policy-non-conformance-handling.yaml | bss-data-management-security |
| bss:event/security-incident-escalation/emergency-referral | emits | That a security incident crosses teams or cannot wait for consensus, and what is known of it | mgmt:catalog/contract/enterprise-risk-to-security-operations-incident-response-emergency-declaration-and-coordination | ontologies/business-support/tools/operations/security-incident-escalation.yaml | bss-data-management-security |
| mgmt:event/emergency-declaration-and-coordination/emergency-declared-for-security-operations | consumes | That the referred incident is declared an emergency, coordinated from Enterprise risk | mgmt:catalog/contract/enterprise-risk-to-security-operations-incident-response-emergency-declaration-and-coordination | ontologies/business-support/tools/operations/security-incident-escalation.yaml | bss-data-management-security |
| bss:event/security-risk-assessment/security-risk-rated | emits | That a security risk has been rated and its assessment approved | bss:catalog/contract/security-policy-risk-to-enterprise-risk-security-risk | ontologies/business-support/tools/operations/security-risk-assessment.yaml | bss-data-management-security |
| bss:event/team-risk-reporting/team-risk-report-approved | emits | The approved report of the team's delivery and budget risks for the quarter, or 'no risk', in the team's own terms | mgmt:catalog/contract/enterprise-risk-to-bss-project-management-team-risk-report | ontologies/business-support/tools/operations/team-risk-reporting.yaml | bss-team-management |
| mgmt:event/risk-insight-sharing/risk-insight-issued | consumes | Insight from Enterprise risk that concerns the risks a team reported; no personal data | mgmt:catalog/contract/enterprise-risk-to-bss-project-management-team-risk-report | ontologies/business-support/tools/operations/team-risk-reporting.yaml | bss-team-management |
| tech:event/emergency-referral-and-response/emergency-referral | emits | Emergency referrals to the Management Team | mgmt:catalog/contract/enterprise-risk-to-tech-consensus-decisions-escalation-emergency-declaration-and-coordination | ontologies/technical/tools/operations/emergency-referral-and-response.yaml | tech-team-management |
| mgmt:event/emergency-declaration-and-coordination/emergency-declared-for-technical-team | consumes | That the referred matter is declared an emergency, coordinated from Enterprise risk | mgmt:catalog/contract/enterprise-risk-to-tech-consensus-decisions-escalation-emergency-declaration-and-coordination | ontologies/technical/tools/operations/emergency-referral-and-response.yaml | tech-team-management |
| tech:event/team-risk-reporting/team-risk-report-approved | emits | The team's risks, reported | mgmt:catalog/contract/enterprise-risk-to-tech-project-management-team-risk-report | ontologies/technical/tools/operations/team-risk-reporting.yaml | tech-team-management |
| mgmt:event/risk-insight-sharing/risk-insight-issued | consumes | Insight from Enterprise risk that concerns the team's reported risks | mgmt:catalog/contract/enterprise-risk-to-tech-project-management-team-risk-report | ontologies/technical/tools/operations/team-risk-reporting.yaml | tech-team-management |
| tech:event/technical-risk-reporting/technical-risk-reported | emits | The technical risk, reported | tech:catalog/contract/architecture-decision-practice-adrs-to-enterprise-risk-technical-risk | ontologies/technical/tools/operations/technical-risk-reporting.yaml | tech-architecture-standards |
| pt:event/customer-data-loss-handling/report-of-actions-taken | emits | The report of the actions taken | pt:catalog/contract/sre-to-enterprise-risk-report-of-actions-after-customer-data-loss | ontologies/product-team/tools/operations/customer-data-loss-handling.yaml | pt-product-development |
| mgmt:event/sanctions-and-export-screening/screening-result | consumes | The screening result for a prospective customer a Product Team referred | mgmt:catalog/contract/compliance-to-sales-customer-contracts-trade-screening | ontologies/product-team/tools/operations/customer-screening-referral.yaml | pt-go-to-market |
| mgmt:event/sanctions-and-export-screening/match-decision | consumes | The decision on a match for a prospective customer a Product Team referred | mgmt:catalog/contract/compliance-to-sales-customer-contracts-trade-screening | ontologies/product-team/tools/operations/customer-screening-referral.yaml | pt-go-to-market |
| pt:event/emergency-referral-and-response/emergency-referred | emits | That the team has a situation that crosses teams or cannot wait for consensus, and what is known of it | mgmt:catalog/contract/enterprise-risk-to-pt-consensus-decisions-escalation-emergency-declaration-and-coordination | ontologies/product-team/tools/operations/emergency-referral-and-response.yaml | pt-management |
| mgmt:event/emergency-declaration-and-coordination/emergency-declared-for-product-team | consumes | That the referred incident is declared an emergency, coordinated from Enterprise risk | mgmt:catalog/contract/enterprise-risk-to-pt-consensus-decisions-escalation-emergency-declaration-and-coordination | ontologies/product-team/tools/operations/emergency-referral-and-response.yaml | pt-management |
| mgmt:event/emergency-declaration-and-coordination/emergency-closed-for-product-team | consumes | That the declared emergency is closed | mgmt:catalog/contract/enterprise-risk-to-pt-consensus-decisions-escalation-emergency-declaration-and-coordination | ontologies/product-team/tools/operations/emergency-referral-and-response.yaml | pt-management |
| mgmt:event/emergency-declaration-and-coordination/emergency-closed-for-product-team | consumes | The closure of the declared emergency | mgmt:catalog/contract/enterprise-risk-to-pt-consensus-decisions-escalation-emergency-declaration-and-coordination | ontologies/product-team/tools/operations/incident-intake-and-reporting.yaml | pt-customer-experience |
| mgmt:event/trade-compliance-programme/programme-version-published | consumes | That a new or changed version of the trade-compliance programme and its classification guidance has been published | mgmt:catalog/contract/compliance-to-product-engineering-trade-compliance-programme-and-classification | ontologies/product-team/tools/operations/product-trade-classification.yaml | pt-product-development |
| pt:event/production-ai-agent-oversight/ai-agent-risk-reported | emits | The report of the agent's risk | pt:catalog/contract/sre-to-enterprise-risk-risk-from-own-ai-agents | ontologies/product-team/tools/operations/production-ai-agent-oversight.yaml | pt-product-development |
| pt:event/recovery-exercising/recovery-results-reported | emits | The team's recovery results, as a report | pt:catalog/contract/sre-to-enterprise-risk-recovery-results | ontologies/product-team/tools/operations/recovery-exercising.yaml | pt-product-development |
| pt:event/team-risk-reporting/team-risk-report-handed-over | emits | The team's agreed risk report for the quarter, or 'no risk', in the team's own terms; key-person risk in aggregate only | mgmt:catalog/contract/enterprise-risk-to-pt-project-management-team-risk-report | ontologies/product-team/tools/operations/team-risk-reporting.yaml | pt-management |
| mgmt:event/risk-insight-sharing/risk-insight-issued | consumes | Insight from Enterprise risk that concerns the risks a team reported; no personal data | mgmt:catalog/contract/enterprise-risk-to-pt-project-management-team-risk-report | ontologies/product-team/tools/operations/team-risk-reporting.yaml | pt-management |
