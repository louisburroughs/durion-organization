# Round 7 review list: bss-people-enablement

14 tool designs of your own (55 operations); 18 events where you are the other side.

The pre-check columns were computed by script from the accepted contracts and error vocabularies: "Terms cited that are not decided" lists each precondition (P) or guarantee (G) number the operation cites that the contract marks *Proposed* (whole or in part) or no longer has; "Codes not accepted" lists each error code whose status is draft or retired, or that no vocabulary defines. "-" means none.

## Your own

### bss:tools/operations/applicant-record-keeping

File: `ontologies/business-support/tools/operations/applicant-record-keeping.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/applicant-record-keeping.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| applicant-record-keeping/record-screening-step | command | yes | - | `bss.not-found.no-applicant-record-held` draft; `bss.undecided.candidate-privacy-requirements` draft |
| applicant-record-keeping/read-applicant-record | query | yes | G4 proposed | `bss.not-found.no-applicant-record-held` draft; `bss.not-permitted.applicant-record-of-another-team` draft; `bss.undecided.applicant-record-access-rules` draft |
| applicant-record-keeping/list-applicant-records | query | yes | - | `bss.not-found.no-applicant-record-held` draft; `bss.undecided.applicant-record-access-rules` draft |

### bss:tools/operations/application-intake

File: `ontologies/business-support/tools/operations/application-intake.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/application-intake.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| application-intake/record-application | command | yes | - | `bss.undecided.intake-without-screening-request` draft; `bss.undecided.candidate-privacy-requirements` draft |
| application-intake/record-partner-shortlist | command | yes | - | `bss.undecided.shortlist-from-unengaged-partner` draft; `bss.undecided.intake-without-screening-request` draft; `bss.undecided.candidate-privacy-requirements` draft |
| application-intake/list-filed-applications | query | no | - | - |

### bss:tools/operations/external-training-programme-sourcing

File: `ontologies/business-support/tools/operations/external-training-programme-sourcing.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/external-training-programme-sourcing.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| external-training-programme-sourcing/record-provider-comparison | command | yes | - | `bss.undecided.outside-programme-beyond-people-practice` draft; `bss.undecided.participant-data-for-outside-programme` draft |
| external-training-programme-sourcing/record-fit-judgment | command | yes | - | - |
| external-training-programme-sourcing/propose-adapted-programme | command | yes | - | `bss.undecided.adaptation-rights-in-provider-materials` draft; `bss.undecided.participant-data-for-outside-programme` draft; `bss.undecided.outside-training-programme-not-delivered` draft |
| external-training-programme-sourcing/list-outside-programmes | query | yes | - | `bss.not-found.no-outside-training-programme-recorded` draft; `bss.undecided.programmes-offered-to-technical-team` draft; `bss.undecided.outside-programme-beyond-people-practice` draft |

### bss:tools/operations/hiring-and-interviewing-training

File: `ontologies/business-support/tools/operations/hiring-and-interviewing-training.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/hiring-and-interviewing-training.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| hiring-and-interviewing-training/propose-materials-release | command | yes | - | - |
| hiring-and-interviewing-training/approve-materials-release | command | no | - | - |
| hiring-and-interviewing-training/read-current-materials | query | no | P2 part proposed | `bss.not-ready.materials-release-under-revision` draft |
| hiring-and-interviewing-training/record-training-delivered | command | yes | P2 part proposed | - |
| hiring-and-interviewing-training/record-release-under-revision | command | no | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/member-selection-and-hiring/training-requested | consumes | Request for training | bss:catalog/contract/people-practice-training-materials-to-membership-hiring-training | pt:subdomain/membership-hiring | - |
| bss:event/hiring-and-interviewing-training/current-materials | emits | Current hiring and interviewing materials | bss:catalog/contract/people-practice-training-materials-to-membership-hiring-training | pt:subdomain/membership-hiring | - |
| bss:event/hiring-and-interviewing-training/training-delivered | emits | Training delivered | bss:catalog/contract/people-practice-training-materials-to-membership-hiring-training | pt:subdomain/membership-hiring | - |
| bss:event/member-selection/training-requested | consumes | Request for training | bss:catalog/contract/people-practice-training-materials-to-bss-membership-hiring-training | bss:subdomain/membership-hiring | - |
| mgmt:event/member-selection/training-requested | consumes | Request for training | bss:catalog/contract/people-practice-training-materials-to-mgmt-membership-hiring-training | mgmt:subdomain/membership-hiring | - |
| tech:event/member-selection/hiring-practice-training-requested | consumes | Request for training | bss:catalog/contract/people-practice-training-materials-to-tech-membership-hiring-training | tech:subdomain/membership-hiring | - |
| bss:event/hiring-and-interviewing-training/training-delivered | emits | Training delivered | bss:catalog/contract/people-practice-training-materials-to-bss-membership-hiring-training | bss:subdomain/membership-hiring | - |
| bss:event/hiring-and-interviewing-training/training-delivered | emits | Training delivered | bss:catalog/contract/people-practice-training-materials-to-mgmt-membership-hiring-training | mgmt:subdomain/membership-hiring | - |
| bss:event/hiring-and-interviewing-training/training-delivered | emits | Training delivered | bss:catalog/contract/people-practice-training-materials-to-tech-membership-hiring-training | tech:subdomain/membership-hiring | - |
| bss:event/hiring-and-interviewing-training/current-materials | emits | Current hiring and interviewing materials | bss:catalog/contract/people-practice-training-materials-to-bss-membership-hiring-training | bss:subdomain/membership-hiring | - |
| bss:event/hiring-and-interviewing-training/current-materials | emits | Current hiring and interviewing materials | bss:catalog/contract/people-practice-training-materials-to-mgmt-membership-hiring-training | mgmt:subdomain/membership-hiring | - |
| bss:event/hiring-and-interviewing-training/current-materials | emits | Current hiring and interviewing materials | bss:catalog/contract/people-practice-training-materials-to-tech-membership-hiring-training | tech:subdomain/membership-hiring | - |

