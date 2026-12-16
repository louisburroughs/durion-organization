# Round 7 review list: mgmt-strategy-governance-b

23 tool designs of your own (111 operations); 0 events where you are the other side.

The pre-check columns were computed by script from the accepted contracts and error vocabularies: "Terms cited that are not decided" lists each precondition (P) or guarantee (G) number the operation cites that the contract marks *Proposed* (whole or in part) or no longer has; "Codes not accepted" lists each error code whose status is draft or retired, or that no vocabulary defines. "-" means none.

## Your own

### mgmt:tools/operations/investment-case-management

File: `ontologies/management/tools/operations/investment-case-management.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/investment-case-management.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| investment-case-management/read-investment-case | query | yes | - | `mgmt.not-found.investment-case-not-found` draft |
| investment-case-management/propose-investment-case | command | yes | P2 proposed | `mgmt.not-ready.product-results-missing` draft; `mgmt.undecided.investment-case-not-aligned-with-themes` draft |
| investment-case-management/approve-investment-case | command | yes | P2 proposed | `mgmt.undecided.investment-case-contested-by-team` draft; `mgmt.undecided.investment-case-not-aligned-with-themes` draft |
| investment-case-management/decline-investment-case | command | no | - | `mgmt.declined.investment-case-not-accepted` draft |
| investment-case-management/hand-over-investment-case | command | yes | - | `mgmt.not-found.investment-case-not-found` draft |
| investment-case-management/record-funding-request-decision | command | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/operating-budget-planning/extra-funding-requested | consumes | A funding request for a new product's first budget | pt:catalog/contract/team-budget-pl-to-product-portfolio-management-funding-requests | pt:subdomain/team-budget-pl | - |
| pt:event/budget-tracking-and-variance/extra-funding-requested | consumes | A funding request for a running team's shortfall | pt:catalog/contract/team-budget-pl-to-product-portfolio-management-funding-requests | pt:subdomain/team-budget-pl | - |
| mgmt:event/investment-case-management/funding-request-decided | emits | The decision back on a team's funding request | pt:catalog/contract/team-budget-pl-to-product-portfolio-management-funding-requests | pt:subdomain/team-budget-pl | - |
| mgmt:event/investment-case-management/investment-case-sent | emits | The investment case for a product and its Product Team | mgmt:catalog/contract/product-portfolio-management-to-capital-planning-investment-cases | mgmt:subdomain/capital-planning | - |
| mgmt:event/capital-allocation/funding-envelopes-set | consumes | The funding envelope for each product and team | mgmt:catalog/contract/capital-planning-to-product-portfolio-management-funding-envelopes | mgmt:subdomain/capital-planning | - |
| mgmt:event/capital-allocation/funding-request-part-given | consumes | Capital planning's part in the answer on a team's funding request | mgmt:catalog/contract/capital-planning-to-product-portfolio-management-funding-envelopes | mgmt:subdomain/capital-planning | - |

### mgmt:tools/operations/investor-feedback-intake

File: `ontologies/management/tools/operations/investor-feedback-intake.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/investor-feedback-intake.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| investor-feedback-intake/record-investor-feedback | command | yes | G4 proposed | `mgmt.not-found.investor-feedback-not-handed-over` draft; `mgmt.undecided.investor-named-in-feedback` draft |
| investor-feedback-intake/record-feedback-weighing | command | no | G4 proposed | `mgmt.not-found.investor-feedback-not-handed-over` draft |
| investor-feedback-intake/check-reply-against-disclosure-policy | query | yes | - | - |
| investor-feedback-intake/read-investor-feedback | query | no | G4 proposed | `mgmt.not-found.investor-feedback-not-handed-over` draft; `mgmt.not-ready.investor-feedback-not-weighed` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/investor-feedback-handling/investor-feedback | consumes | Investor feedback | mgmt:catalog/contract/existing-investor-relations-to-strategy-investor-feedback | mgmt:subdomain/existing-investor-relations | - |

### mgmt:tools/operations/ip-ownership-and-assignment-approval

