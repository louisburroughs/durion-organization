# Round 7 apply notes: mgmt-team-management-a

Files changed: 10 of 13 (`budget-spend-tracking`, `commitment-matching`, `corporate-capital-spending-planning`, `cross-team-improvement-sharing`, `member-departure-handover`, `member-resignation-intake`, `member-selection`, `member-tmlu-agreement`, `member-tmlu-record-keeping`, `new-member-onboarding`). Unchanged, because no row changes their text: `code-of-conduct-application`, `decision-conflict-handling`, `key-person-dependency-management`. Operations: 46 (41 proposed, 5 decided). Events: 9 (0 proposed, 9 decided). No operation or event was added or removed.

Decided operations (5), read again under A6 strict: `corporate-capital-spending-planning/read-capital-spending-plan`, `member-selection/request-screening`, `member-selection/request-training`, `member-tmlu-agreement/read-tmlu-status`, `member-tmlu-record-keeping/record-agreed-member-tmlu`. None cites a term or uses a row its contract marks *Proposed* in whole or in part.

A9: the one unattended operation in these files, `commitment-matching/propose-commitment-match`, already has `on_behalf_of: required`. Nothing to fix.

## (a) Changes other files need

Assembled file `ontologies/management/tools/access-capabilities.yaml` (hand-written descriptions; rows from `findings/mgmt-team-management-b.md`, in my own domain; not edited by me):

- `mgmt:access/own-deadlock-handling`, description: "Handing a matter the Management Team still cannot agree on to the board of directors, with each member's position and whose matter it is, and recording the board's answer." -> "Handing a matter the Management Team still cannot agree on to the board of directors, saying whose matter it is, and recording the board's answer; and asking Business Support for the steps already taken before a referral to the CEO or the CTO."
- `mgmt:access/management-decision-record-keeping`, description: "Drafting the record of each decision the team reaches by consensus, having the members confirm it, reading it, and disposing of it under the retention schedule and any legal hold." -> "Reading the Management Team's decision record, and disposing of it under the retention schedule and any legal hold."
- `mgmt:access/team-decision-recording`, label: "Recording the Management Team's own decisions" -> "Keeping the entries of the Management Team's decision record". Description: "Recording a decision the Management Team reached, recording a correction to it, and proposing that a recorded decision be reopened." -> "Entering a binding decision received from outside the team, shown as received, correcting an entry that was wrongly recorded, and reopening a recorded decision once the team has agreed by consensus to reopen it."
- `mgmt:access/team-hiring-within-procedures`, label: "TODO" -> "Asking for outside help with the Management Team's own hiring". Description: "TODO" -> "Asking Business Support's Recruiting partner sourcing to find recruiting partners for a hiring need of the Management Team, or to help engage a partner the team has chosen; never with candidate data." Then `described: true`.
- `mgmt:access/team-risk-reporting`, description: "...handing it over to Enterprise risk and reading it afterwards." -> "...handing it over to Enterprise risk, reading it afterwards, and taking in the risk insight Enterprise risk shares back."

List a found no wrong hand-written description for its own 13 files; the descriptions were not read in full (B38).

Error vocabulary, glossary, graph, context map: no change needed by this part's edits. No error code was added to or removed from any operation.

## (b) Stale text in accepted contracts and entries (later work; not changed)

