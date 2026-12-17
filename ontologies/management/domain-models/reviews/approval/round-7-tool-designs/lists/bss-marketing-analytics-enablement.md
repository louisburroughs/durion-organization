# Round 7 review list: bss-marketing-analytics-enablement

10 tool designs of your own (55 operations); 4 events where you are the other side.

The pre-check columns were computed by script from the accepted contracts and error vocabularies: "Terms cited that are not decided" lists each precondition (P) or guarantee (G) number the operation cites that the contract marks *Proposed* (whole or in part) or no longer has; "Codes not accepted" lists each error code whose status is draft or retired, or that no vocabulary defines. "-" means none.

## Your own

### bss:tools/operations/analytics-data-use-guidance

File: `ontologies/business-support/tools/operations/analytics-data-use-guidance.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/analytics-data-use-guidance.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| analytics-data-use-guidance/read-data-use-guidance | query | yes | - | `bss.not-found.no-data-use-guidance-published` draft; `bss.undecided.privacy-jurisdictions-in-scope` draft |
| analytics-data-use-guidance/propose-data-use-guidance | command | yes | G2 proposed; G5 proposed | `bss.undecided.privacy-jurisdictions-in-scope` draft; `bss.undecided.data-use-guidance-after-requirement-change` draft |
| analytics-data-use-guidance/approve-data-use-guidance | command | yes | P3 proposed; G2 proposed; G5 proposed | `bss.declined.data-use-guidance-draft-not-accepted` draft |

### bss:tools/operations/analytics-method-library

File: `ontologies/business-support/tools/operations/analytics-method-library.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/analytics-method-library.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| analytics-method-library/propose-method-release | command | yes | G2 part proposed | `bss.undecided.team-practice-sharing` draft |
| analytics-method-library/approve-method-release | command | yes | P2 part proposed; G2 part proposed | `bss.declined.analytics-method-draft-not-accepted` draft |
| analytics-method-library/read-published-method | query | yes | G2 part proposed | `bss.not-ready.analytics-method-not-approved` draft |
| analytics-method-library/propose-review-outcome | command | yes | - | - |
| analytics-method-library/approve-review-outcome | command | yes | - | `bss.declined.analytics-method-review-not-accepted` draft |
| analytics-method-library/withdraw-retired-method | command | yes | - | - |
| analytics-method-library/read-archived-method | query | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/analytics-method-library/analytics-method-published | emits | Published analytics method | bss:catalog/contract/business-analytics-methods-training-to-strategy-analytics-methods-training | mgmt:subdomain/strategy | - |

### bss:tools/operations/analytics-training-delivery

File: `ontologies/business-support/tools/operations/analytics-training-delivery.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/analytics-training-delivery.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| analytics-training-delivery/propose-review-outcome | command | yes | - | - |
| analytics-training-delivery/approve-review-outcome | command | yes | - | `bss.declined.analytics-training-review-not-accepted` draft |
| analytics-training-delivery/propose-training-release | command | yes | P3 proposed; G2 proposed; G7 proposed | `bss.not-ready.analytics-method-not-approved` draft; `bss.not-ready.reporting-standard-not-published` draft; `bss.not-ready.training-method-content-not-approved` draft; `bss.undecided.service-request-handover-message` draft; `bss.undecided.outside-programme-for-analytics-training` draft |
| analytics-training-delivery/approve-training-release | command | yes | P2 proposed; P3 proposed; G2 proposed; G7 proposed | `bss.declined.analytics-training-release-not-accepted` draft; `bss.not-ready.analytics-method-not-approved` draft; `bss.not-ready.reporting-standard-not-published` draft; `bss.not-ready.training-method-content-not-approved` draft |
| analytics-training-delivery/read-approved-training | query | yes | P2 proposed; G2 proposed | `bss.not-ready.analytics-training-not-approved` draft |
| analytics-training-delivery/record-training-delivered | command | yes | P2 proposed | `bss.not-ready.analytics-training-not-approved` draft |
| analytics-training-delivery/withdraw-retired-training-offer | command | yes | - | - |
| analytics-training-delivery/read-archived-training-offer | query | yes | - | - |

### bss:tools/operations/goal-and-measure-setting-methods

File: `ontologies/business-support/tools/operations/goal-and-measure-setting-methods.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/goal-and-measure-setting-methods.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| goal-and-measure-setting-methods/propose-method | command | yes | G4 proposed | - |
| goal-and-measure-setting-methods/approve-method | command | yes | P2 proposed; G4 proposed | `bss.declined.goal-and-measure-method-draft-not-accepted` draft |
| goal-and-measure-setting-methods/read-method | query | yes | G4 proposed | `bss.not-ready.goal-and-measure-method-not-approved` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/goal-and-measure-setting-methods/goal-and-measure-method-approved | emits | The goal and measure-setting method | bss:catalog/contract/business-analytics-methods-training-to-strategy-analytics-methods-training | mgmt:subdomain/strategy | - |

