# Apply notes: `tech-team-management` (fifth open register, step 1)

Domain: Technical Team, Team Management. Sources: `FINAL-SET.md`, `BOARD-ANSWERS.md`, `ROUND-2-OUTCOME.md` section 5, `README.md` W rows. No script was run here except the read-only checks (`validate_tools.py`, `validate_catalog.py`): no error is left in this domain's files beyond the generator rows listed below.

## Changed

All paths under `ontologies/technical/` unless stated.

- **tech5-035, tech5-036, tech5-037, tech5-038 (escalation).**
  - `knowledge-catalog/contracts/escalation-to-management.md`: P-35's six items as guarantee 15 (applied as written; one contract per team, items worded alike); new precondition 4 and guarantee 16 (withdrawal, as pt4-038); guarantee 17 (the decision comes back as `mgmt:event/escalated-deadlock-resolution/management-decision-returned`); output row "The withdrawal"; error rows reworded; open questions 1, 6 and 9 closed or settled.
  - `knowledge-catalog/contracts/consensus-decisions-escalation-to-governance-escalated-matters.md`: Exposed holds P-35's six items; withdrawal row; events table now lists `escalation-withdrawn` (out) and `management-decision-returned`, `escalation-stalled`, `board-answer-returned` (back); open questions 1 to 4 closed.
  - `knowledge-catalog/contracts/consensus-decisions-escalation-to-governance-hiring-decisions-escalated.md`: P-35 items, error row, open questions 2, 4 and 5 closed or settled.
  - `knowledge-catalog/capabilities/escalation-to-management.md`: withdrawal rule; open questions 1 and 7 closed.
  - `tools/operations/escalation-to-management.yaml`: new operation `tech:operation/escalation-to-management/withdraw-escalation` (event `tech:event/escalation-to-management/escalation-withdrawn`, candidate wording); `record-escalation-outcome` consumes the three Management return events; `propose-escalation`, `hand-over-escalation` and `record-escalation-outcome` are now `open: false`.
