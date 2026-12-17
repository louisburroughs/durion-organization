# Round 7 review list: pt-product-evolution

20 tool designs of your own (79 operations); 18 events where you are the other side.

The pre-check columns were computed by script from the accepted contracts and error vocabularies: "Terms cited that are not decided" lists each precondition (P) or guarantee (G) number the operation cites that the contract marks *Proposed* (whole or in part) or no longer has; "Codes not accepted" lists each error code whose status is draft or retired, or that no vocabulary defines. "-" means none.

## Your own

### pt:tools/operations/authorized-venture-handover

File: `ontologies/product-team/tools/operations/authorized-venture-handover.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/authorized-venture-handover.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| authorized-venture-handover/propose-venture-handover-material | command | yes | G5 part proposed | `pt.not-found.venture-proposal-not-found` draft; `pt.undecided.proposing-member-joining-venture` draft |
| authorized-venture-handover/hand-over-authorized-venture | command | yes | G5 part proposed | `pt.not-ready.venture-receiver-not-known` draft; `pt.undecided.proposing-member-joining-venture` draft; `pt.undecided.venture-receiver-other-than-new-team` draft |
| authorized-venture-handover/read-venture-handover | query | no | - | `pt.not-found.venture-handover-not-found` draft |

### pt:tools/operations/improvement-outcome-review

File: `ontologies/product-team/tools/operations/improvement-outcome-review.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/improvement-outcome-review.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| improvement-outcome-review/propose-outcome-conclusion | command | yes | G2 proposed | `pt.undecided.outcome-evidence-required-not-defined` draft; `pt.not-found.usage-insights-not-found` draft; `pt.undecided.release-notice-handover-not-agreed` draft |
| improvement-outcome-review/approve-outcome-conclusion | command | yes | P3 proposed; G2 proposed | `pt.not-found.outcome-conclusion-draft-not-found` draft |
| improvement-outcome-review/decline-outcome-conclusion | command | no | P3 proposed; G3 proposed | `pt.not-found.outcome-conclusion-draft-not-found` draft; `pt.declined.outcome-conclusion-not-accepted` draft |
| improvement-outcome-review/read-outcome-judgements | query | no | G2 proposed | `pt.not-found.outcome-judgement-not-found` draft; `pt.not-ready.outcome-conclusion-not-accepted` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/feedback-collection-and-consolidation/improvement-feedback-evidence-issued | consumes | Feedback evidence on a delivered improvement | pt:catalog/contract/customer-feedback-discovery-to-product-roadmap-improvement-feedback-needs | pt:subdomain/customer-feedback-discovery | - |

### pt:tools/operations/innovation-capture

File: `ontologies/product-team/tools/operations/innovation-capture.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/innovation-capture.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| innovation-capture/record-innovation | command | yes | P1 part proposed; G2 proposed | `pt.undecided.innovation-record-content-undefined` draft; `pt.undecided.innovation-ip-notice-route-undefined` draft; `pt.undecided.innovation-discovery-route-undefined` draft; `pt.undecided.innovation-record-found-wrong-at-review` draft |
| innovation-capture/list-innovations | query | no | - | - |

### pt:tools/operations/innovation-sharing

File: `ontologies/product-team/tools/operations/innovation-sharing.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/innovation-sharing.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| innovation-sharing/propose-innovation-write-up | command | yes | - | `pt.undecided.innovation-write-up-content-undefined` draft |
| innovation-sharing/approve-innovation-write-up | command | yes | - | `pt.not-found.innovation-write-up-not-found` draft; `pt.undecided.innovation-write-up-content-undefined` draft |
| innovation-sharing/record-innovation-outcome-and-adoption-report | command | no | - | - |
| innovation-sharing/read-innovation-sharing | query | no | - | `pt.not-found.innovation-write-up-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/innovation-sharing/innovation-shared | emits | The shared innovation: the approved write-up of an innovation discovered in the team, in the team's own terms | pt:catalog/contract/local-innovation-to-technology-research-experiments-innovations-discovered-locally | tech:subdomain/technology-research-experiments | - |

### pt:tools/operations/key-dependency-tracking

File: `ontologies/product-team/tools/operations/key-dependency-tracking.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/key-dependency-tracking.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| key-dependency-tracking/propose-key-dependency-findings | command | yes | P1 proposed; G1 proposed; G2 proposed | `pt.not-ready.dependency-sources-not-available` draft; `pt.undecided.key-dependency-criteria` draft |
| key-dependency-tracking/approve-key-dependency-findings | command | yes | P1 proposed; P2 proposed; G1 proposed; G2 proposed | `pt.declined.key-dependency-finding-not-agreed` draft |
| key-dependency-tracking/record-dependency-reduced | command | yes | P2 proposed | `pt.not-ready.key-dependency-finding-not-agreed` draft; `pt.not-found.key-dependency-not-found` draft |
| key-dependency-tracking/read-key-dependencies | query | yes | - | `pt.not-found.key-dependency-not-found` draft; `pt.undecided.key-dependency-report-not-agreed` draft |