### bss:tools/operations/non-hire-record-disposal

File: `ontologies/business-support/tools/operations/non-hire-record-disposal.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/non-hire-record-disposal.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| non-hire-record-disposal/record-end-of-hiring | command | yes | - | - |
| non-hire-record-disposal/check-disposal-due | query | no | - | - |
| non-hire-record-disposal/dispose-non-hire-records | command | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/member-selection-and-hiring/hiring-ended | consumes | End of the hiring | bss:catalog/contract/candidate-screening-support-to-membership-hiring-screened-candidates | pt:subdomain/membership-hiring | - |

### bss:tools/operations/onboarding-and-feedback-materials

File: `ontologies/business-support/tools/operations/onboarding-and-feedback-materials.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/onboarding-and-feedback-materials.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| onboarding-and-feedback-materials/propose-materials-release | command | yes | P2 part proposed; G5 proposed | `bss.undecided.changed-obligation-content-for-materials` draft; `bss.undecided.technical-onboarding-boundary` draft; `bss.undecided.outside-training-programme-not-delivered` draft |
| onboarding-and-feedback-materials/approve-materials-release | command | yes | G5 proposed | `bss.declined.materials-release-not-accepted` draft; `bss.undecided.materials-revised-during-use` draft |
| onboarding-and-feedback-materials/read-current-materials | query | yes | P2 part proposed; G5 proposed | `bss.not-ready.materials-release-not-approved` draft; `bss.not-ready.materials-release-under-revision` draft |
| onboarding-and-feedback-materials/record-training-delivered | command | yes | P2 part proposed | `bss.undecided.technical-onboarding-boundary` draft; `bss.undecided.outside-training-programme-not-delivered` draft; `bss.undecided.materials-revised-during-use` draft |
| onboarding-and-feedback-materials/record-release-under-revision | command | no | - | - |

### bss:tools/operations/people-practice-materials-feedback

