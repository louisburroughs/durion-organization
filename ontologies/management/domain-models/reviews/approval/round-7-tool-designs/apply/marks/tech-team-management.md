# Round 7 apply marks: tech-team-management

Files: 22. Operations: 96 (proposed 82). Events: 30 (proposed 7).

| File | Id | Direction | Note |
|---|---|---|---|
| budget-tracking | tech:operation/budget-tracking/record-spend-against-budget | - | The input rows for the spend report (in part) and the period are proposed in the contract; it cites the draft code mgmt.undecided.spend-reporting-period. |
| budget-tracking | tech:operation/budget-tracking/read-budget-position | - | It cites mgmt.not-found.spend-report-not-issued on a failure row the contract marks proposed. |
| budget-tracking | tech:operation/budget-tracking/check-budget-variance | - | The input row "What counts as a variance" is proposed; it cites the draft code tech.undecided.budget-variance-not-defined. |
| budget-tracking | tech:operation/budget-tracking/propose-plan-adjustment | - | Precondition 3 is proposed in the contract; it cites the draft code tech.undecided.budget-variance-not-defined. |
| commitment-matching | tech:operation/commitment-matching/read-commitment-matches | - | Open: how long a match is kept is not stated. |
| commitment-matching | tech:operation/commitment-matching/propose-commitment-match | - | The input row "The members' recorded commitments" is proposed in part (what an AI agent may read, contract open question 4); how far the rule on TMLU content (C-04) reaches is open. |
| conduct-and-conflict-of-interest-application | tech:operation/conduct-and-conflict-of-interest-application/read-conduct-code-and-rule | - | Open: the content of the code and the rule is not recorded (contract open question 1). |
| conduct-and-conflict-of-interest-application | tech:operation/conduct-and-conflict-of-interest-application/record-interest-declaration | - | Open: what counts as an interest and where the record is held are not recorded (contract open questions 1 and 4). |
| conduct-and-conflict-of-interest-application | tech:operation/conduct-and-conflict-of-interest-application/record-standing-aside | - | It cites the draft code tech.not-ready.too-few-members-to-decide; too few members outside a selection is open (contract open question 5). |
| cross-team-improvement-sharing | tech:operation/cross-team-improvement-sharing/hand-over-improvements-for-walk | - | Precondition 4 and guarantee 3 are proposed; it cites the draft code tech.undecided.improvement-sharing-limits-not-defined. |
| cross-team-improvement-sharing | tech:operation/cross-team-improvement-sharing/record-lesson-from-walk | - | Precondition 4 and guarantee 3 are proposed; it cites the draft code tech.undecided.improvement-sharing-limits-not-defined. |
| emergency-referral-and-response | tech:operation/emergency-referral-and-response/propose-emergency-referral | - | Precondition 1 (in part), guarantee 3 and the output row "A drafted referral" are proposed; it cites two draft undecided codes. |
| emergency-referral-and-response | tech:operation/emergency-referral-and-response/hand-over-emergency-referral | - | Preconditions 1 (in part) and 2 and guarantee 3 are proposed; it cites three draft codes. |
| emergency-referral-and-response | tech:operation/emergency-referral-and-response/record-binding-decision-action | - | It cites the draft codes mgmt.undecided.emergency-binding-decision-scope and tech.undecided.binding-decision-needs-production-operation (contract open question 5). |
| emergency-referral-and-response | tech:operation/emergency-referral-and-response/read-emergency-referral | - | It reads the drafted state, and the output row "A drafted referral" is proposed in the contract. |
| escalation-to-management | tech:operation/escalation-to-management/record-facilitation-request-closed | - | It cites the draft code tech.not-found.facilitation-request-not-recorded, on a failure row the contract marks proposed. |
| escalation-to-management | tech:operation/escalation-to-management/withdraw-escalation | - | The output row "The withdrawal" is proposed in part: its event id is candidate wording (tech5-038). |
| escalation-to-management | tech:event/escalation-to-management/matter-escalated | emits | The contract between domains marks the event id proposed. |
| escalation-to-management | tech:event/escalation-to-management/escalation-withdrawn | emits | The contract between domains marks the event id proposed (candidate wording). |
| hiring-within-corporate-procedures | tech:operation/hiring-within-corporate-procedures/check-hire-readiness | - | The content of the input row "The hiring procedures" is proposed; it cites the draft code mgmt.undecided.hiring-procedures-not-defined. |
| hiring-within-corporate-procedures | tech:operation/hiring-within-corporate-procedures/propose-hire-hand-over | - | It cites the draft code mgmt.undecided.hiring-procedures-not-defined; what is handed over is open (contract open question 5). |
| hiring-within-corporate-procedures | tech:operation/hiring-within-corporate-procedures/approve-hire-hand-over | - | Guarantee 3 is proposed; whether the approval stays at all is open (contract open question 4). |
| hiring-within-corporate-procedures | tech:operation/hiring-within-corporate-procedures/hand-over-selected-hire | - | Guarantees 2 and 3 are proposed; it cites the draft code tech.not-ready.hand-over-not-approved. |
| membership-change-handling | tech:operation/membership-change-handling/record-resignation | - | Guarantee 7 is proposed; it cites the draft code tech.undecided.membership-change-route-not-defined. |
| membership-change-handling | tech:operation/membership-change-handling/hand-over-resignation | - | Guarantee 7 is proposed; it cites the draft code tech.withdrawn.resignation-withdrawn-by-member. |
| membership-change-handling | tech:operation/membership-change-handling/record-membership-change | - | The input row "The move date" and guarantees 3 (in part) and 7 are proposed; it cites two draft undecided codes. |
| membership-change-handling | tech:operation/membership-change-handling/read-membership-change | - | The input row "The team's membership" is proposed in part: where the membership is recorded is open (contract open question 6). |
| membership-change-handling | tech:operation/membership-change-handling/issue-member-count | - | The input row "The team's membership" is proposed in part: where the membership is recorded is open (contract open question 6). |
| membership-change-handling | tech:event/membership-change-handling/team-members-resignation | emits | The contract row "The member's resignation" is proposed in part (what else it holds, any time limit), and the contract names no event id. |
| placed-person-admission | tech:operation/placed-person-admission/record-admission | - | Guarantee 1 is proposed in part: the clause that AI never consents for a member. |
| placed-person-admission | tech:operation/placed-person-admission/record-decline | - | Guarantee 1 is proposed in part: the clause that AI never consents for a member. |
| placed-person-admission | tech:operation/placed-person-admission/record-decline-record-legal-hold | - | A Proposal (tech4-036): how the hold reaches the team is not described and no context-map row carries it. |
| placed-person-admission | tech:operation/placed-person-admission/dispose-decline-record | - | It cites two draft codes on error rows the contract marks proposed. |
| placed-person-admission | tech:event/placed-person-admission/placement-declined | emits | The contract between domains marks the event id a Proposal (tech5-018). |
| profit-share-allocation | tech:operation/profit-share-allocation/read-allocation-status | - | It cites the draft code tech.not-found.no-profit-share-allocation, on a failure row the contract marks proposed. |
| profit-share-allocation | tech:operation/profit-share-allocation/record-allocation-proposal | - | Guarantee 4 and the input row "The basis for allocating among members" are proposed; it cites five draft codes. |
| profit-share-allocation | tech:operation/profit-share-allocation/record-agreed-allocation | - | Guarantee 4 is proposed; it cites two draft codes; a stake every member has is open (contract open question 8). |
| profit-share-allocation | tech:operation/profit-share-allocation/hand-over-agreed-allocation | - | It cites the draft code tech.not-permitted.profit-share-allocation-by-ai-agent, and mgmt.withdrawn.bonus-allocation-withdrawn on a row the contract marks proposed. |
| progress-tracking | tech:operation/progress-tracking/record-work-status | - | Precondition 3, guarantees 2 and 3 and the input row "The status of planned work" are proposed; it cites three draft codes. |
| progress-tracking | tech:operation/progress-tracking/publish-team-progress | - | Precondition 3 and guarantees 1 to 3 are proposed; it cites the draft code tech.undecided.member-progress-visibility-not-defined. |
| progress-tracking | tech:operation/progress-tracking/list-team-progress | - | Guarantees 1 and 2 are proposed; it cites the draft code tech.undecided.member-progress-visibility-not-defined. |
| progress-tracking | tech:operation/progress-tracking/check-delivered-work-against-commitments | - | It cites two draft codes; who may read a member's evidence and what counts as delivered are open (contract open questions 4 and 5). |
| responsibility-allocation | tech:operation/responsibility-allocation/read-allocation | - | Open: where the allocation is recorded, and for how long, is not stated (contract open question 5). |
| responsibility-allocation | tech:operation/responsibility-allocation/check-allocation-load-and-gaps | - | The row "The members' load and skills, and the gaps in the allocation" is proposed in the contract (open question 6). |
| responsibility-cover-planning | tech:operation/responsibility-cover-planning/list-single-holder-dependencies | - | The input row "Tool and sandbox access held by one member" is proposed; how far the rule on TMLU content (C-04) reaches is open. |
| responsibility-cover-planning | tech:operation/responsibility-cover-planning/propose-cover-arrangement | - | It cites the draft codes tech.undecided.long-absence-not-defined and tech.undecided.absence-notice-route. |
| responsibility-cover-planning | tech:operation/responsibility-cover-planning/approve-cover-arrangement | - | It cites the draft code tech.not-ready.cover-not-agreed. |
| responsibility-cover-planning | tech:operation/responsibility-cover-planning/record-cover-gap | - | Open: what makes a cover gap one that needs a new member (contract open questions 5 and 6). |
| responsibility-cover-planning | tech:operation/responsibility-cover-planning/request-emergency-access | - | It cites mgmt.not-found.critical-account-not-registered on an error row the contract between domains marks proposed; the request event id is a Proposal (mgmt5-071). |
| responsibility-cover-planning | tech:operation/responsibility-cover-planning/record-emergency-access-use | - | The contract between domains marks this consuming operation a Proposal (mgmt5-008); its caller is named by no source. |
| responsibility-cover-planning | tech:event/responsibility-cover-planning/emergency-access-requested | emits | The contract between domains carries this event id only as a proposed part (mgmt5-071). |
| team-decision-record-keeping | tech:operation/team-decision-record-keeping/record-team-decision | - | Guarantee 7 is proposed; it cites two draft undecided codes. |
| team-decision-record-keeping | tech:operation/team-decision-record-keeping/list-team-decisions | - | It cites the draft code tech.undecided.decision-record-access (contract open question 7). |
| team-decision-record-keeping | tech:operation/team-decision-record-keeping/read-team-decision | - | It cites the draft codes tech.not-found.team-decision-not-recorded and tech.undecided.decision-record-access. |
| team-decision-record-keeping | tech:operation/team-decision-record-keeping/record-legal-hold | - | It cites the draft code tech.not-found.team-decision-not-recorded; how a hold reaches the team is not described (contract open question 5). |
| team-decision-record-keeping | tech:operation/team-decision-record-keeping/dispose-decision-record | - | No retention period is set, a figure still to be set; it cites two draft codes. |
| team-process-improvement | tech:operation/team-process-improvement/list-process-measurements | - | Precondition 4 and the input row "Measurements of how the team works" are proposed; it cites the draft code tech.undecided.process-measures-not-defined. |
| team-process-improvement | tech:operation/team-process-improvement/propose-process-change | - | It cites the draft code tech.undecided.service-review-handover-not-defined (contract open question 2). |
| team-process-improvement | tech:operation/team-process-improvement/record-agreed-process-change | - | It cites the draft code tech.undecided.service-review-improvement-binding-not-defined (contract open question 1). |
| team-process-improvement | tech:operation/team-process-improvement/hand-over-agreed-change-for-sharing | - | It cites tech.not-found.process-change-not-found on a failure row the contract marks proposed. |
| team-risk-reporting | tech:operation/team-risk-reporting/list-team-risks | - | Guarantee 6 is proposed; how far the rule on TMLU content (C-04) reaches is open. |
| team-risk-reporting | tech:operation/team-risk-reporting/propose-team-risk-report | - | Guarantee 6 is proposed; it cites two draft codes; how far the rule on TMLU content (C-04) reaches is open. |
| team-risk-reporting | tech:operation/team-risk-reporting/approve-team-risk-report | - | Guarantee 6 is proposed; it cites two draft codes. |
| team-risk-reporting | tech:operation/team-risk-reporting/read-team-risk-report | - | Guarantee 6 is proposed; it cites the draft code tech.not-found.no-team-risk-report. |
| team-risk-reporting | tech:operation/team-risk-reporting/record-risk-insight | - | Guarantees 6 and 9 (in part) are proposed in the contract. |
| team-risk-reporting | tech:event/team-risk-reporting/team-risk-report-approved | emits | The contract between domains marks the event id proposed. |
| team-work-planning | tech:operation/team-work-planning/read-work-plan | - | Open: whether the plan names members, and where it is recorded (contract open questions 5 and 6). |
| team-work-planning | tech:operation/team-work-planning/check-fixed-dates | - | It cites tech.not-found.no-work-plan-yet on a failure row the contract marks proposed. |
| team-work-planning | tech:operation/team-work-planning/propose-work-plan-draft | - | Open: what an AI agent may read to draft a plan (contract open question 5). |
| team-work-planning | tech:operation/team-work-planning/record-work-plan | - | Open: what the plan names and where it is recorded (contract open questions 5 and 6); the reserved share is a draft figure (P-25). |
| tmlu-negotiation | tech:operation/tmlu-negotiation/record-negotiation-opened | - | Guarantee 4 is proposed; it cites the draft code tech.not-permitted.tmlu-negotiation-by-ai-agent. |
| tmlu-negotiation | tech:operation/tmlu-negotiation/record-negotiation-concluded | - | Guarantee 4 is proposed; it cites the same draft code; what the TMLU procedures require is open (contract open question 4). |
| tmlu-record-keeping | tech:operation/tmlu-record-keeping/record-agreed-tmlu | - | Open: what a record holds depends on the TMLU procedures, which are in no catalog (contract open questions 2 and 4). |
| tmlu-record-keeping | tech:operation/tmlu-record-keeping/read-tmlu-record | - | It cites the draft code tech.not-found.tmlu-record-not-found, on a failure row the contract marks proposed. |
| tmlu-record-keeping | tech:operation/tmlu-record-keeping/check-tmlu-record | - | It cites the draft code tech.not-found.tmlu-record-not-found, on a failure row the contract marks proposed. |
| tmlu-record-keeping | tech:operation/tmlu-record-keeping/record-tmlu-record-closed | - | It cites the draft code tech.not-found.tmlu-record-not-found; what closing does on a resignation is not stated (contract open questions 1 and 5). |
| tmlu-record-keeping | tech:operation/tmlu-record-keeping/record-legal-hold | - | The output row "That a record is held, kept or disposed of" is proposed; it cites the draft code tech.not-found.tmlu-record-not-found. |
| tmlu-record-keeping | tech:operation/tmlu-record-keeping/dispose-tmlu-record | - | The same output row is proposed; it cites the same draft code; the period (P-24) is a draft marked needs evidence. |
| tmlu-record-keeping | tech:operation/tmlu-record-keeping/hand-over-tmlu-original | - | Kept as a Proposal by C-05; the contract between domains marks its sending operation proposed; it cites a draft code. |
| tmlu-record-keeping | tech:event/tmlu-record-keeping/tmlu-original-handed-over | emits | The contract between domains marks the event and its sending operation proposed (C-05). |
| tmlu-review | tech:operation/tmlu-review/check-commitment-evidence | - | The row "Evidence of what was agreed, gathered" is proposed; it cites a draft code; how far the rule on TMLU content (C-04) reaches is open. |
| tmlu-review | tech:operation/tmlu-review/record-review-result | - | Guarantee 1 and the result rows are proposed; it cites four draft codes. |
| tmlu-review | tech:operation/tmlu-review/read-review-status | - | It cites the draft code tech.not-found.tmlu-record-not-found, on a failure row the contract marks proposed. |
| work-coordination | tech:operation/work-coordination/list-dependencies-and-hand-offs | - | Guarantee 2 and the row "The dependencies and hand-offs, and whether each was met" are proposed. |
| work-coordination | tech:operation/work-coordination/notify-dependency-or-hand-off-due | - | Precondition 2 (in part), guarantee 1 and the output row "A coordination prompt" are proposed; it cites a draft code. |
| work-coordination | tech:operation/work-coordination/record-dependency-met | - | Precondition 2 (in part) and guarantee 2 are proposed; it cites the draft code tech.not-found.work-dependency-not-in-plan. |
| work-coordination | tech:operation/work-coordination/record-priority-clash | - | Precondition 2 is proposed in part; it cites the draft code tech.not-found.work-dependency-not-in-plan. |
| work-coordination | tech:operation/work-coordination/record-agreed-priorities | - | Open: whether the Consensus facilitator stays a caller is not stated by R-53. |
| work-coordination | tech:operation/work-coordination/record-decision-dependencies | - | Guarantee 6 is proposed; it cites two codes that are not accepted. |
