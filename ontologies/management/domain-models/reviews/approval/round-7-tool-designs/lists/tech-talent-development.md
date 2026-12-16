# Round 7 review list: tech-talent-development

15 tool designs of your own (62 operations); 7 events where you are the other side.

The pre-check columns were computed by script from the accepted contracts and error vocabularies: "Terms cited that are not decided" lists each precondition (P) or guarantee (G) number the operation cites that the contract marks *Proposed* (whole or in part) or no longer has; "Codes not accepted" lists each error code whose status is draft or retired, or that no vocabulary defines. "-" means none.

## Your own

### tech:tools/operations/advancement-and-transfer-reporting

File: `ontologies/technical/tools/operations/advancement-and-transfer-reporting.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/advancement-and-transfer-reporting.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| advancement-and-transfer-reporting/list-outcomes-to-report | query | yes | - | `tech.not-found.nothing-to-report` draft |
| advancement-and-transfer-reporting/propose-outcome-report | command | yes | G1 proposed | `tech.not-found.nothing-to-report` draft |
| advancement-and-transfer-reporting/approve-outcome-report | command | yes | P3 proposed; G1 proposed | `tech.not-ready.outcome-report-not-compiled` draft; `tech.declined.outcome-report-not-accepted` draft |
| advancement-and-transfer-reporting/read-outcome-report | query | yes | P4 proposed; G1 proposed | `tech.not-ready.outcome-report-not-approved` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/advancement-and-transfer-reporting/advancement-or-transfer-outcome-reported | emits | An advancement or transfer outcome | tech:catalog/contract/advancement-transfer-pathways-to-talent-retention-advancement-transfer-outcomes | mgmt:subdomain/talent-retention | - |
| tech:event/advancement-and-transfer-reporting/advancement-criteria-reported | emits | Agreed advancement criteria | tech:catalog/contract/advancement-transfer-pathways-to-talent-acquisition-agreed-advancement-criteria | mgmt:subdomain/talent-acquisition | - |

### tech:tools/operations/advancement-criteria-definition

File: `ontologies/technical/tools/operations/advancement-criteria-definition.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/advancement-criteria-definition.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| advancement-criteria-definition/propose-criteria | command | yes | - | - |
| advancement-criteria-definition/check-criteria-consistency | query | no | G1 part proposed | - |
| advancement-criteria-definition/publish-criteria | command | yes | G1 part proposed | `tech.undecided.advancement-criteria-publication-not-defined` draft |
| advancement-criteria-definition/read-criteria | query | yes | - | - |

### tech:tools/operations/capability-assessment

File: `ontologies/technical/tools/operations/capability-assessment.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/capability-assessment.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| capability-assessment/check-assessment-readiness | query | yes | - | `tech.withdrawn.person-left-during-development` draft |
| capability-assessment/record-prepared-evidence | command | yes | P1 part proposed; G3 proposed | `tech.withdrawn.person-left-during-development` draft |
| capability-assessment/record-assessment | command | yes | P1 part proposed; G3 proposed | `tech.not-ready.assessment-not-judged-by-assessor` draft; `tech.undecided.assessment-disputed-by-person` draft; `tech.withdrawn.person-left-during-development` draft |
| capability-assessment/read-assessment | query | yes | G3 proposed | `tech.not-ready.assessment-not-judged-by-assessor` draft |

### tech:tools/operations/development-planning

File: `ontologies/technical/tools/operations/development-planning.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/development-planning.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| development-planning/propose-development-plan | command | yes | - | `tech.withdrawn.person-left-during-development` draft |
| development-planning/approve-development-plan | command | yes | - | `tech.declined.development-plan-not-accepted` draft; `tech.withdrawn.person-left-during-development` draft |
| development-planning/read-development-plan | query | yes | - | - |

### tech:tools/operations/experiment-based-learning

File: `ontologies/technical/tools/operations/experiment-based-learning.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/experiment-based-learning.md`. Mode ai-assisted, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| experiment-based-learning/list-fitting-experiments | query | yes | G1 proposed | `tech.not-found.no-experiment-fits-plan` draft |
| experiment-based-learning/record-learning-experiment | command | yes | P4 proposed; G1 proposed; G2 part proposed | `tech.not-ready.learning-experiment-not-chosen-by-mentor` draft; `tech.withdrawn.person-left-during-development` draft |
| experiment-based-learning/record-evidence-of-growth | command | yes | - | `tech.undecided.experiment-ends-during-learning` draft; `tech.withdrawn.person-left-during-development` draft |
| experiment-based-learning/read-learning | query | yes | G1 proposed | `tech.not-ready.learning-experiment-not-chosen-by-mentor` draft |

