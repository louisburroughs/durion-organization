# Round 7 review list: bss-coaching-advice

16 tool designs of your own (65 operations); 11 events where you are the other side.

The pre-check columns were computed by script from the accepted contracts and error vocabularies: "Terms cited that are not decided" lists each precondition (P) or guarantee (G) number the operation cites that the contract marks *Proposed* (whole or in part) or no longer has; "Codes not accepted" lists each error code whose status is draft or retired, or that no vocabulary defines. "-" means none.

## Your own

### bss:tools/operations/anonymised-pattern-sharing

File: `ontologies/business-support/tools/operations/anonymised-pattern-sharing.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/anonymised-pattern-sharing.md`. Mode ai-assisted, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| anonymised-pattern-sharing/propose-pattern-wording | command | no | P2 proposed; G3 proposed | `bss.undecided.coaching-content-given-to-ai` draft |
| anonymised-pattern-sharing/record-anonymised-pattern | command | yes | G3 proposed | `bss.declined.pattern-could-identify-person` draft; `bss.undecided.anonymisation-test` draft |
| anonymised-pattern-sharing/hand-over-anonymised-pattern | command | yes | P5 part proposed | `bss.undecided.anonymised-pattern-recipient` draft |
| anonymised-pattern-sharing/list-anonymised-patterns | query | no | - | `bss.undecided.anonymised-pattern-recipient` draft |

### bss:tools/operations/complaint-route-signposting

File: `ontologies/business-support/tools/operations/complaint-route-signposting.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/complaint-route-signposting.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| complaint-route-signposting/read-complaint-routes | query | yes | G6 proposed | `bss.undecided.complaint-route-governance-member` draft |
| complaint-route-signposting/check-complaint-route | query | yes | G6 proposed | `bss.undecided.complaint-route-governance-member` draft; `bss.undecided.complaint-heard-in-coaching-not-reported` draft; `bss.undecided.complaint-passed-on-at-persons-wish` draft; `bss.undecided.signposting-record` draft |

### bss:tools/operations/consensus-facilitation

File: `ontologies/business-support/tools/operations/consensus-facilitation.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/consensus-facilitation.md`. Mode ai-assisted, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| consensus-facilitation/record-facilitation-request | command | yes | - | `bss.undecided.confidential-request-record` draft; `bss.undecided.service-request-withdrawn-or-changed` draft |
| consensus-facilitation/issue-facilitation-offer | command | yes | - | - |
| consensus-facilitation/propose-discussion-plan | command | yes | G1 part proposed; G2 part proposed | `bss.undecided.facilitation-content-given-to-ai` draft |
| consensus-facilitation/record-facilitation-given | command | yes | G1 part proposed | `bss.undecided.consensus-facilitation-end-and-note` draft |
| consensus-facilitation/record-help-ended | command | no | - | - |
| consensus-facilitation/read-facilitation-status | query | no | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/consensus-facilitation/help-ended | emits | That the help has ended | bss:catalog/contract/consensus-facilitation-escalation-support-to-consensus-decisions-escalation-consensus-facilitation | pt:subdomain/consensus-decisions-escalation | - |
| bss:event/consensus-facilitation/help-ended | emits | That the help has ended | bss:catalog/contract/consensus-facilitation-escalation-support-to-tech-consensus-decisions-escalation-consensus-facilitation | tech:subdomain/consensus-decisions-escalation | - |
| bss:event/consensus-facilitation/help-ended | emits | That the help has ended | bss:catalog/contract/consensus-facilitation-escalation-support-to-bss-consensus-decisions-escalation-consensus-facilitation | bss:subdomain/consensus-decisions-escalation | - |
| bss:event/consensus-facilitation/help-ended | emits | That the help has ended | bss:catalog/contract/consensus-facilitation-escalation-support-to-mgmt-consensus-decisions-escalation-deadlock-coaching | mgmt:subdomain/consensus-decisions-escalation | - |

### bss:tools/operations/disagreement-mediation

File: `ontologies/business-support/tools/operations/disagreement-mediation.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/disagreement-mediation.md`. Mode human-only, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| disagreement-mediation/record-conflict-coaching-request | command | yes | G6 proposed | `bss.undecided.confidential-request-record` draft; `bss.undecided.service-request-withdrawn-or-changed` draft |
| disagreement-mediation/record-conflict-coaching-given | command | yes | G1 part proposed; G6 proposed | `bss.undecided.conflict-coaching-engagement-end` draft |
| disagreement-mediation/record-help-ended | command | no | - | - |
| disagreement-mediation/read-conflict-coaching-status | query | no | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/disagreement-mediation/help-ended | emits | That the help has ended | bss:catalog/contract/mediation-conflict-resolution-to-consensus-decisions-escalation-conflict-coaching | pt:subdomain/consensus-decisions-escalation | - |

### bss:tools/operations/escalation-process-history

File: `ontologies/business-support/tools/operations/escalation-process-history.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/escalation-process-history.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| escalation-process-history/check-conflict-coaching-took-place | query | yes | - | `bss.undecided.process-history-source-and-matching` draft |
| escalation-process-history/issue-steps-already-taken | command | yes | G6 proposed | `bss.undecided.process-history-source-and-matching` draft |
| escalation-process-history/read-steps-already-taken | query | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/escalation-process-history/steps-already-taken | emits | The steps already taken on an escalated issue, never what was said | bss:catalog/contract/consensus-facilitation-escalation-support-to-governance-escalation-steps-already-taken | mgmt:subdomain/governance | - |
| bss:event/escalation-process-history/steps-already-taken | emits | The steps already taken on the Management Team's own deadlock, never what was said | bss:catalog/contract/consensus-facilitation-escalation-support-to-mgmt-consensus-decisions-escalation-deadlock-coaching | mgmt:subdomain/consensus-decisions-escalation | - |
| mgmt:event/own-deadlock-handling/steps-already-taken-requested | consumes | That the Management Team's Consensus facilitator asks which steps were already taken on its own deadlock; the matter's reference only, never coaching content | bss:catalog/contract/consensus-facilitation-escalation-support-to-mgmt-consensus-decisions-escalation-deadlock-coaching | mgmt:subdomain/consensus-decisions-escalation | - |