### pt:tools/operations/local-innovation-trials

File: `ontologies/product-team/tools/operations/local-innovation-trials.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/local-innovation-trials.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| local-innovation-trials/record-local-innovation-trial | command | no | P6 proposed; G7 proposed | `pt.not-permitted.local-innovation-trial-beyond-small-scale` draft |
| local-innovation-trials/record-trial-result | command | yes | - | `pt.not-found.local-innovation-trial-not-found` draft |
| local-innovation-trials/list-local-innovation-trials | query | no | - | `pt.not-found.local-innovation-trial-not-found` draft |

### pt:tools/operations/new-product-idea-referral

File: `ontologies/product-team/tools/operations/new-product-idea-referral.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/new-product-idea-referral.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| new-product-idea-referral/propose-new-product-idea-referral | command | yes | - | `pt.undecided.new-product-scope-boundary` draft |
| new-product-idea-referral/approve-new-product-idea-referral | command | no | G5 part proposed | `pt.undecided.new-product-scope-boundary` draft |
| new-product-idea-referral/read-new-product-idea-referral | query | no | - | `pt.not-found.new-product-idea-referral-not-found` draft |

### pt:tools/operations/new-venture-proposal

File: `ontologies/product-team/tools/operations/new-venture-proposal.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/new-venture-proposal.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| new-venture-proposal/propose-venture-proposal | command | yes | P1 part proposed | `pt.not-ready.venture-proposal-parts-not-approved` draft |
| new-venture-proposal/hand-over-venture-proposal | command | yes | P1 part proposed | `pt.not-ready.venture-proposal-parts-not-approved` draft; `pt.undecided.venture-proposal-withdrawal-or-resubmission` draft |
| new-venture-proposal/record-venture-decision | command | yes | - | `pt.not-found.venture-proposal-not-found` draft |
| new-venture-proposal/read-venture-proposal | query | no | - | `pt.not-found.venture-proposal-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/new-venture-proposal/venture-proposal-submitted | emits | The venture proposal: a proposal for a new ontology or application, with its opportunity assessment, proposed ontology and business model outline | pt:catalog/contract/new-product-ontology-proposals-to-product-portfolio-management-proposals | mgmt:subdomain/product-portfolio-management | - |
| mgmt:event/new-venture-authorization/venture-decision-returned | consumes | The venture decision | mgmt:catalog/contract/product-portfolio-management-to-new-product-ontology-proposals-venture-decisions | mgmt:subdomain/product-portfolio-management | - |

### pt:tools/operations/opportunity-assessment