File: `ontologies/business-support/tools/operations/people-practice-materials-feedback.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/people-practice-materials-feedback.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| people-practice-materials-feedback/record-materials-feedback | command | no | - | - |
| people-practice-materials-feedback/record-training-gap | command | no | - | - |
| people-practice-materials-feedback/read-materials-feedback | query | no | - | - |
| people-practice-materials-feedback/dispose-expired-feedback | command | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/learning-effectiveness-review/materials-feedback-handed-over | consumes | Technical Team's aggregated feedback on the materials and training | tech:catalog/contract/mentoring-skill-growth-to-people-practice-training-materials-materials-and-training-feedback | tech:subdomain/mentoring-skill-growth | - |

### bss:tools/operations/preliminary-candidate-screening

File: `ontologies/business-support/tools/operations/preliminary-candidate-screening.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/preliminary-candidate-screening.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| preliminary-candidate-screening/propose-screening-result | command | yes | - | `bss.undecided.screening-criteria` draft; `bss.undecided.no-candidate-passed-filter` draft |
| preliminary-candidate-screening/approve-screening-result | command | yes | - | - |
| preliminary-candidate-screening/read-screening-result | query | no | - | `bss.undecided.candidates-not-passed` draft; `bss.undecided.screening-result-challenge` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/member-selection-and-hiring/screening-requested | consumes | Screening request | bss:catalog/contract/candidate-screening-support-to-membership-hiring-screened-candidates | pt:subdomain/membership-hiring | - |
| bss:event/preliminary-candidate-screening/screened-candidates | emits | Screened candidates | bss:catalog/contract/candidate-screening-support-to-membership-hiring-screened-candidates | pt:subdomain/membership-hiring | - |
| bss:event/member-selection/screening-requested | consumes | Screening request | bss:catalog/contract/candidate-screening-support-to-bss-membership-hiring-screened-candidates | bss:subdomain/membership-hiring | - |
| mgmt:event/member-selection/screening-requested | consumes | Screening request | bss:catalog/contract/candidate-screening-support-to-mgmt-membership-hiring-screened-candidates | mgmt:subdomain/membership-hiring | - |
| tech:event/member-selection/candidate-screening-requested | consumes | Screening request | bss:catalog/contract/candidate-screening-support-to-tech-membership-hiring-screened-candidates | tech:subdomain/membership-hiring | - |
| bss:event/preliminary-candidate-screening/screened-candidates | emits | Screened candidates | bss:catalog/contract/candidate-screening-support-to-bss-membership-hiring-screened-candidates | bss:subdomain/membership-hiring | - |
| bss:event/preliminary-candidate-screening/screened-candidates | emits | Screened candidates | bss:catalog/contract/candidate-screening-support-to-mgmt-membership-hiring-screened-candidates | mgmt:subdomain/membership-hiring | - |
| bss:event/preliminary-candidate-screening/screened-candidates | emits | Screened candidates | bss:catalog/contract/candidate-screening-support-to-tech-membership-hiring-screened-candidates | tech:subdomain/membership-hiring | - |

### bss:tools/operations/recruiting-partner-engagement-support

File: `ontologies/business-support/tools/operations/recruiting-partner-engagement-support.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/recruiting-partner-engagement-support.md`. Mode ai-assisted, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| recruiting-partner-engagement-support/request-engagement-support | command | no | - | - |
| recruiting-partner-engagement-support/hand-over-contract-drafting-request | command | yes | - | - |
| recruiting-partner-engagement-support/record-agreed-terms | command | yes | - | - |
| recruiting-partner-engagement-support/record-signed-contract | command | yes | - | `bss.undecided.delegated-limit-values` draft |
| recruiting-partner-engagement-support/hand-over-contract-for-signature | command | yes | - | `bss.undecided.delegated-limit-values` draft |
| recruiting-partner-engagement-support/request-partner-recheck | command | no | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/vendor-security-requirements/vendor-assessment-result-approved | consumes | Vendor security check result | bss:catalog/contract/vendor-security-requirements | bss:subdomain/security-policy-risk | - |
| bss:event/data-protection-impact-checks/privacy-check-result-approved | consumes | Privacy impact check result | bss:catalog/contract/data-protection-impact-checks | bss:subdomain/privacy-data-protection | - |
| pt:event/member-selection-and-hiring/partner-engagement-help-requested | consumes | Request for help engaging a partner, with the chosen partner | bss:catalog/contract/recruiting-partner-sourcing-to-membership-hiring-fitting-partners | pt:subdomain/membership-hiring | - |
| bss:event/recruiting-partner-engagement-support/partner-contract-signed | emits | Signed partner contract | bss:catalog/contract/recruiting-partner-sourcing-to-membership-hiring-fitting-partners | pt:subdomain/membership-hiring | - |

### bss:tools/operations/recruiting-partner-performance-review

