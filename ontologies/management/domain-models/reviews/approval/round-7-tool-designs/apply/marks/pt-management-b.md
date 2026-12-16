# Round 7 marks: pt-management-b

Files: 13. Operations: 55 (proposed 48). Events: 14 (proposed 3).

| File | Id | Direction | Note |
|---|---|---|---|
| new-member-onboarding | pt:operation/new-member-onboarding/record-member-arrival | - | Open: contract open questions 1, 2 and 7 (what the team receives at the hand-back, when a person counts as a member); its output is no row of the Outputs table. |
| new-member-onboarding | pt:operation/new-member-onboarding/read-onboarding-progress | - | Open (contract open question 8, what AI may read); the error row for pt.not-ready.member-arrival-not-recorded is Proposed in the contract. |
| new-member-onboarding | pt:operation/new-member-onboarding/record-member-introduction | - | Three Proposed input rows, two draft undecided codes and a Proposed error row; contract open questions 3 and 4. |
| new-member-onboarding | pt:operation/new-member-onboarding/hand-over-new-member | - | The error row for pt.not-ready.member-arrival-not-recorded is Proposed in the contract; the other terms are decided. |
| progress-tracking | pt:operation/progress-tracking/record-work-status | - | Precondition 2 and guarantees 2 and 3 are Proposed; two draft codes; contract open questions 1 and 5. |
| progress-tracking | pt:operation/progress-tracking/publish-team-progress | - | Precondition 2 and guarantees 1 to 3 are Proposed; draft code pt.undecided.member-progress-visibility-not-defined; open questions 2 and 3. |
| progress-tracking | pt:operation/progress-tracking/list-team-progress | - | Guarantees 1 and 2 are Proposed; draft code pt.undecided.member-progress-visibility-not-defined. |
| responsibility-allocation | pt:operation/responsibility-allocation/read-allocation | - | Open: where the allocation is recorded, and for how long (contract open question 3). |
| responsibility-allocation | pt:operation/responsibility-allocation/check-allocation-coverage | - | Open: what an AI agent may read to surface gaps (contract open question 6). |
| responsibility-allocation | pt:operation/responsibility-allocation/record-allocation | - | Open: how an allocation is agreed (contract open question 1). |
| responsibility-allocation | pt:operation/responsibility-allocation/hand-over-allocation-finding | - | Open: what makes a gap a membership need (contract open question 2). |
| responsibility-allocation | pt:operation/responsibility-allocation/request-emergency-access | - | Its code mgmt.not-found.critical-account-not-registered sits in a Proposed row of the contract between domains; whether a holder who has resigned counts is open. |
| responsibility-allocation | pt:operation/responsibility-allocation/record-emergency-access-use | - | Guarantee 8 is Proposed; the operation and its caller are named by no source. |
| team-decision-record | pt:operation/team-decision-record/propose-decision-entry | - | Guarantee 2 is Proposed; who confirms the wording is open (contract open question 3). |
| team-decision-record | pt:operation/team-decision-record/approve-decision-entry | - | Guarantee 2 is Proposed; draft code pt.declined.decision-entry-wording-not-accepted; open questions 2 and 3. |
| team-decision-record | pt:operation/team-decision-record/read-team-decision | - | Guarantee 2 is Proposed; draft code pt.not-ready.decision-entry-not-confirmed; open question 11. |
| team-decision-record | pt:operation/team-decision-record/dispose-decision-record | - | The retention period is a figure still to be set (draft code pt.undecided.decision-record-retention-period); its output row is Proposed. |
| team-process-improvement | pt:operation/team-process-improvement/propose-process-change | - | The input row for a lesson from a walk is Proposed; draft code pt.undecided.process-review-names-member; open question 2. |
| team-rebuild-cooperation | pt:operation/team-rebuild-cooperation/check-formation-or-rebuild | - | Draft code pt.undecided.membership-return-point; who judges that the test for the return is met is open (contract open question 3). |
| team-rebuild-cooperation | pt:operation/team-rebuild-cooperation/record-team-account | - | Draft code pt.undecided.team-side-without-members; contract open questions 4 and 6. |
| team-rebuild-cooperation | pt:operation/team-rebuild-cooperation/hand-over-formed-member | - | Open: what happens when a person chosen does not join (contract open question 7). |
| team-rebuild-cooperation | pt:operation/team-rebuild-cooperation/record-membership-return | - | Two draft undecided codes; precondition 3 is open in part (who judges that the test is met). |
| team-risk-reporting | pt:operation/team-risk-reporting/list-team-risk-inputs | - | Its output, the inputs for the cycle as aggregates, is no row of the contract's Outputs table. |
| team-risk-reporting | pt:operation/team-risk-reporting/hand-over-team-risk-report | - | The id of the event it sends is still marked a Proposal in the contract between domains with Enterprise risk. |
| team-risk-reporting | pt:event/team-risk-reporting/team-risk-report-handed-over | emits | The contract between domains carries the fact in a decided row but marks the event id a Proposal. |
| technical-team-member-selection | pt:operation/technical-team-member-selection/list-members-available | - | Guarantee 6 is Proposed; contract open questions 3 and 6. |
| technical-team-member-selection | pt:operation/technical-team-member-selection/record-team-selection | - | Guarantee 6 and the input row for the membership need are Proposed; draft code pt.undecided.transfer-selection-procedure. |
| technical-team-member-selection | pt:operation/technical-team-member-selection/hand-over-team-selection | - | Outputs row 1 is Proposed in part (how the selection reaches the Technical Team); draft code pt.undecided.transfer-selection-procedure. |
| tmlu-negotiation | pt:operation/tmlu-negotiation/check-negotiation-due | - | Its output, that a negotiation is due or open for a member, is no row of the contract's Outputs table. |
| tmlu-negotiation | pt:operation/tmlu-negotiation/record-negotiation-opened | - | The input row for the team's responsibilities is Proposed; draft code pt.undecided.team-side-without-members; open questions 2, 5 and 6. |
| tmlu-negotiation | pt:operation/tmlu-negotiation/request-facilitation | - | What the facilitator is told is open (contract open question 7); the input that the facilitation has ended is a Proposed row of the contract between domains. |
| tmlu-negotiation | pt:operation/tmlu-negotiation/record-negotiated-commitments | - | Draft code pt.undecided.tmlu-procedures-undefined; contract open questions 3 and 10. |
| tmlu-negotiation | bss:event/tmlu-commitment-negotiation-support/facilitation-ended | consumes | The contract between domains carries the fact only in a Proposed row. |
| tmlu-negotiation | pt:event/tmlu-negotiation/facilitation-requested | emits | The event id is not yet agreed with Business Support (open question 6 of the contract between domains), and no consuming entry exists. |
| tmlu-record-keeping | pt:operation/tmlu-record-keeping/record-negotiated-tmlu | - | Guarantee 2 is Proposed in part; the input row for the TMLU procedures is Proposed; draft code pt.undecided.tmlu-procedures-undefined. |
| tmlu-record-keeping | pt:operation/tmlu-record-keeping/read-tmlu-record | - | Guarantee 2 is Proposed in part; draft code pt.undecided.tmlu-record-access-within-the-team; open question 3. |
| tmlu-record-keeping | pt:operation/tmlu-record-keeping/check-tmlu-record | - | Guarantee 2 is Proposed in part, and the roles that receive the fact are a Proposed cell of Outputs row 2. |
| tmlu-record-keeping | pt:operation/tmlu-record-keeping/record-legal-hold | - | Outputs row 4 is Proposed; how the hold reaches the team is open (contract open question 1). |
| tmlu-record-keeping | pt:operation/tmlu-record-keeping/dispose-tmlu-record | - | The retention period is a figure still to be set; two draft undecided codes; open questions 2 and 6. |
| tmlu-record-keeping | pt:operation/tmlu-record-keeping/hand-over-tmlu-original | - | Guarantee 2 is Proposed in part (the policy's point 4); every other term it cites is decided. |
| tmlu-review | pt:operation/tmlu-review/read-review-status | - | Guarantee 4 is Proposed in part, and the roles that receive the fact are a Proposed cell of Outputs row 4. |
| tmlu-review | pt:operation/tmlu-review/record-review-opened | - | Two draft undecided codes (the review interval, how a review is conducted); contract open question 2. |
| tmlu-review | pt:operation/tmlu-review/propose-commitment-comparison | - | Guarantee 2 and both input rows are Proposed; how far the rule that no AI agent reads the content of a TMLU reaches is open. |
| tmlu-review | pt:operation/tmlu-review/request-review-facilitation | - | Guarantee 4 is Proposed in part; what the facilitator or a coach is told is open (contract open question 9). |
| tmlu-review | pt:operation/tmlu-review/record-review-result | - | Precondition 3, guarantee 2 and the input row for the review conversation are Proposed; two draft undecided codes. |
| trade-off-reporting | pt:operation/trade-off-reporting/propose-trade-off-report | - | Guarantee 2 is Proposed; three draft undecided codes; contract open questions 1 to 3. |
| trade-off-reporting | pt:operation/trade-off-reporting/approve-trade-off-report | - | Precondition 2 and guarantees 1 and 2 are Proposed; who approves is open (contract open question 4). |
| trade-off-reporting | pt:operation/trade-off-reporting/read-trade-off-report | - | Guarantees 1 and 2 are Proposed; draft code pt.not-ready.trade-off-report-not-approved. |
| work-planning | pt:operation/work-planning/read-planned-work | - | Guarantee 2 is Proposed; draft code pt.undecided.planned-work-handover-not-agreed; open question 2. |
| work-planning | pt:operation/work-planning/propose-work-plan | - | Guarantee 2 is Proposed; two draft undecided codes on retirement work; open question 4. |
| work-planning | pt:operation/work-planning/approve-work-plan | - | Precondition 3 and guarantees 1 to 3 are Proposed; three draft codes; how the members approve is open (contract open question 3). |