### tech:tools/operations/external-training-and-certification

File: `ontologies/technical/tools/operations/external-training-and-certification.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/external-training-and-certification.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| external-training-and-certification/propose-training-arrangement | command | yes | G1 part proposed; G2 proposed | `tech.withdrawn.person-left-during-development` draft |
| external-training-and-certification/approve-training-arrangement | command | yes | P3 proposed; G2 proposed; G3 part proposed | `tech.not-ready.training-arrangement-not-proposed` draft; `tech.declined.training-arrangement-not-accepted` draft; `tech.withdrawn.person-left-during-development` draft |
| external-training-and-certification/record-training-completion | command | yes | P4 part proposed | `tech.not-ready.training-arrangement-not-approved` draft; `tech.undecided.training-not-completed` draft; `tech.provider-unavailable.training-provider-cannot-deliver` draft; `tech.withdrawn.person-left-during-development` draft |
| external-training-and-certification/read-training-arrangement | query | yes | G2 proposed; G3 part proposed | `tech.not-found.training-arrangement-not-found` draft; `tech.not-ready.training-arrangement-not-approved` draft |

### tech:tools/operations/graduate-intake

File: `ontologies/technical/tools/operations/graduate-intake.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/graduate-intake.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| graduate-intake/record-graduate-received | command | yes | P3 proposed | `tech.undecided.graduate-hire-not-defined` draft; `tech.undecided.graduate-source-exchange-not-defined` draft |
| graduate-intake/record-intake-arrangements | command | yes | P3 proposed | `tech.withdrawn.person-left-during-onboarding` draft |
| graduate-intake/hand-over-to-onboarding | command | yes | P3 proposed | `tech.withdrawn.person-left-during-onboarding` draft; `tech.undecided.graduate-source-exchange-not-defined` draft |
| graduate-intake/list-graduates-in-intake | query | no | - | - |

### tech:tools/operations/learning-effectiveness-review

File: `ontologies/technical/tools/operations/learning-effectiveness-review.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/learning-effectiveness-review.md`. Mode ai-assisted, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| learning-effectiveness-review/check-progress-against-plan | query | yes | G2 proposed | `tech.undecided.progress-review-measure-not-defined` draft |
| learning-effectiveness-review/record-progress-finding | command | yes | P3 proposed; G2 proposed | `tech.not-ready.progress-not-judged-by-assessor` draft; `tech.undecided.stalled-growth-record-not-defined` draft; `tech.withdrawn.person-left-during-development` draft |
| learning-effectiveness-review/propose-adjustment | command | yes | - | `tech.withdrawn.person-left-during-development` draft |
| learning-effectiveness-review/approve-adjustment | command | yes | - | `tech.withdrawn.person-left-during-development` draft |
| learning-effectiveness-review/read-progress-finding | query | yes | G2 proposed | `tech.not-ready.progress-not-judged-by-assessor` draft |
| learning-effectiveness-review/record-member-feedback | command | yes | - | - |
| learning-effectiveness-review/record-feedback-summary | command | yes | - | - |
| learning-effectiveness-review/record-feedback-legal-hold | command | yes | - | - |
| learning-effectiveness-review/dispose-raw-feedback | command | yes | - | - |
| learning-effectiveness-review/hand-over-materials-feedback | command | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/learning-effectiveness-review/materials-feedback-handed-over | emits | Technical Team's aggregated feedback on the materials and training | tech:catalog/contract/mentoring-skill-growth-to-people-practice-training-materials-materials-and-training-feedback | bss:subdomain/people-practice-training-materials | - |

### tech:tools/operations/member-transfer-handover