- **tech5-034, bss5-059, mgmt5-035 (team risk report).**
  - New `ontologies/management/knowledge-catalog/contracts/enterprise-risk-to-tech-project-management-team-risk-report.md` (the apply note names this agent; written in the form of the Business Support one). No separate row for agreed treatments.
  - `knowledge-catalog/contracts/team-risk-reporting.md`: guarantee 10 (no separate report between quarters, bss4-060 as written); open questions 1, 3 and 7 closed.
  - `tools/operations/team-risk-reporting.yaml`: events entries: emits `tech:event/team-risk-reporting/team-risk-report-approved` (*Proposal*, mirrors Business Support's) and consumes `mgmt:event/risk-insight-sharing/risk-insight-issued` on `record-risk-insight` (now `open: false`, the only consuming operation).
- **tech5-044, bss5-026, R-04 (screening and training requests).** New `tools/operations/member-selection.yaml` (written against the slot contract `mgmt:catalog/contract/common-member-selection`, as the Management Team's): `request-screening` and `request-training`, caller `tech:role/membership-coordinator`, emitting `tech:event/member-selection/candidate-screening-requested` and `tech:event/member-selection/hiring-practice-training-requested`. `knowledge-catalog/capabilities/member-selection.md` now says it has this tool design.
- **tech5-028, R-01 (member count).** `tools/operations/membership-change-handling.yaml`: new `issue-member-count` (number only, no names; caller Membership coordinator). `knowledge-catalog/contracts/membership-change-handling.md`: output row and guarantee 9.
- **P-24 (TMLU retention).** `knowledge-catalog/contracts/tmlu-record-keeping.md`, `knowledge-catalog/capabilities/tmlu-record-keeping.md`, `tools/operations/tmlu-record-keeping.yaml`: 3 years after the member leaves or a new TMLU replaces it, disposal with the TMLU steward's approval, unless a legal hold applies; marked copy follows (P-44). Draft, "needs evidence". `tech.undecided.tmlu-record-retention-period` removed from the error table and from `dispose-tmlu-record`.
- **P-23 (profit share timing).** `knowledge-catalog/contracts/profit-share-allocation.md` (input row, open question 11), `knowledge-catalog/capabilities/profit-share-allocation.md` (open question 11), `tools/operations/profit-share-allocation.yaml` (note): paid once a year after the year-end close and the outside audit; the percentage is set when the first audited yearly accounts are known.
- **P-19 (sandbox line).** `knowledge-catalog/capabilities/operating-budget-planning.md`: the team sets the amount by consensus at its first operating budget; no figure now.
- **mgmt5-004 (funding envelope).** `knowledge-catalog/contracts/budget-tracking.md` open question 4 and `knowledge-catalog/capabilities/budget-tracking.md` open question 5: only Product Team ventures have an envelope; the team works from its operating budget.
- **tech5-041, tech5-042, tech5-018 (decline records).** `knowledge-catalog/contracts/placed-person-admission.md` (open questions 1 and 4), `knowledge-catalog/contracts/membership-hiring-to-talent-acquisition-declined-placement.md` (open questions 3 and 6), `tools/operations/placed-person-admission.yaml`: the record stays in Placed person admission, Talent Development keeps no copy; disposal confirmed by `dispose-decline-record`'s own output; the end-of-employment fact comes from Employment & separation for declined persons only. The note that no contract carries the decline is corrected; new events entry emits `tech:event/placed-person-admission/placement-declined` (*Proposal*).
- **tech5-017.** `tools/access-capabilities.yaml`, `tech:access/placed-person-admission`: description restored from the earlier wording in git (commit b6187623): "Talent acquisition has placed", "give a decline back to Talent acquisition". `described: true` kept. `tech:access/placed-person-admission-decline-records` matches its earlier text; nothing lost.
- **mgmt5-008, mgmt5-071, mgmt5-007 (break-glass).** `tools/operations/responsibility-cover-planning.yaml`: events entries emit `tech:event/responsibility-cover-planning/emergency-access-requested` (*Proposal*, as before) and consume `mgmt:event/break-glass-access-custody/emergency-access-used`; new operation `record-emergency-access-use` (*Proposal*, mirrors Business Support's and the Product Team's; approval by the TMLU steward before effect). `knowledge-catalog/contracts/responsibility-cover-planning.md`: input row, links, open question 1.
- **bss5-024.** `tools/operations/budget-tracking.yaml`: `record-spend-against-budget` takes the usage report and consumes `bss:event/team-usage-reporting/usage-report` (confirms the operation proposed by analogy with the Management Team's).
- **tech5-040, tech5-047, tech5-048.** `knowledge-catalog/contracts/team-work-planning.md`: Rules enforced cites `tech:catalog/policy/scouted-work-share-of-planned-research`; open questions 9 and 10 record the decided rows.
- **tech5-030.** `domain-models/context-map.md`: a plain sentence added before the item ids in the "Why" of the three internal rows added in the fourth register (Reliability & observability practices and Technical standards; Technology portability & migration methods to Component sourcing; to CI/CD practices & pipeline tooling). Only those three cells were changed.
- **tech5-084 (two-boards sweep, own files).** 75 replacements in 15 files of this domain: "to The Board", "The Board weighs in", "The Board's answer" (on the Management Team's referral) and "The Board has answered" now say "the board of directors". Decision citations ("The Board, K-04", "The Board's escalation answers", "The Board's answer C-05", "The Board parked it") are kept. The scenario name in `specifications/escalation-to-management.feature` is now "A team never sends a matter to the board of directors".

## Graph changes needed

None. No new role: every caller named is in the graph (`tech:role/membership-coordinator`, `tech:role/consensus-facilitator`, `tech:role/tmlu-steward`, `tech:role/work-coordinator`). No new typed edge is decided.

## Error codes needed

- **Retire** `tech.undecided.tmlu-record-retention-period`: no Technical contract table or tool design cites it now (P-24). Replacement: none; disposal stops on `tech.not-ready.tmlu-retention-period-not-passed` before 3 years.
- **Reword** `tech.withdrawn.escalated-issue-resolved-in-team`: "A Management Team decision (or the board of directors' answer on its referral) arrives after the team withdrew the escalation because it reached consensus itself; the decision is not recorded and the team's consensus stands." (tech5-038, as pt4-038). Contracts: add `consensus-decisions-escalation-to-governance-escalated-matters`.
- **Widen** `tech.not-found.no-escalated-issue`: also "a withdrawal is asked for and no such issue is escalated" (operation `withdraw-escalation`; tech5-038). Contracts: add `consensus-decisions-escalation-to-governance-escalated-matters`.

## Context-map links implied

For the cartographer; all decided rows, none drawn by this agent.

- tech5-047: Technical internal, Project management to CI/CD practices & pipeline tooling, and Project management to Technology portability & migration methods: "method or tooling for a mandatory change cannot be ready in time".
- tech5-048: Technical internal, (1) Team budget & profit-share allocation to Tools-development sandboxes: "The sandbox line in the monthly operating budget, and the cap on unattended AI upkeep (P-23: 10% of that line)"; (2) Project management to Technology research & experiments: "The planned research person-days and the scouted person-days used, from the work plan (P-25)". Customer-supplier, Team Management upstream.
- tech5-049: Technical coupling, Talent Development and Team Management, partnership: "Admission, first-TMLU inputs, TMLU closed on transfer, training cost against the budget; readiness findings out, advancement decided by consensus back."
- tech5-054: Technical coupling, Team Management and the Management Team, customer-supplier (adds a Team Management node to `domain-coupling.dot`): "Selected hires, resignations, allocations and risk reports out; employment, payroll, TMLU procedures and the Management Team's decision on an escalated matter back (binding, except on a hiring decision, where it is input)." Mirror in the Management map.
- tech5-055: Technical coupling, Business Support to Team Management, open host service (adds a Business Support node): "Facilitation, screening, training and financial advice, used by the team as a customer; advice only." Mirror in the Business Support map.
- tech5-034: the Technical row (Project management, Management Team table) and the Management row (Technical Team, Enterprise risk) are already two-way with "risk insight back"; no change, only the contract was missing.

## Other domains' files

- `ontologies/management/tools/operations/escalated-deadlock-resolution.yaml` (`mgmt-strategy-governance`): add `consumes` for `tech:event/escalation-to-management/matter-escalated` and `tech:event/escalation-to-management/escalation-withdrawn` (resolution stops on the withdrawal, as for pt4-038); `emits` entries for `management-decision-returned`, `escalation-stalled`, `board-answer-returned` naming `tech:catalog/contract/consensus-decisions-escalation-to-governance-escalated-matters` as a contract (tech5-019, tech5-037, tech5-038).
- `ontologies/management/tools/operations/tmlu-procedure-stewardship.yaml` (`mgmt-strategy-governance`): `consumes` `tech:event/tmlu-record-keeping/tmlu-original-handed-over` on `record-original-custody`, which already says it takes the Technical Team's original (tech5-019).
- `ontologies/management/tools/operations/technical-team-placement.yaml` (`mgmt-human-resources`): `consumes` `tech:event/placed-person-admission/placement-declined` on `record-placement-decline` (tech5-018; *Proposal*); and name the event for the end-of-employment fact for a declined person (tech5-042 part 2), so `dispose-decline-record` can consume it.
- `ontologies/management/tools/operations/break-glass-access-custody.yaml` (`mgmt-shared-operations`): `consumes` `tech:event/responsibility-cover-planning/emergency-access-requested` on `request-emergency-access-use` (mgmt5-071).
- `ontologies/management/knowledge-catalog/contracts/workplace-technology-support-to-tech-responsibilities-tmlus-emergency-access.md` (`mgmt-shared-operations`): replace "the Technical operation ... tech4-024 ... not yet written" and "Event: none named yet" with `tech:operation/responsibility-cover-planning/request-emergency-access`, event `tech:event/responsibility-cover-planning/emergency-access-requested` (*Proposal*), and the consuming operation `tech:operation/responsibility-cover-planning/record-emergency-access-use`; close open question 1.
- `ontologies/management/tools/operations/risk-insight-sharing.yaml` (`mgmt-risk-compliance`): add an `emits` entry for `risk-insight-issued` on `mgmt:catalog/contract/enterprise-risk-to-tech-project-management-team-risk-report`. (`enterprise-risk-register.yaml` already consumes `tech:event/team-risk-reporting/team-risk-report-approved` on that contract.)
- `ontologies/business-support/knowledge-catalog/contracts/service-usage-demand-reporting-to-tech-team-budget-profit-share-allocation-usage-reports.md` (`bss-service-management`): close open question 2; the consumer is `tech:operation/budget-tracking/record-spend-against-budget`.
- `ontologies/technical/domain-models/domain-map.md` (steward): the parked line on C11 ("no Technical operation or contract is written for the ask") is settled by tech5-044: the requests are in `tools/operations/member-selection.yaml`.
- Talent Development's events in tech5-019 (`hand-over-made-to-receiving-team`, `members-available-for-forming-or-rebuilding`) are `tech-talent-development`'s.

## W rows done and not done

- Done: tech5-017, tech5-018, tech5-028, tech5-030, tech5-084 (own files), mgmt5-071 (Technical side), bss5-024 (Technical side), bss5-026 (Technical side).
- Done in part: tech5-019: no Technical side entry was missing for this domain's events; the consumers are other domains' (rows above). `bonus-allocations-agreed` is already consumed in `bonus-payout.yaml`.
- Already done before this apply: mgmt5-072: the Technical allocation contract `team-budget-profit-share-allocation-to-payroll-benefits-bonus-allocations.md` already exists, with `bonus-allocations-agreed`; `bonus-payout.yaml` consumes it.
- tech5-006 and tech5-009: settled earlier; nothing to do.

## Open points

1. Three event ids are this agent's Proposals, not named by any source: `tech:event/team-risk-reporting/team-risk-report-approved` (already consumed by `mgmt-risk-compliance` in `enterprise-risk-register.yaml`), `tech:event/placed-person-admission/placement-declined` and `tech:event/responsibility-cover-planning/emergency-access-requested`. The operation `record-emergency-access-use` is also a Proposal. The last two need agreement from `mgmt-human-resources` and `mgmt-shared-operations`.
2. No event id or context-map row is named for the end-of-employment fact Employment & separation sends for a declined person (tech5-042 part 2).
3. P-23: the percentage of the Technical profit share is set when the first audited yearly accounts are known. P-19: the sandbox line amount is set at the first operating budget. P-24: "needs evidence" (no state or provincial employment-record law checked; E-03 keeps states parked); whether each TMLU revision restarts the period is open.
4. New guarantees (escalation 15 to 17, team risk 10, membership change 9, withdrawal precondition 4) have no scenario yet.
5. What happens when an escalated matter falls away without a consensus is not stated beyond K-04 for hiring.
6. The main session must run `generate_tools.py`: five new permissions (`withdraw-escalation`, `request-screening`, `request-training`, `issue-member-count`, `record-emergency-access-use`) are not yet in `permissions.yaml` or an access capability.

## Stage 2

Rows in `apply/` addressed to this domain's files. Paths under `ontologies/technical/`.

**Applied in stage 2**
- `mgmt-strategy-governance` row (hiring-decisions contract): `knowledge-catalog/contracts/consensus-decisions-escalation-to-governance-hiring-decisions-escalated.md` has a new Events section listing `hiring-decision-escalated` (out) and `management-decision-returned`, `escalation-stalled`, `board-answer-returned` (back, on a hiring decision input). `tools/operations/escalation-to-management.yaml`: three `consumes` entries for those events on `record-escalation-outcome` under the hiring-decisions contract, mirroring the `emits` that `escalated-deadlock-resolution.yaml` already has under that contract (applied).
- `tech-experimentation-innovation` rows (tech5-040): `knowledge-catalog/contracts/team-work-planning.md` guarantee 11 now cites `tech:catalog/policy/scouted-work-share-of-planned-research` and drops "The policy entry is not yet written (open question 9)"; open question 9 and the sources entry were already done in step 1 (applied). `knowledge-catalog/capabilities/team-work-planning.md`: "Rules it depends on" cites the policy, and it is added to the sources (applied).

**Already applied in step 1 (no change in stage 2)**
- `bss-people-enablement`: `member-selection.yaml` emits `candidate-screening-requested` and `hiring-practice-training-requested`, caller `tech:role/membership-coordinator` (applied).
- `bss-service-management`: `budget-tracking.yaml` consumes `bss:event/team-usage-reporting/usage-report` on `record-spend-against-budget` (applied). Member count (R-01): `membership-change-handling.yaml` `issue-member-count` (applied; the operation name is this domain's, Proposal).
- `mgmt-risk-compliance`: `team-risk-reporting.yaml` emits and consumes on `enterprise-risk-to-tech-project-management-team-risk-report` (applied).
- `mgmt-shared-operations`: `responsibility-cover-planning.yaml` emits `emergency-access-requested`, consumes `emergency-access-used`, operation `record-emergency-access-use` (Proposal) (applied).
- `mgmt-human-resources`: `placed-person-admission.yaml` note on the end-of-employment date, declined persons only (tech5-042 part 2) (applied; event id still not named).

**Not applied**
- `tech-talent-development`: `tech.undecided.development-plan-and-first-tmlu-relation` in the `responsibility-allocation` and `tmlu-negotiation` contracts: its note says keep the codes; nothing to change (not applied: no change asked).
- `steward-technical`: the R-08 and R-09 edges for `tech:role/consensus-facilitator` and `tech:role/tmlu-steward` (not applied: graph, and no source names the capability; Responsibility allocation is `tech-talent-development`'s reading, not a source. Needs The Board).

**Still needed from a steward or others**
- Technical steward: R-08/R-09 graph edges once a capability is named (above).
- `mgmt-human-resources`: event id for the end-of-employment fact for a declined person (tech5-042 part 2).
- Main session: `generate_tools.py` (permissions for the step-1 operations); the stage-2 changes add no operation.
