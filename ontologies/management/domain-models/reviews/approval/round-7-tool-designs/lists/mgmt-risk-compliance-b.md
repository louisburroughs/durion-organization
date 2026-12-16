# Round 7 review list: mgmt-risk-compliance-b

13 tool designs of your own (57 operations); 0 events where you are the other side.

The pre-check columns were computed by script from the accepted contracts and error vocabularies: "Terms cited that are not decided" lists each precondition (P) or guarantee (G) number the operation cites that the contract marks *Proposed* (whole or in part) or no longer has; "Codes not accepted" lists each error code whose status is draft or retired, or that no vocabulary defines. "-" means none.

## Your own

### mgmt:tools/operations/lawsuit-and-claim-intake

File: `ontologies/management/tools/operations/lawsuit-and-claim-intake.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/lawsuit-and-claim-intake.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| lawsuit-and-claim-intake/propose-claim-record | command | yes | - | `mgmt.undecided.vendor-issue-to-claim-handover` draft; `mgmt.undecided.jurisdictions-not-listed` draft |
| lawsuit-and-claim-intake/approve-claim-record | command | yes | - | `mgmt.undecided.claim-by-employee-or-former-employee` draft; `mgmt.undecided.claim-exposure-handover-to-accounting-not-agreed` draft |
| lawsuit-and-claim-intake/propose-legal-hold-request | command | yes | - | - |
| lawsuit-and-claim-intake/approve-legal-hold-request | command | yes | - | `mgmt.undecided.legal-hold-release-not-defined` draft |
| lawsuit-and-claim-intake/read-claim | query | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/payment-dispute-handling/chargeback-handed-back | consumes | A chargeback handed back, with its evidence | mgmt:catalog/contract/revenue-collection-billing-operations-to-disputes-claims-chargebacks-the-billing-provider-hands-back | mgmt:subdomain/revenue-collection-billing-operations | - |
| mgmt:event/corporate-vendor-management/contract-facts-handed-over | consumes | Contract facts for a vendor claim | mgmt:catalog/contract/procurement-to-disputes-claims-contract-facts-for-a-vendor-claim | mgmt:subdomain/procurement | - |
| mgmt:event/shared-vendor-contract-ownership/contract-facts-handed-over | consumes | Contract facts for a vendor claim | mgmt:catalog/contract/procurement-to-disputes-claims-contract-facts-for-a-vendor-claim | mgmt:subdomain/procurement | - |

### mgmt:tools/operations/obligations-register-publication

File: `ontologies/management/tools/operations/obligations-register-publication.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/obligations-register-publication.md`. Mode ai-led-human-approved, provider third-party, realization provider_handover (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| obligations-register-publication/hand-over-identification-request | command | yes | - | `mgmt.provider-unavailable.counsel-identification-not-delivered` draft; `mgmt.undecided.jurisdictions-not-listed` draft |
| obligations-register-publication/record-reserved-matter-referral | command | yes | - | - |
| obligations-register-publication/record-counsel-identification | command | yes | - | `mgmt.provider-unavailable.counsel-identification-not-delivered` draft |
| obligations-register-publication/propose-register-version | command | yes | - | `mgmt.undecided.published-form-of-obligations` draft; `mgmt.undecided.jurisdictions-not-listed` draft |
| obligations-register-publication/approve-register-version | command | yes | - | `mgmt.undecided.obligation-change-notice` draft |
| obligations-register-publication/read-published-obligations | query | yes | - | `mgmt.undecided.jurisdictions-not-listed` draft |
| obligations-register-publication/read-required-condition-entry | query | yes | - | `mgmt.undecided.jurisdictions-not-listed` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/obligations-register-publication/register-version-published | emits | That a new version of the obligations register has been published | mgmt:catalog/contract/compliance-to-regulatory-compliance-advisory-legal-obligations | bss:subdomain/regulatory-compliance-advisory | - |
| bss:event/legal-obligation-tracking/new-or-changed-obligation | consumes | A new or changed obligation Business Support has come to know of, and where it comes from | mgmt:catalog/contract/compliance-to-regulatory-compliance-advisory-legal-obligations | bss:subdomain/regulatory-compliance-advisory | - |

### mgmt:tools/operations/outbound-disclosure-compliance-check

File: `ontologies/management/tools/operations/outbound-disclosure-compliance-check.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/outbound-disclosure-compliance-check.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| outbound-disclosure-compliance-check/propose-check-result | command | yes | - | `mgmt.undecided.compliance-check-without-published-obligations` draft; `mgmt.undecided.jurisdictions-not-listed` draft; `mgmt.undecided.disclosure-gate-scope` draft |
| outbound-disclosure-compliance-check/approve-clearance | command | yes | - | `mgmt.undecided.compliance-check-without-published-obligations` draft |
| outbound-disclosure-compliance-check/decline-clearance | command | yes | - | `mgmt.declined.material-not-cleared-against-obligations` draft |
| outbound-disclosure-compliance-check/read-check-outcome | query | yes | - | `mgmt.undecided.material-changed-after-compliance-clearance` draft |