- `ontologies/management/knowledge-catalog/contracts/new-member-onboarding.md`, Inputs, row "The team's planned work" (kind of fact "The team's work items and members' commitments"): personal-data cell "no". Three accepted contracts mark the same kind of fact "yes" (`commitment-matching.md`, Inputs, "Members' commitment facts"; `responsibility-coverage-review.md`, Inputs, same row; `common-need-identification.md`, Inputs, "The team's views of its work, responsibilities and members' commitments"). B33: the tool design follows the cell; the cell is for later work.
- `ontologies/management/knowledge-catalog/contracts/cross-team-improvement-sharing.md`, open question 3 (whether what is shown may show an individual member's work) stays open, while `bss:catalog/contract/team-individual-coaching-to-project-management-kaizen-and-gemba-walks`, Errors row `bss.not-permitted.walk-material-withheld` (bss-116), treats member work at a walk as withheld or redacted (B24, second part). Needs agreement from `bss-coaching-advice`.
- Same contract, open questions 4 and 6, as the tool design cited them: Team process improvement now has an entry and a contract, and the contract between domains for the walk row exists. The tool design no longer cites either as open; the contract's own wording was not checked line by line in this apply.
- `ontologies/management/knowledge-catalog/contracts/member-departure-handover.md`, open questions 2 and 7 as the tool design cited them: the long-absence notice has a context-map row (Human Resources 16) and where commitments are read from is settled (mgmt3-061, option B).
- `ontologies/management/knowledge-catalog/contracts/new-member-onboarding.md`: the output of `read-onboarding-context` ("The team's planned work, the responsibilities the member is to carry and the onboarding materials") is no row of the contract's Outputs table, which holds only the two *Proposed* rows for onboarding started and complete. The record gives no fix.

## (c) Rows not applied, and why

- `flags-mgmt-c:10`, `new-member-onboarding/read-onboarding-context`, input "The team's work items and members' commitments", `personal_data: false` -> `true`: **not applied.** B33 and A8: the contract's own cell is a decided "no"; the flag follows it and the cell is noted for later work (section b).
- `flags-mgmt-c:14`, `member-tmlu-agreement/propose-tmlu-draft` (kind 6): **open, no value changed** (B31). `ai_agent: with_person` stays; the operation stays proposed and `open: true`. One sentence was added to its `open_note`, since B31 asks that the note say the reach is open and no row gives text: "No AI agent reads the content of a member's TMLU (K-09); how far that rule reaches, to drafting or to flagging a stale term, is open." The wording is mine, drawn from CHANGES.md B31 and the finding; please confirm or replace it.
- `bss-team-management-a:85` (the Technical Team's two transfer events): **open, nothing changed.** `new-member-onboarding` consumes `hand-over-made-to-receiving-team`; no source names the operation that takes in `member-declined-move` (B10).
- My own "Other side" rows (risk-insight-issued, screened-candidates, training-delivered, current-materials, member-declined-move): **open, nothing changed** (B10). No consumes entry was added to my files: no source names the consuming operation, and the member-selection slot has no tool design.
- `cross-team-improvement-sharing`, kind 2 row on `mgmt.undecided.shared-improvement-shows-member-work`: **open, no text given** (B24, second part; section b).
- `cross-team-improvement-sharing`, open_questions item 1: the text was applied; whether the team's offer of an improvement becomes an event stays open.
- A3 was not used to move any point. Every operation with `open: true` is also proposed on a ground of its own, or its open point is its own. One case to name: `new-member-onboarding/read-onboarding-context` stays `open: true`. Its open point (no context-map row carries Business Support's onboarding materials, contract open question 1) concerns an input the operation itself reads, and its output is no row of the contract's Outputs table, so I could not show it decided.
- `member-tmlu-agreement/record-tmlu-agreed`: after the row's edit its `open_note` names only settled points, but the operation keeps `open: true`: the facilitation input is `required: open` on a *Proposed* contract row (contract open question 2), a point the note does not name. No row gives text for the note, so it was left; the operation is proposed in either case (two draft codes).
- B35, applied with one judgement: in four `open_questions` lines the sentence about the missing review followed a first clause that says what the data is ("Matches are personal data about members;" and the like). I kept that clause, ended it with a full stop, and replaced only the review clause with the B35 text (`commitment-matching`, `member-departure-handover`, `member-resignation-intake`, `member-tmlu-record-keeping`). In `member-tmlu-record-keeping/read-member-tmlu-content` the sentence "Data Management & Security has not reviewed it." in the `open_note` was replaced by the B35 text.
- B24, first part: applied as my row gives (`from: "mgmt:subdomain/payroll-benefits"`, `required: conditional`, the new note). It needs agreement from `mgmt-human-resources`; the context-map row has no contract between domains, so no event was written.

## (d) `open: true` set to `false`

- `member-selection/request-screening`: A4. Third open register bss3-028 (the row is drawn), fourth open register mgmt4-043 (a) (the event), fifth open register mgmt5-085 (the contract between domains). The note already cites them. Decided.
- `member-selection/request-training`: A4, on the same three decisions. Decided.
- `member-tmlu-record-keeping/hand-over-member-tmlu-original`: A4. Its note names only settled points and already cites them: R-41 (pt3-081) and fourth open register tech4-043 (a) for who covers the governance role; P-44 (mgmt3-085) for the copy; open register mgmt2-065 for the row to Governance. **It stays proposed** under A1: `mgmt.not-found.member-tmlu-record-not-found` is draft and its error row is *Proposed*. This row was not in my findings; I applied A4 as CHANGES.md states it.

## Other points

- `new-member-onboarding/read-onboarding-context`, second input: `required: open` -> `required: always`, with the note the row gives (allocation follows onboarding).
- `corporate-capital-spending-planning`: the comment block was reworded and open_questions item 2 removed, as the rows give. The `when_not_to_use` line of `propose-capital-item-case`, "It does not say whether the item is routine or larger.", was left: it is still true of that operation and no row changes it.
- `member-tmlu-record-keeping/hand-over-member-tmlu-original`, `open_note`, "no event is written": it speaks of the original going to Governance, not of the case-start notice the file consumes. Left as it is.