File: `ontologies/product-team/tools/operations/opportunity-assessment.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/opportunity-assessment.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| opportunity-assessment/propose-opportunity-assessment | command | yes | - | - |
| opportunity-assessment/approve-opportunity-assessment | command | no | - | - |
| opportunity-assessment/read-opportunity-assessment | query | no | - | `pt.not-found.opportunity-assessment-not-found` draft |

### pt:tools/operations/product-business-model-outline

File: `ontologies/product-team/tools/operations/product-business-model-outline.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/product-business-model-outline.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| product-business-model-outline/propose-business-model-outline | command | yes | P2 proposed; G3 proposed; G5 proposed | `pt.not-ready.business-model-assumptions-not-stated` draft |
| product-business-model-outline/approve-business-model-outline | command | no | P2 proposed; P3 proposed; G2 proposed; G3 proposed; G5 proposed | `pt.not-ready.business-model-assumptions-not-stated` draft; `pt.declined.business-model-outline-not-accepted` draft |
| product-business-model-outline/read-business-model-outline | query | yes | G3 proposed | `pt.not-found.business-model-outline-not-found` draft; `pt.not-ready.business-model-outline-not-approved` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/product-business-model-outline/proposed-product-pricing-advice-requested | emits | A request for pricing advice for the proposed product, with the pricing question; sent only when the team chooses to ask | bss:catalog/contract/pricing-budgeting-expense-advisory-to-new-product-ontology-proposals-pricing-advice | bss:subdomain/pricing-budgeting-expense-advisory | - |
| bss:event/pricing-advice/proposed-product-pricing-options-given | consumes | Pricing options and the effect of each for the proposed product, as advice; a conditional input, never a precondition | bss:catalog/contract/pricing-budgeting-expense-advisory-to-new-product-ontology-proposals-pricing-advice | bss:subdomain/pricing-budgeting-expense-advisory | - |

### pt:tools/operations/product-continuity-planning

File: `ontologies/product-team/tools/operations/product-continuity-planning.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/product-continuity-planning.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| product-continuity-planning/propose-continuity-plan | command | yes | - | `pt.undecided.continuity-plan-content` draft; `pt.undecided.member-intentions-in-continuity-plan` draft; `pt.undecided.team-side-without-members` draft |
| product-continuity-planning/record-continuity-plan-agreed | command | yes | - | `pt.not-found.continuity-plan-not-found` draft; `pt.undecided.team-side-without-members` draft |
| product-continuity-planning/record-vendor-failure-notice | command | no | - | `pt.not-found.continuity-plan-not-found` draft |
| product-continuity-planning/check-continuity-coverage | query | yes | - | `pt.not-found.continuity-plan-not-found` draft; `pt.undecided.continuity-plan-content` draft |
| product-continuity-planning/read-continuity-plan | query | yes | - | `pt.not-found.continuity-plan-not-found` draft |

### pt:tools/operations/product-handover

File: `ontologies/product-team/tools/operations/product-handover.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/product-handover.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| product-handover/propose-product-handover-material | command | yes | - | `pt.undecided.product-handover-scope` draft |
| product-handover/hand-over-product | command | yes | - | `pt.undecided.product-handover-scope` draft |
| product-handover/record-receivers-ready | command | yes | - | `pt.not-found.product-handover-not-found` draft |
| product-handover/record-hand-back-from-cover | command | yes | - | `pt.not-found.product-handover-not-found` draft; `pt.undecided.product-handover-scope` draft |
| product-handover/read-product-handover | query | no | - | `pt.not-found.product-handover-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/product-cover-arrangement/cover-arranged | consumes | The cover arranged | mgmt:catalog/contract/product-portfolio-management-to-product-succession-continuity-cover-for-a-product-whose-team-cannot-run-it | mgmt:subdomain/product-portfolio-management | - |
| mgmt:event/product-cover-arrangement/product-returned-to-team | consumes | The return of the product to a team | mgmt:catalog/contract/product-portfolio-management-to-product-succession-continuity-cover-for-a-product-whose-team-cannot-run-it | mgmt:subdomain/product-portfolio-management | - |

### pt:tools/operations/product-health-assessment

File: `ontologies/product-team/tools/operations/product-health-assessment.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/product-health-assessment.md`. Mode ai-assisted, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| product-health-assessment/check-result-indicators | query | yes | P1 proposed; G2 proposed | `pt.not-ready.product-health-evidence-not-available` draft; `pt.undecided.product-health-criteria` draft; `pt.undecided.product-results-content-undefined` draft |
| product-health-assessment/propose-health-assessment | command | yes | P1 proposed; G2 proposed | `pt.not-ready.product-health-evidence-not-available` draft; `pt.undecided.product-health-criteria` draft; `pt.undecided.product-health-judgement-about-members` draft |
| product-health-assessment/record-health-judgement | command | yes | P1 proposed; P2 proposed; G1 proposed; G2 proposed | `pt.not-ready.product-health-evidence-not-available` draft; `pt.undecided.product-health-judgement-contested` draft; `pt.undecided.product-health-judgement-about-members` draft; `pt.undecided.product-health-report-not-agreed` draft |
| product-health-assessment/read-health-judgement | query | yes | G2 proposed | `pt.not-found.product-health-judgement-not-found` draft; `pt.not-ready.product-health-not-judged` draft |

### pt:tools/operations/product-results-reporting

File: `ontologies/product-team/tools/operations/product-results-reporting.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/product-results-reporting.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| product-results-reporting/propose-product-results-report | command | yes | - | `pt.undecided.product-results-content-undefined` draft |
| product-results-reporting/approve-product-results-report | command | yes | - | `pt.not-found.product-results-report-not-found` draft |
| product-results-reporting/decline-product-results-report | command | no | - | `pt.not-found.product-results-report-not-found` draft |
| product-results-reporting/hand-over-product-results-report | command | yes | - | `pt.not-found.product-results-report-not-found` draft |
| product-results-reporting/record-portfolio-decisions-received | command | yes | - | `pt.undecided.portfolio-decision-contested-by-team` draft |
| product-results-reporting/read-product-results-exchange | query | yes | - | `pt.not-found.product-results-report-not-found` draft; `pt.not-found.portfolio-decisions-not-received` draft; `pt.undecided.portfolio-decisions-handover-to-budget-not-agreed` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/product-results-reporting/product-results-reported | emits | The product results report: a product's results, as the Roadmap steward approved them | pt:catalog/contract/product-roadmap-improvement-to-product-portfolio-management-product-results | mgmt:subdomain/product-portfolio-management | - |

