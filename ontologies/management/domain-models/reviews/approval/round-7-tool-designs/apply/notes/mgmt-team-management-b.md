# Round 7 apply notes: mgmt-team-management-b

Files changed: 6 of 12 (`own-deadlock-handling`, `responsibility-allocation`, `team-decision-recording`, `team-hiring-within-procedures`, `team-risk-reporting`, `team-work-planning`). Unchanged, because no row changes their text: `profit-share-allocation`, `progress-tracking`, `responsibility-coverage-review`, `responsibility-deputy-cover`, `team-process-improvement`, `team-spending-decisions`. Operations: 50 (47 proposed, 3 decided). Events: 7 (0 proposed, 7 decided). No operation or event was added or removed.

Decided operations (3): `team-risk-reporting/record-team-agreement`, `team-spending-decisions/read-spending-decision`, `team-work-planning/approve-work-plan`. Each was read again against its contract: no cited term, input row, output row or error row is marked *Proposed* in whole or in part, and every code is `accepted`.

**Changed from my findings (7 decided there, 3 now).** Four operations my findings listed as decided are proposed under the one reading:

- `team-decision-recording/propose-decision-reopening` (A2): it cites `mgmt.not-found.team-decision-not-recorded`, an accepted code on an error row its contract marks *Proposed*.
- `team-work-planning/read-work-plan` (A2): it cites `mgmt.not-found.team-work-plan-not-found`, an accepted code on an error row its contract marks *Proposed*.
- `team-risk-reporting/list-team-risk-inputs` and `team-risk-reporting/propose-team-risk-report` (A6 strict): both use the input row "Top risks", whose source cell is *Proposed* in part ("a budget risk from Team budget & profit-share allocation").

Under A2 the same *Proposed* row is a further ground for `team-decision-recording/record-decision-correction` and `read-team-decision`, and for `progress-tracking`'s three operations, which were proposed already.

A9: every unattended operation in these files already has `on_behalf_of: required`. Nothing to fix.

Events (A7): all seven are decided by their own rows. Two judgements to name:

- `bss:event/consensus-facilitation/help-ended` (consumes): the Exposed row of the accepted contract carries the fact and the event id unmarked; the only *Proposed* part is the name of Business Support's emitting operation. The emitting side does not list the event as proposed, and I read it the same way. If The Board reads "a row *Proposed* in part" as reaching events, this entry becomes proposed on both sides.
- `bss:event/profit-participation-calculation/profit-participation-issued` (consumes): the only *Proposed* part of the Management row is its personal-data cell (A5). Business Support's own-team row is different (its "when available" cell) and is that file's matter.
- The three `mgmt:event/new-hire-intake/*` entries: my findings took them from the pre-check. The contract was read in this apply: accepted, and the three Exposed rows carry no *Proposed* mark.

## (a) Changes other files need

Assembled file `ontologies/management/tools/access-capabilities.yaml` (hand-written descriptions; not edited by me; the same five fixes are in `notes/mgmt-team-management-a.md`):

- `mgmt:access/own-deadlock-handling`, description: "Handing a matter the Management Team still cannot agree on to the board of directors, with each member's position and whose matter it is, and recording the board's answer." -> "Handing a matter the Management Team still cannot agree on to the board of directors, saying whose matter it is, and recording the board's answer; and asking Business Support for the steps already taken before a referral to the CEO or the CTO."
- `mgmt:access/management-decision-record-keeping`, description: "Drafting the record of each decision the team reaches by consensus, having the members confirm it, reading it, and disposing of it under the retention schedule and any legal hold." -> "Reading the Management Team's decision record, and disposing of it under the retention schedule and any legal hold."
- `mgmt:access/team-decision-recording`, label: "Recording the Management Team's own decisions" -> "Keeping the entries of the Management Team's decision record". Description: "Recording a decision the Management Team reached, recording a correction to it, and proposing that a recorded decision be reopened." -> "Entering a binding decision received from outside the team, shown as received, correcting an entry that was wrongly recorded, and reopening a recorded decision once the team has agreed by consensus to reopen it."
- `mgmt:access/team-hiring-within-procedures`, label: "TODO" -> "Asking for outside help with the Management Team's own hiring". Description: "TODO" -> "Asking Business Support's Recruiting partner sourcing to find recruiting partners for a hiring need of the Management Team, or to help engage a partner the team has chosen; never with candidate data." Then `described: true`.
- `mgmt:access/team-risk-reporting`, description: "...handing it over to Enterprise risk and reading it afterwards." -> "...handing it over to Enterprise risk, reading it afterwards, and taking in the risk insight Enterprise risk shares back."

The hand-written descriptions were not read in full (B38).

Error vocabulary, glossary, graph, context map: no change is needed by this part's edits. No error code was added to or removed from any operation. Two guarantee numbers were removed (guarantee 12 of the own-deadlock contract, retired in round 5c) from `own-deadlock-handling/request-executive-decision` and `record-executive-decision`.

The two flag changes in `own-deadlock-handling.yaml` (below) change `permissions.yaml` when it is reassembled: `record-coaching-outcome` and `request-steps-already-taken` now touch personal data.

## (b) Stale text in accepted contracts and entries (later work; not changed)