File: `ontologies/management/tools/operations/ip-ownership-and-assignment-approval.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/ip-ownership-and-assignment-approval.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| ip-ownership-and-assignment-approval/read-ip-assignment-decision | query | no | - | `mgmt.not-found.ip-assignment-not-found` draft |
| ip-ownership-and-assignment-approval/propose-ip-assignment-check | command | yes | - | `mgmt.undecided.ip-assignment-approval-criteria` draft |
| ip-ownership-and-assignment-approval/approve-ip-assignment | command | yes | - | `mgmt.undecided.ip-approver-personal-stake` draft |
| ip-ownership-and-assignment-approval/decline-ip-assignment | command | no | - | - |
| ip-ownership-and-assignment-approval/approve-ip-registration | command | yes | - | `mgmt.not-ready.ip-registration-not-prepared` draft |
| ip-ownership-and-assignment-approval/decline-ip-registration | command | no | - | `mgmt.not-ready.ip-registration-not-prepared` draft |
| ip-ownership-and-assignment-approval/record-executed-ip-assignment | command | yes | - | `mgmt.not-found.ip-assignment-not-found` draft; `mgmt.undecided.ip-assignment-signatory` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/ip-assignment-preparation/prepared-ip-assignment-for-approval | consumes | The prepared IP assignment | bss:catalog/contract/intellectual-property-support-to-product-portfolio-management-ip-assignments-for-approval | bss:subdomain/intellectual-property-support | - |
| bss:event/ip-registration-preparation/prepared-ip-registration-for-approval | consumes | The prepared IP registration application | bss:catalog/contract/intellectual-property-support-to-product-portfolio-management-ip-assignments-for-approval | bss:subdomain/intellectual-property-support | - |
| mgmt:event/ip-ownership-and-assignment-approval/ip-assignment-decided | emits | The decision on the assignment: approved, or declined with its reason | bss:catalog/contract/intellectual-property-support-to-product-portfolio-management-ip-assignments-for-approval | bss:subdomain/intellectual-property-support | - |
| mgmt:event/ip-ownership-and-assignment-approval/ip-assignment-decided | emits | The decision on the assignment: approved, or declined with its reason | bss:catalog/contract/intellectual-property-support-to-product-portfolio-management-ip-assignments-for-approval | bss:subdomain/intellectual-property-support | - |
| mgmt:event/ip-ownership-and-assignment-approval/ip-registration-decided | emits | The decision on the registration: approved, or declined with its reason | bss:catalog/contract/intellectual-property-support-to-product-portfolio-management-ip-assignments-for-approval | bss:subdomain/intellectual-property-support | - |
| mgmt:event/ip-ownership-and-assignment-approval/ip-registration-decided | emits | The decision on the registration: approved, or declined with its reason | bss:catalog/contract/intellectual-property-support-to-product-portfolio-management-ip-assignments-for-approval | bss:subdomain/intellectual-property-support | - |

### mgmt:tools/operations/management-member-complaint-intake

File: `ontologies/management/tools/operations/management-member-complaint-intake.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/management-member-complaint-intake.md`. Mode human-only, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| management-member-complaint-intake/record-complaint | command | yes | - | `mgmt.undecided.management-member-complaint-content` draft |
| management-member-complaint-intake/check-complaint-route | query | yes | - | `mgmt.not-found.management-member-complaint-not-found` draft; `mgmt.undecided.listed-decider-party-to-matter` draft |
| management-member-complaint-intake/hand-over-complaint | command | yes | - | `mgmt.undecided.management-member-complaint-withdrawn` draft; `mgmt.undecided.listed-decider-party-to-matter` draft |
| management-member-complaint-intake/hand-over-complaint-to-board | command | yes | - | `mgmt.undecided.management-member-complaint-withdrawn` draft |
| management-member-complaint-intake/read-complaint | query | no | - | `mgmt.not-found.management-member-complaint-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/management-member-complaint-intake/complaint-about-a-management-team-member | emits | A complaint about a Management Team member below C-level, for investigation | mgmt:catalog/contract/governance-to-employment-separation-complaints-about-management-team-members | mgmt:subdomain/employment-separation | - |

### mgmt:tools/operations/market-intelligence-gathering