### pt:tools/operations/product-retirement-execution

File: `ontologies/product-team/tools/operations/product-retirement-execution.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/product-retirement-execution.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| product-retirement-execution/propose-retirement-plan | command | yes | - | `pt.not-ready.contracts-to-end-not-listed` draft |
| product-retirement-execution/issue-customer-retirement-notice | command | yes | P2 part proposed; G2 proposed | `pt.not-ready.contracts-to-end-not-listed` draft; `pt.not-ready.retirement-notice-not-confirmed` draft; `pt.undecided.customer-retirement-notice-terms` draft |
| product-retirement-execution/record-retirement-step | command | yes | P2 part proposed | `pt.not-found.product-retirement-not-found` draft; `pt.undecided.retirement-decision-changed` draft |
| product-retirement-execution/record-retirement-complete | command | no | - | `pt.not-found.product-retirement-not-found` draft |
| product-retirement-execution/read-product-retirement | query | no | - | `pt.not-found.product-retirement-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/product-retirement-execution/retirement-steps-done | emits | The report that the team's steps of a retirement are done, sent once when the last step of the plan is recorded | pt:catalog/contract/product-succession-continuity-to-product-portfolio-management-retirement-completion | mgmt:subdomain/product-portfolio-management | - |
| mgmt:event/product-succession-and-retirement/retirement-completion-confirmed | consumes | Product portfolio management's confirmation that the retirement is complete (data kept under a legal hold or the retention schedule counted as complete), or which step it does not accept as done | pt:catalog/contract/product-succession-continuity-to-product-portfolio-management-retirement-completion | mgmt:subdomain/product-portfolio-management | - |

### pt:tools/operations/proposed-ontology-drafting

