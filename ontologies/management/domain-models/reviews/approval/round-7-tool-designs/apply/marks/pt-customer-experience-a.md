# Round 7 marks: pt-customer-experience-a

Files: 13. Operations: 52 (proposed 51). Events: 9 (proposed 4).

| File | Id | Direction | Note |
|---|---|---|---|
| account-expansion | pt:operation/account-expansion/record-expansion-opportunity | - | Guarantee 1 is proposed in the contract and two undecided codes are draft; contract open questions 1 and 4 are open. |
| account-expansion | pt:operation/account-expansion/record-pursuit-decision | - | Guarantee 1 is proposed and the code pt.undecided.expansion-beyond-set-plans is draft; which expansions commit capacity is open (contract open question 5). |
| account-expansion | pt:operation/account-expansion/record-proposal-outcome | - | The input row "The current terms" is proposed and four codes are draft; contract open questions 1, 3 and 6 are open. |
| account-expansion | pt:operation/account-expansion/read-expansion-opportunity | - | The code pt.not-found.expansion-opportunity-not-found is draft, on a proposed error row. |
| account-health-monitoring | pt:operation/account-health-monitoring/record-account-health | - | Precondition 2 and guarantees 1 and 2 are proposed, the input row "Usage and customer evidence" is proposed and three undecided codes are draft. |
| account-health-monitoring | pt:operation/account-health-monitoring/read-account-health | - | The codes pt.not-found.account-health-not-found and pt.not-found.subscription-payment-terms-not-found are draft. |
| account-health-monitoring | pt:operation/account-health-monitoring/list-account-health | - | Guarantee 2 is proposed and two codes are draft; no row carries account health to Product succession & continuity (contract open question 3). |
| customer-account-reviews | pt:operation/customer-account-reviews/check-review-evidence | - | Guarantee 1 and two input rows are proposed and three undecided codes are draft; contract open questions 1, 4 and 5 are open. |
| customer-account-reviews | pt:operation/customer-account-reviews/record-review-outcome | - | Guarantee 1 is proposed and two codes are draft; whether signals may name a person is open (contract open question 5). |
| customer-account-reviews | pt:operation/customer-account-reviews/record-diagnosed-cause | - | The code pt.undecided.customer-feedback-personal-data is draft; whether a cause or signal may name a person is open (contract open question 5). |
| customer-account-reviews | pt:operation/customer-account-reviews/read-account-review | - | The code pt.not-found.account-review-not-found is draft. |
| customer-breach-notice-delivery | pt:operation/customer-breach-notice-delivery/issue-breach-notice | - | The code pt.not-ready.breach-notice-row-not-recorded is draft, on a proposed error row; who tells individuals and the governing law are evidence still needed (contract open questions 1 and 2, pt2-020). |
| customer-discovery-research | pt:operation/customer-discovery-research/record-research-question | - | Guarantee 2 is proposed in part and the input row "The customer problem to understand" is proposed; how a research request arrives is open (contract open question 2). |
| customer-discovery-research | pt:operation/customer-discovery-research/record-discovery-findings | - | Guarantees 2 and 9 are proposed in part, the input row "What participants said and were observed doing" is proposed and one undecided code is draft. |
| customer-discovery-research | pt:operation/customer-discovery-research/record-new-use-consent | - | The operation is itself the proposed part of guarantee 9 (open register 5, pt5-058); P-42 still needs evidence. |
| customer-discovery-research | pt:operation/customer-discovery-research/read-discovery-findings | - | Two codes are draft and two outputs go to recipients on proposed rows with no context-map row (contract open question 2). |
| customer-experience-design | pt:operation/customer-experience-design/propose-design | - | Guarantee 6 is proposed and the code pt.not-found.customer-experience-design-not-found is draft; what a design contains is open (contract open question 4). |
| customer-experience-design | pt:operation/customer-experience-design/record-agreed-design | - | Guarantee 6 is proposed and the code pt.not-found.customer-experience-design-not-found is draft. |
| customer-experience-design | pt:operation/customer-experience-design/record-alignment | - | Guarantee 6 is proposed and guarantee 7 is proposed in part; contract open questions 1 and 2 are open. |
| customer-experience-design | pt:operation/customer-experience-design/read-design | - | The code pt.not-found.customer-experience-design-not-found is draft, on a proposed error row. |
| customer-need-synthesis | pt:operation/customer-need-synthesis/propose-stated-need | - | Guarantee 2 is proposed and three undecided codes are draft; contract open questions 1 and 2 are open. |
| customer-need-synthesis | pt:operation/customer-need-synthesis/approve-stated-need | - | Precondition 2 is proposed and two codes are draft; contract open question 3 is open. |
| customer-need-synthesis | pt:operation/customer-need-synthesis/decline-stated-need | - | Guarantee 2 is proposed, guarantee 3 is proposed in part and two codes are draft. |
| customer-need-synthesis | pt:operation/customer-need-synthesis/list-stated-needs | - | Guarantee 2 is proposed and the code pt.not-found.stated-need-not-found is draft. |
| customer-need-synthesis | pt:event/customer-need-synthesis/need-stated | emits | The contract between domains carries "Stated needs" in a row whose "when it is available" cell is proposed. |
| customer-off-boarding | pt:operation/customer-off-boarding/propose-off-boarding-case | - | Guarantee 2 is proposed and three codes are draft; contract open questions 1, 4 and 11 are open. |
| customer-off-boarding | pt:operation/customer-off-boarding/approve-off-boarding-case | - | Precondition 4 and guarantee 2 are proposed, the output row "The call to stop billing" is proposed and four codes are draft. |
| customer-off-boarding | pt:operation/customer-off-boarding/decline-off-boarding-case | - | Guarantee 2 is proposed and three codes are draft; what follows a withdrawn cancellation is open (contract open question 7). |
| customer-off-boarding | pt:operation/customer-off-boarding/record-reasons-for-leaving | - | The code pt.not-found.off-boarding-not-found is draft; contract open question 6 is open. |
| customer-off-boarding | pt:operation/customer-off-boarding/record-off-boarding-complete | - | Precondition 4 and the input row "That a step has been done where it sits" are proposed and three codes are draft. |
| customer-off-boarding | pt:operation/customer-off-boarding/read-off-boarding | - | Guarantee 2 is proposed and the code pt.not-found.off-boarding-not-found is draft. |
| customer-off-boarding | bss:event/subscription-end-data-handling/data-rules-for-customer-off-boarding | consumes | The contract between domains carries "The approved data rules" in a row whose "when it is available" cell is proposed. |
| customer-onboarding | pt:operation/customer-onboarding/record-onboarding-plan | - | The code pt.undecided.handover-to-onboarding-not-agreed is draft and three input rows have a proposed "from" cell; how the agreed terms arrive is open (contract open question 4). |
| customer-onboarding | pt:operation/customer-onboarding/request-setup-work | - | The code pt.undecided.migrated-customer-data-handling-rules is draft; the handling rules for the customer's data are open (contract open question 5). |
| customer-onboarding | pt:operation/customer-onboarding/record-configuration | - | The code pt.not-found.customer-onboarding-not-found is draft, on a proposed error row. |
| customer-onboarding | pt:operation/customer-onboarding/record-customer-acceptance | - | The input row "The customer's answer" has a proposed "from" cell: its route from customers is on no recorded link (entry open question 9). |
| customer-onboarding | pt:operation/customer-onboarding/hand-over-to-customer-success | - | The code pt.not-found.customer-onboarding-not-found is draft, on a proposed error row. |
| customer-onboarding | pt:operation/customer-onboarding/read-onboarding | - | The code pt.not-found.customer-onboarding-not-found is draft, on a proposed error row. |
| customer-training-delivery | pt:operation/customer-training-delivery/propose-course-material | - | Guarantee 2 is proposed; the legal accessibility standard is open (contract open question 1). |
| customer-training-delivery | pt:operation/customer-training-delivery/approve-course-material | - | Precondition 3 and guarantees 2 and 3 are proposed and two codes are draft; contract open questions 1 and 4 are open. |
| customer-training-delivery | pt:operation/customer-training-delivery/record-training-delivered | - | Precondition 3 and guarantee 4 are proposed and four codes are draft; whether attendees are recorded is open (contract open question 2). |
| customer-training-delivery | pt:operation/customer-training-delivery/read-training | - | Guarantee 2 is proposed and the code pt.not-found.customer-training-not-found is draft. |
| feedback-collection-and-consolidation | pt:operation/feedback-collection-and-consolidation/record-feedback | - | Guarantees 1, 2 and 4 are proposed, the input row "Feedback straight from customers" is proposed and two undecided codes are draft. |
| feedback-collection-and-consolidation | pt:operation/feedback-collection-and-consolidation/list-feedback | - | The accepted code pt.not-found.consolidated-feedback-not-found sits on an error row the contract marks proposed; whether the body of feedback may name a person is open (contract open question 3). |
| feedback-collection-and-consolidation | pt:operation/feedback-collection-and-consolidation/issue-improvement-feedback-evidence | - | Guarantee 6 is proposed in part, the operation id is proposed (pt4-024) and the two minimums of P-26 are figures still to be set. |
| feedback-collection-and-consolidation | pt:event/feedback-collection-and-consolidation/improvement-feedback-evidence-issued | emits | The contract between domains carries the fact in a row proposed in part: the sending operation's id and the minimums of P-26, not yet set. |
| feedback-loop-closure | pt:operation/feedback-loop-closure/propose-feedback-reply | - | Guarantee 2 is proposed and the code pt.undecided.feedback-reply-content is draft; a customer who has left is open (contract open question 6). |
| feedback-loop-closure | pt:operation/feedback-loop-closure/approve-feedback-reply | - | Precondition 3 and guarantee 2 are proposed and three codes are draft; how customers are split between the two routes is open (contract open question 3). |
| feedback-loop-closure | pt:operation/feedback-loop-closure/decline-feedback-reply | - | Guarantees 2 and 5 are proposed and two codes are draft. |
| feedback-loop-closure | pt:operation/feedback-loop-closure/list-feedback-replies | - | Guarantee 2 is proposed and the code pt.not-found.feedback-reply-not-found is draft. |
| help-content-currency | pt:operation/help-content-currency/check-content-currency | - | Three input rows are proposed and three codes are draft; notice of a release has no context-map row (contract open question 3). |
| help-content-currency | pt:operation/help-content-currency/list-lagging-content | - | Guarantee 4 is proposed and the code pt.not-found.content-update-not-found is draft. |
| help-content-currency | pt:operation/help-content-currency/propose-content-update | - | The code pt.undecided.publication-outside-the-team is draft. |
| help-content-currency | pt:operation/help-content-currency/approve-content-update | - | Precondition 3 and guarantee 4 are proposed and six codes are draft; contract open questions 4, 6 and 7 are open. |
| help-content-currency | pt:event/approved-knowledge-publishing/published-language-as-approved-knowledge | consumes | The contract between domains marks the row "That the published language has changed" proposed. |