### bss:tools/operations/market-and-competitor-research-methods

File: `ontologies/business-support/tools/operations/market-and-competitor-research-methods.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/market-and-competitor-research-methods.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| market-and-competitor-research-methods/propose-method | command | yes | G3 proposed | `bss.undecided.legal-limits-of-competitor-research` draft |
| market-and-competitor-research-methods/approve-method | command | yes | P2 proposed; G3 proposed | `bss.declined.research-method-draft-not-accepted` draft; `bss.undecided.legal-limits-of-competitor-research` draft |
| market-and-competitor-research-methods/read-methods | query | no | G3 proposed | `bss.not-ready.research-method-not-approved` draft |

### bss:tools/operations/marketing-compliance-guidance

File: `ontologies/business-support/tools/operations/marketing-compliance-guidance.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/marketing-compliance-guidance.md`. Mode ai-led-human-approved, provider in-house, realization not_decided (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| marketing-compliance-guidance/propose-constraints | command | yes | - | `bss.undecided.marketing-rule-jurisdictions` draft |
| marketing-compliance-guidance/approve-constraints | command | yes | - | - |
| marketing-compliance-guidance/check-affected-methods-and-templates | query | yes | - | `bss.undecided.marketing-obligations-register` draft |
| marketing-compliance-guidance/read-built-in-constraints | query | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/obligations-register-publication/register-version-published | consumes | That a new version of the obligations register has been published | mgmt:catalog/contract/compliance-to-regulatory-compliance-advisory-legal-obligations | mgmt:subdomain/compliance | - |

### bss:tools/operations/marketing-method-library

File: `ontologies/business-support/tools/operations/marketing-method-library.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/marketing-method-library.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| marketing-method-library/propose-method-release | command | yes | G2 part proposed | `bss.undecided.team-practice-sharing` draft |
| marketing-method-library/approve-method-release | command | yes | P2 part proposed; G2 part proposed | `bss.declined.marketing-method-draft-not-accepted` draft |
| marketing-method-library/read-published-method | query | yes | G2 part proposed | - |
| marketing-method-library/propose-review-outcome | command | yes | G3 part proposed | - |
| marketing-method-library/approve-review-outcome | command | yes | G2 part proposed; G3 part proposed | `bss.declined.marketing-method-review-not-accepted` draft |
| marketing-method-library/withdraw-retired-method | command | yes | - | - |
| marketing-method-library/read-archived-method | query | yes | - | - |

### bss:tools/operations/marketing-template-provision