File: `ontologies/product-team/tools/operations/proposed-ontology-drafting.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/proposed-ontology-drafting.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| proposed-ontology-drafting/propose-ontology-outline | command | yes | - | `pt.undecided.new-product-scope-boundary` draft; `pt.undecided.proposed-ontology-content` draft |
| proposed-ontology-drafting/approve-ontology-outline | command | no | - | `pt.undecided.proposed-ontology-content` draft |
| proposed-ontology-drafting/decline-ontology-outline | command | no | - | - |
| proposed-ontology-drafting/read-proposed-ontology | query | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/proposed-ontology-drafting/proposed-ontology-approved | emits | The proposed ontology: the approved outline of the ontology a new product would start from | pt:catalog/contract/new-product-ontology-proposals-to-domain-modeling-context-mapping-proposed-ontology | pt:subdomain/domain-modeling-context-mapping | - |

### pt:tools/operations/roadmap-item-handoff

File: `ontologies/product-team/tools/operations/roadmap-item-handoff.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/roadmap-item-handoff.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| roadmap-item-handoff/propose-roadmap-item | command | yes | G2 proposed | `pt.undecided.roadmap-item-content-not-defined` draft |
| roadmap-item-handoff/approve-roadmap-item | command | no | P2 proposed; G2 proposed | `pt.not-found.roadmap-item-draft-not-found` draft |
| roadmap-item-handoff/decline-roadmap-item | command | yes | P2 proposed; G2 proposed | `pt.not-found.roadmap-item-draft-not-found` draft; `pt.declined.roadmap-item-draft-not-accepted` draft |
| roadmap-item-handoff/hand-over-roadmap-items | command | yes | P3 proposed; G2 proposed | `pt.undecided.handed-off-item-after-new-order` draft |
| roadmap-item-handoff/list-roadmap-items | query | no | G2 proposed | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/roadmap-item-handoff/roadmap-items-handed-off | emits | Roadmap items: agreed improvements, defined and confirmed, to be planned into work | pt:catalog/contract/product-roadmap-improvement-to-project-management-roadmap-items | pt:subdomain/project-management | - |

### pt:tools/operations/roadmap-prioritization

File: `ontologies/product-team/tools/operations/roadmap-prioritization.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/roadmap-prioritization.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| roadmap-prioritization/record-prioritization-proposal | command | yes | - | `pt.undecided.new-product-scope-boundary` draft; `mgmt.undecided.themes-changed-while-relied-on` draft |
| roadmap-prioritization/record-agreed-roadmap | command | yes | - | `pt.not-found.prioritization-proposal-not-found` draft |
| roadmap-prioritization/read-roadmap | query | yes | - | `pt.not-found.prioritization-proposal-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/customer-need-synthesis/need-stated | consumes | The stated need | pt:catalog/contract/customer-feedback-discovery-to-product-roadmap-improvement-feedback-needs | pt:subdomain/customer-feedback-discovery | - |
| pt:event/usage-analysis/usage-insights-reported | consumes | Usage insights | pt:catalog/contract/business-analytics-to-product-roadmap-improvement-usage-insights | pt:subdomain/business-analytics | - |
| pt:event/r-d-fund-allocation/r-d-fund-committed | consumes | The committed R&D fund, available to the roadmap | pt:catalog/contract/profit-participation-allocation-to-product-roadmap-improvement-r-d-fund | pt:subdomain/profit-participation-allocation | - |
| mgmt:event/strategic-theme-setting/strategic-themes-published | consumes | The strategic themes | mgmt:catalog/contract/strategy-to-product-roadmap-improvement-strategic-themes | mgmt:subdomain/strategy | - |
| bss:event/compliant-path-design/compliant-alternatives-given | consumes | Compliant alternatives for a change the team asked Legal about; advice, never a gate | bss:catalog/contract/regulatory-compliance-advisory-to-product-roadmap-improvement-compliant-path-design | bss:subdomain/regulatory-compliance-advisory | - |

### pt:tools/operations/scope-change-initiation