File: `ontologies/management/tools/operations/market-intelligence-gathering.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/market-intelligence-gathering.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| market-intelligence-gathering/record-market-intelligence | command | yes | - | `mgmt.provider-unavailable.market-source-not-available` draft; `mgmt.undecided.market-intelligence-sources-and-frequency` draft; `mgmt.undecided.market-material-licence-terms` draft |
| market-intelligence-gathering/record-strategic-account-input | command | yes | G3 proposed | `mgmt.not-permitted.account-input-not-gathered-by-a-person` draft; `mgmt.undecided.key-account-input-route-and-customer-data` draft |
| market-intelligence-gathering/read-market-intelligence | query | yes | - | `mgmt.not-found.market-intelligence-not-gathered` draft; `mgmt.undecided.market-intelligence-review` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/analytics-method-library/analytics-method-published | consumes | Published analytics method | bss:catalog/contract/business-analytics-methods-training-to-strategy-analytics-methods-training | bss:subdomain/business-analytics-methods-training | - |

### mgmt:tools/operations/media-relations

File: `ontologies/management/tools/operations/media-relations.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/media-relations.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| media-relations/record-enquiry | command | yes | - | `mgmt.undecided.media-enquiry-routing-from-member` draft; `mgmt.undecided.media-enquiry-referral-link-not-agreed` draft |
| media-relations/propose-answer | command | yes | G5 proposed | `mgmt.undecided.spokesperson-assignment` draft |
| media-relations/publish-answer | command | yes | G5 proposed | `mgmt.undecided.communication-correction-or-withdrawal` draft |
| media-relations/decline-enquiry | command | no | - | - |
| media-relations/list-enquiries | query | yes | - | `mgmt.not-found.media-enquiry-not-found` draft |

### mgmt:tools/operations/new-venture-authorization

File: `ontologies/management/tools/operations/new-venture-authorization.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/new-venture-authorization.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| new-venture-authorization/read-venture-decision | query | yes | - | `mgmt.not-found.venture-decision-not-found` draft |
| new-venture-authorization/propose-proposal-evaluation | command | yes | - | `mgmt.undecided.venture-authorization-criteria` draft |
| new-venture-authorization/record-venture-decision | command | yes | - | `mgmt.undecided.venture-decision-other-than-authorized-or-declined` draft |
| new-venture-authorization/hand-over-venture-decision | command | no | - | `mgmt.not-found.venture-decision-not-found` draft |
| new-venture-authorization/record-venture-envelope | command | yes | G13 part proposed | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/new-venture-proposal/venture-proposal-submitted | consumes | The venture proposal: a proposal for a new ontology or application, with its opportunity assessment, proposed ontology and business model outline | pt:catalog/contract/new-product-ontology-proposals-to-product-portfolio-management-proposals | pt:subdomain/new-product-ontology-proposals | - |
| mgmt:event/new-venture-authorization/venture-decision-returned | emits | The venture decision | mgmt:catalog/contract/product-portfolio-management-to-new-product-ontology-proposals-venture-decisions | pt:subdomain/new-product-ontology-proposals | - |
| mgmt:event/new-venture-authorization/venture-envelope-set | emits | The venture envelope set at authorization (amount, time box, milestones) | mgmt:catalog/contract/product-portfolio-management-to-accounting-financial-reporting-venture-envelope | mgmt:subdomain/accounting-financial-reporting | - |

### mgmt:tools/operations/operating-procedure-documentation

File: `ontologies/management/tools/operations/operating-procedure-documentation.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/operating-procedure-documentation.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| operating-procedure-documentation/read-operating-rule | query | yes | G2 proposed | `mgmt.not-found.operating-rule-not-documented` draft |
| operating-procedure-documentation/propose-rule-text | command | no | G2 proposed | `mgmt.undecided.operating-rule-contradicts-catalog` draft |
| operating-procedure-documentation/approve-rule-text | command | yes | P3 proposed; G2 proposed | `mgmt.undecided.operating-rule-owner-not-named` draft |
| operating-procedure-documentation/decline-rule-text | command | yes | P3 proposed; G2 proposed | `mgmt.declined.operating-rule-text-not-approved-by-owner` draft; `mgmt.undecided.operating-rule-owner-not-named` draft |
| operating-procedure-documentation/publish-operating-rule | command | yes | P3 proposed; P4 proposed; G2 proposed | `mgmt.not-ready.operating-rule-text-not-approved-by-owner` draft; `mgmt.undecided.operating-rule-owner-not-named` draft |

