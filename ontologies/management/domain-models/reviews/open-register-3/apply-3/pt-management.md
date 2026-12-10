---
id: mgmt:review/open-register-3-apply-3/pt-management
status: draft
owner: Product Team
---

# Apply 3: pt-management (Product Team, Management domain)

Scope: Consensus decisions & escalation, Membership & hiring, Responsibilities & TMLUs, Project management. The main change is the escalation path (E-0 to E-3): after Business Support's mediation the **Management Team decides**; its decision binds the team except on a hiring decision, where it is direction; **a team never sends a matter to The Board**; the **Consensus facilitator** sends the matter and records the Management Team's decision. Everything written is `status: draft`. No checks were run (no shell in this pass); the main session runs them.

## Changed

All paths under `ontologies/product-team/`.

| File | Change | Source |
| --- | --- | --- |
| `tools/operations/deadlock-escalation.yaml` | Header source added. `hand-over-escalation`: sends "for a decision"; only caller `pt:role/consensus-facilitator` (Team governance liaison removed); P-17 note; guarantee 9 added. `record-escalation-outcome` rewritten: records the Management Team's decision, binding except on a hiring decision (direction); board's-answer input and output removed; only caller Consensus facilitator. **Operation `hand-over-unresolved-matter` and event `pt:event/deadlock-escalation/unresolved-matter-handed-over` removed.** Open questions rewritten (removal recorded; new open point on a hiring decision still unagreed after direction). | E-0 to E-3; R-34, R-40, R-42; P-17 |
| `knowledge-catalog/contracts/deadlock-escalation.md` | Summary, inputs, outputs rewritten. Precondition 5 removed. Guarantee 1 (sent by the Consensus facilitator), 4 (binding except hiring), 9 (team never sends to The Board), 10 (decision recorded as the Management Team's) rewritten. Error rows for the board removed; `no-escalated-issue` row narrowed. Rules, related, links and open questions 1, 6, 7, 12 updated; new open questions 13 (hiring decision still unagreed after direction) and 14 (reword the declined code). | E-0 to E-3; P-17 |
| `knowledge-catalog/specifications/deadlock-escalation.feature` | Sources updated. First scenario: the Consensus facilitator sends. Two outcome scenarios rewritten ("... on an escalated hiring decision is direction"; "... on a matter other than a hiring decision binds the team"). The three board scenarios replaced by one: "The team never sends a matter to The Board". Scenario count 12 → 10. | E-0, E-2, E-3 |
| `knowledge-catalog/capabilities/deadlock-escalation.md` | Sources, roles, ends-when, exceptions (three bullets), not-settled list, used-by (bss3-039), open questions 1, 5, 6, 7, 8 updated. | E-0 to E-3; P-17; R-34; bss3-039 |
| `knowledge-catalog/contracts/consensus-decisions-escalation-to-governance-matters-for-the-board.md` | **`status: retired`**, retirement note at the top; text kept as a record. | E-0 |
| `knowledge-catalog/contracts/consensus-decisions-escalation-to-governance-escalations.md` | Summary, Required ("The Management Team's decision"), permitted interactions, error row, open questions 4 and 6 rewritten to E-0 to E-3. | E-0 to E-3 |
| `knowledge-catalog/contracts/consensus-decision-making.md` | First error row, guarantee 8 (hiring-only direction kept by E-2), guarantee 9 (P-27), open questions 2 (P-17), 3 (P-27 collision noted), 9 (E-0 to E-3) rewritten. | E-0 to E-3; P-17; P-27 |
| `knowledge-catalog/capabilities/consensus-decision-making.md` | Exceptions (hiring), open questions 5 (P-27), 10 (E-0 to E-3). | same |
| `knowledge-catalog/specifications/consensus-decision-making.feature` | Header comment: tech-066 line replaced by E-0 to E-3. | E-0 to E-3 |
| `tools/operations/consensus-decision-making.yaml` | `record-consensus-outcome` when-not-to-use, member-position note and open note rewritten; open question on "a team member as such" settled by R-34. | E-2; R-34 |
| `knowledge-catalog/contracts/team-decision-record.md`, `capabilities/team-decision-record.md` | "Direction, binding only on a reserved matter" replaced: binding except on hiring; recorded as the Management Team's decision by Deadlock escalation, not as the team's. | E-2 |
| `tools/operations/team-decision-record.yaml` | Open question: R-34 settles "no role for a member". | R-34 |
| `knowledge-catalog/contracts/member-selection-and-hiring.md` | Guarantee 11 widened (reason; given up with nobody selected). Open question 4: P-19 and P-48 written as draft. Open question 8: bss3-027 settles the end of a given-up hiring. Open question 9: board route superseded; new open point. Open question 11: C-32 kept by E-2, moved to the Management Team's decision (pt3-009). | bss3-027; E-0 to E-3; P-19; P-48; pt3-009 |
| `knowledge-catalog/capabilities/member-selection-and-hiring.md` | Open question 9 rewritten to E-0 to E-3 and bss3-027. | same |
| `tools/operations/member-selection-and-hiring.yaml` | `record-hiring-ended`: reason carried; new conditional input (the team's consensus to end the hiring, from its decision record); output and event fact name the reason; open note settled (P-18 period is Business Support's). | bss3-027 (pt3-036 B); P-18; R-42 |
| `knowledge-catalog/contracts/technical-team-member-selection.md` | Open question 1: P-48 written as draft. Open question 4: E-0 to E-3 (pt3-010). | P-48; E-0 to E-3; pt3-010 |
| `tools/operations/facilitation-and-mediation-requests.yaml` | New `events:` block: consumes `bss:event/consensus-facilitation/help-ended` in `record-help-request-closed`; "never a precondition" added; open question rewritten. | bss3-042 |
| `knowledge-catalog/capabilities/facilitation-and-mediation-requests.md`, `contracts/facilitation-and-mediation-requests.md` | "Persistent deadlock" open point settled by P-17. | P-17 |
| `tools/operations/tmlu-negotiation.yaml` | New emitted event `pt:event/tmlu-negotiation/facilitation-requested` from `request-facilitation`, on `bss:catalog/contract/tmlu-facilitation-to-responsibilities-tmlus-tmlu-negotiation-reviews`. The id is named here as the emitter; Business Support must confirm it (see Other domains' files). | pt3-014 |
| `tools/operations/emergency-referral-and-response.yaml` | `record-management-answer`: new conditional input (the closure), new output to `pt:role/incident-coordinator` (binding decisions stop prevailing once closure is received), consumes `mgmt:event/emergency-declaration-and-coordination/emergency-closed-for-product-team`; P-23 cited; open questions rewritten; pt3-047 row noted. | pt3-037; P-23; pt3-047 |
| `knowledge-catalog/contracts/emergency-referral-and-response.md` | Closure input names the event; guarantee 8 cites P-23. | pt3-037; P-23 |
| `knowledge-catalog/contracts/team-risk-reporting.md` | Open question 1: P-32 written (quarterly, 15 working days, content, reminder, "not reported", never a gate). Open question 3 settled: the Consensus facilitator records, the Work coordinator sends. | P-32; R-26; R-34 |
| `tools/operations/team-risk-reporting.yaml` | `approve-team-risk-report`: caller and approver are now `pt:role/consensus-facilitator`, `open: false`. `propose-team-risk-report` open note cites P-32. Source line added. | R-34; P-32 |
| `knowledge-catalog/contracts/conflict-of-interest-handling.md`, `capabilities/conflict-of-interest-handling.md` | Guarantee 8 and open question 3: a member's own TMLU **is** a stake (declares it, gives facts and views, does not count in consent on its side, still agrees or declines as a party), replacing the pt-099 (c) Proposal. | P-27 |
| `tools/operations/conflict-of-interest-handling.yaml` | Open questions: R-34 and P-27. | R-34; P-27 |
| `knowledge-catalog/contracts/tmlu-record-keeping.md`, `capabilities/tmlu-record-keeping.md`, `tools/operations/tmlu-record-keeping.yaml` | The marked copy is kept as long as its record and disposed of with it; R-41 settles cover for the originals role. Open question on "a member as such" cites R-34. | P-44; R-41; R-34 |
| `knowledge-catalog/capabilities/membership-need-identification.md` | The Membership coordinator's approval of the need confirmed by R-34. | R-34 |
| `tools/operations/long-absence-cover.yaml`, `mandatory-change-planning.yaml`, `member-removal-from-team.yaml`, `responsibility-allocation.yaml`, `trade-off-reporting.yaml` | Open question on "no role for a team member as such" marked settled by R-34 (no role added; callers stay). | R-34 |

Checked and needing no change: `member-departure-handling.yaml` already has the Membership coordinator take the resignation (R-24); `member-selection-and-hiring.feature` already says the escalation's outcome is not the team's selection (pt3-009: nothing to reword on the Product Team side); bss3-019's three events (`screening-requested`, `training-requested`, `hiring-ended`) are already emitted by `member-selection-and-hiring.yaml`, so the "consumed, not emitted" warnings should clear once `validate_tools.py` runs.

## Graph changes needed

Product Team graph (`ontologies/product-team/knowledge-graph/graph.yaml`) unless noted.

1. **Retire or remove** the node `pt:contract/consensus-decisions-escalation-to-governance-matters-for-the-board` (line ~8275) and its edge `pt:subdomain/consensus-decisions-escalation` `documented_by` it (line ~26772). The contract file is `status: retired`.
2. **Reword or remove** the edge `pt:role/team-governance-liaison` `relates_to` `pt:capability/deadlock-escalation` (line ~15571, `props.role` "Submission of the escalation to the Management Team and routing of the resolution back to the team"). Under E-3 and R-42 that is the Consensus facilitator's. Either remove it or reword the role to "read where an escalation stands". Removal changes no owner (`owned_by` stays `pt:role/consensus-facilitator`).
3. **Reword** the description of `pt:role/consensus-facilitator` (line ~2269) to add "sending an escalation to the Management Team and recording the Management Team's decision" (E-3; R-40, R-42), and "recording the team's consensus" where it is not already explicit (R-34).
4. **Role edges for R-34:** `pt:role/consensus-facilitator` `relates_to` `pt:capability/team-risk-reporting` should carry the role "records the team's consensus on the report" (it is already a listed role; check the `props.role` text). `pt:role/work-coordinator` stays `owned_by` owner and sender. No new role node (R-34 is "no new role").
5. **tech3-029:** edge `pt:capability/member-exchange` `precedes` `tech:capability/member-transfer-handover`, basis C-29 (order only). Whichever graph holds cross-team edges for the Technical capability.
6. **bss3-039 (Business Support graph):** remove the stage 6 `uses` edge from `bss:journey/compliant-path-design` to `pt:capability/deadlock-escalation`.
7. **Management graph, for `mgmt-strategy-governance`:** `mgmt:journey/escalated-deadlock-resolution` and `mgmt:capability/escalated-deadlock-resolution`: the outcome text should say "decision, binding except on a hiring decision"; the board weighs in only when the Management Team cannot reach consensus (E-0). Not mine to change; listed.
8. No journey stage of a Product Team journey sends a matter to the board (checked by search); no stage change needed in the Product Team graph.

## Error codes needed

Product Team `knowledge-catalog/contracts/errors.md` (steward):

| Code | Action | New wording or reason |
| --- | --- | --- |
| `pt.declined.escalation-outcome-not-the-teams-decision` | **Reword (widen/narrow)** | "The Management Team's decision on an escalated matter was to be recorded or used as the team's own consensus decision; it is recorded as the Management Team's decision. It binds the team, except on a hiring decision, where it is direction that returns the matter to the team (E-2, third open register)." Caller next: "Record it as the Management Team's decision; on a hiring decision take the matter, with the direction, back to the team's consensus." Raised by: remove `pt:catalog/contract/consensus-decisions-escalation-to-governance-matters-for-the-board`. Basis: add E-2 (`open-register-3/REVISIT.md`). |
| `pt.not-found.no-escalated-issue` | **Narrow** | "The Management Team's decision is to be recorded, or an escalation read, and no such issue has been drafted or escalated." Drop the board clauses (Q-087). Raised by: remove the retired contract. |
| `pt.not-ready.consensus-not-sought` | **Narrow** | "An issue is to be escalated and the team has not sought consensus on it." Drop the "matter is to go to the board" clause. Raised by: remove the retired contract. |
| none | add | No new code: the operation that could send a matter to the board is removed, so nothing needs a guard. |

pt3-011: line 428 of `errors.md` (`pt.undecided.facilitation-request-route-not-agreed`, already retired) names `bss.undecided.consensus-facilitation-for-team-without-link` only as its counterpart in the basis column. That is a record of a retired row, not a live citation; the steward may leave it or drop the mention.

Team risk reporting: `pt.undecided.team-risk-reporting-cycle-not-defined` can retire once Enterprise risk writes P-32 into its policy entry. It is still listed on `propose-team-risk-report`; I did not remove it, because the policy entry is not written yet.

## Context-map links implied

For the cartographer, both teams' maps:

| From (team, subdomain) | To (team, subdomain) | Label | Source |
| --- | --- | --- | --- |
| Product Team, Consensus decisions & escalation | Business Support, Consensus facilitation & escalation support | Mediation (consensus facilitation) on any matter; notice that help has ended back (keep the existing two-way row) | E-0 |
| Product Team, Consensus decisions & escalation | Management Team, Governance | An escalated matter for the Management Team's decision; the decision back, binding except on a hiring decision (direction) (reword the existing "limits, contract signature, escalations" escalation part) | E-0, E-2 |
| Product Team, Consensus decisions & escalation | Management Team, Governance | **Remove** the row "A matter the team still cannot agree after an escalation's outcome has returned it to the team, put to the board through Governance ..." (Product Team line ~284, Management row ~333), and its two-way "board's answer back" wording | E-0 |
| Product Team, SRE | Product Team, Consensus decisions & escalation | An incident needing a decision beyond the Incident coordinator, for referral or a declared emergency | pt3-047 |
| Product Team, Responsibilities & TMLUs | Product Team, Catalog stewardship & change control | Stewardship of each domain allocated as a responsibility, by role | pt3-045 oq 4 |
| Product Team, Responsibilities & TMLUs | Management Team, Workplace technology & support | Two-way: request for emergency access to a critical account, authorised by a holder of a different role; record of the use back | mgmt3-041; R-32 |
| Business Support, Recruiting partner sourcing | Product Team, Membership & hiring | Fitting partners with their vendor check status (passed, not passed, not yet done), no assessment detail | bss3-025 |
| Business Support, Membership & hiring | Business Support, Candidate screening support / People-practice training & materials | (Business Support's own rows; pattern of the Product Team) | bss3-028 |

## Other domains' files

| File | Change | Owner |
| --- | --- | --- |
| `ontologies/management/tools/operations/board-reporting.yaml` (line ~116 note; event `pt:event/deadlock-escalation/unresolved-matter-handed-over` consumed at line ~334) | Remove the consumed event and the note naming `pt:operation/deadlock-escalation/hand-over-unresolved-matter`; the Product Team no longer emits it (E-0). Same for `tech:operation/escalation-to-management/record-board-referral` and Business Support's side. | `mgmt-strategy-governance` |
| `ontologies/management/knowledge-catalog/contracts/board-reporting.md` (line ~46) | Remove the matter sent to the board by a team; the board receives only matters the Management Team cannot agree, recorded on the Management side (E-0, E-3). | `mgmt-strategy-governance` |
| `mgmt:capability/escalated-deadlock-resolution` files (contract, tool design `hand-over-outcome`) | The outcome is the Management Team's decision, binding except on a hiring decision; drop "the board's answer as a second kind of outcome" sent to a team; name the event id the Product Team's `record-escalation-outcome` can consume. | `mgmt-strategy-governance` |
| `ontologies/business-support/knowledge-catalog/contracts/tmlu-facilitation-to-responsibilities-tmlus-tmlu-negotiation-reviews.md` (open question 6) and `ontologies/business-support/tools/operations/tmlu-commitment-negotiation-support.yaml` | Confirm the id `pt:event/tmlu-negotiation/facilitation-requested` (emitted by `pt:operation/tmlu-negotiation/request-facilitation`) and add the `consumes` entry, probably on `request-facilitation` there. | `bss-coaching-advice` |
| `ontologies/business-support/knowledge-catalog/contracts/non-hire-record-disposal.md` (open question 7) and its tool design | The end event for a hiring given up with nobody selected now exists: `hiring-ended` with the reason "given up with nobody selected" (bss3-027). Retention starts when it arrives. | `bss-people-enablement` |
| `ontologies/business-support/knowledge-catalog/contracts/candidate-screening-support-to-membership-hiring-screened-candidates.md` | Required "End of the hiring": add the reason and the third case (bss3-027). | `bss-people-enablement` |
| Technical `member-transfer-handover` contract | Remove the "Not reported" note for the edge from `pt:capability/member-exchange` (tech3-029). | `tech-talent-development` |
| `ontologies/technical/knowledge-catalog/contracts/escalation-to-management.md` and `escalation-to-management.yaml` | Same E-0 to E-3 changes (remove `record-board-referral`, `record-board-answer`). Not mine; listed because my contract cites it as the counterpart. | `tech-team-management` |
| `ontologies/product-team/tools/permissions.yaml`, `access-capabilities.yaml` | Generated: still hold `pt:permission/deadlock-escalation/hand-over-unresolved-matter` and the earlier callers. Run `python3 scripts/generate_tools.py`. | main session |
| `ontologies/product-team/knowledge-catalog/contracts/index.md` | Generated: the retired contract's status. Run `python3 scripts/generate_catalog_index.py`. | main session |
| `ontologies/product-team/domain-models/domain-map.md` | Open question 2 and the "Consensus decisions & escalation" row to E-0 to E-3 (steward step 4). Open question 6 (team constitution) can cite P-50; open question 3 can cite P-19 and P-48. | Product Team steward |

## Collisions with points to confirm

1. **P-27 against pt-099 (c).** P-27 (mgmt3-071, Governance's conflict-of-interest rule) says a member's own TMLU **is** a personal stake; the member does not count when the team consents on its side but still agrees or declines as a party. The Product Team files carried pt-099 (c), a Proposal that it is **not** a stake. I applied P-27 as given in `conflict-of-interest-handling` and `consensus-decision-making`. P-27 was asked in the Management register; whether The Board meant it for every team's TMLUs or only the Management Team's is not stated. Changes a specification's outcome if read narrowly (no scenario yet).
2. **E-2 and a hiring decision still unagreed after direction.** E-2 keeps C-32's hiring exception but removes the board route that followed it. No file says what happens when a team still cannot reach consensus on a hiring decision after the Management Team's direction. I recorded it as open, not as a route. It would change the stages of `mgmt:journey/escalated-deadlock-resolution` and the outcome of `deadlock-escalation`.
3. **E-2 against reserved matters (FINAL-SET section 9, point 6).** My files say a reserved matter is referred, not escalated (Strategy & Governance 7; Q-046), so E-2's binding decision never meets a reserved matter on this capability. I kept that. If The Board meant E-2 to replace the referral route too, the "reserved matter" scenario changes.
4. **Transfer selection and E-2's hiring exception.** Whether a team's selection of a Technical Team member counts as a "hiring decision" (direction) or another matter (binding) is not recorded (`technical-team-member-selection` open question 4).
5. **R-26 against R-34 on the risk report.** R-26 says the Work coordinator sends the risk report with SRE contributing; R-34 says the Work coordinator sends and the Consensus facilitator records. They agree; I applied both.

## Open points

1. What an escalation holds (`pt.undecided.escalation-content`) and what follows when the team resolves the issue itself after escalating (`pt.withdrawn.escalated-issue-resolved-in-team`): unchanged, still open.
2. Which Management role receives an escalation (R-20 makes the CEO accountable for the resolution process; the receiving role is not named for a team's escalation). For `mgmt-strategy-governance`.
3. pt3-013 / mgmt3-015: no event or cross-domain contract for the TMLU original's row or the case-start notice; waits for `mgmt-human-resources`'s contract (mgmt3-015). Nothing written on my side.
4. bss3-025: no Membership & hiring operation reads the recruiting-partner hand-back; no source names which capability consumes it (`member-selection-and-hiring` covers candidates, not partners). Not designed.
5. mgmt3-041 / R-32: the break-glass row starts in Responsibilities & TMLUs, but no capability or operation is named for the request; R-32 says "the team's responsibilities role" requests (likely `pt:role/tmlu-steward`) and the team's consensus, recorded by the facilitator, authorises. Not designed until a capability is named. R2-4.18 (start the row in Product succession & continuity instead) stays parked.
6. pt3-016: Product Team competency questions citing retired codes were not retested in this pass.
7. pt3-035: the three Management events with no consumer: the steward records the tool-check warnings as accepted.
8. P-50 (team constitution) is policy content for Governance; no Product Team capability file states it. The domain map open question 6 can cite it (steward).
9. The checks (`validate_tools.py`, `validate_catalog.py`, `generate_tools.py`, `generate_catalog_index.py`) were not run in this pass.