### bss:tools/operations/escalation-readiness-guidance

File: `ontologies/business-support/tools/operations/escalation-readiness-guidance.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/escalation-readiness-guidance.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| escalation-readiness-guidance/issue-remaining-steps | command | yes | - | `bss.undecided.escalation-readiness-guidance-for-team-without-link` draft; `bss.undecided.escalation-readiness-guidance-record-and-review` draft |
| escalation-readiness-guidance/request-facilitator-conversation | command | yes | G6 proposed | `bss.undecided.escalation-readiness-guidance-for-team-without-link` draft |
| escalation-readiness-guidance/read-remaining-steps | query | yes | - | `bss.undecided.escalation-readiness-guidance-record-and-review` draft |

### bss:tools/operations/external-coach-engagement

File: `ontologies/business-support/tools/operations/external-coach-engagement.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/external-coach-engagement.md`. Mode ai-assisted, provider third-party, realization provider_handover (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| external-coach-engagement/record-need-scope | command | no | G5 proposed | - |
| external-coach-engagement/hand-over-coaching-need | command | yes | - | `bss.undecided.delegated-limit-values` draft; `bss.undecided.outside-coaching-confidentiality-terms` draft |
| external-coach-engagement/record-translated-terms | command | no | G5 proposed | - |
| external-coach-engagement/record-outside-coaching-given | command | yes | - | `bss.undecided.outside-coaching-confidentiality-terms` draft; `bss.undecided.team-coaching-engagement-end` draft |
| external-coach-engagement/read-engagement-status | query | yes | - | - |

### bss:tools/operations/individual-management-coaching

File: `ontologies/business-support/tools/operations/individual-management-coaching.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/individual-management-coaching.md`. Mode ai-assisted, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| individual-management-coaching/record-coaching-request | command | yes | - | `bss.undecided.confidential-request-record` draft; `bss.undecided.service-request-withdrawn-or-changed` draft |
| individual-management-coaching/propose-session-plan | command | yes | G2 part proposed; G6 proposed | `bss.undecided.coaching-content-given-to-ai` draft |
| individual-management-coaching/record-coaching-given | command | yes | G6 proposed | `bss.undecided.individual-coaching-engagement-end` draft |
| individual-management-coaching/record-help-ended | command | no | - | - |
| individual-management-coaching/read-coaching-status | query | no | - | - |

### bss:tools/operations/kaizen-and-gemba-walk-organization

File: `ontologies/business-support/tools/operations/kaizen-and-gemba-walk-organization.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/kaizen-and-gemba-walk-organization.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| kaizen-and-gemba-walk-organization/request-walk | command | no | - | - |
| kaizen-and-gemba-walk-organization/propose-walk-plan | command | yes | - | `bss.undecided.walk-form-for-remote-teams` draft; `bss.not-permitted.pattern-not-checked-for-walk` draft |
| kaizen-and-gemba-walk-organization/issue-walk-invitation | command | no | - | - |
| kaizen-and-gemba-walk-organization/record-walk-held | command | no | - | - |
| kaizen-and-gemba-walk-organization/list-walks | query | no | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/kaizen-and-gemba-walk-organization/walk-invitation | emits | Walk invitation | bss:catalog/contract/team-individual-coaching-to-project-management-kaizen-and-gemba-walks | mgmt:subdomain/project-management | - |