### mgmt:tools/operations/organization-ontology-stewardship

File: `ontologies/management/tools/operations/organization-ontology-stewardship.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/organization-ontology-stewardship.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| organization-ontology-stewardship/check-ontology-consistency | query | no | - | - |
| organization-ontology-stewardship/propose-ontology-change | command | yes | G6 proposed | `mgmt.undecided.responsibility-move-between-teams` draft |
| organization-ontology-stewardship/approve-ontology-change | command | no | - | - |
| organization-ontology-stewardship/decline-ontology-change | command | no | - | - |

### mgmt:tools/operations/outside-auditor-arrangement

File: `ontologies/management/tools/operations/outside-auditor-arrangement.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/outside-auditor-arrangement.md`. Mode ai-assisted, provider third-party, realization provider_handover (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| outside-auditor-arrangement/check-auditor-arranged | query | yes | - | - |
| outside-auditor-arrangement/record-auditor-selection | command | yes | - | `mgmt.undecided.outside-auditor-independence-and-selection-criteria` draft; `mgmt.undecided.outside-audit-scope-and-timing` draft |
| outside-auditor-arrangement/hand-over-audit-engagement | command | yes | - | `mgmt.undecided.purchase-contract-and-signature` draft; `mgmt.provider-unavailable.outside-auditor-does-not-take-engagement` draft |
| outside-auditor-arrangement/record-auditor-report | command | yes | - | `mgmt.provider-unavailable.outside-auditor-report-not-delivered` draft |

### mgmt:tools/operations/product-cover-arrangement

File: `ontologies/management/tools/operations/product-cover-arrangement.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/product-cover-arrangement.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| product-cover-arrangement/list-available-people | query | yes | G4 proposed | `mgmt.undecided.team-cannot-run-product-not-defined` draft; `mgmt.undecided.cover-people-source-not-agreed` draft; `mgmt.not-found.no-person-available-for-cover` draft |
| product-cover-arrangement/record-cover-arrangement | command | yes | P2 proposed; G4 proposed | `mgmt.undecided.team-cannot-run-product-not-defined` draft; `mgmt.not-ready.cover-not-agreed` draft; `mgmt.withdrawn.cover-person-declined` draft; `mgmt.undecided.cover-terms-not-defined` draft |
| product-cover-arrangement/notify-cover-arranged | event | yes | P2 proposed | `mgmt.not-found.cover-arrangement-not-found` draft |
| product-cover-arrangement/record-product-return | command | yes | - | `mgmt.undecided.product-return-readiness-not-defined` draft; `mgmt.not-found.cover-arrangement-not-found` draft |
| product-cover-arrangement/read-cover | query | yes | - | `mgmt.not-found.cover-arrangement-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/product-cover-arrangement/cover-arranged | emits | The cover arranged | mgmt:catalog/contract/product-portfolio-management-to-product-succession-continuity-cover-for-a-product-whose-team-cannot-run-it | pt:subdomain/product-succession-continuity | - |
| mgmt:event/product-cover-arrangement/product-returned-to-team | emits | The return of the product to a team | mgmt:catalog/contract/product-portfolio-management-to-product-succession-continuity-cover-for-a-product-whose-team-cannot-run-it | pt:subdomain/product-succession-continuity | - |

### mgmt:tools/operations/product-sale-and-spin-off

File: `ontologies/management/tools/operations/product-sale-and-spin-off.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/product-sale-and-spin-off.md`. Mode ai-assisted, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| product-sale-and-spin-off/read-product-sale | query | yes | G3 proposed | `mgmt.not-found.product-sale-not-found` draft |
| product-sale-and-spin-off/propose-product-sale-case | command | no | G3 proposed | - |
| product-sale-and-spin-off/record-product-sale-decision | command | no | G3 proposed | - |
| product-sale-and-spin-off/issue-departure-signal | command | yes | - | `mgmt.undecided.departure-signal-not-agreed` draft; `mgmt.undecided.redeployment-before-separation` draft |
| product-sale-and-spin-off/record-product-sale-closing | command | yes | - | `mgmt.undecided.transaction-signatory-not-named` draft; `mgmt.undecided.sale-proceeds-handover-not-agreed` draft |

### mgmt:tools/operations/product-succession-and-retirement

File: `ontologies/management/tools/operations/product-succession-and-retirement.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/product-succession-and-retirement.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| product-succession-and-retirement/read-succession-decision | query | yes | - | `mgmt.not-found.succession-decision-not-found` draft |
| product-succession-and-retirement/propose-succession-options | command | yes | - | `mgmt.undecided.succession-decision-criteria` draft |
| product-succession-and-retirement/record-succession-decision | command | yes | - | - |
| product-succession-and-retirement/publish-succession-decision | command | yes | - | - |
| product-succession-and-retirement/issue-departure-signal | command | yes | - | `mgmt.undecided.departure-signal-not-agreed` draft; `mgmt.undecided.redeployment-before-separation` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/product-retirement-execution/retirement-steps-done | consumes | The report that the team's steps of a retirement are done, sent once when the last step of the plan is recorded | pt:catalog/contract/product-succession-continuity-to-product-portfolio-management-retirement-completion | pt:subdomain/product-succession-continuity | - |
| mgmt:event/product-succession-and-retirement/retirement-completion-confirmed | emits | Product portfolio management's confirmation that the retirement is complete (data kept under a legal hold or the retention schedule counted as complete), or which step it does not accept as done | pt:catalog/contract/product-succession-continuity-to-product-portfolio-management-retirement-completion | pt:subdomain/product-succession-continuity | - |