### mgmt:tools/operations/outside-counsel-instruction

File: `ontologies/management/tools/operations/outside-counsel-instruction.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/outside-counsel-instruction.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| outside-counsel-instruction/propose-counsel-instruction | command | yes | - | `mgmt.undecided.insurer-control-of-defence` draft; `mgmt.undecided.jurisdictions-not-listed` draft |
| outside-counsel-instruction/issue-counsel-instruction | command | yes | - | `mgmt.provider-unavailable.outside-counsel-not-delivering` draft; `mgmt.undecided.purchase-need-handover-not-agreed` draft; `mgmt.undecided.purchase-contract-and-signature` draft; `mgmt.undecided.insurer-control-of-defence` draft |
| outside-counsel-instruction/record-counsel-bill-review | command | yes | - | `mgmt.undecided.counsel-bill-approval-and-payment-route` draft |
| outside-counsel-instruction/read-counsel-engagement | query | yes | - | - |

### mgmt:tools/operations/regulator-relationship-management

File: `ontologies/management/tools/operations/regulator-relationship-management.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/regulator-relationship-management.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| regulator-relationship-management/record-dealing | command | yes | G4 part proposed; G5 proposed | `mgmt.not-ready.regulator-dealing-source-not-stated` draft; `mgmt.undecided.regulator-dealings-link-not-agreed` draft; `mgmt.undecided.regulator-contact-details-kept` draft |
| regulator-relationship-management/read-regulator-history | query | yes | G4 part proposed | - |
| regulator-relationship-management/list-entries-awaiting-review | query | no | - | `mgmt.undecided.regulator-history-review-not-defined` draft |

### mgmt:tools/operations/regulatory-filings-and-inspections

