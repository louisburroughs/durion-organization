# Round 7 review list: bss-service-management

9 tool designs of your own (26 operations); 8 events where you are the other side.

The pre-check columns were computed by script from the accepted contracts and error vocabularies: "Terms cited that are not decided" lists each precondition (P) or guarantee (G) number the operation cites that the contract marks *Proposed* (whole or in part) or no longer has; "Codes not accepted" lists each error code whose status is draft or retired, or that no vocabulary defines. "-" means none.

## Your own

### bss:tools/operations/delegated-limits-publication

File: `ontologies/business-support/tools/operations/delegated-limits-publication.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/delegated-limits-publication.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| delegated-limits-publication/publish-limits | command | yes | G7 proposed | `bss.undecided.delegated-limit-values` draft; `bss.undecided.limit-explanatory-wording-check` draft; `bss.undecided.catalog-change-announcement` draft |
| delegated-limits-publication/read-published-limits | query | yes | - | `bss.undecided.delegated-limit-values` draft; `bss.undecided.published-limits-handover-message` draft; `bss.undecided.limit-route-to-teams` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/delegated-limit-setting/limits-set | consumes | The delegated limits in force, as set | mgmt:catalog/contract/governance-to-service-catalog-service-levels-delegated-limits | mgmt:subdomain/governance | - |
| bss:event/delegated-limits-publication/published-limits | emits | The limits for outside buying, delegated contract signature and team pricing as they stand in the service catalog | bss:catalog/contract/service-catalog-service-levels-to-purchasing-outside-services-service-catalog | pt:subdomain/purchasing-outside-services | - |

### bss:tools/operations/demand-and-capacity-planning

File: `ontologies/business-support/tools/operations/demand-and-capacity-planning.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/demand-and-capacity-planning.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| demand-and-capacity-planning/propose-demand-view | command | yes | - | `bss.undecided.unmet-requests-in-demand-view` draft; `bss.undecided.demand-from-outside-usage` draft |
| demand-and-capacity-planning/approve-demand-view | command | yes | P2 proposed; G2 proposed | `bss.undecided.demand-view-handover-message` draft |
| demand-and-capacity-planning/read-demand-view | query | yes | P2 proposed; G2 proposed | `bss.not-ready.demand-view-not-approved` draft; `bss.undecided.demand-view-handover-message` draft |

### bss:tools/operations/service-catalog-publication

File: `ontologies/business-support/tools/operations/service-catalog-publication.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/service-catalog-publication.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| service-catalog-publication/propose-catalog-change | command | yes | - | - |
| service-catalog-publication/approve-catalog-change | command | yes | G2 proposed | `bss.declined.catalog-change-not-accepted` draft; `bss.undecided.catalog-change-announcement` draft |
| service-catalog-publication/read-service-catalog | query | yes | G2 proposed | `bss.not-ready.catalog-change-not-approved` draft |

### bss:tools/operations/service-level-definition

File: `ontologies/business-support/tools/operations/service-level-definition.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/service-level-definition.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| service-level-definition/propose-service-level | command | yes | - | `bss.undecided.service-level-performance-measure` draft; `bss.undecided.service-level-after-method-retirement` draft |
| service-level-definition/record-service-level | command | yes | G3 proposed | `bss.undecided.service-level-performance-measure` draft |
| service-level-definition/publish-service-level | command | yes | G3 proposed | `bss.not-ready.service-level-not-set` draft; `bss.undecided.catalog-change-announcement` draft |
| service-level-definition/read-service-levels | query | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/service-agreement-management/service-agreement-changed | consumes | The changed or withdrawn service agreement | mgmt:catalog/contract/shared-services-management-to-service-catalog-service-levels-service-agreements | mgmt:subdomain/shared-services-management | - |
| mgmt:event/service-agreement-management/service-agreement-made | consumes | The service agreement in force | mgmt:catalog/contract/shared-services-management-to-service-catalog-service-levels-service-agreements | mgmt:subdomain/shared-services-management | - |

### bss:tools/operations/service-level-performance-reporting

File: `ontologies/business-support/tools/operations/service-level-performance-reporting.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/service-level-performance-reporting.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| service-level-performance-reporting/issue-performance-report | command | yes | P2 proposed; G1 part proposed; G6 proposed | `bss.undecided.request-closure-not-defined` draft; `bss.undecided.service-level-performance-measure` draft; `bss.undecided.capacity-shortfall-measure` draft; `bss.undecided.confidential-service-in-performance-report` draft |
| service-level-performance-reporting/read-performance-report | query | yes | - | `bss.undecided.service-level-performance-report-readers` draft |

### bss:tools/operations/service-request-intake

File: `ontologies/business-support/tools/operations/service-request-intake.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/service-request-intake.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| service-request-intake/record-service-request | command | yes | G4 part proposed | `bss.not-found.service-not-in-catalog` draft; `bss.undecided.confidential-request-record` draft; `bss.undecided.service-request-withdrawn-or-changed` draft |
| service-request-intake/hand-over-service-request | command | yes | G4 part proposed; G6 proposed | `bss.undecided.providing-domain-not-determined` draft; `bss.undecided.service-request-handover-message` draft; `bss.not-found.no-service-request-recorded` draft |
| service-request-intake/read-service-request | query | yes | - | `bss.not-found.no-service-request-recorded` draft |
| service-request-intake/list-routed-service-requests | query | yes | G6 proposed | - |

### bss:tools/operations/service-satisfaction-measurement