### mgmt:tools/operations/product-team-rebuilding

File: `ontologies/management/tools/operations/product-team-rebuilding.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/product-team-rebuilding.md`. Mode human-only, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| product-team-rebuilding/read-rebuilding-status | query | yes | - | - |
| product-team-rebuilding/record-rebuilding-start | command | yes | P1 part proposed | `mgmt.undecided.team-loss-not-defined` draft |
| product-team-rebuilding/record-member-choice | command | yes | P1 part proposed; G5 proposed | `mgmt.not-found.no-person-available-for-team` draft; `mgmt.withdrawn.chosen-person-declined` draft; `mgmt.undecided.remaining-members-object-to-choice` draft |
| product-team-rebuilding/hand-over-chosen-member | command | yes | P1 part proposed | `mgmt.withdrawn.chosen-person-declined` draft |
| product-team-rebuilding/record-return-of-hiring | command | yes | G2 part proposed | - |

### mgmt:tools/operations/reserved-authority-definition

File: `ontologies/management/tools/operations/reserved-authority-definition.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/reserved-authority-definition.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| reserved-authority-definition/propose-definition-change | command | no | - | - |
| reserved-authority-definition/publish-definition | command | yes | - | - |
| reserved-authority-definition/read-definition | query | yes | P2 part proposed | `mgmt.not-found.reserved-authority-definition-not-in-force` draft |
| reserved-authority-definition/check-matter | query | yes | P2 part proposed | `mgmt.not-found.reserved-authority-definition-not-in-force` draft |

### mgmt:tools/operations/risk-appetite-setting

File: `ontologies/management/tools/operations/risk-appetite-setting.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/risk-appetite-setting.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| risk-appetite-setting/propose-risk-appetite | command | yes | - | - |
| risk-appetite-setting/request-risk-appetite-approval | command | no | - | - |
| risk-appetite-setting/record-approved-risk-appetite | command | no | - | - |
| risk-appetite-setting/read-risk-appetite | query | no | - | - |

### mgmt:tools/operations/signing-authority-register

