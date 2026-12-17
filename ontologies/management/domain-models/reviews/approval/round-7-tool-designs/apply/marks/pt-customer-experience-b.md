# Round 7 apply marks: pt-customer-experience-b

Files: 12. Operations: 50 (proposed 46). Events: 12 (proposed 7).

| File | Id | Direction | Note |
|---|---|---|---|
| incident-intake-and-reporting | pt:operation/incident-intake-and-reporting/propose-incident-report | - | Guarantee 2 is proposed in the contract and two codes are draft; what makes reports point to an incident is open (contract open question 2). |
| incident-intake-and-reporting | pt:operation/incident-intake-and-reporting/approve-incident-report | - | Precondition 2 and guarantee 2 are proposed, guarantee 1 in part, the confirmation input is a proposed row and two codes are draft. |
| incident-intake-and-reporting | pt:operation/incident-intake-and-reporting/propose-customer-incident-notice | - | Guarantee 5 is proposed, precondition 3 in part, the status input is a proposed row and one code is draft (contract open question 3). |
| incident-intake-and-reporting | pt:operation/incident-intake-and-reporting/approve-customer-incident-notice | - | Guarantee 5 is proposed, precondition 3 in part, one input and one output are proposed rows and two codes are draft (contract open question 6). |
| incident-intake-and-reporting | pt:operation/incident-intake-and-reporting/list-reported-incidents | - | Guarantee 5 is proposed, guarantee 1 in part, its only fact is a proposed row and its not-found code is draft (contract open question 8). |
| incident-intake-and-reporting | pt:event/incident-intake-and-reporting/reported-incident | emits | The contract row carries the fact with a proposed part (confirmed by the Support specialist) and a proposed "when it is available" cell. |
| ontology-grounded-answering | pt:operation/ontology-grounded-answering/check-grounding | - | Guarantee 2 is proposed in part, its only output is a proposed row and two codes are draft. |
| ontology-grounded-answering | pt:operation/ontology-grounded-answering/issue-answer | - | Guarantee 3 is proposed, guarantees 1 and 2 in part, two codes are draft and the sampling is open (contract open questions 3 and 7). |
| ontology-grounded-answering | pt:operation/ontology-grounded-answering/list-answers-on-entry | - | Two codes are draft and how customers given a wrong answer are found is open (contract open question 1). |
| ontology-grounded-answering | pt:operation/ontology-grounded-answering/record-reusable-answer | - | Guarantee 1 is proposed in part, one code is draft and where reusable answers are kept is open (contract open question 5). |
| ontology-grounded-answering | pt:operation/ontology-grounded-answering/withdraw-reusable-answer | - | The code pt.not-found.reusable-answer-not-found is draft. |
| ontology-grounded-answering | pt:event/approved-knowledge-publishing/published-language-for-grounded-answers | consumes | The fact's second half, that the published language has changed, rests on a proposed row of the contract between domains. |
| renewal-management | pt:operation/renewal-management/list-upcoming-renewals | - | Both codes are draft; the notice period and the row that carries the renewal date are open (contract open questions 1 and 2). |
| renewal-management | pt:operation/renewal-management/record-renewal-preparation | - | Guarantee 1 is proposed, precondition 2 in part and three codes are draft (contract open questions 2 and 3). |
| renewal-management | pt:operation/renewal-management/record-renewal-outcome | - | Guarantees 1 and 2 are proposed and five codes are draft (contract open questions 1, 4 and 5). |
| renewal-management | pt:operation/renewal-management/read-renewal | - | The code pt.not-found.renewal-not-found is draft. |
| service-credit-and-refund-decisions | pt:operation/service-credit-and-refund-decisions/propose-credit-or-refund-decision | - | Guarantee 2 is proposed, guarantee 13 in part, four codes are draft and the team pricing limit's figure is still to be set. |
| service-credit-and-refund-decisions | pt:operation/service-credit-and-refund-decisions/approve-credit-or-refund-decision | - | Precondition 2 and guarantee 2 are proposed, precondition 3 in part and four codes are draft (contract open questions 2, 6 and 7). |
| service-credit-and-refund-decisions | pt:operation/service-credit-and-refund-decisions/request-above-limit-credit-or-refund | - | Precondition 2 is proposed, two codes are draft and the limit has no published figure. |
| service-credit-and-refund-decisions | pt:operation/service-credit-and-refund-decisions/decline-credit-or-refund-recommendation | - | Its only guarantee, 2, is proposed and both codes are draft. |
| service-credit-and-refund-decisions | pt:operation/service-credit-and-refund-decisions/read-credit-or-refund-case | - | Guarantee 2 is proposed and the code pt.not-found.credit-or-refund-case-not-found is draft. |
| service-credit-and-refund-decisions | pt:event/service-credit-and-refund-decisions/decided-credit-or-refund | emits | The contract row's kind of fact has a proposed part (what else it carries, open question 1). |
| service-credit-and-refund-decisions | pt:event/service-credit-and-refund-decisions/above-limit-credit-or-refund-requested | emits | The contract row marks the sending operation proposed; the fact and the event id are decided (pt5-053). |
| service-credit-and-refund-decisions | mgmt:event/above-limit-price-decision/price-exception-decided | consumes | The contract row marks the consuming operation proposed; the fact and the event id are decided (pt3-025, mgmt3-047). |
| service-credit-and-refund-decisions | bss:event/credit-and-refund-advice/financial-effect-advice | consumes | The contract row's "when it is available" cell has a proposed part (the service level is open). |
| stopped-service-customer-handling | pt:operation/stopped-service-customer-handling/read-stopped-service-status | - | Both codes are draft and how the team reads the status is open (contract open question 1). |
| stopped-service-customer-handling | pt:operation/stopped-service-customer-handling/issue-stopped-service-answer | - | Guarantees 1 and 6 are proposed in part and five codes are draft (contract open questions 2, 3 and 7). |
| stopped-service-customer-handling | pt:operation/stopped-service-customer-handling/hand-over-disputed-enquiry | - | Guarantee 3 is proposed in part (the Support specialist takes the case) and one code is draft. |
| stopped-service-customer-handling | pt:operation/stopped-service-customer-handling/notify-stopped-account | - | Guarantee 4 is proposed in part and one code is draft (contract open question 5). |
| support-demand-planning | pt:operation/support-demand-planning/record-forecast | - | Guarantee 1 is proposed in part and three codes are draft (contract open questions 1, 4 and 5). |
| support-demand-planning | pt:operation/support-demand-planning/record-comparison | - | Both codes are draft. |
| support-demand-planning | pt:operation/support-demand-planning/record-effort-needed | - | Guarantee 2 is proposed, guarantee 1 in part and four codes are draft (contract open questions 2, 3 and 5). |
| support-demand-planning | pt:operation/support-demand-planning/list-forecasts | - | The code pt.not-found.support-demand-forecast-not-found is draft and no row carries the read to the Work coordinator (contract open question 3). |
| support-issue-pattern-capture | pt:operation/support-issue-pattern-capture/record-pattern | - | Guarantees 2 and 3 are proposed and both codes are draft (contract open questions 2 to 5). |
| support-issue-pattern-capture | pt:operation/support-issue-pattern-capture/list-patterns | - | The code pt.not-found.support-issue-pattern-not-found is draft and whether a pattern may name a person is open (contract open question 2). |
| support-issue-pattern-capture | pt:operation/support-issue-pattern-capture/list-unanswered-questions | - | Guarantee 3 is proposed and two codes are draft. |
| support-issue-pattern-capture | pt:operation/support-issue-pattern-capture/issue-suspected-catalog-error | - | The code pt.not-found.support-issue-pattern-not-found is draft, no reviewing role is recorded and the verb in its id is still to be confirmed. |
| support-performance-measurement | pt:operation/support-performance-measurement/record-satisfaction-response | - | The code pt.not-found.support-request-not-found is draft and the law on surveying customers is evidence still needed (pt5-089). |
| support-performance-measurement | pt:operation/support-performance-measurement/record-results | - | Guarantee 6 is proposed in part (the answer scale and the hours are figures still to be set) and three codes are draft. |
| support-performance-measurement | pt:operation/support-performance-measurement/list-results | - | The code pt.not-found.support-performance-results-not-found is draft. |
| support-performance-measurement | pt:operation/support-performance-measurement/propose-improvement | - | Two codes are draft and the analysis input has no recorded source (contract open question 4). |
| support-request-handling | pt:operation/support-request-handling/record-request | - | The code pt.undecided.privacy-request-routing-from-support is draft (contract open questions 5 and 6). |
| support-request-handling | pt:operation/support-request-handling/hand-over-case | - | The code pt.not-found.support-request-not-found is draft. |
| support-request-handling | pt:operation/support-request-handling/list-requests | - | The code pt.not-found.support-request-not-found is draft and who may read support records is open (contract open question 6). |
| support-service-design | pt:operation/support-service-design/propose-design | - | Three codes are draft and its output goes to no recorded place (contract open questions 3, 4 and 7). |
| support-service-design | pt:operation/support-service-design/record-agreed-design | - | The code pt.undecided.support-design-to-team-decision-handover-not-agreed is draft (contract open questions 3 and 9). |
| support-service-design | pt:operation/support-service-design/read-design | - | The code pt.not-found.support-service-design-not-found is draft. |
| user-guide-and-help-content-authoring | pt:operation/user-guide-and-help-content-authoring/propose-content | - | Guarantee 3 is proposed and three codes are draft (contract open questions 3, 5 and 7). |
| user-guide-and-help-content-authoring | pt:operation/user-guide-and-help-content-authoring/approve-content | - | Guarantees 3 and 4 are proposed, precondition 3 in part and three codes are draft (contract open questions 1 and 6). |
| user-guide-and-help-content-authoring | pt:operation/user-guide-and-help-content-authoring/notify-content-published | - | Its only precondition, 3, is proposed in part (the approval rests on the mode). |
| user-guide-and-help-content-authoring | pt:operation/user-guide-and-help-content-authoring/read-content | - | Guarantee 3 is proposed and the code pt.not-found.help-content-not-found is draft. |
| user-guide-and-help-content-authoring | pt:operation/user-guide-and-help-content-authoring/check-release-content-readiness | - | The code pt.not-found.help-content-not-found is draft. |
| user-guide-and-help-content-authoring | pt:event/approved-knowledge-publishing/published-language-as-approved-knowledge | consumes | The fact's second half, that the published language has changed, rests on a proposed row of the contract between domains. |