### bss:tools/operations/mediation-suitability-screening

File: `ontologies/business-support/tools/operations/mediation-suitability-screening.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/mediation-suitability-screening.md`. Mode human-only, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| mediation-suitability-screening/record-kind-of-matter | command | yes | G7 proposed | `bss.declined.complaint-not-taken-in-conflict-coaching` draft; `bss.undecided.complaint-heard-in-conflict-coaching` draft; `bss.undecided.matter-both-disagreement-and-complaint` draft |
| mediation-suitability-screening/read-kind-of-matter | query | no | - | - |

### bss:tools/operations/quarterly-tmlu-review-facilitation

File: `ontologies/business-support/tools/operations/quarterly-tmlu-review-facilitation.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/quarterly-tmlu-review-facilitation.md`. Mode ai-assisted, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| quarterly-tmlu-review-facilitation/request-review-support | command | yes | - | `bss.undecided.confidential-request-record` draft; `bss.undecided.service-request-withdrawn-or-changed` draft |
| quarterly-tmlu-review-facilitation/request-review-reminders | command | yes | - | - |
| quarterly-tmlu-review-facilitation/notify-review-due | event | no | - | `bss.undecided.tmlu-review-due-date-not-known` draft |
| quarterly-tmlu-review-facilitation/propose-review-agenda | command | yes | G2 part proposed | `bss.undecided.tmlu-content-given-to-ai-in-facilitation` draft |
| quarterly-tmlu-review-facilitation/record-support-ended | command | yes | - | `bss.undecided.tmlu-facilitation-note-content` draft |
| quarterly-tmlu-review-facilitation/read-support-status | query | no | - | - |

### bss:tools/operations/team-coaching

File: `ontologies/business-support/tools/operations/team-coaching.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/team-coaching.md`. Mode ai-assisted, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| team-coaching/request-team-coaching | command | yes | - | `bss.undecided.confidential-request-record` draft; `bss.undecided.service-request-withdrawn-or-changed` draft |
| team-coaching/propose-session-plan | command | yes | G2 part proposed; G5 proposed | `bss.declined.ways-of-working-stay-with-team` draft; `bss.undecided.coaching-content-given-to-ai` draft |
| team-coaching/record-coaching-given | command | yes | G5 proposed | `bss.undecided.team-coaching-engagement-end` draft |
| team-coaching/record-help-ended | command | no | - | - |
| team-coaching/read-coaching-status | query | no | - | - |

### bss:tools/operations/tmlu-commitment-negotiation-support

File: `ontologies/business-support/tools/operations/tmlu-commitment-negotiation-support.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/tmlu-commitment-negotiation-support.md`. Mode ai-assisted, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| tmlu-commitment-negotiation-support/request-facilitation | command | yes | - | `bss.undecided.confidential-request-record` draft; `bss.undecided.service-request-withdrawn-or-changed` draft |
| tmlu-commitment-negotiation-support/propose-wording-options | command | yes | - | `bss.undecided.tmlu-facilitation-note-content` draft |
| tmlu-commitment-negotiation-support/record-facilitation-ended | command | yes | - | `bss.undecided.tmlu-facilitation-note-content` draft |
| tmlu-commitment-negotiation-support/read-facilitation-status | query | no | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/tmlu-commitment-negotiation-support/facilitation-ended | emits | That the facilitation has ended | bss:catalog/contract/tmlu-facilitation-to-responsibilities-tmlus-tmlu-negotiation-reviews | pt:subdomain/responsibilities-tmlus | - |

### bss:tools/operations/tmlu-needs-identification

File: `ontologies/business-support/tools/operations/tmlu-needs-identification.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/tmlu-needs-identification.md`. Mode ai-assisted, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| tmlu-needs-identification/request-support | command | yes | - | `bss.undecided.confidential-request-record` draft; `bss.undecided.service-request-withdrawn-or-changed` draft |
| tmlu-needs-identification/propose-needs-list-draft | command | yes | - | `bss.undecided.tmlu-needs-list-held-outside-team` draft |
| tmlu-needs-identification/record-support-ended | command | yes | - | `bss.undecided.tmlu-needs-list-held-outside-team` draft |
| tmlu-needs-identification/read-support-status | query | no | - | - |

### bss:tools/operations/tmlu-procedure-guidance