File: `ontologies/management/tools/operations/signing-authority-register.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/signing-authority-register.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| signing-authority-register/check-signing-authority | query | yes | P1 part proposed; G2 proposed | `mgmt.undecided.signing-authority-not-defined` draft |
| signing-authority-register/read-signing-authority-register | query | yes | G6 proposed | `mgmt.undecided.signing-authority-not-defined` draft |
| signing-authority-register/propose-signing-authority-change | command | yes | G6 proposed | `mgmt.undecided.signing-authority-not-defined` draft; `mgmt.undecided.authority-holder-change-signal-not-agreed` draft |
| signing-authority-register/record-leaver-authority-removal | command | yes | - | `mgmt.undecided.signing-authority-not-defined` draft |
| signing-authority-register/approve-signing-authority-change | command | no | - | `mgmt.not-found.signing-authority-change-not-found` draft |
| signing-authority-register/decline-signing-authority-change | command | no | G6 proposed | `mgmt.not-found.signing-authority-change-not-found` draft; `mgmt.declined.signing-authority-change-declined` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/signing-authority-register/signing-authority-changed | emits | That the signing authority or the bank mandate has changed | mgmt:catalog/contract/governance-to-capital-planning-signing-authority-and-the-bank-mandate | mgmt:subdomain/capital-planning | - |

### mgmt:tools/operations/strategic-partnership-planning

File: `ontologies/management/tools/operations/strategic-partnership-planning.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/strategic-partnership-planning.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| strategic-partnership-planning/record-potential-partner | command | yes | - | `mgmt.undecided.partner-handover-not-agreed` draft |
| strategic-partnership-planning/propose-partnership-plan | command | yes | - | - |
| strategic-partnership-planning/record-partnership-decision | command | yes | - | `mgmt.withdrawn.partner-withdrew-before-agreement` draft |
| strategic-partnership-planning/hand-over-partnership-plan | command | yes | G1 part proposed | `mgmt.undecided.partner-handover-not-agreed` draft; `mgmt.undecided.partnership-after-screening-block` draft |
| strategic-partnership-planning/read-partnership-plan | query | no | - | `mgmt.not-found.partnership-plan-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/research-partnership-coordination/partnership-agreement-requested | consumes | Request for the Management Team's agreement to a research partnership | tech:catalog/contract/technology-research-experiments-to-strategy-research-partnership-agreement | tech:subdomain/technology-research-experiments | - |
| mgmt:event/strategic-partnership-planning/research-partnership-decided | emits | The Management Team's answer on a research partnership (agreed by consensus, or refused with the reason) | tech:catalog/contract/technology-research-experiments-to-strategy-research-partnership-agreement | tech:subdomain/technology-research-experiments | - |

### mgmt:tools/operations/strategic-theme-setting

File: `ontologies/management/tools/operations/strategic-theme-setting.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/strategic-theme-setting.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| strategic-theme-setting/read-themes-and-goals | query | yes | - | - |
| strategic-theme-setting/propose-themes-and-goals | command | yes | - | - |
| strategic-theme-setting/record-themes-and-goals | command | no | - | - |
| strategic-theme-setting/publish-themes-and-goals | command | yes | - | `mgmt.undecided.themes-changed-while-relied-on` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/strategic-theme-setting/strategic-priorities-published | emits | The strategic priorities | mgmt:catalog/contract/strategy-to-capital-planning-strategic-priorities | mgmt:subdomain/capital-planning | - |
| mgmt:event/strategic-theme-setting/strategic-themes-published | emits | The strategic themes | mgmt:catalog/contract/strategy-to-product-roadmap-improvement-strategic-themes | pt:subdomain/product-roadmap-improvement | - |

### mgmt:tools/operations/team-failure-determination