File: `ontologies/technical/tools/operations/member-transfer-handover.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/member-transfer-handover.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| member-transfer-handover/propose-hand-over-summary | command | yes | G3 proposed | `tech.undecided.hand-over-content-not-defined` draft |
| member-transfer-handover/hand-over-skills-and-development-needs | command | yes | P3 proposed; G3 proposed | `tech.not-ready.member-not-taking-part-in-hand-over` draft; `tech.withdrawn.selection-withdrawn-before-hand-over` draft |
| member-transfer-handover/read-hand-over | query | yes | G3 proposed | `tech.not-ready.member-not-taking-part-in-hand-over` draft; `tech.undecided.hand-over-content-not-defined` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/member-transfer-handover/hand-over-made-to-receiving-team | emits | The hand-over to the receiving team | tech:catalog/contract/advancement-transfer-pathways-to-membership-hiring-member-hand-over | pt:subdomain/membership-hiring | - |
| tech:event/member-transfer-handover/member-declined-move | emits | That the member has declined the move | tech:catalog/contract/advancement-transfer-pathways-to-membership-hiring-member-hand-over | pt:subdomain/membership-hiring | - |
| tech:event/member-transfer-handover/hand-over-made-to-receiving-team | emits | The hand-over to the receiving team | tech:catalog/contract/advancement-transfer-pathways-to-mgmt-membership-hiring-member-hand-over | mgmt:subdomain/membership-hiring | - |
| tech:event/member-transfer-handover/member-declined-move | emits | That the member has declined the move | tech:catalog/contract/advancement-transfer-pathways-to-mgmt-membership-hiring-member-hand-over | mgmt:subdomain/membership-hiring | - |
| tech:event/member-transfer-handover/hand-over-made-to-receiving-team | emits | The hand-over to the receiving team | bss:catalog/contract/advancement-transfer-pathways-to-bss-membership-hiring-member-hand-over | bss:subdomain/membership-hiring | - |
| tech:event/member-transfer-handover/member-declined-move | emits | That the member has declined the move | bss:catalog/contract/advancement-transfer-pathways-to-bss-membership-hiring-member-hand-over | bss:subdomain/membership-hiring | - |

### tech:tools/operations/mentor-capacity-monitoring

File: `ontologies/technical/tools/operations/mentor-capacity-monitoring.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/mentor-capacity-monitoring.md`. Mode deterministic, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| mentor-capacity-monitoring/record-mentor-availability | command | yes | - | - |
| mentor-capacity-monitoring/check-mentor-capacity | query | yes | - | - |
| mentor-capacity-monitoring/record-mentor-shortfall | command | yes | G2 part proposed; G3 proposed | `tech.declined.no-mentor-shortfall-found` draft |

### tech:tools/operations/mentor-matching

File: `ontologies/technical/tools/operations/mentor-matching.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/mentor-matching.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| mentor-matching/list-suited-mentors | query | yes | P2 part proposed | `tech.not-found.no-mentor-available` draft |
| mentor-matching/propose-pairing | command | yes | P2 part proposed | `tech.not-found.no-mentor-available` draft; `tech.withdrawn.person-left-during-development` draft |
| mentor-matching/approve-pairing | command | yes | - | `tech.withdrawn.person-left-during-development` draft |
| mentor-matching/read-pairing | query | yes | - | - |

### tech:tools/operations/new-hire-onboarding

File: `ontologies/technical/tools/operations/new-hire-onboarding.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/new-hire-onboarding.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| new-hire-onboarding/record-handover-received | command | yes | - | - |
| new-hire-onboarding/check-readiness | query | yes | - | `tech.not-ready.lab-environment-not-available` draft; `tech.undecided.devices-or-access-not-provided` draft |
| new-hire-onboarding/record-welcome | command | yes | - | `tech.not-ready.lab-environment-not-available` draft; `tech.withdrawn.person-left-during-onboarding` draft |
| new-hire-onboarding/hand-over-to-assessment | command | yes | - | `tech.withdrawn.person-left-during-onboarding` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/technical-team-placement/person-placed | consumes | That the person is placed in the Technical Team, and whether as a new hire or as a developing employee | mgmt:catalog/contract/talent-acquisition-to-onboarding-capability-assessment-placed-people | mgmt:subdomain/talent-acquisition | - |

### tech:tools/operations/readiness-review

File: `ontologies/technical/tools/operations/readiness-review.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/readiness-review.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| readiness-review/record-mentoring-evidence | command | yes | G2 proposed | `tech.withdrawn.person-left-during-development` draft |
| readiness-review/check-evidence-against-criteria | query | yes | G2 proposed | - |
| readiness-review/record-readiness-finding | command | yes | G2 proposed | `tech.undecided.readiness-finding-disputed` draft; `tech.withdrawn.person-left-during-development` draft |
| readiness-review/read-readiness-finding | query | yes | G2 proposed | `tech.not-ready.readiness-not-judged-by-assessor` draft |

### tech:tools/operations/technical-skills-framework

