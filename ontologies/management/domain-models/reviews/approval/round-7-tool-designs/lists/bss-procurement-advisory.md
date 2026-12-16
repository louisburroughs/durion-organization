# Round 7 review list: bss-procurement-advisory

9 tool designs of your own (29 operations); 15 events where you are the other side.

The pre-check columns were computed by script from the accepted contracts and error vocabularies: "Terms cited that are not decided" lists each precondition (P) or guarantee (G) number the operation cites that the contract marks *Proposed* (whole or in part) or no longer has; "Codes not accepted" lists each error code whose status is draft or retired, or that no vocabulary defines. "-" means none.

## Your own

### bss:tools/operations/budget-and-limit-guidance

File: `ontologies/business-support/tools/operations/budget-and-limit-guidance.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/budget-and-limit-guidance.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| budget-and-limit-guidance/check-fit-within-budget-and-limits | query | yes | - | `bss.not-ready.planned-buying-not-stated` draft |
| budget-and-limit-guidance/propose-budget-and-limit-guidance | command | yes | - | `bss.not-ready.planned-buying-not-stated` draft; `bss.undecided.advice-for-other-teams` draft |
| budget-and-limit-guidance/approve-budget-and-limit-guidance | command | yes | - | - |
| budget-and-limit-guidance/list-budget-and-limit-guidance | query | yes | - | `bss.not-found.no-budget-and-limit-guidance-given` draft; `bss.undecided.guidance-found-wrong-at-review` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/product-purchasing/budget-and-limit-guidance-request | consumes | That a team asks for budget and limit guidance, with its planned buying (what and expected cost) and, only if the team chooses, the budget line and amount it shares | bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice | pt:subdomain/purchasing-outside-services | - |
| bss:event/budget-and-limit-guidance/budget-and-limit-guidance | emits | Guidance on how the team's planned buying fits within its budget and the published outside-buying limits and, when it does not fit the budget, a pointer to alternatives | bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice | pt:subdomain/purchasing-outside-services | - |

### bss:tools/operations/purchase-requirements-definition

File: `ontologies/business-support/tools/operations/purchase-requirements-definition.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/purchase-requirements-definition.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| purchase-requirements-definition/issue-purchase-requirements-drafts | command | yes | - | `bss.undecided.request-without-vendor-security-requirements` draft; `bss.undecided.requirements-definition-at-contract-drafting` draft; `bss.undecided.advice-for-other-teams` draft |
| purchase-requirements-definition/hand-over-vendor-contract-facts | command | yes | - | `bss.undecided.vendor-contract-facts-handover` draft; `bss.not-found.no-purchase-requirements-drafted` draft |
| purchase-requirements-definition/list-purchase-requirements-drafts | query | yes | - | `bss.not-found.no-purchase-requirements-drafted` draft; `bss.undecided.purchase-requirements-found-wrong-at-review` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/purchase-requirements-definition/purchase-requirements-drafts | emits | Draft purchase requirements and a draft request the team can send to vendors | bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice | pt:subdomain/purchasing-outside-services | - |
| bss:event/purchase-requirements-definition/vendor-contract-facts | emits | What the purchase requirements establish about the purchase, for the drafting of a vendor contract | bss:catalog/contract/sourcing-purchasing-to-contract-support-vendor-contracts | bss:subdomain/contract-support | - |

### bss:tools/operations/quote-comparison

File: `ontologies/business-support/tools/operations/quote-comparison.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/quote-comparison.md`. Mode ai-autonomous, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| quote-comparison/issue-quote-comparison | command | yes | - | `bss.not-ready.purchase-requirements-not-stated` draft; `bss.undecided.quote-content-handling` draft; `bss.undecided.vendors-under-consideration-handover` draft; `bss.undecided.advice-for-other-teams` draft |
| quote-comparison/issue-corrected-quote-comparison | command | yes | - | `bss.not-found.no-quote-comparison-given` draft |
| quote-comparison/list-quote-comparisons | query | yes | - | `bss.not-found.no-quote-comparison-given` draft; `bss.undecided.quote-content-handling` draft |
| quote-comparison/publish-quote-comparison-template | command | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/quote-comparison/quote-comparison | emits | A like-for-like comparison of the vendor quotes the team provided | bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice | pt:subdomain/purchasing-outside-services | - |

### bss:tools/operations/renewal-and-exit-advice