File: `ontologies/management/tools/operations/regulatory-filings-and-inspections.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/regulatory-filings-and-inspections.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| regulatory-filings-and-inspections/propose-filing | command | yes | G4 part proposed; G7 proposed | `mgmt.undecided.jurisdictions-not-listed` draft |
| regulatory-filings-and-inspections/approve-filing | command | yes | G4 part proposed | `mgmt.undecided.filing-signatory-not-named` draft; `mgmt.undecided.filing-late-or-rejected` draft |
| regulatory-filings-and-inspections/record-notice-triage | command | yes | - | `mgmt.undecided.routine-notice-or-inquiry` draft |
| regulatory-filings-and-inspections/record-inspection-outcome | command | no | - | `mgmt.undecided.routine-notice-or-inquiry` draft |
| regulatory-filings-and-inspections/read-filing-status | query | yes | - | - |

### mgmt:tools/operations/revenue-concentration-monitoring

File: `ontologies/management/tools/operations/revenue-concentration-monitoring.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/revenue-concentration-monitoring.md`. Mode deterministic, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| revenue-concentration-monitoring/record-concentration-thresholds | command | yes | G2 proposed | `mgmt.undecided.concentration-thresholds-not-set` draft |
| revenue-concentration-monitoring/record-concentration-measure | command | yes | G2 proposed; G4 proposed | `mgmt.undecided.concentration-thresholds-not-set` draft; `mgmt.undecided.revenue-data-source-for-concentration` draft; `mgmt.not-ready.revenue-data-for-concentration-not-available` draft; `mgmt.undecided.customer-named-in-concentration-measure` draft |
| revenue-concentration-monitoring/read-concentration-exposure | query | yes | - | `mgmt.undecided.customer-named-in-concentration-measure` draft |

### mgmt:tools/operations/risk-appetite-reporting

File: `ontologies/management/tools/operations/risk-appetite-reporting.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/risk-appetite-reporting.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| risk-appetite-reporting/propose-risk-position-report | command | yes | - | `mgmt.undecided.risk-appetite-not-set` draft; `mgmt.undecided.risk-position-with-reports-missing` draft |
| risk-appetite-reporting/approve-risk-position-report | command | yes | G2 proposed | `mgmt.not-found.risk-position-report-not-found` draft |
| risk-appetite-reporting/decline-risk-position-report | command | no | G2 proposed | `mgmt.declined.risk-position-report-not-accepted` draft; `mgmt.not-found.risk-position-report-not-found` draft |
| risk-appetite-reporting/read-risk-appetite-reporting | query | no | G2 proposed | `mgmt.not-ready.risk-position-report-not-approved` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/risk-appetite-reporting/risk-appetite-reporting | emits | The approved report of the aggregate risk position against the risk appetite | mgmt:catalog/contract/enterprise-risk-to-governance-risk-appetite-reporting | mgmt:subdomain/governance | - |

### mgmt:tools/operations/risk-assessment-and-treatment

File: `ontologies/management/tools/operations/risk-assessment-and-treatment.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/risk-assessment-and-treatment.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| risk-assessment-and-treatment/record-risk-assessment | command | yes | G6 proposed | `mgmt.undecided.risk-appetite-not-set` draft; `mgmt.undecided.risk-ranking-method-not-defined` draft |
| risk-assessment-and-treatment/propose-risk-treatment | command | yes | - | `mgmt.undecided.risk-owner-not-identified` draft |
| risk-assessment-and-treatment/record-agreed-treatment | command | yes | G6 proposed | - |
| risk-assessment-and-treatment/record-treatment-progress | command | yes | - | - |
| risk-assessment-and-treatment/read-risk-assessment | query | yes | - | `mgmt.undecided.risk-input-to-delegated-limits` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/conditions-of-employment-publication/condition-required-by-insurer-or-risk-position | emits | A condition insurers or the risk position require, with its source | mgmt:catalog/contract/enterprise-risk-to-talent-acquisition-conditions-required | mgmt:subdomain/talent-acquisition | - |

### mgmt:tools/operations/risk-insight-sharing

File: `ontologies/management/tools/operations/risk-insight-sharing.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/risk-insight-sharing.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| risk-insight-sharing/issue-risk-insight | command | yes | P2 proposed | `mgmt.undecided.risk-insight-limits-not-set` draft; `mgmt.undecided.risk-insight-across-teams-not-decided` draft; `mgmt.not-ready.enterprise-risk-picture-missing` draft; `mgmt.undecided.risk-insight-review-not-defined` draft |
| risk-insight-sharing/read-risk-insight | query | yes | - | - |
| risk-insight-sharing/list-insight-awaiting-review | query | yes | - | `mgmt.undecided.risk-insight-review-not-defined` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/risk-insight-sharing/risk-insight-issued | emits | The risk insight that concerns the receiving team, for the quarter or the follow-up; no personal data | mgmt:catalog/contract/enterprise-risk-to-bss-project-management-team-risk-report | bss:subdomain/project-management | - |
| mgmt:event/risk-insight-sharing/risk-insight-issued | emits | The risk insight that concerns the receiving team, for the quarter or the follow-up; no personal data | mgmt:catalog/contract/enterprise-risk-to-tech-project-management-team-risk-report | tech:subdomain/project-management | - |
| mgmt:event/risk-insight-sharing/risk-insight-issued | emits | The risk insight that concerns the receiving team, for the quarter or the follow-up; no personal data | mgmt:catalog/contract/enterprise-risk-to-pt-project-management-team-risk-report | pt:subdomain/project-management | - |
| mgmt:event/risk-insight-sharing/risk-insight-issued | emits | The risk insight that concerns the receiving team, for the quarter or the follow-up; no personal data | mgmt:catalog/contract/enterprise-risk-to-project-management-team-risk-report | mgmt:subdomain/project-management | - |