File: `ontologies/technical/tools/operations/technical-skills-framework.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/technical-skills-framework.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| technical-skills-framework/read-skills-framework | query | yes | G1 proposed | `tech.not-ready.skills-framework-revision-not-approved` draft |
| technical-skills-framework/propose-framework-revision | command | yes | - | - |
| technical-skills-framework/approve-framework-revision | command | yes | P2 proposed; G1 proposed | `tech.not-ready.skills-framework-revision-not-drafted` draft; `tech.declined.skills-framework-revision-not-accepted` draft; `tech.undecided.skills-framework-agreement-not-defined` draft |

### tech:tools/operations/transfer-candidate-availability

File: `ontologies/technical/tools/operations/transfer-candidate-availability.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/transfer-candidate-availability.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| transfer-candidate-availability/propose-availability-profile | command | yes | G1 part proposed; G5 proposed | - |
| transfer-candidate-availability/approve-listing | command | yes | P2 proposed; G1 part proposed; G5 proposed | `tech.not-ready.profile-not-confirmed-by-member` draft; `tech.withdrawn.member-no-longer-available` draft |
| transfer-candidate-availability/list-available-members | query | yes | G5 proposed | `tech.undecided.availability-for-cover-or-redeployment-not-defined` draft |
| transfer-candidate-availability/withdraw-listing | command | yes | P3 proposed; G1 part proposed | `tech.withdrawn.member-no-longer-available` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/transfer-candidate-availability/members-available-for-selection | emits | Members available for selection | tech:catalog/contract/advancement-transfer-pathways-to-membership-hiring-members-available-for-selection | pt:subdomain/membership-hiring | - |
| tech:event/transfer-candidate-availability/members-available-for-forming-or-rebuilding | emits | Members available, for forming or rebuilding a team | tech:catalog/contract/advancement-transfer-pathways-to-product-portfolio-management-members-available-for-forming-or-rebuilding | mgmt:subdomain/product-portfolio-management | - |

## Other side (flag only what misstates your side)

| Event | Direction (for the home file) | Fact | Contract between domains | Home file | Home agent |
|---|---|---|---|---|---|
| tech:event/advancement-and-transfer-reporting/advancement-or-transfer-outcome-reported | consumes | An advancement or transfer outcome | tech:catalog/contract/advancement-transfer-pathways-to-talent-retention-advancement-transfer-outcomes | ontologies/management/tools/operations/advancement-outcome-intake.yaml | mgmt-human-resources |
| tech:event/member-transfer-handover/hand-over-made-to-receiving-team | consumes | The hand-over from the Technical Team: the member's skills and remaining development needs, with the member taking part | tech:catalog/contract/advancement-transfer-pathways-to-mgmt-membership-hiring-member-hand-over | ontologies/management/tools/operations/new-member-onboarding.yaml | mgmt-team-management |
| tech:event/advancement-and-transfer-reporting/advancement-criteria-reported | consumes | Agreed advancement criteria | tech:catalog/contract/advancement-transfer-pathways-to-talent-acquisition-agreed-advancement-criteria | ontologies/management/tools/operations/role-and-pay-frameworks.yaml | mgmt-human-resources |
| mgmt:event/technical-team-placement/person-placed | emits | That the person is placed in the Technical Team, and whether as a new hire or a developing employee | mgmt:catalog/contract/talent-acquisition-to-onboarding-capability-assessment-placed-people | ontologies/management/tools/operations/technical-team-placement.yaml | mgmt-human-resources |
| tech:event/learning-effectiveness-review/materials-feedback-handed-over | consumes | Technical Team's aggregated feedback on the materials and training | tech:catalog/contract/mentoring-skill-growth-to-people-practice-training-materials-materials-and-training-feedback | ontologies/business-support/tools/operations/people-practice-materials-feedback.yaml | bss-people-enablement |
| tech:event/transfer-candidate-availability/members-available-for-selection | consumes | Members available for selection | tech:catalog/contract/advancement-transfer-pathways-to-membership-hiring-members-available-for-selection | ontologies/product-team/tools/operations/technical-team-member-selection.yaml | pt-management |
| tech:event/member-transfer-handover/member-declined-move | consumes | That the member has declined the move; no reasons | tech:catalog/contract/advancement-transfer-pathways-to-membership-hiring-member-hand-over | ontologies/product-team/tools/operations/technical-team-member-selection.yaml | pt-management |
