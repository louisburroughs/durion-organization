---
status: draft
agent: bss-team-management
step: 1
date: 2026-12-10
---

# Third open register, apply step 1: bss-team-management (Business Support, Team Management)

Only this domain's files were changed. Nothing was committed. No check could be run from this agent (no shell); the main session should run `validate_catalog.py`, `validate_tools.py`, `generate_tools.py` and `generate_catalog_index.py`. No personal data was written.

## Changed

All paths are under `ontologies/business-support/`.

| Source | File | Change |
| --- | --- | --- |
| E-0 to E-3, P-17, R-12, bss3-043 | `knowledge-catalog/capabilities/escalation-to-management-team.md` | Sources; description; accountable-role note (the consensus steward sends and records, E-3; never mediates the same matter, R-12); Ends when; Exceptions rewritten to the E-path (mediation, then the Management Team decides; binding except on a hiring decision, where it is direction; the team never goes to The Board); open questions 5, 10, 11, 13 settled or reworded; new open question 14 (how a Board answer reaches the team when the Management Team could not agree). |
| E-0 to E-3, P-17 | `knowledge-catalog/contracts/escalation-to-management-team.md` | Sources, intro; input "board's answer" replaced by "the Management Team's decision"; Board output removed; precondition 2 (P-17); guarantees 1, 4, 9 rewritten (9: the team never sends to The Board); `bss.declined.own-escalation-outcome-not-the-teams-decision` row narrowed; Rules enforced; open questions 5, 8, 9, 10 reworded; new 13. |
| E-0 to E-3 | `knowledge-catalog/specifications/escalation-to-management-team.feature` | Header; scenarios now say "for a decision"; hiring scenario renamed "The Management Team's decision on a hiring decision is direction"; new "The Management Team's decision binds the team on any other matter"; Board scenario replaced by "The team does not send a matter to The Board". |
| E-0 to E-3, P-17 | `tools/operations/escalation-to-management-team.yaml` | Header; hand-over-escalation notes (P-17, E-3); record-escalation-outcome records the Management Team's decision (binding except hiring), input from `mgmt:subdomain/governance`; open questions. |
| E-0 to E-3 | `knowledge-catalog/capabilities/consensus-decision-making.md`, `contracts/consensus-decision-making.md`, `specifications/consensus-decision-making.feature` | The board's-answer outcome kind replaced by "the Management Team's decision", recorded apart from the team's consensus, binding except on hiring; guarantees 8 and 9, inputs and outputs, open questions 10 and 11; two Board scenarios replaced by "The Management Team's decision binds the team and is recorded as its own". |
| E-0 to E-3, bss3-042 | `tools/operations/consensus-decision-making.yaml` | Header; record-consensus-outcome takes the Management Team's decision; **new consumes** of `bss:event/consensus-facilitation/help-ended` on `bss:catalog/contract/consensus-facilitation-escalation-support-to-bss-consensus-decisions-escalation-consensus-facilitation` at `record-consensus-outcome` (nearest step); bss3-014 not written (superseded). |
| E-0 to E-3 | `knowledge-catalog/contracts/consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated.md` | Source REVISIT; open question 4 (no Board step for the team), 7 (non-hiring matters bind), new 8 (mediation; consensus steward as E-3's "Consensus facilitator"). |
| E-0 to E-3, bss3-012, bss3-017 | `knowledge-catalog/capabilities/tmlu-negotiation.md`, `contracts/tmlu-negotiation.md`, `specifications/tmlu-negotiation.feature`, `tools/operations/tmlu-negotiation.yaml` | A TMLU not agreed goes to mediation, then the consensus steward sends it to the Management Team for a decision; facilitation and procedures input rows; guarantees 7, 11, 12; scenario "A renegotiation that cannot be agreed follows the escalation path"; **new consumes** of `mgmt:event/tmlu-procedure-stewardship/tmlu-procedures-in-force` on `mgmt:catalog/contract/governance-to-bss-responsibilities-tmlus-tmlu-procedures` at `record-negotiation-opened`; `bss.undecided.own-tmlu-procedures-not-available` kept and narrowed; new contract open question 10 (point to confirm below). |
| C-06, Q-104 (row now with a contract) | `tools/operations/hiring-under-corporate-procedures.yaml`, `contracts/hiring-under-corporate-procedures.md`, `capabilities/hiring-under-corporate-procedures.md` | **Three consumes** (hire approved, declined on a condition, selected person withdrew) on `mgmt:catalog/contract/talent-acquisition-to-bss-membership-hiring-hire-outcomes` at `record-hire-outcome`; Links, open question 1, first error row (E-2 direction). |
| bss3-028, Q-112, E-2 | `tools/operations/member-selection.yaml`, `contracts/member-selection.md` | **New operations** `bss:operation/member-selection/request-screening` (to Candidate screening support) and `request-training` (to People-practice training & materials); new guarantee 8 (the team asks itself; Business Support approves nothing); two output rows; open questions 1, 8, 9. No events (no contract for the two internal rows). |
| P-09, P-44, R-12, bss3-015 | `tools/operations/tmlu-record-keeping.yaml`, `contracts/tmlu-record-keeping.md`, `capabilities/tmlu-record-keeping.md`, `specifications/tmlu-record-keeping.feature` | Commitment facts are capacity, availability and the names of responsibilities held or covered, names only (P-09, needs evidence); the marked copy of an original is kept as long as the record and disposed with it (P-44); keeper never keeps own record alone (R-12); **new consumes** of `mgmt:event/termination-decision/case-start-notified` on `mgmt:catalog/contract/employment-separation-to-bss-responsibilities-tmlus-case-start-notice` at `hand-over-tmlu-original`. |
| P-09 | `capabilities/work-to-commitment-matching.md`, `contracts/work-to-commitment-matching.md`, `specifications/work-to-commitment-matching.feature`, `tools/operations/work-to-commitment-matching.yaml` | Input facts narrowed/widened to P-09. |
| P-09, P-44 | `knowledge-catalog/policies/business-support-team-keeps-its-own-tmlu-records.md` (draft) | Point 2 adds P-44; new point 5 (P-09). No figures added. |
| bss3-044, P-32 | `tools/operations/team-risk-reporting.yaml` | Reporting point from Project management, quarterly (P-32); "no risk" report; two codes removed from operations; **new emits** `bss:event/team-risk-reporting/team-risk-report-approved` on `mgmt:catalog/contract/enterprise-risk-to-bss-project-management-team-risk-report` (counterpart `mgmt:subdomain/enterprise-risk`, operation `approve-team-risk-report`), adopting mgmt-risk-compliance's proposed id. |
| bss3-044, P-32 | `knowledge-catalog/contracts/team-risk-reporting.md`, `capabilities/team-risk-reporting.md`, `specifications/team-risk-reporting.feature` | Link and contract named; new guarantee 8 (P-32: quarterly within 15 working days, headings, "no risk" report, "not reported" after 10 more working days, never a gate); two new scenarios ("One report goes each quarter, even when there is no risk"; "A late report is marked but never stops the team's work"); open questions 1 and 3 settled or partly settled. |
| E-0 to E-3 | `knowledge-catalog/capabilities/profit-share-allocation.md`, `contracts/profit-share-allocation.md`, `specifications/profit-share-allocation.feature`, `tools/operations/profit-share-allocation.yaml` | A failed consensus on the allocation now ends in a binding Management Team decision (not a hiring decision): guarantee 10, error next step, scenario renamed "A failed consensus on the allocation goes to mediation, then to the Management Team for a decision", open questions 6/7 partly settled. |

## Graph changes needed

No role was added.

- `bss:journey/unresolved-issue-escalation`: outcome and stages to follow E-2 (mediation, then the Management Team's decision; no Board step); drop any stage gap on "persistent deadlock" criteria that pointed at The Board.
- `bss:role/bss-consensus-steward`: description could say that it sends an escalation and records the Management Team's decision (E-3), is chosen by team consensus and rotates at the quarterly TMLU review, and never mediates the same matter (R-12).
- `bss:role/bss-tmlu-record-keeper`: rotation at the quarterly TMLU review; never keeps the keeper's own record alone (R-12).
- Typed edge `bss:capability/tmlu-record-keeping` `precedes` `mgmt:capability/tmlu-procedure-stewardship` (Q-038) is still not drawn; check whether it is still wanted.
- `bss:capability/team-risk-reporting` already `relates_to` `mgmt:subdomain/enterprise-risk`; a typed edge `precedes` `mgmt:capability/enterprise-risk-register` would match the new contract (proposal for the steward).
- `bss:capability/member-selection` `relates_to` `bss:subdomain/candidate-screening-support` and `bss:subdomain/people-practice-training-materials` (bss3-028), if not already there.

## Error codes needed

Retire (no replacement):
- `bss.undecided.own-team-risk-report-link-not-agreed` (link and contract now exist, bss3-044).
- `bss.undecided.own-team-risk-reporting-point-not-defined` (P-32 sets the reporting point).

Narrow the meaning:
- `bss.undecided.own-team-risk-not-defined`: only what a team risk is; the headings are set (P-32).
- `bss.undecided.own-key-person-dependency-risk-reporting`: beyond "key-person risk in aggregate".
- `bss.not-found.own-no-team-risk-to-report`: a listing finds none; a quarter with no risk still gets a "no risk" report.
- `bss.undecided.own-tmlu-procedures-not-available`: the procedures' content is not recorded; the link now exists.
- `bss.declined.own-escalation-outcome-not-the-teams-decision`: recording the Management Team's decision as the team's own consensus, or using the direction on a hiring decision as the team's decision.

No new code added. Management's `mgmt.undecided.risk-report-link-not-agreed` is no longer cited by this domain's files.

## Context-map links implied

| From (team, subdomain) | To (team, subdomain) | Label | Source |
| --- | --- | --- | --- |
| Business Support, Project management | Management, Enterprise risk | The team's quarterly risk report, in its own terms (Business Support mirror of the Management row) | bss3-044, P-32 |
| Business Support, Membership & hiring | Business Support, Candidate screening support | A screening request from the team itself | bss3-028 |
| Business Support, Membership & hiring | Business Support, People-practice training & materials | A request for training from the team itself | bss3-028 |
| Business Support, Consensus decisions & escalation | Management, Governance | A matter still unresolved after mediation, for a decision; the decision back (binding except on hiring, where it is direction). Two-way | E-0 to E-3 |
| Remove or reword | | Business Support map line 399 ("put to the board through Governance … the board's answer back") and its Management mirror: a team sends nothing to The Board (E-0, E-3) | E-0 to E-3 |
| Reword | | Business Support map line 386 ("A first TMLU still not agreed after mediation, to Governance; the outcome returns to the team") and its Management mirror: "… for a decision; the decision back" | E-2 |
| Business Support, Responsibilities & TMLUs | Management, Workplace technology & support | Request for emergency (break-glass) access, authorised by a holder of a different role; the record of use back. Two-way | mgmt3-041 (no Business Support operation exists for it; see Open points) |

The usage-report row to Team budget & profit-share allocation (bss3-045) already exists (lines 136, 317, 402).

## Other domains' files

- `bss-people-enablement`: cross-domain-style contracts (or internal notes) for the two request rows from Membership & hiring, and `consumes` in `tools/operations/preliminary-candidate-screening.yaml` and `tools/operations/hiring-and-interviewing-training.yaml` (or their actual file names) for `bss:operation/member-selection/request-screening` and `request-training`.
- `mgmt-risk-compliance`: add `consumes` of `bss:event/team-risk-reporting/team-risk-report-approved` in `ontologies/management/tools/operations/enterprise-risk-register.yaml` (record-risk-report). The id is adopted here as proposed.
- `mgmt-risk-compliance`: `mgmt:catalog/contract/enterprise-risk-to-bss-project-management-team-risk-report` says the team agrees the report by consensus; this domain's contract has the Business Support work coordinator approve it (graph mode). One of the two needs changing (see Collisions).
- `mgmt-strategy-governance`: any board-reporting input naming Business Support's Consensus decisions & escalation as a sender must change (E-0, E-3).
- `bss-data-management-security`: confirm that P-09 widens the commitment facts allowed by bss2-060 (names of responsibilities held or covered).

## Collisions with points to confirm

1. **E-3 names the team's "Consensus facilitator"** as the one who sends and records. In Business Support, `bss:role/consensus-facilitator` is Coaching & Advice's role, which must stay outside the debate. Applied as `bss:role/bss-consensus-steward`; to confirm.
2. **E-2 binding versus a TMLU needing the member's own agreement** (Team Management 6, bss-118, guarantee 6 of the TMLU contract): can a Management Team decision stand in for the member's agreement? Applied as written; to confirm.
3. **E-2 versus reserved matters**: precondition 4 (from SG 7) on reserved matters was kept; whether it still limits anything now that every non-hiring decision binds.
4. **P-17 "any member may escalate"** versus E-3 "the Consensus facilitator sends": applied as "any member may ask; the consensus steward sends".
5. **bss3-043** (`record-board-referral`) and **bss3-014** (consume the board's answer) are superseded by E-0 to E-3: not done.
6. **E-2 on the profit-share allocation** versus "nobody outside the team approves the allocation" and Human Resources 13 (allocation goes to payout with the team's recorded decision).
7. **Team risk report approval**: Management's contract says team consensus; this domain's graph mode says the work coordinator approves.
8. **P-32 heading "security and vendor dependencies"** versus guarantee 7 (security risk is reported from Security policy & risk, not here).

## Open points

- How a Board answer reaches the team when the Management Team could not agree (escalation entry open question 14; contract open question 13).
- No cross-domain contract for escalating non-hiring matters and the decision back; the hiring row's contract is one-way.
- What follows if a team still cannot agree after direction on a hiring decision (the team cannot go to The Board itself).
- Whether a new risk between quarters is reported at once; what a team risk is; how risk insight comes back (`mgmt:capability/risk-insight-sharing`, no row).
- R-12 and P-09 are marked "needs evidence".
- mgmt3-041 break-glass access: no operation in this domain requests it, and the source names none; which role asks is a role question (parked).
- Events for the two new request operations (bss3-028): none, until contracts exist.
- bss3-035 (`bss.undecided.results-explanation-for-other-teams`) is not in this domain's files; it is `bss-financial-advisory`'s.
