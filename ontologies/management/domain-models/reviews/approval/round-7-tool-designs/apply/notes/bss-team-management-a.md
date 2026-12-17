# Round 7 apply notes: bss-team-management-a

Files edited: 9 of 13 (`budget-to-actuals-tracking`, `consensus-decision-making`, `escalation-to-management-team`, `member-departure-handover`, `member-selection`, `new-member-onboarding`, `operating-budget-management`, `resignation-receipt`, `responsibility-allocation`). Not edited, no row needed it: `cross-team-improvement-sharing`, `hiring-under-corporate-procedures`, `profit-share-allocation`, `progress-tracking`.

After the edits: 48 operations, 42 proposed and 6 decided; 23 event entries, 5 proposed and 18 decided. No check was run.

Decided operations (6): `consensus-decision-making/check-team-decision`, `member-selection/check-selection-readiness`, `member-selection/request-screening`, `member-selection/request-training`, `operating-budget-management/propose-budget-change`, `operating-budget-management/record-agreed-budget-change`.

## Points to confirm (they change a mark)

Three events are marked proposed here that my review held decided. The other side of each should carry the same mark.

1. `bss:event/resignation-receipt/team-members-resignation` (emits). Re-read under A5 and A6: the contract row "The member's resignation" is *Proposed* in part in its fact cell (what else it holds) and in its "when available" cell (any time limit), and the contract names no event id. The Technical Team's event of the same name is marked proposed on the same ground (`findings/tech-team-management.md`, line 48). The consuming entry is in the Management Team's off-boarding design.
2. `bss:event/profit-participation-calculation/profit-participation-issued` (consumes). Re-read under A5 and A6: the "when available" cell of the row "Business Support's own share" is *Proposed* in part (not before a percentage is set). The other *Proposed* part of that row is its personal-data cell, which alone would not count (A5). The emitting entry is in Financial Advisory's profit participation calculation design.
3. `bss:event/escalation-to-management-team/own-hiring-decision-escalated` (emits). Marked proposed as the row `findings/mgmt-strategy-governance-a.md`, line 133, gives: the fact cell is *Proposed* in part (what else the escalated hiring decision holds, that contract's open question 2).

The rule I applied to an event's row, so that it can be checked: proposed where the *Proposed* part is the event id, part of what the fact holds, or the "when available" cell; decided where the only *Proposed* part is the personal-data cell (A5) or the name of the other side's emitting operation (`help-ended`, as `findings/mgmt-team-management-b.md`, line 34, reads it). If `help-ended` should follow the stricter line, it becomes a sixth proposed event.

One operation point: `operating-budget-management/propose-budget-change` and `record-agreed-budget-change` stay decided. Both cite precondition 3, which the accepted contract does not mark *Proposed* but which ends "Open: whether it must be the agreed budget for the current period". A6 turns on the contract's *Proposed* mark, so I left them decided. If an unmarked "Open:" clause counts, both become proposed (44 of 48).

## (a) Changes other files need

**`ontologies/business-support/tools/permissions.yaml`, hand-written descriptions** (exact old -> new):

- `bss:permission/consensus-decision-making/record-consensus-outcome`: "Record that the Business Support Team reached consensus on a matter, or that it stays undecided; touches each member's own position and, in hiring, the identity of the person selected." -> "Record that the Business Support Team reached consensus on a matter, that it stays undecided, or that the Management Team decided a matter the team escalated, kept apart from the team's own decision; touches each member's own position and, in hiring, the identity of the person selected." (contract guarantee 9; E-2, E-3)
- `bss:permission/escalation-to-management-team/record-escalation-outcome`: "Lets the holder record what the Management Team returned on an escalated issue so the team can take it up; on a hiring decision this is input, never the team's decision." -> "Lets the holder record what came back on an escalated issue (the Management Team's decision, the board's answer given on the Management Team's referral, or a notice that the matter has stalled) so the team can take it up; on a hiring decision this is input, never the team's decision." (contract guarantees 10 and 11)
- `bss:permission/hiring-under-corporate-procedures/check-hire-readiness`: "See whether the Business Support Team's own hire is ready to hand over: who the team selected, the open vacancy and its published role, and whether the budget for the hire is confirmed. Shows who the selected person is." -> "See whether the Business Support Team's own hire is ready to hand over: who the team selected, and the open vacancy and its published role. Shows who the selected person is." (decision of 5 December 2026: no budget confirmation)
- `bss:permission/member-selection/request-screening`: "Lets the holder ask Candidate screening support for preliminary screening" -> "Lets the holder ask, in Candidate screening support, for preliminary screening" (the rest of the sentence unchanged).
- `bss:permission/member-selection/request-training`: "Lets the holder ask People-practice training & materials for hiring and interviewing training" -> "Lets the holder ask, in People-practice training & materials, for hiring and interviewing training" (the rest unchanged).
- `bss:permission/responsibility-allocation/request-emergency-access`: "Lets the holder ask Workplace technology & support to use break-glass access" -> "Lets the holder ask, in Workplace technology & support, for the use of break-glass access" (the rest unchanged).
- `bss:permission/responsibility-allocation/record-emergency-access-use`: `description: TODO` -> "Lets the holder record, with the team's own records, that emergency access the team asked for was used and the account handed to an authorised holder; it authorises nothing and carries no credentials."; `described: false` -> `described: true`.

**Assembled files, on regeneration.** Two personal-data flags changed, so the permissions follow: `bss:permission/budget-to-actuals-tracking/record-spend-divergence` now has a fact marked personal data (it had none), and `request-emergency-access` already had one. No `fact` text was changed in any file, so `lexicon.yaml` is not affected by this part.

**`ontologies/business-support/tools/access-capabilities.yaml`.** No fix found for these 13 capabilities. The descriptions were searched for replaced wording (budget confirmation, mediation, the board, direction), not read one by one (B38).

**Rows on Business Support's assembled files that are not in my domain** (worklist, last section: Legal, Marketing & Analytics Enablement, Service Management, among them B30 on `bss:access/satisfaction-result-reading`). I applied none and restate none: each belongs to its home agent's notes.

**Error vocabulary, glossary, graph, context map.** Nothing needed by this part.

## (b) Stale text in accepted contracts or entries (later work, not changed)

- `ontologies/business-support/knowledge-catalog/contracts/escalation-to-management-team.md`, Inputs row "That the matter has stalled": it still names `send-stall-notice`; the Management operation is `issue-stall-notice` (B37, added in my consent file).
- `ontologies/business-support/knowledge-catalog/contracts/operating-budget-management.md`, precondition 3: an "Open:" clause with no *Proposed* mark (see the point to confirm above).
- `ontologies/business-support/knowledge-catalog/contracts/membership-hiring-to-employment-separation-team-members-resignation.md`: the row "The member's resignation" names no event id, though both sides' designs use `bss:event/resignation-receipt/team-members-resignation`.
- `ontologies/business-support/knowledge-catalog/contracts/budget-to-actuals-tracking.md`, Outputs row "The comparison": the personal-data cell is *Proposed* ("Open; flagged yes until decided", entry open question 8). The flag set on `record-spend-divergence` stays a proposal with it.

## (c) Rows not applied, and why

- **All 13 files, comment line 1 ("Draft.")** (my findings): "open", no text given. Left for the script; if the script does not rewrite the line, it stays out of date.
- **`escalation-to-management-team` and `resignation-receipt`, the sentence on the flag review** (my findings said remove): replaced with the B35 text instead, as `CHANGES.md` rules. In `resignation-receipt` the words "A resignation is personal data held in the team" are kept before it.
- **`findings/mgmt-strategy-governance-a.md`, line 131** (`management-decision-returned` and `board-answer-returned` on the own-hiring contract, "proposed in part"): not applied. The only *Proposed* part of the row "The outcome of the escalation" is its personal-data cell, which under A5 does not make an event proposed. Both entries stay decided here. **Line 132** is the same point on the Technical Team's contract and is not on my files.
- **`member-departure-handover`, `open_questions` item 1** (my findings): "open", exact text not given. The sentence "no row links Responsibilities & TMLUs with Employment & separation" is too wide (`mgmt:catalog/contract/employment-separation-to-bss-responsibilities-tmlus-case-start-notice` exists); the row that is missing is one that brings a departure the team did not start. Left as it stands.
- **`new-member-onboarding`, `open_questions` item 2** (my findings): "open", exact text not given. For training the row exists (bss3-028); for coaching and access none does. Left as it stands. The `open_note` of `check-new-member-arrival` still says no agreed message carries a transfer, though the input now names the contract; no row gave a text, so it is unchanged.
- **`budget-to-actuals-tracking/record-spend-divergence`, input note** "The comparison, as a fact about the team as a whole.": no row changes it, so it stands beside the flag now set to `true`. Later work, once entry open question 8 is decided.
- **`findings/tech-team-management.md`, line 119** (`screened-candidates`, `training-delivered`, `current-materials`, the Technical side): "open", and it is about the Technical design. Nothing changed.
- **`findings/bss-financial-advisory.md`, line 70** (`profit-participation-issued`, fact text): its home file is the Technical Team's `profit-share-allocation.yaml`, not mine. Nothing changed here.
- **B10** (events with no consuming entry here: `training-delivered`, `current-materials`, `member-declined-move`, `hand-over-made-to-receiving-team`): open; no source names the consuming operation. No entry added.
- **B24**: no row names my files. For later work only: `member-departure-handover/list-open-responsibilities-and-work` still has `from: "open"` on the long-absence input, where the Management Team's design moves to Payroll & benefits (Human Resources 16).
- **B25**: open; no source names a message back to Consensus decisions & escalation that an emergency referral was declared, and no operation here would take one in.
- **`bss:event/escalation-to-management-team/matter-escalated`, the Management side** (my findings, last rows): no Management design consumes it; for `mgmt-strategy-governance`. The event is proposed either way.
- **A9**: the two unattended operations (`progress-tracking/record-work-status`, `publish-team-progress`) already have `on_behalf_of: required`. Nothing to fix.
- **A3**: no open point was moved to `open_questions`. Every operation still `open: true` has a ground of its own (a draft code, a *Proposed* term or row, or its own open question).

## (d) `open: true` set to `open: false`

- `bss:operation/member-selection/request-screening` (A4): its note names only settled points. Cited: third open register, bss3-028 (the team asks from its own selection capability, Q-112), and fourth open register, bss4-014 (the contract `bss:catalog/contract/candidate-screening-support-to-bss-membership-hiring-screened-candidates` and the event `screening-requested`). Contract guarantee 8 and the Outputs row "Screening request" are decided.
- `bss:operation/member-selection/request-training` (A4): the same decisions, with the contract `bss:catalog/contract/people-practice-training-materials-to-bss-membership-hiring-training` and the event `training-requested`. Contract guarantee 8 and the Outputs row "Request for training" are decided.

Both notes already began "Settled:" and cited these, so the note text was not changed.
