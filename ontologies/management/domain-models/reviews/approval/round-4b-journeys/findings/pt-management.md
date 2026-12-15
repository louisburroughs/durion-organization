# pt-management: round 4b findings

All rows are Proposals. None is a decision until The Board confirms it.

| Journey id | Stage | Kind (1-6) | Source | Proposal |
| --- | --- | --- | --- | --- |
| pt:journey/member-hiring | 2 | 6 | PT domain map, Open questions 3 (P-19, third open register; `decisions-steward-survey.md` row P-19) | Remove the gap. P-19 settles what the budget half of the procedures says: the team checks the hire against its own agreed operating budget at full cost, with no corporate approval, and does not open the vacancy if the hire does not fit. |
| pt:journey/technical-team-member-selection | 1 | 6 | PT domain map, Open questions 2 and 3 (P-48; pt4-037) | Remove the gap. P-48 settles how a team selects a Technical Team member: by consensus, on the same job-related criteria as an outside hire, after the Technical Team's hand-over and readiness finding. pt4-037 settles that this is a hiring decision. |
| pt:journey/technical-team-member-selection | 3 | 3 | `mgmt:capability/technical-team-placement` is `owned_by` `mgmt:role/people-and-pay-framework-steward` (Management graph) | Add role `mgmt:role/people-and-pay-framework-steward`. |
| pt:journey/member-resignation | 5 | 2 | PT domain map, Decisions from review ("Does the team have its own capability for each slot", 5 December 2026) | Add `pt:capability/membership-need-identification` to stage 5. Deciding whether to replace a member is the need identification that starts a hire. Its accountable role (Membership coordinator) is already on the stage. |
| pt:journey/member-removal | 2 | 6 | `decisions-steward-survey.md`, Management 10 | Remove the gap. Management 10 settles it: a TMLU review or direct renegotiation must come before a team decides a member's removal. Business Support's coaching stays an offer and is never a condition. |
| pt:journey/member-removal | 3 | 6 | `open-register-3/FINAL-SET.md` P-40; `decisions-steward-survey.md` K-24 | Remove the gap. A removal is a personal stake (the capability's own description names it). P-40 governs the meeting: the member gives facts when asked, then leaves and takes no part in the consensus. K-24 applies this in every team. |
| pt:journey/member-removal | 3 | 2 | PT capability `conflict-of-interest-handling` applies the rule that Governance sets; the TMLU journeys and `consensus-decision` use it without the rule-setting capability | Remove `mgmt:capability/conflict-of-interest-rule-setting` from stage 3. No rule is set during a removal, and its accountable role is not on the stage. |
| pt:journey/member-removal | 6 | 2 | `mgmt:capability/tmlu-procedure-stewardship` ("holds the original TMLUs for cases that lead to termination") | Add `mgmt:capability/tmlu-procedure-stewardship` and `pt:capability/tmlu-record-keeping` to stage 6, and add role `mgmt:role/governance-rules-steward`. Stage 4 of `pt:journey/tmlu-agreement` already pairs them this way. The gap's first clause names a capability that exists. The gap itself stays on the later list, because how a removed member finds another team is still not defined. |
| pt:journey/team-rebuild | 4 | 6 | PT domain map, Decisions from review ("Which messages carry ... a formation or rebuild?", 13 December 2026) | Remove the gap. The Board defined the point: a notice that the formation or rebuild has ended, when the team can reach consensus and the formed members' TMLUs are agreed. Who judges the test stays open in the Management domain map and is not a gap on this stage. |
| pt:journey/team-rebuild | 4 | 3 | `pt:capability/team-rebuild-cooperation` is `owned_by` `pt:role/membership-coordinator` | Add role `pt:role/membership-coordinator`. |
| pt:journey/consensus-decision | 1 | 3 | `mgmt:capability/reserved-authority-definition` is `owned_by` `mgmt:role/governance-rules-steward` | Add role `mgmt:role/governance-rules-steward`. |
| pt:journey/mandatory-change-delivery | 1 | 3 | `pt:capability/mandatory-change-planning` is `owned_by` `pt:role/work-coordinator` | Add role `pt:role/work-coordinator`. |
| pt:journey/member-disagreement-resolution | 1 | 3 | `pt:capability/team-process-improvement` is `owned_by` `pt:role/work-coordinator` | Add role `pt:role/work-coordinator`. |

Not flagged:
- `pt:journey/consensus-decision` stage 1: P-50 settles what the constitution holds, but the document is not written yet, so the gap still stands.
- Deadlock escalation: this journey does not run it. `mgmt:journey/escalated-deadlock-resolution` and Business Support's journeys use `pt:capability/deadlock-escalation`.

No other findings: I consent to the rest.
