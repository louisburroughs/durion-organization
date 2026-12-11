---
status: draft
agent: tech-team-management
step: APPLY-4, Step 1
date: 2026-12-11
---

# Fourth open register, Step 1: Team Management (Technical Team)

Subdomains: Consensus decisions & escalation, Membership & hiring, Responsibilities & TMLUs, Project management, Team budget & profit-share allocation. Sources, in precedence: `BOARD-ANSWERS.md`, `FINAL-SET.md` (with `ROUND-2-OUTCOME.md` section 6 and `ROUND-3-OUTCOME.md`), `README.md` W rows. Policy answers went in as drafts, with no figure the answer does not give. Nothing was committed. No check or generator could be run (no shell in this pass).

All paths below are under `ontologies/technical/` unless they start with `ontologies/`.

## Changed

| File | Change | Source |
| --- | --- | --- |
| `knowledge-catalog/contracts/escalation-to-management.md` | Escalated matter received in Governance's Escalated deadlock resolution, worded "the Management Team's decision" (tech4-041 a); the Management Team's Consensus facilitator receives it (R-12). New inputs: the team's facilitation request, "help has ended", The Board's answer on the Management Team's referral, the stall notice (P-09). New guarantees 12 (facilitation request recorded; help-ended closes it; never a precondition), 13 (The Board's answer recorded as such, binding on a team decision, input on hiring), 14 (a stall notice is a state, not a decision). Guarantee 6 reworded (R-12). New error row `tech.not-found.facilitation-request-not-recorded`. Open questions 1 and 7 closed, 6 and 8 narrowed (P-34, P-35) | tech4-021, tech4-041, tech4-045, bss4-059, C54, mgmt4-035 A, P-09, P-34, P-35, R-12 |
| `tools/operations/escalation-to-management.yaml` | New operations `record-facilitation-request` and `close-facilitation-request`. `record-escalation-outcome` widened (Management decision, Board's answer on referral, stall notice; guarantees 4, 10, 11, 13, 14). "direction" became "input" (K-03). New emits `tech:event/escalation-to-management/matter-escalated` on the new contract below. The help-ended consumes moved to `close-facilitation-request` | as above; tech4-003, tech4-030 |
| `knowledge-catalog/specifications/escalation-to-management.feature` | Header: input (K-03). Five new scenarios: help ended closes the request; help ended for an unknown request; help ended is never a precondition; The Board's answer recorded apart; a stall notice is not a decision | as above |
| `knowledge-catalog/capabilities/escalation-to-management.md` | Context-map paragraph (two-way row, two contracts), receiving role per R-12, exceptions (facilitation request, Board's answer, stalled matter), open questions | as above |
| **New** `knowledge-catalog/contracts/consensus-decisions-escalation-to-governance-escalated-matters.md` | Cross-domain contract for non-hiring escalated matters, Consensus decisions & escalation to Governance | tech4-021, tech4-041, R-12 |
| `knowledge-catalog/contracts/consensus-decisions-escalation-to-governance-hiring-decisions-escalated.md` | "Direction" became "Input" (K-03); pt4-037 sentence; links; open questions 1, 3, 4 and 6 settled | tech4-030, pt4-037, K-03, K-04 |
| `knowledge-catalog/contracts/profit-share-allocation.md` | Share base (P-12); new input, the Management Team's binding decision on the allocation; output to payroll with its stated basis ("team consensus" or "Management Team decision, K-03, K-06"); guarantee 7 rewritten; error row `tech.undecided.allocation-hand-over-to-payroll-not-defined` removed; P-08 note on a leaver | tech4-044, mgmt4-009, P-08, P-12 |
| `tools/operations/profit-share-allocation.yaml` | `hand-over-agreed-allocation` rewritten (conditional Management decision, basis, undecided code removed, `open: false`); new emits `tech:event/profit-share-allocation/bonus-allocations-agreed` | tech4-044, mgmt4-009 |
| **New** `knowledge-catalog/contracts/team-budget-profit-share-allocation-to-payroll-benefits-bonus-allocations.md` | Cross-domain contract for bonus allocations to Payroll & benefits | mgmt4-009 |
| `knowledge-catalog/specifications/profit-share-allocation.feature` | Escalation scenario (binds once both failed); two new scenarios (a Management-set allocation passed on with its basis; nothing passed while neither exists) | tech4-044 |
| `knowledge-catalog/capabilities/profit-share-allocation.md` | Open questions 3, 7, 8 settled or closed; 11 narrowed (P-12) | tech4-044, P-12 |
| **New** `knowledge-catalog/contracts/responsibilities-tmlus-to-governance-original-tmlu.md` | Cross-domain contract for the original TMLU handed to Governance when a termination case opens; Proposed event `tech:event/tmlu-record-keeping/tmlu-original-handed-over` | tech4-022, tech4-043 (R-41 for every team) |
| `tools/operations/tmlu-record-keeping.yaml`, `knowledge-catalog/contracts/tmlu-record-keeping.md` | New emits for the original hand-over; R-41 settled for every team; P-20 note (Business Support only; the Technical period is still open) | tech4-022, tech4-043, P-20 |
| `tools/operations/responsibility-cover-planning.yaml` | New operation `request-emergency-access` (caller TMLU steward; approved by the Consensus facilitator before it takes effect; no AI agent). No events entry until the break-glass contract exists | tech4-024 (R-32) |
| `knowledge-catalog/contracts/responsibility-cover-planning.md`, `specifications/responsibility-cover-planning.feature` | Guarantee 7 and an output row for the emergency-access request; a new scenario | tech4-024 |
| `knowledge-catalog/contracts/team-work-planning.md`, `capabilities/team-work-planning.md`, `specifications/team-work-planning.feature`, `tools/operations/team-work-planning.yaml` | The late notice for a mandatory change is sent by CI/CD practices & pipeline tooling (tooling) or Technology portability & migration methods (method). Team work planning passes the fact to that subdomain and does not send the notice itself. The yaml output now goes to `tech:subdomain/ci-cd-practices-pipeline-tooling` (note: a method goes to `tech:subdomain/technology-portability-migration-methods`). The scouted-work share is now a draft: up to 20% of planned research person-days, counted from the work plan (P-25). New open questions 9 and 10 | tech4-031 (mgmt3-040 B), P-25 |
| `knowledge-catalog/contracts/team-risk-reporting.md`, `capabilities/team-risk-reporting.md`, `specifications/team-risk-reporting.feature`, `tools/operations/team-risk-reporting.yaml` | Draft definition of a team risk (P-22). Reporting point: quarterly, within 15 working days of quarter end (P-32, P-40); the Consensus facilitator records the consensus and the Work coordinator sends the report. New guarantee 9 and new operation `receive-risk-insight` (a Proposal mirroring Business Support's), with no events entry because there is no Technical team-report contract. Codes `tech.undecided.team-risk-not-defined` and `tech.undecided.team-risk-reporting-point-not-defined` are no longer raised. Late-notice wording follows tech4-031. Two new scenarios | P-22, P-32, P-40, mgmt4-041, tech4-031 |
| `knowledge-catalog/capabilities/operating-budget-planning.md` | The sandbox cap is a line of the operating budget, agreed by consensus (tech4-067). Draft: AI may spend up to 10% of that line on unattended upkeep (P-23). New open question 7: no answer gives the line's size | tech4-067, P-23 |
| `knowledge-catalog/contracts/placed-person-admission.md`, `capabilities/placed-person-admission.md`, `specifications/placed-person-admission.feature`, `contracts/membership-hiring-to-talent-acquisition-declined-placement.md` | tech4-068 sentence added; "a new readiness finding" removed from the change rule. A legal hold overrides disposal (P-29, draft, needs evidence). Line 66 of the specification reworded; two new scenarios. In the declined-placement contract, open questions 1 and 2 now record P-73, P-74 and P-29 as drafts. Two new error rows (Proposed) | tech4-068, P-29, P-73, P-74; tech-talent-development's notes |
| `tools/operations/placed-person-admission.yaml` | Adopted tech-talent-development's Proposal: new operations `record-decline-record-legal-hold` and `dispose-decline-record` (caller Membership coordinator; no AI agent; guarantee 8). Notes updated for P-29 and tech4-068 | tech4-036, P-29, P-74 |
| `knowledge-catalog/specifications/hiring-within-corporate-procedures.feature`, `tools/operations/hiring-within-corporate-procedures.yaml` | "direction" became "input (K-03)" | tech4-030 |
| `domain-models/domain-map.md` | "Who organizes the walks" now points to Business Support's Coaching & Advice (tech4-032). The 10 December open point on the receiving subdomain is closed (tech4-041). New open block: tech4-023 parked (C11), and the bss4-056 member count | tech4-032, tech4-041, C11, bss4-056 |

## Graph changes needed

The graph was not edited.

- `tech:journey/unresolved-issue-escalation`, stage 3: per R-12, `mgmt:role/management-consensus-facilitator` receives and records; `mgmt:role/chief-executive-officer` is accountable for the process; `mgmt:role/governance-rules-steward` contributes the reserved-matter check. Narrow the stage's gap.
- `Document` nodes, with `documented_by` and `relates_to` edges, for the three new contracts:
  - `tech:catalog/contract/consensus-decisions-escalation-to-governance-escalated-matters` (`tech:subdomain/consensus-decisions-escalation` to `mgmt:subdomain/governance`)
  - `tech:catalog/contract/team-budget-profit-share-allocation-to-payroll-benefits-bonus-allocations` (`tech:subdomain/team-budget-profit-share-allocation` to `mgmt:subdomain/payroll-benefits`)
  - `tech:catalog/contract/responsibilities-tmlus-to-governance-original-tmlu` (`tech:subdomain/responsibilities-tmlus` to `mgmt:subdomain/governance`)
- tech4-037 (duplicate-edge check) and the status changes in tech4-001 are for the steward.
- No new role is needed. Every caller named is already in the graph.

## Error codes needed

The steward edits `errors.md`.

- **Add** `tech.not-found.facilitation-request-not-recorded`: "help has ended" arrived for a facilitation request this team has no record of. Nothing is closed, and the Consensus facilitator checks the reference with Business Support.
- **Add** `tech.declined.decline-record-under-legal-hold`: a decline record is to be disposed of while a legal hold covers it. It is kept, unchanged (P-29).
- **Add** `tech.not-ready.decline-record-retention-period-not-passed`: a decline record is to be disposed of before its keeping period has passed (P-74).
- **Retire** `tech.undecided.allocation-hand-over-to-payroll-not-defined`. It is replaced by the bonus-allocations contract and event (mgmt4-009, tech4-044). Check first for citers outside the Technical Team (Management's bonus-payout files).
- **Retire** `tech.undecided.team-risk-not-defined` (replaced by P-22) and `tech.undecided.team-risk-reporting-point-not-defined` (replaced by P-32 and P-40). No Technical contract or tool design uses them any more. Competency questions that cite them are flagged for retest (mgmt-099 rule).

## Context-map links implied

The steward or `context-map-cartographer` edits the tables.

- **None new for escalation, bonus allocations or the TMLU original.** The new contracts realize rows that already exist. Each contract names its row.
- **Team risk report and risk insight.** Technical context map line 301 (Project management, "One approved risk report per cycle ...") is written "Out to the team". mgmt4-041 puts the event "on the existing two-way team-report rows". This row should be Two-way, with "risk insight back" (Technical Team, Project management; Management Team, Enterprise risk). It needs a matching check in the Management map.
- **Late notice for a mandatory change.** Inside the Technical Team, a row is needed from Project management (Team Management) to CI/CD practices & pipeline tooling and to Technology portability & migration methods, labelled "method or tooling for a mandatory change cannot be ready in time" (tech4-031). It is a cross-domain hand-off, so only an agreed message crosses.
- tech4-074 pairs 1 to 6 are not agreed. Nothing was drawn for them.

## Other domains' files

| File | Change | Owner |
| --- | --- | --- |
| `ontologies/management/tools/operations/escalated-deadlock-resolution.yaml` | In `hand-over-outcome`'s output note to the Technical Team, replace "record-board-answer" with `tech:operation/escalation-to-management/record-escalation-outcome`. Name a return event. Add a consumes of `tech:event/escalation-to-management/matter-escalated` on contract `tech:catalog/contract/consensus-decisions-escalation-to-governance-escalated-matters` | `mgmt-strategy-governance` |
| `ontologies/management/tools/operations/tmlu-procedure-stewardship.yaml` (or whichever operation takes custody) | Consumes `tech:event/tmlu-record-keeping/tmlu-original-handed-over` | `mgmt-strategy-governance` |
| `ontologies/management/knowledge-catalog/contracts/bonus-payout.md` and its tool design | Precondition 1 and guarantee 1 name the stated basis. Consumes `tech:event/profit-share-allocation/bonus-allocations-agreed` (C52) | `mgmt-human-resources` |
| `ontologies/management/knowledge-catalog/contracts/employment-separation-to-tech-responsibilities-tmlus-case-start-notice.md` | Write it. `tmlu-record-keeping.yaml` already cites the id | `mgmt-human-resources` |
| Management break-glass contract for the Technical Team (mgmt4-018) | Write it. Then add a consumes of `tech:event/responsibility-cover-planning/emergency-access-requested`, after which I add the emits | `mgmt-shared-operations` |
| `ontologies/management/tools/operations/risk-insight-sharing.yaml` | Add the Technical events entry when a Technical team-report contract is written | `mgmt-risk-compliance` |
| `tools/operations/ci-cd-practices-pipeline-tooling` and `technology-portability-migration-methods` tool designs | Take in the fact from Team work planning, then send the late notice (tech4-031) | `tech-delivery-practices-tooling`, `tech-experimentation-innovation` |
| `knowledge-catalog/glossary.md` (Technical) | "Escalation" still says "(Governance) for resolution". Reword to "to the Management Team for a decision, taken in Escalated deadlock resolution" (tech4-041) | steward |
| `tools/permissions.yaml` | The description of `record-escalation-outcome` says "as direction". Change it to "a decision, or input on a hiring decision" (tech4-030). The TODO descriptions of the new operations follow tech4-017 once `generate_tools.py` has run | steward |
| `domain-models/domain-map.md`, lines 149 and 150 (decline bullets) | Replace them with P-73, P-74, P-29 and tech4-068, as in `tech-talent-development`'s notes. I did not touch them | `tech-talent-development` / steward |

## W rows done and not done

| Row | Status |
| --- | --- |
| tech4-021 | Done (escalated-matters contract; matter-escalated event) |
| tech4-022 | Done for the original TMLU hand-over. The case-start notice contract is `mgmt-human-resources`'s |
| tech4-024 | Done (operation and guarantee). The events entry waits on mgmt4-018 |
| tech4-029 | Done for my files: they word Governance as where the Management Team decides, and none ends a dispute at The Board. The research agenda files are `tech-experimentation-innovation`'s |
| tech4-030 | Done in my catalog and tool files. The `permissions.yaml` description is listed for the steward |
| tech4-031 | Done |
| tech4-032 | The walks sentence is done. The decline bullets are left to `tech-talent-development` / steward |
| tech4-036 | The decline-record part is adopted as a Proposal (two operations) |
| mgmt4-009 | Done (bonus-allocations contract and event) |
| tech4-003 | Noted in `record-escalation-outcome` (K-03 settles E-2 against reserved matters) |
| tech4-023 | Not done: parked in the Technical domain map (C11) |
| tech4-010 | Not done: no shell to run the checks |
| tech4-017 | Not done: generated descriptions need `generate_tools.py` first |
| tech4-037 | Not done: graph and steward |
| mgmt4-018 | Not done: owned by `mgmt-shared-operations` |

## Open points

1. **P-35 for the Technical Team.** The six escalation items were asked for the Product Team. Whether they apply to the Technical Team is not stated (escalation contract, open question 6).
2. **No return event.** No event carries the Management Team's decision back to the Technical Team (for `mgmt-strategy-governance`).
3. **No withdrawal operation.** There is no Technical operation for withdrawing an escalated matter (compare pt4-038).
4. **P-12 for the Technical Team.** Timing and percentage: none is proposed until the first audited yearly accounts.
5. **Technical TMLU records.** The retention period is still open (P-20 is Business Support's only).
6. **Technical team-report contract.** None is written, so the report's emits and `receive-risk-insight`'s consumes have no contract. Agreed treatments have no row.
7. **A new risk between quarters.** Whether the Technical Team reports one on its own is not stated (Business Support decided no, bss4-060).
8. **The sandbox line.** No answer gives its size. tech4-067 points to "P-76's figure", but tech4-075's answer is P-23, which sets the 10% upkeep share only.
9. **P-25's policy entry.** It is not named whether it sits with Experimentation & Innovation or with Team work planning.
10. **Decline records.** Where the record is kept, how disposal is confirmed, and how the end of employment reaches Membership & hiring are all open. P-29 and P-74 need evidence: US federal law, then the states involved (not listed), then Canada by province.
11. **Inconsistency in `placed-person-admission.yaml`.** It says no cross-domain contract carries the decline, but `contracts/membership-hiring-to-talent-acquisition-declined-placement.md` exists. Its events entry is for the steward to reconcile.
12. **bss4-056.** No Technical operation gives the member count, and which role gives it is a role question.
13. **One escalated-matters contract or three.** Whether the new escalated-matters contract should be one contract shared by the three teams is open.