File: `ontologies/business-support/tools/operations/service-satisfaction-measurement.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/service-satisfaction-measurement.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| service-satisfaction-measurement/request-satisfaction-answer | command | yes | - | `bss.undecided.request-closure-not-defined` draft; `bss.undecided.satisfaction-about-coaching-services` draft; `bss.undecided.satisfaction-handover-message` draft |
| service-satisfaction-measurement/record-satisfaction-answer | command | yes | - | `bss.undecided.satisfaction-about-coaching-services` draft; `bss.undecided.satisfaction-handover-message` draft |
| service-satisfaction-measurement/publish-satisfaction-result | command | yes | - | `bss.not-ready.no-satisfaction-answers` draft; `bss.undecided.poor-satisfaction-result-follow-up` draft |
| service-satisfaction-measurement/read-satisfaction-result | query | yes | - | `bss.not-ready.no-satisfaction-answers` draft; `bss.undecided.satisfaction-handover-message` draft |

### bss:tools/operations/service-usage-recording

File: `ontologies/business-support/tools/operations/service-usage-recording.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/service-usage-recording.md`. Mode deterministic, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| service-usage-recording/record-service-usage | command | yes | G2 proposed | `bss.not-found.no-service-request-recorded` draft; `bss.undecided.use-beyond-request-not-defined` draft; `bss.undecided.confidential-service-use-in-usage-record` draft; `bss.undecided.unlisted-request-as-usage` draft; `bss.undecided.service-request-withdrawn-or-changed` draft |
| service-usage-recording/read-service-usage | query | yes | - | `bss.undecided.service-usage-readers` draft |

### bss:tools/operations/team-usage-reporting

File: `ontologies/business-support/tools/operations/team-usage-reporting.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/team-usage-reporting.md`. Mode deterministic, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| team-usage-reporting/issue-usage-report | command | yes | - | `bss.undecided.usage-reporting-period` draft |
| team-usage-reporting/read-usage-report | query | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/team-usage-reporting/usage-report | emits | A team's usage report for a reporting period, as information and never as a charge | bss:catalog/contract/service-usage-demand-reporting-to-team-budget-pl-usage-reports | pt:subdomain/team-budget-pl | - |
| bss:event/team-usage-reporting/usage-report | emits | A team's usage report for a reporting period, as information and never as a charge | bss:catalog/contract/service-usage-demand-reporting-to-team-budget-profit-share-allocation-usage-reports | bss:subdomain/team-budget-profit-share-allocation | - |
| bss:event/team-usage-reporting/usage-report | emits | A team's usage report for a reporting period, as information and never as a charge | bss:catalog/contract/service-usage-demand-reporting-to-tech-team-budget-profit-share-allocation-usage-reports | tech:subdomain/team-budget-profit-share-allocation | - |
| bss:event/team-usage-reporting/usage-report | emits | A team's usage report for a reporting period, as information and never as a charge | bss:catalog/contract/service-usage-demand-reporting-to-mgmt-team-budget-usage-reports | mgmt:subdomain/team-budget | - |

## Other side (flag only what misstates your side)

| Event | Direction (for the home file) | Fact | Contract between domains | Home file | Home agent |
|---|---|---|---|---|---|
| bss:event/team-usage-reporting/usage-report | consumes | The team's usage report for the period | bss:catalog/contract/service-usage-demand-reporting-to-mgmt-team-budget-usage-reports | ontologies/management/tools/operations/budget-spend-tracking.yaml | mgmt-team-management |
| mgmt:event/delegated-limit-setting/limits-set | emits | The delegated limits in force, as set | mgmt:catalog/contract/governance-to-service-catalog-service-levels-delegated-limits | ontologies/management/tools/operations/delegated-limit-setting.yaml | mgmt-strategy-governance |
| mgmt:event/service-agreement-management/service-agreement-changed | emits | The changed or withdrawn service agreement | mgmt:catalog/contract/shared-services-management-to-service-catalog-service-levels-service-agreements | ontologies/management/tools/operations/service-agreement-management.yaml | mgmt-shared-operations |
| mgmt:event/service-agreement-management/service-agreement-made | emits | The service agreement in force | mgmt:catalog/contract/shared-services-management-to-service-catalog-service-levels-service-agreements | ontologies/management/tools/operations/service-agreement-management.yaml | mgmt-shared-operations |
| bss:event/team-usage-reporting/usage-report | consumes | The Business Support Team's own usage report for a reporting period, as information and never as a charge | bss:catalog/contract/service-usage-demand-reporting-to-team-budget-profit-share-allocation-usage-reports | ontologies/business-support/tools/operations/budget-to-actuals-tracking.yaml | bss-team-management |
| bss:event/team-usage-reporting/usage-report | consumes | The team's usage report for the period, as information and never as a charge | bss:catalog/contract/service-usage-demand-reporting-to-tech-team-budget-profit-share-allocation-usage-reports | ontologies/technical/tools/operations/budget-tracking.yaml | tech-team-management |
| bss:event/team-usage-reporting/usage-report | consumes | The team's usage report for the period, as information and never as a charge | bss:catalog/contract/service-usage-demand-reporting-to-team-budget-pl-usage-reports | ontologies/product-team/tools/operations/budget-tracking-and-variance.yaml | pt-finance |
| bss:event/delegated-limits-publication/published-limits | consumes | The limits for outside buying, delegated contract signature and team pricing as they stand in the service catalog | bss:catalog/contract/service-catalog-service-levels-to-purchasing-outside-services-service-catalog | ontologies/product-team/tools/operations/product-purchasing.yaml | pt-finance |