- `ontologies/management/knowledge-catalog/contracts/team-decision-recording.md`, Error behaviour, intro line and the row for `mgmt.declined.decision-reopening-without-consensus`: the code is still called "new" and "proposed in this contract's notes"; `errors.md` holds it as `accepted`.
- Same contract, Error behaviour: the row for `mgmt.not-found.team-decision-not-recorded` is marked *Proposed* while the code is `accepted` and `team-work-planning.md` uses the same code on a row with no mark. Likewise `team-work-planning.md`, Error behaviour, the row for `mgmt.not-found.team-work-plan-not-found` (*Proposed*; the code is `accepted`). Under A2 these two marks alone keep `propose-decision-reopening` and `read-work-plan` proposed.
- `ontologies/management/knowledge-catalog/contracts/team-risk-reporting.md`, Inputs, "Top risks": the *Proposed* part (a budget risk from Team budget & profit-share allocation) stands beside the same cell's decided statement that a budget risk is reported here (mgmt4-042). This part alone keeps `list-team-risk-inputs` and `propose-team-risk-report` proposed.
- `ontologies/management/knowledge-catalog/contracts/own-deadlock-handling.md`, open question 4, as the tool design cited it: Business Support's contract between domains now carries the coaching row, the request for the steps already taken and the steps themselves.
- `ontologies/business-support/knowledge-catalog/contracts/consensus-facilitation-escalation-support-to-mgmt-consensus-decisions-escalation-deadlock-coaching.md`, Exposed, "That the help has ended": the emitting operation's name is still *Proposed*. Needs `bss-coaching-advice`.
- `ontologies/management/knowledge-catalog/contracts/team-work-planning.md`, Inputs, first row: it cites "team decision recording, open question 10"; that contract has eight open questions.

## (c) Rows not applied, and why

- **`own-deadlock-handling/hand-over-matter-to-board` (`open_note`) and `record-board-answer` (input `from: open`), kind 3: open, no text given.** The sentence "No context-map row names the receiving side of the referral (the board), so the output stays open." is out of date (the row Board of directors & advisors -> Consensus decisions & escalation exists, E-1), but which id the `to` and the `from` should carry for the board of directors is not plain from the record. Left as it is; both stay `open: true`.
- **`own-deadlock-handling/record-executive-decision` and `record-board-answer`, A4: not applied.** Each `open_note` now names only settled points, but each keeps an input with `from: open`, a point the note does not name, and each cites draft codes. No row gives text for the note. Left `open: true`; both are proposed in either case.
- **A3 was not used to move any point.** Three operations have an open point that may not be their own (a missing contract between domains): `team-hiring-within-procedures/request-partner-search`, `request-partner-engagement-help` and `team-risk-reporting/record-risk-insight`. Nothing else stands against them, so under A3 they could become decided. My findings and my consent file hold all three as proposed, and Business Support left its own `record-risk-insight` as found for the same reason, so nothing was changed. For The Board or later work: whether A3 applies to them.
- **`team-decision-recording/read-team-decision`:** its open point is who else may read (A3's example), but the same point is the *Proposed* part of its output row, and it is proposed under A2 and A6 anyway. Left `open: true`.
- **`team-spending-decisions/record-spending-decision` (`open_note`):** "no context-map row carries it yet (contract open question 4)" is out of date: the contract and the context map show the row Team budget & profit-share allocation -> Payables (mgmt5-005, X13); only the contract between domains and the event are missing. The file's first `open_questions` line says the same. No row gives text, so both were left.
- **`team-hiring-within-procedures`, `open_questions` item 2:** applied with the row's exact text, which says "the three events below"; in the file the events stand above the open questions. Left as the row gives it.
- **`team-risk-reporting/hand-over-team-risk-report`:** the note was reworded as the row gives. It stays `open: true`: no contract between domains carries the row, and its code is draft.
- **B35:** applied to two `open_questions` lines (`responsibility-allocation`, `team-risk-reporting`). In each I kept the clause that says what the data is, as a sentence of its own, and replaced only the clause about the missing review with the B35 text, as part a did. The line in `own-deadlock-handling` about who may read members' positions is an open question of its own and was left.
- **B31, B33:** no operation in these twelve files is named.
- **Comment line "Draft." at the top of each file:** not changed; no row gives text.

## (d) `open: true` set to `false`

- `own-deadlock-handling/request-steps-already-taken`: A4, as my consent file says. Fifth open register mgmt5-038 (the operation and the event) and bss5-021; the accepted Business Support contract between domains carries the request (Required row 3) and the steps already taken (Exposed row 3). **It stays proposed:** guarantee 8.
- `team-decision-recording/propose-decision-reopening`: A4. `mgmt.declined.decision-reopening-without-consensus` is defined and `accepted` (conflict 8, option A; contract guarantee 5). The row gives an empty `open_note`, so the note cites nothing; the decision is named here. **It stays proposed** under A2 (above).
- `team-risk-reporting/propose-team-risk-report`: A4. The Board's role answer R-30 (mgmt3-107, 10 December 2026) and the accepted entry's steward (round 5b); the note cites R-30, P-32, P-15 and P-22. **It stays proposed** under A6 (above).

## Other points

- Flags (B34, A8), both in `own-deadlock-handling.yaml`: `record-coaching-outcome`, output "The outcome of the deadlock", `personal_data: false` -> `true`; `request-steps-already-taken`, input "The matter without consensus", `personal_data: false` -> `true`. Each is a proposal, as the contract cell is conditional ("depends on the matter").
- `own-deadlock-handling/request-executive-decision`, `when_not_to_use`: the two replaced sentences were re-wrapped inside the folded block; no other line changed.
