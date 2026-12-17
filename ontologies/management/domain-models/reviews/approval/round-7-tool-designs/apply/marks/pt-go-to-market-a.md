# Round 7 marks: pt-go-to-market-a

Files: 16. Operations: 59 (proposed 54). Events: 6 (proposed 2).

| File | Id | Direction | Note |
|---|---|---|---|
| analytics-data-preparation | pt:operation/analytics-data-preparation/record-prepared-data | - | Open: which states and provinces apply (contract open question 1); two draft undecided codes; the input "The privacy requirements for customer data" is Proposed. |
| analytics-data-preparation | pt:operation/analytics-data-preparation/check-prepared-data | - | Cites the draft code pt.not-found.analysis-question-not-found, on an error row the contract marks Proposed. |
| analytics-data-preparation | pt:operation/analytics-data-preparation/request-data-quality-review | - | Open: the destination of the output "A data quality problem found" is Proposed (contract open question 5); draft code pt.undecided.data-quality-report-handover-not-agreed. |
| analytics-data-preparation | mgmt:event/billing-operations/billing-and-revenue-data-made-available | consumes | The contract between domains marks the event id and the receiving capabilities Proposed. |
| billing-service-configuration | pt:operation/billing-service-configuration/propose-billing-setup | - | Cites guarantee 2, which the contract marks Proposed (the Pricing steward's approval step). |
| billing-service-configuration | pt:operation/billing-service-configuration/approve-billing-setup | - | Cites precondition 2 and guarantee 2 (Proposed); open: no contract between domains carries the hand-over (contract open question 1); draft code pt.not-found.billing-setup-not-found. |
| billing-service-configuration | pt:operation/billing-service-configuration/decline-billing-setup | - | Cites guarantee 3 (Proposed) and two draft codes. |
| billing-service-configuration | pt:operation/billing-service-configuration/record-handover-acceptance | - | Cites precondition 2 (Proposed); open: no contract between domains or event for the row; draft code pt.not-found.billing-setup-not-found. |
| billing-service-configuration | pt:operation/billing-service-configuration/read-billing-setup | - | Cites guarantee 2 (Proposed) and two draft codes. |
| campaign-management | pt:operation/campaign-management/propose-campaign-plan | - | Open: which advertising and marketing-consent rules apply (contract open question 3); draft code pt.undecided.marketing-compliance-check-before-release; the source of the input "The agreed operating budget" is Proposed. |
| campaign-management | pt:operation/campaign-management/approve-campaign-plan | - | The source of the input "The team's agreed marketing approach" is Proposed in the contract (no context-map row carries it to Marketing). |
| campaign-management | pt:operation/campaign-management/hand-over-campaign | - | Open: advertising and consent rules per channel and prospect data (contract open questions 3 and 7); Proposed input and output rows; draft code pt.provider-unavailable.marketing-channel-unavailable. |
| campaign-management | pt:operation/campaign-management/propose-campaign-review | - | Cites guarantee 6 (Proposed); open: contract open question 5. |
| campaign-management | pt:operation/campaign-management/approve-campaign-review | - | Cites guarantee 6 (Proposed) and the draft code pt.not-ready.campaign-review-not-approved. |
| campaign-management | pt:operation/campaign-management/read-campaign | - | Cites guarantee 6 (Proposed) and the draft code pt.not-found.campaign-not-found. |
| channel-performance-analysis | pt:operation/channel-performance-analysis/record-channel-findings | - | Open: whether channel data about a person may be used (contract open questions 3 and 5); two draft undecided codes. |
| channel-performance-analysis | pt:operation/channel-performance-analysis/read-channel-findings | - | Cites the draft codes pt.not-found.channel-findings-not-found and pt.undecided.analysis-findings-handover-not-agreed. |
| commercial-results-reporting | pt:operation/commercial-results-reporting/record-commercial-results-report | - | Cites precondition 2 and guarantee 3 (Proposed); open: contract open questions 1, 4, 5 and 6; three draft undecided codes. |
| commercial-results-reporting | pt:operation/commercial-results-reporting/read-commercial-results-report | - | Cites precondition 2 and guarantee 3 (Proposed); open: contract open questions 3 and 7; two draft codes. |
| contract-signature-routing | pt:operation/contract-signature-routing/record-signature-result | - | Open: what the team may do with a contract the Management Team returns and what follows a withdrawal; three draft codes on error rows marked Proposed. |
| customer-analysis | pt:operation/customer-analysis/record-customer-findings | - | Cites precondition 2 (Proposed); open: contract open question 2; two draft undecided codes. |
| customer-analysis | pt:operation/customer-analysis/read-customer-findings | - | Cites precondition 2 (Proposed); open: contract open question 3; two draft codes. |
| customer-contract-register | pt:operation/customer-contract-register/propose-register-entry | - | Cites guarantee 2 (Proposed); open: contract open questions 1 and 5; three draft undecided codes. |
| customer-contract-register | pt:operation/customer-contract-register/approve-register-entry | - | Cites precondition 2 (Proposed; it rests on the mode, contract open question 6). |
| customer-contract-register | pt:operation/customer-contract-register/decline-register-entry | - | Cites guarantee 2 (Proposed) and the draft code pt.declined.register-entry-not-accepted. |
| customer-contract-register | pt:operation/customer-contract-register/read-promised-service-levels | - | Cites precondition 2 and guarantee 2 (Proposed); open: what a promised service level holds (contract open question 1); draft code pt.undecided.register-entry-content. |
| customer-contract-register | pt:operation/customer-contract-register/read-register-entry | - | Cites precondition 2 and guarantee 2 (Proposed); open: contract open question 4; draft code pt.undecided.register-reading-not-agreed. |
| customer-contract-register | pt:operation/customer-contract-register/check-contract-record-disposal | - | Precondition 3 is Proposed in part; open: no retention period is written (contract open question 3); draft code pt.undecided.contract-record-retention-period. |
| customer-contract-register | pt:operation/customer-contract-register/hand-over-chargeback-evidence | - | Cites precondition 2 and guarantee 2 (Proposed); the evidence step itself is decided (guarantee 7; Go-to-Market 16). |
| customer-dispute-referral | pt:operation/customer-dispute-referral/check-dispute-signals | - | Cites guarantee 2 (Proposed); open: contract open question 2; draft code pt.undecided.dispute-recognition-criteria. |
| customer-dispute-referral | pt:operation/customer-dispute-referral/propose-referral | - | Cites guarantee 2 (Proposed); open: contract open questions 3 and 5; two draft undecided codes. |
| customer-dispute-referral | pt:operation/customer-dispute-referral/hand-over-referral | - | Cites guarantee 2 (Proposed); open: no context-map row carries the referral (contract open question 1); four draft codes. |
| customer-dispute-referral | pt:operation/customer-dispute-referral/read-referral | - | Open: what the team is told of the outcome (contract open question 1); draft codes pt.not-found.dispute-referral-not-found and pt.undecided.dispute-outcome-return-not-agreed. |
| customer-screening-referral | pt:operation/customer-screening-referral/request-screening | - | Open: which details are passed (Proposed in the contract between domains, row "The party to be screened"); draft code pt.undecided.prospect-data-safeguards. |
| customer-screening-referral | pt:operation/customer-screening-referral/record-screening-result | - | Cites the draft code pt.not-found.screening-referral-not-found; nothing else. |
| customer-screening-referral | pt:operation/customer-screening-referral/check-screening-status | - | Cites the draft code pt.not-found.screening-referral-not-found; nothing else. |
| customer-screening-referral | pt:operation/customer-screening-referral/issue-blocked-prospect-message | - | Open: the wording of the message is not fixed and evidence on disclosure to a blocked party is needed (open register pt-023). |
| customer-screening-referral | mgmt:event/sanctions-and-export-screening/screening-result | consumes | The contract row is Proposed in part: where the result is held and for how long. |
| customer-terms-negotiation | pt:operation/customer-terms-negotiation/check-terms-against-plans-and-prices | - | Open: the team pricing limit has no value yet, a figure still to be set; draft code bss.undecided.delegated-limit-values. |
| customer-terms-negotiation | pt:operation/customer-terms-negotiation/record-agreed-terms | - | Guarantee 2 is Proposed in part; open: contract open question 4, and the figure of guarantee 10 is not set until the first operating budget. |
| customer-terms-negotiation | pt:operation/customer-terms-negotiation/record-negotiation-ended-without-agreement | - | Guarantee 2 is Proposed in part; open: what follows a withdrawal is not recorded; draft code pt.withdrawn.customer-withdrew-from-negotiation. |
| customer-terms-negotiation | pt:operation/customer-terms-negotiation/read-agreed-terms | - | Cites the draft code pt.not-found.agreed-terms-not-found; nothing else. |
| lead-generation | pt:operation/lead-generation/record-lead | - | Open: contract open questions 1, 2 and 3; three draft undecided codes. |
| lead-generation | pt:operation/lead-generation/hand-over-lead | - | Cites guarantee 3 (Proposed); open: contract open question 1; draft codes pt.not-found.lead-not-found and pt.undecided.lead-scoring-rules. |
| lead-generation | pt:operation/lead-generation/list-leads | - | Cites guarantee 3 (Proposed) and the draft code pt.not-found.lead-not-found. |
| market-and-competitor-analysis | pt:operation/market-and-competitor-analysis/propose-market-study | - | Open: contract open questions 2 to 6; two draft undecided codes. |
| market-and-competitor-analysis | pt:operation/market-and-competitor-analysis/approve-market-study | - | Open: whether the team agrees a study by consensus and when a study is too old (contract open question 7). |
| market-and-competitor-analysis | pt:operation/market-and-competitor-analysis/read-market-study | - | Cites the draft code pt.not-found.market-study-not-found; nothing else. |
| marketing-effectiveness-analysis | pt:operation/marketing-effectiveness-analysis/record-effectiveness-insights | - | Open: what the agreed measures are (contract open questions 1 and 2); draft code pt.undecided.customer-data-use-in-analysis. |
| marketing-effectiveness-analysis | pt:operation/marketing-effectiveness-analysis/read-effectiveness-insights | - | Open: the Roadmap steward reads with no context-map row (contract open question 3); two draft codes. |
| marketing-goal-setting | pt:operation/marketing-goal-setting/propose-marketing-goals | - | Cites guarantee 5 (Proposed); open: contract open questions 1, 2, 4 and 5; two draft undecided codes. |
| marketing-goal-setting | pt:operation/marketing-goal-setting/publish-agreed-marketing-goals | - | Cites guarantee 6, Proposed in part (where agreed goals are held). |
| marketing-goal-setting | pt:operation/marketing-goal-setting/read-marketing-goals | - | Cites the draft code pt.not-found.marketing-goals-not-found; nothing else. |
| marketing-material-compliance-check | pt:operation/marketing-material-compliance-check/propose-compliance-check-result | - | Open: which advertising and marketing-consent rules apply (contract open question 2); draft code pt.undecided.marketing-compliance-check-before-release. |
| marketing-material-compliance-check | pt:operation/marketing-material-compliance-check/approve-compliance-check-result | - | Proposed with the mode: the propose-and-approve pair and its two inputs are not rows of the contract's tables. |
| marketing-material-compliance-check | pt:operation/marketing-material-compliance-check/decline-compliance-check-result | - | Open: material in circulation that fails a re-check (contract open question 4); the decline half of the mode's pair. |