### mgmt:tools/operations/sanctions-and-export-screening

File: `ontologies/management/tools/operations/sanctions-and-export-screening.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/sanctions-and-export-screening.md`. Mode deterministic, provider in-house, realization buy_and_extend (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| sanctions-and-export-screening/record-party-screening | command | yes | - | `mgmt.not-ready.party-to-screen-not-identified` draft; `mgmt.undecided.screening-scope-not-defined` draft; `mgmt.undecided.screening-handover-not-agreed` draft; `mgmt.undecided.rescreening-on-list-change` draft |
| sanctions-and-export-screening/record-match-decision | command | yes | - | `mgmt.undecided.action-after-screening-match` draft |
| sanctions-and-export-screening/read-screening-result | query | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/sanctions-and-export-screening/screening-result | emits | The screening result for a prospective customer a Product Team referred | mgmt:catalog/contract/compliance-to-sales-customer-contracts-trade-screening | pt:subdomain/sales-customer-contracts | - |
| mgmt:event/sanctions-and-export-screening/match-decision | emits | The decision on a match for a prospective customer a Product Team referred | mgmt:catalog/contract/compliance-to-sales-customer-contracts-trade-screening | pt:subdomain/sales-customer-contracts | - |

### mgmt:tools/operations/supplier-claim-pursuit

File: `ontologies/management/tools/operations/supplier-claim-pursuit.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/supplier-claim-pursuit.md`. Mode ai-assisted, provider third-party, realization provider_handover (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| supplier-claim-pursuit/record-pursuit-decision | command | yes | - | `mgmt.undecided.claim-pursuit-decision-authority` draft; `mgmt.undecided.vendor-issue-to-claim-handover` draft; `mgmt.undecided.jurisdictions-not-listed` draft |
| supplier-claim-pursuit/hand-over-pursuit-direction | command | yes | - | `mgmt.undecided.counsel-need-for-claim-pursuit` draft; `mgmt.undecided.jurisdictions-not-listed` draft |
| supplier-claim-pursuit/record-counsel-report | command | yes | - | `mgmt.provider-unavailable.outside-counsel-not-delivering` draft |
| supplier-claim-pursuit/read-pursuit | query | yes | - | - |

### mgmt:tools/operations/trade-compliance-programme

File: `ontologies/management/tools/operations/trade-compliance-programme.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/trade-compliance-programme.md`. Mode ai-assisted, provider third-party, realization provider_handover (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| trade-compliance-programme/hand-over-counsel-question | command | yes | P1 proposed; G2 proposed | `mgmt.provider-unavailable.trade-counsel-identification-not-delivered` draft |
| trade-compliance-programme/record-referred-trade-matter | command | yes | - | - |
| trade-compliance-programme/record-counsel-identification | command | yes | P1 proposed; G2 proposed | `mgmt.provider-unavailable.trade-counsel-identification-not-delivered` draft |
| trade-compliance-programme/publish-programme-version | command | yes | P2 part proposed; G2 proposed; G3 proposed | `mgmt.not-ready.trade-programme-version-not-decided` draft; `mgmt.undecided.screening-scope-not-defined` draft; `mgmt.undecided.trade-advice-route-to-compliance` draft |
| trade-compliance-programme/record-product-classification | command | no | - | - |
| trade-compliance-programme/read-programme | query | no | G3 proposed | `mgmt.not-ready.trade-programme-not-published` draft |
| trade-compliance-programme/read-product-classification | query | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/trade-compliance-programme/programme-version-published | emits | That a new or changed version of the trade-compliance programme and its classification guidance has been published | mgmt:catalog/contract/compliance-to-product-engineering-trade-compliance-programme-and-classification | pt:subdomain/product-engineering | - |