File: `ontologies/product-team/tools/operations/scope-change-initiation.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/scope-change-initiation.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| scope-change-initiation/propose-scope-change | command | yes | - | `pt.undecided.new-product-scope-boundary` draft; `pt.undecided.domain-model-reading-not-agreed` draft |
| scope-change-initiation/approve-scope-change | command | no | - | `pt.not-found.scope-change-not-found` draft |
| scope-change-initiation/decline-scope-change | command | yes | - | `pt.not-found.scope-change-not-found` draft; `pt.declined.scope-change-flag-not-confirmed` draft |
| scope-change-initiation/hand-over-scope-change | command | yes | - | `pt.not-found.scope-change-not-found` draft |
| scope-change-initiation/list-scope-changes | query | no | - | `pt.not-found.scope-change-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/scope-change-initiation/scope-change-handed-over | emits | The confirmed scope change, to be modelled | pt:catalog/contract/product-roadmap-improvement-to-domain-modeling-context-mapping-scope-changes | pt:subdomain/domain-modeling-context-mapping | - |

### pt:tools/operations/succession-case-preparation

File: `ontologies/product-team/tools/operations/succession-case-preparation.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/succession-case-preparation.md`. Mode ai-assisted, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| succession-case-preparation/propose-succession-case | command | yes | G2 proposed | `pt.not-ready.product-health-not-judged` draft; `pt.undecided.succession-case-content` draft; `pt.undecided.succession-case-about-members` draft; `pt.undecided.forecast-handover-not-agreed` draft |
| succession-case-preparation/record-succession-case | command | yes | G2 proposed | `pt.undecided.succession-case-content` draft; `pt.undecided.succession-case-about-members` draft; `pt.undecided.succession-case-change-or-withdrawal` draft |
| succession-case-preparation/hand-over-succession-case | command | yes | P3 proposed | `pt.not-ready.succession-case-not-recorded` draft; `pt.not-found.succession-case-not-found` draft; `pt.undecided.succession-case-handover-not-agreed` draft; `pt.undecided.succession-case-about-members` draft |
| succession-case-preparation/read-succession-case | query | yes | G2 proposed | `pt.not-found.succession-case-not-found` draft; `pt.not-ready.succession-case-not-recorded` draft |

## Other side (flag only what misstates your side)