File: `ontologies/business-support/tools/operations/renewal-and-exit-advice.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/renewal-and-exit-advice.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| renewal-and-exit-advice/propose-renewal-and-exit-advice | command | yes | - | `bss.undecided.renewal-advice-facts-handover` draft; `bss.undecided.advice-for-other-teams` draft |
| renewal-and-exit-advice/approve-renewal-and-exit-advice | command | yes | - | `bss.undecided.renewal-advice-facts-handover` draft |
| renewal-and-exit-advice/decline-renewal-and-exit-advice | command | yes | - | `bss.declined.renewal-and-exit-advice-not-accepted` draft |
| renewal-and-exit-advice/issue-advice-not-ready-warning | command | yes | - | - |
| renewal-and-exit-advice/read-renewal-and-exit-advice | query | yes | - | `bss.not-found.no-renewal-and-exit-advice-given` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/renewal-and-exit-advice/renewal-and-exit-advice | emits | Approved advice on whether and how to renew, renegotiate or end a vendor relationship | bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice | pt:subdomain/purchasing-outside-services | - |

### bss:tools/operations/sourcing-options-advice

File: `ontologies/business-support/tools/operations/sourcing-options-advice.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/sourcing-options-advice.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| sourcing-options-advice/issue-sourcing-options | command | yes | - | `bss.undecided.shared-vendor-pointer-source` draft; `bss.undecided.delegated-limit-values` draft; `bss.undecided.advice-for-other-teams` draft; `bss.undecided.person-joining-sourcing-advice` draft |
| sourcing-options-advice/hand-over-vendors-under-consideration | command | yes | - | `bss.undecided.vendors-under-consideration-handover` draft; `bss.not-found.no-sourcing-options-given` draft |
| sourcing-options-advice/list-sourcing-options | query | yes | - | `bss.not-found.no-sourcing-options-given` draft; `bss.undecided.sourcing-options-found-wrong-at-review` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/sourcing-options-advice/sourcing-options | emits | The sourcing routes open to the team for its need, as advice | bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice | pt:subdomain/purchasing-outside-services | - |
| mgmt:event/shared-vendor-contract-ownership/shared-vendor-listed | consumes | That Procurement has listed a provider as used across teams: the vendor and the kind of service, no personal data | mgmt:catalog/contract/shared-vendor-contract-ownership | mgmt:subdomain/procurement | - |

### bss:tools/operations/vendor-dependency-advice

File: `ontologies/business-support/tools/operations/vendor-dependency-advice.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/vendor-dependency-advice.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| vendor-dependency-advice/propose-vendor-dependency-advice | command | yes | G2 proposed | `mgmt.undecided.shared-vendor-not-defined` draft; `bss.undecided.critical-vendor-not-defined` draft; `bss.undecided.vendor-dependency-facts-handover` draft; `bss.undecided.advice-for-other-teams` draft |
| vendor-dependency-advice/approve-vendor-dependency-advice | command | yes | G2 proposed | `bss.undecided.vendor-dependency-facts-handover` draft |
| vendor-dependency-advice/decline-vendor-dependency-advice | command | yes | G2 proposed | `bss.declined.vendor-dependency-advice-not-accepted` draft |
| vendor-dependency-advice/read-vendor-dependency-advice | query | yes | P4 proposed; G2 proposed | `bss.not-ready.vendor-dependency-advice-not-approved` draft; `bss.not-found.no-vendor-dependency-advice-given` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/vendor-dependency-advice/vendor-dependency-advice | emits | Approved advice on a vendor dependency: a fallback source, the return of the team's data and a planned way out | bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice | pt:subdomain/purchasing-outside-services | - |

### bss:tools/operations/vendor-performance-review-guidance

File: `ontologies/business-support/tools/operations/vendor-performance-review-guidance.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/vendor-performance-review-guidance.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| vendor-performance-review-guidance/issue-vendor-performance-review-guidance | command | yes | P3 proposed | `bss.not-found.no-vendor-review-template-published` draft; `bss.undecided.advice-for-other-teams` draft; `bss.undecided.vendor-performance-facts-handover` draft |
| vendor-performance-review-guidance/list-vendor-performance-review-guidance | query | yes | - | `bss.not-found.no-vendor-performance-review-guidance-given` draft; `bss.undecided.vendor-performance-review-guidance-found-wrong-at-review` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/vendor-performance-review-guidance/vendor-performance-review-guidance | emits | Guidance on how to track and review a vendor's performance | bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice | pt:subdomain/purchasing-outside-services | - |

### bss:tools/operations/vendor-security-requirements-guidance

File: `ontologies/business-support/tools/operations/vendor-security-requirements-guidance.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/vendor-security-requirements-guidance.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| vendor-security-requirements-guidance/read-applicable-vendor-security-requirements | query | yes | - | `bss.not-found.no-vendor-security-requirement-published` draft; `bss.undecided.vendor-security-requirements-handover-message` draft; `bss.undecided.advice-for-other-teams` draft |
| vendor-security-requirements-guidance/read-vendor-check-result | query | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/vendor-security-requirements/vendor-security-requirements-published | consumes | That new or changed vendor security requirements have been approved and published | bss:catalog/contract/security-policy-risk-to-vendor-management-vendor-security-requirements | bss:subdomain/security-policy-risk | - |
| bss:event/vendor-security-requirements/vendor-assessment-result-approved | consumes | That a vendor assessment result has been signed off in Security policy & risk; read-only here, to be explained, never changed | bss:catalog/contract/security-policy-risk-to-vendor-management-vendor-security-requirements | bss:subdomain/security-policy-risk | - |

### bss:tools/operations/vendor-selection-guidance

File: `ontologies/business-support/tools/operations/vendor-selection-guidance.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/vendor-selection-guidance.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| vendor-selection-guidance/issue-vendor-selection-guidance | command | yes | P4 proposed | `bss.not-found.no-vendor-security-requirement-published` draft; `bss.not-found.no-vendor-selection-checklist-published` draft; `bss.undecided.vendor-sanctions-screening-route` draft; `bss.undecided.advice-for-other-teams` draft |
| vendor-selection-guidance/list-vendor-selection-guidance | query | yes | - | `bss.not-found.no-vendor-selection-guidance-given` draft; `bss.undecided.vendor-selection-guidance-found-wrong-at-review` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/vendor-selection-guidance/vendor-selection-guidance | emits | Guidance on the criteria and steps for the team's choice of vendor | bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice | pt:subdomain/purchasing-outside-services | - |