File: `ontologies/management/tools/operations/team-failure-determination.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/team-failure-determination.md`. Mode ai-assisted, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| team-failure-determination/check-signals | query | yes | - | `mgmt.not-ready.product-results-missing` draft; `mgmt.undecided.failing-criteria-not-defined` draft; `mgmt.undecided.failure-of-team-other-than-product-team` draft |
| team-failure-determination/propose-determination | command | yes | - | `mgmt.not-ready.product-results-missing` draft; `mgmt.undecided.failing-criteria-not-defined` draft; `mgmt.undecided.team-hearing-before-determination` draft |
| team-failure-determination/record-determination | command | yes | - | `mgmt.undecided.failure-determination-as-termination-referral` draft; `mgmt.undecided.failure-of-team-other-than-product-team` draft |
| team-failure-determination/read-determination | query | yes | - | `mgmt.not-found.team-failure-determination-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/team-failure-determination/product-and-delivery-risk-passed | emits | The product and delivery risk | mgmt:catalog/contract/product-portfolio-management-to-enterprise-risk-product-and-delivery-risk | mgmt:subdomain/enterprise-risk | - |

### mgmt:tools/operations/tmlu-procedure-stewardship

File: `ontologies/management/tools/operations/tmlu-procedure-stewardship.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/tmlu-procedure-stewardship.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| tmlu-procedure-stewardship/read-procedures | query | yes | - | - |
| tmlu-procedure-stewardship/propose-procedure-change | command | yes | - | - |
| tmlu-procedure-stewardship/approve-procedure-change | command | yes | - | `mgmt.undecided.tmlu-procedures-changed-mid-negotiation` draft |
| tmlu-procedure-stewardship/record-original-custody | command | yes | - | - |
| tmlu-procedure-stewardship/hand-over-original | command | yes | - | `mgmt.undecided.original-tmlu-after-case` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/tmlu-procedure-stewardship/tmlu-procedures-in-force | emits | The TMLU procedures in force | mgmt:catalog/contract/governance-to-tmlu-facilitation-tmlu-procedures | bss:subdomain/tmlu-facilitation | - |
| mgmt:event/tmlu-procedure-stewardship/tmlu-procedures-in-force | emits | The TMLU procedures in force | mgmt:catalog/contract/governance-to-bss-responsibilities-tmlus-tmlu-procedures | bss:subdomain/responsibilities-tmlus | - |
| mgmt:event/tmlu-procedure-stewardship/tmlu-procedures-in-force | emits | The TMLU procedures in force | mgmt:catalog/contract/governance-to-responsibilities-tmlus-tmlu-procedures | mgmt:subdomain/responsibilities-tmlus | - |
| mgmt:event/tmlu-procedure-stewardship/original-tmlu-supplied | emits | The original TMLU, supplied to the case | mgmt:catalog/contract/governance-to-employment-separation-original-tmlus | mgmt:subdomain/employment-separation | - |
| pt:event/tmlu-record-keeping/tmlu-original-handed-over | consumes | The member's original TMLU record, with the fact and date of the hand-over, for a termination case | pt:catalog/contract/responsibilities-tmlus-to-governance-original-tmlu | pt:subdomain/responsibilities-tmlus | - |
| tech:event/tmlu-record-keeping/tmlu-original-handed-over | consumes | The original of the member's TMLU, handed over when a termination case concerning the member has started; the team keeps a marked copy | tech:catalog/contract/responsibilities-tmlus-to-governance-original-tmlu | tech:subdomain/responsibilities-tmlus | - |

### mgmt:tools/operations/venture-establishment

File: `ontologies/management/tools/operations/venture-establishment.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/venture-establishment.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| venture-establishment/read-establishment-status | query | yes | - | - |
| venture-establishment/propose-venture-mandate | command | yes | G7 proposed | `mgmt.undecided.venture-mandate-not-defined` draft |
| venture-establishment/record-venture-established | command | yes | - | `mgmt.undecided.venture-mandate-not-defined` draft |
| venture-establishment/hand-over-team-capacity-needs | command | no | - | - |
| venture-establishment/record-first-member-choice | command | yes | P3 part proposed; G7 proposed | `mgmt.not-found.no-person-available-for-team` draft; `mgmt.withdrawn.chosen-person-declined` draft |
| venture-establishment/hand-over-first-member | command | yes | P3 part proposed | `mgmt.withdrawn.chosen-person-declined` draft |
| venture-establishment/record-establishment-end | command | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/venture-establishment/team-capacity-needs-stated | emits | Team capacity needs | mgmt:catalog/contract/product-portfolio-management-to-talent-acquisition-team-capacity-needs | mgmt:subdomain/talent-acquisition | - |

### mgmt:tools/operations/vision-and-mission-stewardship

File: `ontologies/management/tools/operations/vision-and-mission-stewardship.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/vision-and-mission-stewardship.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| vision-and-mission-stewardship/propose-vision-and-mission | command | yes | - | - |
| vision-and-mission-stewardship/record-vision-and-mission-decision | command | yes | - | `mgmt.undecided.vision-and-mission-changed-while-relied-on` draft |
| vision-and-mission-stewardship/check-themes-alignment | query | yes | - | `mgmt.not-found.vision-and-mission-not-set` draft; `mgmt.undecided.themes-not-aligned-with-vision-and-mission` draft |
| vision-and-mission-stewardship/read-vision-and-mission | query | yes | - | `mgmt.not-found.vision-and-mission-not-set` draft |