| Event | Direction (for the home file) | Fact | Contract between domains | Home file | Home agent |
|---|---|---|---|---|---|
| pt:event/new-venture-proposal/venture-proposal-submitted | consumes | The venture proposal: a proposal for a new ontology or application, with its opportunity assessment, proposed ontology and business model outline | pt:catalog/contract/new-product-ontology-proposals-to-product-portfolio-management-proposals | ontologies/management/tools/operations/new-venture-authorization.yaml | mgmt-strategy-governance |
| mgmt:event/new-venture-authorization/venture-decision-returned | emits | The venture decision | mgmt:catalog/contract/product-portfolio-management-to-new-product-ontology-proposals-venture-decisions | ontologies/management/tools/operations/new-venture-authorization.yaml | mgmt-strategy-governance |
| mgmt:event/product-cover-arrangement/cover-arranged | emits | The cover arranged | mgmt:catalog/contract/product-portfolio-management-to-product-succession-continuity-cover-for-a-product-whose-team-cannot-run-it | ontologies/management/tools/operations/product-cover-arrangement.yaml | mgmt-strategy-governance |
| mgmt:event/product-cover-arrangement/product-returned-to-team | emits | The return of the product to a team | mgmt:catalog/contract/product-portfolio-management-to-product-succession-continuity-cover-for-a-product-whose-team-cannot-run-it | ontologies/management/tools/operations/product-cover-arrangement.yaml | mgmt-strategy-governance |
| pt:event/product-retirement-execution/retirement-steps-done | consumes | The report that the team's steps of a retirement are done, sent once when the last step of the plan is recorded | pt:catalog/contract/product-succession-continuity-to-product-portfolio-management-retirement-completion | ontologies/management/tools/operations/product-succession-and-retirement.yaml | mgmt-strategy-governance |
| mgmt:event/product-succession-and-retirement/retirement-completion-confirmed | emits | Product portfolio management's confirmation that the retirement is complete (data kept under a legal hold or the retention schedule counted as complete), or which step it does not accept as done | pt:catalog/contract/product-succession-continuity-to-product-portfolio-management-retirement-completion | ontologies/management/tools/operations/product-succession-and-retirement.yaml | mgmt-strategy-governance |
| mgmt:event/strategic-theme-setting/strategic-themes-published | emits | The strategic themes | mgmt:catalog/contract/strategy-to-product-roadmap-improvement-strategic-themes | ontologies/management/tools/operations/strategic-theme-setting.yaml | mgmt-strategy-governance |
| bss:event/compliant-path-design/compliant-alternatives-given | emits | The compliant alternatives designed with a Product Team whose preferred path is blocked | bss:catalog/contract/regulatory-compliance-advisory-to-product-roadmap-improvement-compliant-path-design | ontologies/business-support/tools/operations/compliant-path-design.yaml | bss-legal |
| bss:event/pricing-advice/proposed-product-pricing-options-given | emits | Pricing options within the team pricing limit as it would apply, and the effect of each, as advice, for a proposed product | bss:catalog/contract/pricing-budgeting-expense-advisory-to-new-product-ontology-proposals-pricing-advice | ontologies/business-support/tools/operations/pricing-advice.yaml | bss-financial-advisory |
| pt:event/product-business-model-outline/proposed-product-pricing-advice-requested | consumes | A request for pricing advice on a proposed product, with the pricing question; asking is never a gate | bss:catalog/contract/pricing-budgeting-expense-advisory-to-new-product-ontology-proposals-pricing-advice | ontologies/business-support/tools/operations/pricing-advice.yaml | bss-financial-advisory |
| pt:event/innovation-sharing/innovation-shared | consumes | The shared innovation: the approved write-up of an innovation discovered in the team, in the team's own terms | pt:catalog/contract/local-innovation-to-technology-research-experiments-innovations-discovered-locally | ontologies/technical/tools/operations/product-team-innovation-intake.yaml | tech-experimentation-innovation |
| pt:event/customer-need-synthesis/need-stated | emits | The stated need | pt:catalog/contract/customer-feedback-discovery-to-product-roadmap-improvement-feedback-needs | ontologies/product-team/tools/operations/customer-need-synthesis.yaml | pt-customer-experience |
| pt:event/feedback-collection-and-consolidation/improvement-feedback-evidence-issued | emits | Feedback evidence on a delivered improvement | pt:catalog/contract/customer-feedback-discovery-to-product-roadmap-improvement-feedback-needs | ontologies/product-team/tools/operations/feedback-collection-and-consolidation.yaml | pt-customer-experience |
| pt:event/r-d-fund-allocation/r-d-fund-committed | emits | The committed R&D fund, available to the roadmap | pt:catalog/contract/profit-participation-allocation-to-product-roadmap-improvement-r-d-fund | ontologies/product-team/tools/operations/r-d-fund-allocation.yaml | pt-finance |
| pt:event/scope-change-initiation/scope-change-handed-over | consumes | The confirmed scope change, to be modelled | pt:catalog/contract/product-roadmap-improvement-to-domain-modeling-context-mapping-scope-changes | ontologies/product-team/tools/operations/scope-change-modeling.yaml | pt-product-ontology |
| pt:event/proposed-ontology-drafting/proposed-ontology-approved | consumes | The proposed ontology: the approved outline of the ontology a new product would start from | pt:catalog/contract/new-product-ontology-proposals-to-domain-modeling-context-mapping-proposed-ontology | ontologies/product-team/tools/operations/strategic-domain-modeling.yaml | pt-product-ontology |
| pt:event/usage-analysis/usage-insights-reported | emits | Usage insights | pt:catalog/contract/business-analytics-to-product-roadmap-improvement-usage-insights | ontologies/product-team/tools/operations/usage-analysis.yaml | pt-go-to-market |
| pt:event/roadmap-item-handoff/roadmap-items-handed-off | consumes | Roadmap items: agreed improvements, defined and confirmed, to be planned into work | pt:catalog/contract/product-roadmap-improvement-to-project-management-roadmap-items | ontologies/product-team/tools/operations/work-planning.yaml | pt-management |