File: `ontologies/business-support/tools/operations/recruiting-partner-performance-review.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/recruiting-partner-performance-review.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| recruiting-partner-performance-review/record-partner-results | command | yes | - | `bss.undecided.partner-performance-measures` draft; `bss.undecided.partner-results-handover-message` draft; `bss.undecided.candidate-privacy-requirements` draft |
| recruiting-partner-performance-review/record-partner-performance-summary | command | yes | G2 proposed | `bss.not-found.no-partner-results-held` draft; `bss.undecided.partner-performance-measures` draft |
| recruiting-partner-performance-review/read-partner-performance-summary | query | yes | G2 proposed; G6 proposed | `bss.not-found.no-partner-results-held` draft; `bss.undecided.partner-results-handover-message` draft |
| recruiting-partner-performance-review/list-partner-performance-summaries | query | no | G2 proposed | `bss.not-found.no-partner-results-held` draft |

### bss:tools/operations/recruiting-partner-search

File: `ontologies/business-support/tools/operations/recruiting-partner-search.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/recruiting-partner-search.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| recruiting-partner-search/propose-partner-recommendation | command | yes | - | `bss.undecided.delegated-limit-values` draft |
| recruiting-partner-search/approve-partner-recommendation | command | no | G1 part proposed | `bss.undecided.delegated-limit-values` draft |
| recruiting-partner-search/hand-over-partner-requirements | command | no | - | - |
| recruiting-partner-search/read-partner-recommendation | query | no | G1 part proposed | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/vendor-security-requirements/vendor-assessment-result-approved | consumes | Check results for a partner who will handle personal data | bss:catalog/contract/vendor-security-requirements | bss:subdomain/security-policy-risk | - |
| bss:event/data-protection-impact-checks/privacy-check-result-approved | consumes | Check results for a partner who will handle personal data | bss:catalog/contract/data-protection-impact-checks | bss:subdomain/privacy-data-protection | - |
| bss:event/recruiting-partner-search/partner-recommendation-approved | emits | Fitting recruiting partners, with the sourcing advice | bss:catalog/contract/recruiting-partner-sourcing-to-membership-hiring-fitting-partners | pt:subdomain/membership-hiring | - |
| pt:event/member-selection-and-hiring/partner-search-requested | consumes | Request to find recruiting partners | bss:catalog/contract/recruiting-partner-sourcing-to-membership-hiring-fitting-partners | pt:subdomain/membership-hiring | - |

### bss:tools/operations/role-and-pay-framework-alignment

File: `ontologies/business-support/tools/operations/role-and-pay-framework-alignment.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/role-and-pay-framework-alignment.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| role-and-pay-framework-alignment/check-materials-alignment | query | no | - | - |
| role-and-pay-framework-alignment/propose-materials-correction | command | no | - | `bss.undecided.framework-change-during-open-vacancy` draft |
| role-and-pay-framework-alignment/approve-materials-correction | command | no | - | `bss.undecided.framework-change-during-open-vacancy` draft |
| role-and-pay-framework-alignment/hand-over-framework-fault-referral | command | no | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/role-and-pay-frameworks/frameworks-published-for-training | consumes | The role and pay frameworks, as published | mgmt:catalog/contract/talent-acquisition-to-people-practice-training-materials-role-and-pay-frameworks | mgmt:subdomain/talent-acquisition | - |

### bss:tools/operations/screening-criteria-definition

File: `ontologies/business-support/tools/operations/screening-criteria-definition.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/screening-criteria-definition.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| screening-criteria-definition/propose-screening-criteria | command | yes | - | - |
| screening-criteria-definition/record-agreed-criteria | command | yes | - | `bss.undecided.criteria-disagreement` draft; `bss.undecided.criteria-change-during-screening` draft |
| screening-criteria-definition/read-screening-criteria | query | no | - | - |

### bss:tools/operations/training-provider-review

