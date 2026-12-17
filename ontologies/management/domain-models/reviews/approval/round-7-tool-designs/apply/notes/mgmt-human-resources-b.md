# Round 7 apply notes: mgmt-human-resources-b

Files changed: 13 of 20 (`leave-administration`, `new-hire-intake`, `offboarding`, `offer-of-employment`, `pay-and-reward-decisions`, `payroll-processing`, `payroll-tax-withholding`, `pre-employment-background-check`, `retention-risk-review`, `role-and-pay-frameworks`, `termination-decision`, `time-recording`, `workplace-health-and-safety`). No operation or event was removed or added. No check was run.

## (a) Changes other files need

- **Assembled files.** `ontologies/management/tools/permissions.yaml` and `access-capabilities.yaml` were not read or edited. Two edits change what they are assembled from: `pre-employment-background-check/hand-over-check-request` now cites precondition 4; `new-hire-intake/propose-hire-decision`, input "That the offer is accepted", is now `required: always`. Reassemble with `generate_tools.py`.
- **Context map (Management, and the other teams' sides).** No row carries the departure notice from Employment & separation to the Business Support, Technical or Management Team's Membership & hiring (`offboarding.yaml`, open_questions item 3). No row carries the joiner signal or the leaver signal from Human Resources to Workplace technology & support. No text is given: the rows are for the cartographer.
- **Contract between domains still to write.** The fact of a long absence, of the return and of a non-return, from Payroll & benefits to each team's Responsibilities & TMLUs (rows drawn; Human Resources 16, mgmt-079): no contract and no event yet. `leave-administration/record-long-absence` keeps the output `to: "open"`.
- **Rows on the Management Team's assembled files that the worklist shows** (`mgmt:access/own-deadlock-handling`, `management-decision-record-keeping`, `team-decision-recording`, `team-hiring-within-procedures`, `team-risk-reporting`): none is in Human Resources. They belong to `mgmt-team-management`'s notes; nothing is noted here.
- **B38.** My findings name no wrong hand-written description in `permissions.yaml` or `access-capabilities.yaml` for these 20 files. The descriptions were not read in full.

## (b) Stale text or doubtful cells in accepted contracts (later work; not changed)

- `ontologies/management/knowledge-catalog/contracts/payroll-processing.md`, Inputs, "The team the employee is a member of": personal data "no". Data Management & Security (`findings/flags-mgmt-c.md`, line 11) holds that it states a fact about one identified employee, as `member-tmlu-record-keeping.md` marks the same kind of fact "yes". The tool design keeps `personal_data: false` (B33; A8, a decided "no" a neighbouring contract contradicts).
- `ontologies/management/knowledge-catalog/contracts/role-and-pay-frameworks.md`: precondition 2 ("Open: none is named") and Inputs "The pay benchmark" ("Open: the pay data sources") are open and round 6 did not mark them *Proposed*, so the pre-check does not show them. `propose-framework-revision` is marked proposed on them.
- `ontologies/management/knowledge-catalog/contracts/pre-employment-background-check.md`, open question 2: whether an error code for an offer not yet accepted (`mgmt.not-ready.offer-not-accepted`) is added is still open; the operation cites precondition 4 with no code for it.
- `ontologies/management/knowledge-catalog/contracts/offer-of-employment.md`, guarantee 6: no operation cites it. Whether one should, now that the order is settled (mgmt-094), is open.
- The three teams' resignation contracts (`pt`, `bss`, `tech`: `membership-hiring-to-employment-separation-team-members-resignation.md`) carry the same row "The member's resignation" with "what else it holds" *Proposed*, and none names an event id. The two sides read it differently: see (c).

## (c) Rows not applied, or applied with a choice

- `flags-mgmt-c:11` (`payroll-processing/record-employee-on-payroll`, `personal_data: false` -> `true`): **not applied**. The Board's answer B33 and my consent condition: the tool design follows the accepted contract cell. Listed in (b).
- `tech-team-management:48` (`tech:event/membership-change-handling/team-members-resignation`, proposed): **applied as a mark**, so both sides mirror. My own findings held the three teams' resignation events decided (the fact is a decided part of the row). The Product Team's and Business Support's consumes entries stay **decided**, because no row on my worklist marks them and `findings/bss-team-management-a.md` holds its emitted event decided. The three contracts are worded alike, so the three events should end the same way: open, for the script's owner or a later round.
- `leave-administration/record-long-absence`, output "Notice of a long absence and of the return to the member's team", `to: "open"`: open in the row (which of four subdomains is not one id). Not changed.
- `offer-of-employment`, whether an operation cites guarantee 6: open in the row. Not changed.
- `workplace-health-and-safety/hand-over-incident-facts`, the event id for the incident facts: open in the row. No event written.
- `termination-decision/record-termination-decision` and `workplace-health-and-safety/hand-over-incident-facts`: proposed only through one draft code each (point 2 of my findings). Removing the code is a choice, not plain from the record: not done. Each `open_note` already states the settled part, so no text was changed.
- `mgmt-team-management-b:66` and `pt-management-a:64` (new-hire-intake events): no file change needed; the first is decided, the second is in the marks.
- `tech-team-management:53` (`placement-declined`): no file change needed; in the marks.
- B35: applied to the six files that carried the line (`leave-administration`, `payroll-processing`, `payroll-tax-withholding`, `retention-risk-review`, `time-recording`, `workplace-health-and-safety`). No file of mine has a line that waits for Data Management & Security to decide an open cell.
- A9: no operation in the 20 files has `ai_agent: unattended` with `on_behalf_of: not_applicable`. Nothing to fix.
- A6 re-read: my findings were written under the strict reading; no operation was left decided on a decided part of a part-*Proposed* row. A5: no row of mine turns on a *Proposed* personal-data cell alone.
- Placement of moved text, where the row gave the place but not the wording:
  - `offboarding/issue-departure-notice-to-team`: the old `open_note` was moved word for word (its opening changed to "The output of issue-departure-notice-to-team names ...") to the end of the open_questions item that begins "issue-departure-notice-to-team tells the person's team"; `open_note` is now `""`.
  - `offboarding/record-device-not-returned-decision`: the sentence "Whether the close-out may be approved while the device is still out stays open (contract open question 4)." was moved to `approve-close-out`'s `open_note` (as "while a device is still out"); the sentence on US state wage-deduction law (mgmt4-077, parked under E-02) was moved to a new last item of open_questions.
  - `termination-decision/request-original-tmlu`: "Whether every case draws on the original TMLU is open (entry, open question 4)" was moved to a new open_questions item, with "request-original-tmlu is used only when a case rests on the TMLU" from the finding row. `notify-team-of-case-start`: the sentence on what the team is told of the decision was dropped from the note; open_questions item 4 already held it and now cites contract open question 6.
  - `role-and-pay-frameworks/list-published-roles`: `open_note` is now `""`; the point on who may see the rates was added as the last open_questions item, in the row's text.
- `offboarding/record-departure`: `when_to_use` still reads "or when a person retires or has died". The row changed the two input facts only; the sentence is left, and reads oddly beside them (a retirement now arrives by the resignation route). Later work.

## (d) `open: true` set to `false`

| Operation | Reading | Decision cited |
|---|---|---|
| `new-hire-intake/record-withdrawal` | A4 | Board answer C-06 (Q-104); third open register mgmt3-057, mgmt3-058, mgmt3-059, conflict A7; fourth open register mgmt4-045; contract guarantees 3, 12, 13 and open question 7 (settled). The note was kept: it names only settled points. |
| `offboarding/issue-departure-notice-to-team` | A3 | Contract guarantee 13; Product Team Management 15. The open point (no context-map row to the other teams' Membership & hiring) is not the operation's own and moved to open_questions. |
| `offboarding/record-device-not-returned-decision` | A3 and A4 | Contract guarantee 14; The Board, C-20 and D-05; P-45, P-05, P-11; mgmt3-042, mgmt4-010. The close-out point belongs to approve-close-out; the state wage-deduction law stays parked (mgmt4-077). |
| `role-and-pay-frameworks/list-published-roles` | A3 and A4 | Contract guarantees 1 to 3 and 6; open question 1 settled (one published rate per role). Who may see the rates beyond the intranet moved to open_questions. |
| `termination-decision/request-original-tmlu` | A3 | Contract precondition 4, guarantees 5, 6 and 8; Board answer C-01; Confirmation 2. |
| `termination-decision/notify-team-of-case-start` | A3 and A4 | Contract precondition 4 and guarantee 8; Board answers C-01 and D-05; mgmt3-015, pt3-013, bss3-015, tech3-015. |

Decided operations after the edits (7): the six above and `role-and-pay-frameworks/approve-framework-revision` (already `open: false`; its approver comes from the mode).
