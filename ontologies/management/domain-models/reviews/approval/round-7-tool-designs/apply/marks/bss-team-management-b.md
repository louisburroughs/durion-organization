# Round 7 apply marks: bss-team-management-b

Files: 12. Operations: 51 (proposed 48). Events: 4 (proposed 1).

| File | Id | Direction | Note |
|---|---|---|---|
| responsibility-cover-planning | bss:operation/responsibility-cover-planning/list-single-member-dependencies | - | Its third input, the service levels that cover protects, is a Proposed contract row with no context-map row (contract open question 1). |
| responsibility-cover-planning | bss:operation/responsibility-cover-planning/propose-cover-arrangement | - | Guarantees 2 and 3 are Proposed and three undecided codes are draft; what a long absence is and the split with Member departure handover are open. |
| responsibility-cover-planning | bss:operation/responsibility-cover-planning/approve-cover-arrangement | - | Guarantees 2 and 3 and the inputs for the member's agreement and the approval are Proposed; three codes are draft (contract open question 3). |
| responsibility-cover-planning | bss:operation/responsibility-cover-planning/record-dependency-without-cover | - | Guarantees 3 and 5 are Proposed and the code bss.not-ready.own-cover-not-approved is draft. |
| staffing-needs-identification | bss:operation/staffing-needs-identification/check-staffing-need-inputs | - | Its only error code, bss.not-ready.staffing-need-inputs-missing, is draft, and its output is not a row of the contract's Outputs table. |
| staffing-needs-identification | bss:operation/staffing-needs-identification/propose-staffing-need | - | What makes a shortfall a staffing need is open (contract open question 2); two codes are draft. |
| staffing-needs-identification | bss:operation/staffing-needs-identification/decline-staffing-need | - | What is recorded when no need is stated is open (contract open question 6). |
| team-capacity-planning | bss:operation/team-capacity-planning/propose-capacity-balance | - | What capacity is measured from and when a difference is a shortfall are open (contract open questions 2 and 3); three codes are draft. |
| team-capacity-planning | bss:operation/team-capacity-planning/approve-capacity-balance | - | The code bss.undecided.capacity-shortfall-measure is draft and the measure is open (contract open question 3). |
| team-capacity-planning | bss:operation/team-capacity-planning/read-capacity-balance | - | Its input, the services or the period asked about, is not a row of the contract; no source says how a balance is scoped. |
| team-decision-log | bss:operation/team-decision-log/propose-decision-entry | - | Whether a decision that names a person is logged is open (contract open question 6). |
| team-decision-log | bss:operation/team-decision-log/approve-decision-entry | - | Two codes are draft and which statuses a decision has is open (contract open question 2). |
| team-decision-log | bss:operation/team-decision-log/read-team-decision | - | The code bss.not-found.team-decision-not-recorded is draft. |
| team-decision-log | bss:operation/team-decision-log/dispose-decision-record | - | No retention period is recorded, the disposal output row is Proposed and the code bss.undecided.decision-record-retention-period is draft. |
| team-process-improvement | bss:operation/team-process-improvement/read-process-measures | - | The delivery figures' route and whether a measure may show a member's work are open (contract open questions 1 and 4); one code is draft. |
| team-process-improvement | bss:operation/team-process-improvement/propose-process-change | - | The code bss.undecided.own-service-review-handover is draft; the review result's route is open (contract open question 1). |
| team-process-improvement | bss:operation/team-process-improvement/list-process-changes | - | The output row for the state of improvement actions is Proposed and two codes are draft. |
| team-risk-reporting | bss:operation/team-risk-reporting/list-team-risks | - | The input row on responsibilities without cover is Proposed; whether a key-person dependency is reported is open (contract open question 5). |
| team-risk-reporting | bss:operation/team-risk-reporting/propose-team-risk-report | - | Guarantee 1 is Proposed in part, two input rows are Proposed and the code bss.undecided.own-key-person-dependency-risk-reporting is draft. |
| team-risk-reporting | bss:operation/team-risk-reporting/approve-team-risk-report | - | Guarantee 1 is Proposed in part and two codes are draft; whether treatment or the team's consensus comes first is open (contract open question 4). |
| team-risk-reporting | bss:operation/team-risk-reporting/read-team-risk-report | - | It rests on the Proposed half of guarantee 1 and the code bss.not-found.own-team-risk-report-not-found is draft. |
| team-risk-reporting | bss:operation/team-risk-reporting/record-risk-insight | - | Its open note keeps the operation a Proposal; the terms insight is given in are open in the risk insight sharing contract (open question 5). |
| team-risk-reporting | bss:event/team-risk-reporting/team-risk-report-approved | emits | The contract between domains carries the fact in a decided row but marks the event id Proposed (its open question 1). |
| team-work-planning | bss:operation/team-work-planning/read-work-plan | - | Guarantee 5 is Proposed in part and the error row for its code bss.not-found.own-work-plan-not-found is Proposed. |
| team-work-planning | bss:operation/team-work-planning/propose-work-plan | - | Input rows 1 and 5 are Proposed in part, guarantee 5 is Proposed in part and two codes are draft (contract open question 1). |
| tmlu-negotiation | bss:operation/tmlu-negotiation/read-negotiation-status | - | It rests on the Proposed half of guarantee 2, a fact only and never the content. |
| tmlu-negotiation | bss:operation/tmlu-negotiation/record-negotiation-opened | - | Guarantee 4 and two input rows are Proposed and three codes are draft (contract open questions 1 and 4). |
| tmlu-negotiation | bss:operation/tmlu-negotiation/record-negotiation-concluded | - | Guarantee 2 in part and guarantee 4 are Proposed and the code bss.not-permitted.own-tmlu-negotiation-by-ai-agent is draft. |
| tmlu-negotiation | bss:operation/tmlu-negotiation/record-first-tmlu-pending | - | Guarantee 2 in part and guarantee 4 are Proposed, one code is draft and no code is defined for a first TMLU marked pending. |
| tmlu-record-keeping | bss:operation/tmlu-record-keeping/record-negotiated-tmlu | - | Guarantee 2 and the input row for the TMLU procedures are Proposed (contract open question 4). |
| tmlu-record-keeping | bss:operation/tmlu-record-keeping/read-tmlu-record | - | Guarantee 2 is Proposed, who else in the team may read is open and the code bss.undecided.own-tmlu-record-access-within-the-team is draft. |
| tmlu-record-keeping | bss:operation/tmlu-record-keeping/check-tmlu-record | - | The fact-only rule it gives effect to is the Proposed guarantee 2. |
| tmlu-record-keeping | bss:operation/tmlu-record-keeping/read-commitment-facts | - | Guarantee 2 is Proposed, and Data Management & Security has still to confirm the list P-09 widened. |
| tmlu-record-keeping | bss:operation/tmlu-record-keeping/record-delivered-work-evidence | - | Guarantee 2 is Proposed; when the evidence is passed on and how long it is kept are open (contract open question 2). |
| tmlu-record-keeping | bss:operation/tmlu-record-keeping/record-tmlu-record-closed | - | Guarantee 2 is Proposed, what closing does is open and the code bss.undecided.own-tmlu-record-closing is draft (contract open question 6). |
| tmlu-record-keeping | bss:operation/tmlu-record-keeping/hand-over-tmlu-original | - | Guarantee 2 is Proposed and The Board kept the operation a draft Proposal (C-05 A); no contract between domains carries the original out. |
| tmlu-record-keeping | bss:operation/tmlu-record-keeping/record-legal-hold | - | How a hold reaches the team and how the team confirms it are open (contract open questions 1 and 9). |
| tmlu-record-keeping | bss:operation/tmlu-record-keeping/dispose-tmlu-record | - | It is open on its own point, the retention schedule's route to the team and state law not checked (contract open question 1; E-02). |
| tmlu-review | bss:operation/tmlu-review/read-review-status | - | Guarantee 4 and the output row for a fact about the review are Proposed; the code bss.not-found.own-tmlu-review-not-found is draft. |
| tmlu-review | bss:operation/tmlu-review/record-review-opened | - | Two undecided codes are draft, the interval is open (contract open question 2), and how far the rule on AI agents and TMLU content reaches is open (B31). |
| tmlu-review | bss:operation/tmlu-review/propose-commitment-flag | - | Guarantees 2 and 4 and two input rows are Proposed and three codes are draft; what an AI agent may read of a TMLU is open (contract open question 6; B31). |
| tmlu-review | bss:operation/tmlu-review/record-review-result | - | Precondition 3 and guarantees 1, 2, 4 and 7 are Proposed and seven codes are draft. |
| vacancy-definition | bss:operation/vacancy-definition/propose-role-description | - | The code mgmt.undecided.hiring-procedures-not-defined is draft and what a role description holds is open (contract open questions 4 and 5). |
| vacancy-definition | bss:operation/vacancy-definition/approve-role-description | - | The code bss.declined.role-description-not-accepted is draft. |
| vacancy-definition | bss:operation/vacancy-definition/request-vacancy-opening | - | The output row for the vacancy is Proposed in part and two codes are draft (contract open questions 1, 2 and 9). |
| vacancy-definition | bss:operation/vacancy-definition/read-vacancy | - | The code bss.undecided.own-vacancy-withdrawn-or-changed is draft; a withdrawn or changed vacancy has no rule (contract open question 7). |
| work-to-commitment-matching | bss:operation/work-to-commitment-matching/list-unmatched-work | - | Guarantee 5 and the output row for the unmatched work are Proposed in part and one code is draft (contract open question 4). |
| work-to-commitment-matching | bss:operation/work-to-commitment-matching/propose-work-match | - | Guarantee 5 is Proposed in part (policy point 4). |
| work-to-commitment-matching | bss:operation/work-to-commitment-matching/approve-work-match | - | The code bss.not-ready.own-matching-member-not-confirmed is draft; what follows when a member does not accept is open (contract open question 3). |