File: `ontologies/business-support/tools/operations/training-provider-review.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/training-provider-review.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| training-provider-review/record-provider-results | command | yes | - | `bss.undecided.provider-performance-measures` draft |
| training-provider-review/record-provider-performance-summary | command | yes | - | `bss.not-found.no-provider-results-held` draft; `bss.undecided.provider-performance-measures` draft |
| training-provider-review/read-provider-performance-summary | query | yes | G5 proposed | `bss.not-found.no-provider-results-held` draft |
| training-provider-review/list-provider-performance-summaries | query | no | - | `bss.not-found.no-provider-results-held` draft |

## Other side (flag only what misstates your side)

| Event | Direction (for the home file) | Fact | Contract between domains | Home file | Home agent |
|---|---|---|---|---|---|
| mgmt:event/member-selection/screening-requested | emits | Screening request | bss:catalog/contract/candidate-screening-support-to-mgmt-membership-hiring-screened-candidates | ontologies/management/tools/operations/member-selection.yaml | mgmt-team-management |
| mgmt:event/member-selection/training-requested | emits | Request for training | bss:catalog/contract/people-practice-training-materials-to-mgmt-membership-hiring-training | ontologies/management/tools/operations/member-selection.yaml | mgmt-team-management |
| mgmt:event/role-and-pay-frameworks/frameworks-published-for-training | emits | The role and pay frameworks, as published | mgmt:catalog/contract/talent-acquisition-to-people-practice-training-materials-role-and-pay-frameworks | ontologies/management/tools/operations/role-and-pay-frameworks.yaml | mgmt-human-resources |
| bss:event/data-protection-impact-checks/privacy-check-result-approved | emits | That a privacy impact check on a recruiting partner has been approved: the partner (for a sole trader, the firm's trading name only), the result (passed or not passed) and the date | bss:catalog/contract/data-protection-impact-checks | ontologies/business-support/tools/operations/data-protection-impact-checks.yaml | bss-data-management-security |
| bss:event/member-selection/screening-requested | emits | That the Business Support Team has an open vacancy and asks for preliminary screening; no candidate data | bss:catalog/contract/candidate-screening-support-to-bss-membership-hiring-screened-candidates | ontologies/business-support/tools/operations/member-selection.yaml | bss-team-management |
| bss:event/member-selection/training-requested | emits | That the Business Support Team wants hiring and interviewing training; names only the members who ask, no candidate data | bss:catalog/contract/people-practice-training-materials-to-bss-membership-hiring-training | ontologies/business-support/tools/operations/member-selection.yaml | bss-team-management |
| bss:event/preliminary-candidate-screening/screened-candidates | consumes | Screened candidates for the team's own vacancy, with the reasons each passed | bss:catalog/contract/candidate-screening-support-to-bss-membership-hiring-screened-candidates | ontologies/business-support/tools/operations/member-selection.yaml | bss-team-management |
| tech:event/learning-effectiveness-review/materials-feedback-handed-over | emits | Technical Team's aggregated feedback on the materials and training | tech:catalog/contract/mentoring-skill-growth-to-people-practice-training-materials-materials-and-training-feedback | ontologies/technical/tools/operations/learning-effectiveness-review.yaml | tech-talent-development |
| tech:event/member-selection/candidate-screening-requested | emits | Screening request | bss:catalog/contract/candidate-screening-support-to-tech-membership-hiring-screened-candidates | ontologies/technical/tools/operations/member-selection.yaml | tech-team-management |
| tech:event/member-selection/hiring-practice-training-requested | emits | Request for training | bss:catalog/contract/people-practice-training-materials-to-tech-membership-hiring-training | ontologies/technical/tools/operations/member-selection.yaml | tech-team-management |
| pt:event/member-selection-and-hiring/partner-search-requested | emits | Request to find recruiting partners | bss:catalog/contract/recruiting-partner-sourcing-to-membership-hiring-fitting-partners | ontologies/product-team/tools/operations/member-selection-and-hiring.yaml | pt-management |
| pt:event/member-selection-and-hiring/partner-engagement-help-requested | emits | Request for help engaging a partner, with the chosen partner | bss:catalog/contract/recruiting-partner-sourcing-to-membership-hiring-fitting-partners | ontologies/product-team/tools/operations/member-selection-and-hiring.yaml | pt-management |
| bss:event/recruiting-partner-search/partner-recommendation-approved | consumes | Fitting recruiting partners, with the sourcing advice and the check results | bss:catalog/contract/recruiting-partner-sourcing-to-membership-hiring-fitting-partners | ontologies/product-team/tools/operations/member-selection-and-hiring.yaml | pt-management |
| bss:event/recruiting-partner-engagement-support/partner-contract-signed | consumes | Signed partner contract | bss:catalog/contract/recruiting-partner-sourcing-to-membership-hiring-fitting-partners | ontologies/product-team/tools/operations/member-selection-and-hiring.yaml | pt-management |
| pt:event/member-selection-and-hiring/screening-requested | emits | Screening request | bss:catalog/contract/candidate-screening-support-to-membership-hiring-screened-candidates | ontologies/product-team/tools/operations/member-selection-and-hiring.yaml | pt-management |
| pt:event/member-selection-and-hiring/training-requested | emits | Request for training | bss:catalog/contract/people-practice-training-materials-to-membership-hiring-training | ontologies/product-team/tools/operations/member-selection-and-hiring.yaml | pt-management |
| pt:event/member-selection-and-hiring/hiring-ended | emits | End of the hiring, for the vacancy only, with its reason (taken on, vacancy withdrawn, or given up with nobody selected) | bss:catalog/contract/candidate-screening-support-to-membership-hiring-screened-candidates | ontologies/product-team/tools/operations/member-selection-and-hiring.yaml | pt-management |
| bss:event/preliminary-candidate-screening/screened-candidates | consumes | Screened candidates | bss:catalog/contract/candidate-screening-support-to-membership-hiring-screened-candidates | ontologies/product-team/tools/operations/member-selection-and-hiring.yaml | pt-management |