## Other side (flag only what misstates your side)

| Event | Direction (for the home file) | Fact | Contract between domains | Home file | Home agent |
|---|---|---|---|---|---|
| mgmt:event/shared-vendor-contract-ownership/shared-vendor-listed | emits | The list of shared vendors | mgmt:catalog/contract/shared-vendor-contract-ownership | ontologies/management/tools/operations/shared-vendor-contract-ownership.yaml | mgmt-shared-operations |
| bss:event/purchase-requirements-definition/vendor-contract-facts | consumes | What the purchase requirements establish about the purchase, for the drafting of a vendor contract | bss:catalog/contract/sourcing-purchasing-to-contract-support-vendor-contracts | ontologies/business-support/tools/operations/contract-drafting.yaml | bss-legal |
| bss:event/expense-advice/team-budget-for-sourcing | emits | The budget line and amount the team shared with its request, for sourcing advice | bss:catalog/contract/pricing-budgeting-expense-advisory-to-sourcing-purchasing-team-budgets | ontologies/business-support/tools/operations/expense-advice.yaml | bss-financial-advisory |
| bss:event/vendor-security-requirements/vendor-security-requirements-published | emits | That new or changed vendor security requirements have been approved and published | bss:catalog/contract/security-policy-risk-to-vendor-management-vendor-security-requirements | ontologies/business-support/tools/operations/vendor-security-requirements.yaml | bss-data-management-security |
| bss:event/vendor-security-requirements/vendor-assessment-result-approved | emits | The same signed-off result, read-only, for Vendor management advice to explain (C-27; bss3-024: no second contract) | bss:catalog/contract/security-policy-risk-to-vendor-management-vendor-security-requirements | ontologies/business-support/tools/operations/vendor-security-requirements.yaml | bss-data-management-security |
| bss:event/vendor-selection-guidance/vendor-selection-guidance | consumes | Guidance on the criteria and steps for the team's choice of vendor, as advice | bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice | ontologies/product-team/tools/operations/outside-service-contracting.yaml | pt-finance |
| pt:event/product-purchasing/budget-and-limit-guidance-request | emits | The team's request for budget and limit guidance: the planned buying and, only if the team chooses, the budget line and amount | bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice | ontologies/product-team/tools/operations/product-purchasing.yaml | pt-finance |
| bss:event/budget-and-limit-guidance/budget-and-limit-guidance | consumes | Guidance on how the team's planned buying fits within its budget and the published outside-buying limits and, when it does not fit the budget, a pointer to alternatives (advice only) | bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice | ontologies/product-team/tools/operations/product-purchasing.yaml | pt-finance |
| bss:event/sourcing-options-advice/sourcing-options | consumes | The sourcing routes open to the team for its need, as advice | bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice | ontologies/product-team/tools/operations/product-purchasing.yaml | pt-finance |
| bss:event/quote-comparison/quote-comparison | consumes | A like-for-like comparison of the vendor quotes the team provided, as advice | bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice | ontologies/product-team/tools/operations/product-purchasing.yaml | pt-finance |
| bss:event/purchase-requirements-definition/purchase-requirements-drafts | consumes | Draft purchase requirements and a draft request the team can send to vendors, as advice | bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice | ontologies/product-team/tools/operations/product-purchasing.yaml | pt-finance |
| bss:event/vendor-dependency-advice/vendor-dependency-advice | consumes | Approved advice on a vendor dependency: a fallback source, the return of the team's data and a planned way out (advice only, never a drafted plan) | bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice | ontologies/product-team/tools/operations/team-vendor-exit-planning.yaml | pt-finance |
| bss:event/renewal-and-exit-advice/renewal-and-exit-advice | consumes | Approved advice on whether and how to renew, renegotiate or end a vendor relationship; consumed here for the exit side only | bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice | ontologies/product-team/tools/operations/team-vendor-exit-planning.yaml | pt-finance |
| bss:event/vendor-performance-review-guidance/vendor-performance-review-guidance | consumes | Guidance on how to track and review a vendor's performance | bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice | ontologies/product-team/tools/operations/team-vendor-management.yaml | pt-finance |
| bss:event/renewal-and-exit-advice/renewal-and-exit-advice | consumes | Approved advice on whether and how to renew, renegotiate or end a vendor relationship; consumed here for the renewal side | bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice | ontologies/product-team/tools/operations/team-vendor-management.yaml | pt-finance |