File: `ontologies/business-support/tools/operations/marketing-template-provision.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/marketing-template-provision.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| marketing-template-provision/propose-template-release | command | no | G2 part proposed | - |
| marketing-template-provision/approve-template-release | command | yes | P2 part proposed; G2 part proposed | `bss.declined.marketing-template-draft-not-accepted` draft |
| marketing-template-provision/read-published-template | query | no | G2 part proposed | `bss.not-ready.marketing-template-not-approved` draft |
| marketing-template-provision/propose-review-outcome | command | yes | - | - |
| marketing-template-provision/approve-review-outcome | command | yes | - | `bss.declined.marketing-template-review-not-accepted` draft |
| marketing-template-provision/withdraw-retired-template | command | yes | - | - |
| marketing-template-provision/read-archived-template | query | yes | - | - |

### bss:tools/operations/marketing-training-delivery

File: `ontologies/business-support/tools/operations/marketing-training-delivery.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/marketing-training-delivery.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| marketing-training-delivery/propose-training-release | command | yes | P3 proposed; G2 proposed; G3 proposed; G7 proposed | `bss.not-ready.training-method-content-not-approved` draft; `bss.undecided.service-request-handover-message` draft; `bss.undecided.adaptation-rights-in-provider-materials` draft; `bss.undecided.outside-training-programme-not-delivered` draft; `bss.undecided.participant-data-for-outside-programme` draft |
| marketing-training-delivery/approve-training-release | command | no | P2 proposed; P3 proposed; G2 proposed; G3 proposed; G7 proposed | `bss.declined.marketing-training-release-not-accepted` draft; `bss.not-ready.training-method-content-not-approved` draft |
| marketing-training-delivery/read-approved-training | query | yes | P2 proposed; G2 proposed | `bss.not-ready.marketing-training-not-approved` draft |
| marketing-training-delivery/record-training-delivered | command | no | P2 proposed | `bss.not-ready.marketing-training-not-approved` draft; `bss.undecided.outside-training-programme-not-delivered` draft |
| marketing-training-delivery/propose-review-outcome | command | yes | - | - |
| marketing-training-delivery/approve-review-outcome | command | yes | - | `bss.declined.marketing-training-review-not-accepted` draft |
| marketing-training-delivery/withdraw-retired-training-offer | command | yes | - | - |
| marketing-training-delivery/read-archived-training-offer | query | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/marketing-training-delivery/marketing-training-approved | emits | Approved marketing training | bss:catalog/contract/marketing-methods-training-to-brand-corporate-communications-marketing-methods-training | mgmt:subdomain/brand-corporate-communications | - |

### bss:tools/operations/reporting-standards-definition

File: `ontologies/business-support/tools/operations/reporting-standards-definition.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/reporting-standards-definition.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| reporting-standards-definition/propose-reporting-standard | command | yes | G2 proposed | `bss.undecided.reporting-inconsistency-cause` draft |
| reporting-standards-definition/publish-reporting-standard | command | yes | P2 part proposed; G2 proposed | `bss.not-ready.reporting-standard-not-published` draft; `bss.undecided.reporting-standard-company-wide-scope` draft |
| reporting-standards-definition/read-published-standard | query | yes | G2 proposed; G3 proposed | `bss.not-ready.reporting-standard-not-published` draft |
| reporting-standards-definition/withdraw-retired-standard | command | yes | - | - |
| reporting-standards-definition/read-archived-standard | query | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/reporting-standards-definition/reporting-standard-published | emits | Published reporting standard | bss:catalog/contract/business-analytics-methods-training-to-product-economics-profit-participation-reporting-standards | bss:subdomain/product-economics-profit-participation | - |

## Other side (flag only what misstates your side)

| Event | Direction (for the home file) | Fact | Contract between domains | Home file | Home agent |
|---|---|---|---|---|---|
| bss:event/marketing-training-delivery/marketing-training-approved | consumes | Approved marketing training | bss:catalog/contract/marketing-methods-training-to-brand-corporate-communications-marketing-methods-training | ontologies/management/tools/operations/corporate-brand-stewardship.yaml | mgmt-strategy-governance |
| bss:event/goal-and-measure-setting-methods/goal-and-measure-method-approved | consumes | The goal and measure-setting method | bss:catalog/contract/business-analytics-methods-training-to-strategy-analytics-methods-training | ontologies/management/tools/operations/corporate-performance-measurement.yaml | mgmt-strategy-governance |
| bss:event/analytics-method-library/analytics-method-published | consumes | Published analytics method | bss:catalog/contract/business-analytics-methods-training-to-strategy-analytics-methods-training | ontologies/management/tools/operations/market-intelligence-gathering.yaml | mgmt-strategy-governance |
| bss:event/reporting-standards-definition/reporting-standard-published | consumes | Published reporting standard | bss:catalog/contract/business-analytics-methods-training-to-product-economics-profit-participation-reporting-standards | ontologies/business-support/tools/operations/product-p-l-reporting.yaml | bss-financial-advisory |
