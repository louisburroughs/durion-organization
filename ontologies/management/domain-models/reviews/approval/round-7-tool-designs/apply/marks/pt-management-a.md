# Round 7 marks: pt-management-a

Files: 13. Operations: 59 (proposed 46). Events: 28 (proposed 4).

| File | Id | Direction | Note |
|---|---|---|---|
| commitment-and-capacity-matching | pt:operation/commitment-and-capacity-matching/read-commitment-matches | - | Open (contract open questions 1 and 7); pt.not-found.commitment-match-not-found and pt.undecided.budget-input-from-matching are draft. |
| commitment-and-capacity-matching | pt:operation/commitment-and-capacity-matching/propose-commitment-match | - | Open (contract open questions 2, 3 and 5); the capacity input row is proposed, the commitments row is proposed in part, and two undecided codes are draft. |
| commitment-and-capacity-matching | pt:operation/commitment-and-capacity-matching/approve-commitment-match | - | Open (contract open question 7): which role records a match; pt.not-ready.commitment-match-not-approved is draft. |
| conflict-of-interest-handling | pt:operation/conflict-of-interest-handling/check-known-stakes | - | Open (contract open question 4); guarantee 3 and the known-stakes input row are proposed and pt.undecided.known-stakes-not-defined is draft. |
| conflict-of-interest-handling | pt:operation/conflict-of-interest-handling/record-declared-interest | - | Open (contract open question 6); guarantee 3 is proposed and pt.undecided.undeclared-or-late-stake is draft. |
| conflict-of-interest-handling | pt:operation/conflict-of-interest-handling/record-rule-applied | - | The error rows for pt.not-found.declared-interest-not-found and pt.not-ready.interest-not-declared-by-member are proposed. |
| conflict-of-interest-handling | pt:operation/conflict-of-interest-handling/read-declared-interests | - | pt.not-found.declared-interest-not-found is draft and its error row is proposed. |
| consensus-decision-making | pt:operation/consensus-decision-making/request-team-decision | - | Open (contract open question 7): the proposed error row for a vacancy decision asked before the budget result is known has no code. |
| consensus-decision-making | pt:operation/consensus-decision-making/record-consensus-outcome | - | Open (contract open questions 1 and 5): what counts as consensus, who must take part and any time limit are not defined. |
| cross-team-improvement-sharing | pt:operation/cross-team-improvement-sharing/propose-improvement-to-show | - | Open (contract open question 2); precondition 4 is proposed, the output row is proposed in part and pt.undecided.walk-material-confidentiality is draft. |
| cross-team-improvement-sharing | pt:operation/cross-team-improvement-sharing/record-walk-lesson | - | Open (contract open question 2); pt.undecided.walk-material-confidentiality is draft. |
| deadlock-escalation | pt:operation/deadlock-escalation/withdraw-escalation | - | pt.not-found.no-escalated-issue is draft and its error row is proposed. |
| deadlock-escalation | pt:operation/deadlock-escalation/record-escalation-outcome | - | pt.not-found.no-escalated-issue is draft and its error row is proposed. |
| deadlock-escalation | pt:operation/deadlock-escalation/read-escalation | - | pt.not-found.no-escalated-issue is draft and its error row is proposed. |
| emergency-referral-and-response | pt:operation/emergency-referral-and-response/propose-referral | - | Open (contract open questions 1 and 8); guarantee 3 and the signals and draft rows are proposed and two undecided codes are draft. |
| emergency-referral-and-response | pt:operation/emergency-referral-and-response/hand-over-referral | - | Open (contract open questions 1, 2, 3 and 6); guarantee 3 is proposed and six codes are draft. |
| emergency-referral-and-response | pt:operation/emergency-referral-and-response/record-management-answer | - | Open (contract open question 4); guarantee 4 is proposed and pt.not-found.emergency-referral-not-found and mgmt.undecided.emergency-binding-decision-scope are draft. |
| emergency-referral-and-response | pt:operation/emergency-referral-and-response/read-referral | - | Guarantee 4 is proposed and pt.not-found.emergency-referral-not-found is draft. |
| facilitation-and-mediation-requests | pt:operation/facilitation-and-mediation-requests/read-help-request | - | pt.not-found.help-request-not-found is draft. |
| facilitation-and-mediation-requests | pt:operation/facilitation-and-mediation-requests/request-help | - | Open (contract open question 3): what the request says; pt.undecided.help-request-content is draft. |
| facilitation-and-mediation-requests | pt:operation/facilitation-and-mediation-requests/withdraw-help-request | - | Open (contract open question 6); pt.not-found.help-request-not-found and bss.undecided.service-request-withdrawn-or-changed are draft. |
| facilitation-and-mediation-requests | pt:operation/facilitation-and-mediation-requests/record-help-request-closed | - | pt.not-found.help-request-not-found is draft. |
| long-absence-cover | pt:operation/long-absence-cover/read-cover-plan | - | Open (contract open question 6); the continuity output row is proposed and pt.not-found.cover-plan-not-found is draft. |
| long-absence-cover | pt:operation/long-absence-cover/propose-cover-plan | - | Open (contract open questions 1, 2 and 7); pt.undecided.long-absence-not-defined is draft. |
| long-absence-cover | pt:operation/long-absence-cover/record-cover-arrangement | - | Open (contract open questions 3 and 5); pt.undecided.cover-effect-on-tmlu is draft. |
| long-absence-cover | pt:operation/long-absence-cover/record-hand-back | - | Open (contract open questions 3 and 4); pt.undecided.hand-back-on-return-not-defined and pt.undecided.cover-effect-on-tmlu are draft. |
| long-absence-cover | pt:operation/long-absence-cover/record-cover-ended-after-non-return | - | pt.not-found.cover-plan-not-found is draft and its error row is proposed. |
| mandatory-change-planning | pt:operation/mandatory-change-planning/propose-plan | - | Open (contract open questions 5 and 6); guarantee 2 is proposed and mgmt.undecided.mandatory-change-method-and-tooling-route is draft. |
| mandatory-change-planning | pt:operation/mandatory-change-planning/approve-plan | - | Open (contract open question 3); precondition 2 and guarantee 1 are proposed and two codes are draft. |
| mandatory-change-planning | pt:operation/mandatory-change-planning/propose-progress-report | - | Open (contract open question 1); guarantee 2 is proposed and three undecided codes are draft. |
| mandatory-change-planning | pt:operation/mandatory-change-planning/approve-progress-report | - | Open (contract open question 1); two undecided codes are draft and the approval rests only on the mode. |
| mandatory-change-planning | pt:operation/mandatory-change-planning/read-plan | - | Guarantee 2 is proposed. |
| mandatory-change-planning | pt:event/mandatory-change-planning/progress-reported | emits | The contract between domains carries the fact in a Proposed row, "The team's progress". |
| member-departure-handling | pt:operation/member-departure-handling/record-resignation | - | Open (contract open question 3); guarantee 8 is proposed and the resignation input row is proposed in part. |
| member-departure-handling | pt:operation/member-departure-handling/hand-over-resignation | - | Open (contract open questions 1, 3 and 5); guarantee 8 is proposed and pt.withdrawn.resignation-withdrawn-by-member is draft. |
| member-departure-handling | pt:event/member-departure-handling/team-members-resignation | emits | The contract row "The member's resignation" is Proposed in part: what else it holds, and any time limit in its when-available cell. |
| member-exchange | pt:operation/member-exchange/record-exchange-proposal | - | Open (contract open questions 2 and 8); guarantee 6 is proposed and pt.undecided.member-exchange-procedure is draft. |
| member-exchange | pt:operation/member-exchange/record-exchange-outcome | - | Open (contract open questions 2 to 5); guarantee 6 is proposed and pt.undecided.member-exchange-procedure is draft. |
| member-exchange | pt:operation/member-exchange/read-agreed-exchange | - | Open (contract open question 9); guarantee 6 is proposed and pt.not-found.agreed-exchange-not-found is draft. |
| member-removal-from-team | pt:operation/member-removal-from-team/record-removal-raised | - | Guarantee 4 is proposed. |
| member-removal-from-team | pt:operation/member-removal-from-team/record-member-removed | - | Open (contract open questions 3, 4 and 6); guarantee 4 is proposed and two undecided codes are draft. |
| member-removal-from-team | pt:operation/member-removal-from-team/check-removal | - | pt.not-found.removal-not-found is draft. |
| member-selection-and-hiring | pt:operation/member-selection-and-hiring/list-candidates | - | Open (contract open questions 5 and 6): what AI may do in comparing candidates, lawful criteria and the interview record have no rule. |
| member-selection-and-hiring | pt:operation/member-selection-and-hiring/read-fitting-recruiting-partners | - | Open; guarantee 14 is proposed in part and the hand-back event id is still a Proposal (pt4-041). |
| member-selection-and-hiring | pt:operation/member-selection-and-hiring/request-partner-search | - | Open; guarantee 14 is proposed in part and the caller is by analogy, named by no source. |
| member-selection-and-hiring | pt:operation/member-selection-and-hiring/request-partner-engagement-help | - | Open; guarantee 14 is proposed in part and the caller is by analogy, named by no source. |
| member-selection-and-hiring | pt:operation/member-selection-and-hiring/record-team-selection | - | Open (contract open questions 5, 8 and 9): keeping looking or giving up, a consensus still not reached, and who tells unsuccessful candidates. |
| member-selection-and-hiring | pt:operation/member-selection-and-hiring/hand-over-selected-hire | - | Open (contract open question 1); the output row for the hand-over is proposed in part (what else is handed over). |
| member-selection-and-hiring | pt:event/member-selection-and-hiring/selected-hire-handed-over | emits | The contract between domains carries the selected hire only in a Proposed row. |
| member-selection-and-hiring | bss:event/recruiting-partner-search/partner-recommendation-approved | consumes | The contract between domains carries the fact in a row Proposed in part, and marks the event id a Proposal (pt4-041; B7). |