File: `ontologies/business-support/tools/operations/tmlu-procedure-guidance.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/tmlu-procedure-guidance.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| tmlu-procedure-guidance/check-procedures-received | query | no | - | - |
| tmlu-procedure-guidance/issue-procedure-explanation | command | yes | - | `bss.undecided.tmlu-procedure-explanation-record` draft; `bss.undecided.tmlu-procedure-change-after-explanation` draft |
| tmlu-procedure-guidance/request-facilitator-help | command | no | - | - |
| tmlu-procedure-guidance/issue-facilitator-help | command | yes | - | - |
| tmlu-procedure-guidance/read-procedure-explanation | query | yes | - | `bss.undecided.tmlu-procedure-explanation-record` draft |

### bss:tools/operations/unresolved-issue-handover

File: `ontologies/business-support/tools/operations/unresolved-issue-handover.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/unresolved-issue-handover.md`. Mode human-only, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| unresolved-issue-handover/hand-over-unresolved-issue | command | yes | G5 proposed | `bss.undecided.unresolved-issue-handover-agreement-and-content` draft; `bss.undecided.conflict-coaching-engagement-end` draft |
| unresolved-issue-handover/read-unresolved-issue | query | yes | - | `bss.undecided.unresolved-issue-handover-receipt` draft |

## Other side (flag only what misstates your side)

| Event | Direction (for the home file) | Fact | Contract between domains | Home file | Home agent |
|---|---|---|---|---|---|
| bss:event/kaizen-and-gemba-walk-organization/walk-invitation | consumes | Walk invitation | bss:catalog/contract/team-individual-coaching-to-project-management-kaizen-and-gemba-walks | ontologies/management/tools/operations/cross-team-improvement-sharing.yaml | mgmt-team-management |
| mgmt:event/own-deadlock-handling/steps-already-taken-requested | emits | The request for the steps already taken | bss:catalog/contract/consensus-facilitation-escalation-support-to-mgmt-consensus-decisions-escalation-deadlock-coaching | ontologies/management/tools/operations/own-deadlock-handling.yaml | mgmt-team-management |
| bss:event/consensus-facilitation/help-ended | consumes | That the help has ended | bss:catalog/contract/consensus-facilitation-escalation-support-to-mgmt-consensus-decisions-escalation-deadlock-coaching | ontologies/management/tools/operations/own-deadlock-handling.yaml | mgmt-team-management |
| bss:event/escalation-process-history/steps-already-taken | consumes | The steps already taken | bss:catalog/contract/consensus-facilitation-escalation-support-to-mgmt-consensus-decisions-escalation-deadlock-coaching | ontologies/management/tools/operations/own-deadlock-handling.yaml | mgmt-team-management |
| mgmt:event/tmlu-procedure-stewardship/tmlu-procedures-in-force | emits | The TMLU procedures in force | mgmt:catalog/contract/governance-to-tmlu-facilitation-tmlu-procedures | ontologies/management/tools/operations/tmlu-procedure-stewardship.yaml | mgmt-strategy-governance |
| bss:event/consensus-facilitation/help-ended | consumes | That the help has ended | bss:catalog/contract/consensus-facilitation-escalation-support-to-bss-consensus-decisions-escalation-consensus-facilitation | ontologies/business-support/tools/operations/consensus-decision-making.yaml | bss-team-management |
| bss:event/consensus-facilitation/help-ended | consumes | That the help has ended | bss:catalog/contract/consensus-facilitation-escalation-support-to-tech-consensus-decisions-escalation-consensus-facilitation | ontologies/technical/tools/operations/escalation-to-management.yaml | tech-team-management |
| bss:event/consensus-facilitation/help-ended | consumes | Business Support's report that the help asked for has ended; never anything said | bss:catalog/contract/consensus-facilitation-escalation-support-to-consensus-decisions-escalation-consensus-facilitation | ontologies/product-team/tools/operations/facilitation-and-mediation-requests.yaml | pt-management |
| bss:event/disagreement-mediation/help-ended | consumes | Business Support's report that the help asked for has ended; never anything said | bss:catalog/contract/mediation-conflict-resolution-to-consensus-decisions-escalation-conflict-coaching | ontologies/product-team/tools/operations/facilitation-and-mediation-requests.yaml | pt-management |
| bss:event/tmlu-commitment-negotiation-support/facilitation-ended | consumes | That the facilitation has ended | bss:catalog/contract/tmlu-facilitation-to-responsibilities-tmlus-tmlu-negotiation-reviews | ontologies/product-team/tools/operations/tmlu-negotiation.yaml | pt-management |
| pt:event/tmlu-negotiation/facilitation-requested | emits | That the team asks for facilitation of a TMLU negotiation | bss:catalog/contract/tmlu-facilitation-to-responsibilities-tmlus-tmlu-negotiation-reviews | ontologies/product-team/tools/operations/tmlu-negotiation.yaml | pt-management |
