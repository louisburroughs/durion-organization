# Round 7 apply: what every agent does, and the changes to the findings

Read, in this order: `../BRIEF.md`, the two outcome sections of `../CONSENT.md` ("Round 1: outcome", "Round 2: outcome") and Part B's row for any point that names you, your own `../consent/<agent>.md`, this file, your worklist `<part>.md` and your findings `../findings/<part>.md`. Where this file or the consent outcome and a findings row disagree, the row gives way.

## What you do

1. **Edit only your own tool designs** (the files your worklist lists). Apply every kind 2, 3, 4, 5 and 6 row on them, from your own findings and from the rows other reviewers wrote on your files, as changed below. Use the exact text a row gives. A row that says "open" changes nothing: carry it to your notes.
2. **Do not write** `status`, `steward`, `version`, `decision`, `proposed` or `proposed_note`: a script sets them. Do not change the value of `mode`, `provider` or `realization` (a `realization_note` may be reworded where a row says so).
3. **Keep the files valid YAML and keep their layout.** Change only the lines a row needs. Keep the indentation of the lines around your edit. Put double quotes round any text that holds a colon, a hash, a leading asterisk or a quote mark. Do not reorder or reformat anything. You cannot run a check, so read each edited passage again after you write it.
4. **Removing an operation** (only those named below) also removes each event entry whose `operation:` names it, and each mention of it in the file's notes.
5. **Do not edit** `permissions.yaml`, `access-capabilities.yaml`, `lexicon.yaml`, any contract, entry, `errors.md`, glossary, graph or map. Write what they need in your notes file (below), with the exact old and new text.
6. **Write `marks/<part>.md`:** every operation and every event entry of your own files that is **proposed after your edits**, under the one reading below. One row each, nothing else in the table:

   ```
   | File | Id | Direction | Note |
   |---|---|---|---|
   | compliant-path-design | bss:operation/compliant-path-design/record-path-advice | - | Guarantee 6 is proposed in the contract; what follows non-delivery is open. |
   | compliant-path-design | bss:event/compliant-path-design/compliant-alternatives-given | emits | The contract between domains carries the fact only in a proposed row. |
   ```

   "File" is the file name without `.yaml`. "Id" is the full id as the file writes it. "Direction" is `emits` or `consumes` for an event entry and `-` for an operation. "Note" is one short plain sentence that names the term, code, row or open point the item rests on; no pipe character in it. Every operation and event entry you do not list is taken as **decided**, so check each one. Above the table write one line: files, operations (proposed), events (proposed).
7. **Write `notes/<part>.md`:** (a) changes other files need (error vocabulary, glossary, graph, context map, an assembled file's hand-written description), each with the file and the exact old -> new text; (b) stale text you met in accepted contracts or entries (later work; do not change it); (c) every row you did not apply, and why; (d) each `open: true` you set to `false`, with the decision it cites.
8. Invent nothing. Where the record does not give the fix, leave the text and say so in your notes.
9. End with a reply of at most eight lines: files changed, operations and events proposed and decided, anything you could not apply.

## The one reading (The Board confirmed it, 16 December 2026)

- **A1.** An operation that cites a draft error code is proposed, whatever the code's class.
- **A2.** An operation that cites an accepted code on an error row its contract marks *Proposed* is proposed.
- **A3.** `open: true` always means proposed. Where the open point is **not the operation's own** (who else may read, a missing contract between domains, another capability's question), move the point to the file's `open_questions`, set `open: false`, delete the `open_note` or keep in it only what is settled, and the operation is decided if nothing else stands against it. A figure still to be set, or evidence the operation rests on, is its own point: it stays `open: true`.
- **A4.** Where an `open_note` names only settled points, set `open: false` and cite the settling decision in the note. Name each such operation in your notes. A note that names evidence still needed or a figure still to be set does not qualify.
- **A5.** A contract row whose only *Proposed* part is its personal-data cell does not make an operation or event proposed. A row whose *Proposed* part is retention or "when available" follows A6.
- **A6 (strict).** An operation that cites a term, or uses an input or output row, that the contract marks *Proposed* **in whole or in part** is proposed, and the note names the part. If you read this narrowly in your review (you left an operation decided because it used only the decided part), read those operations again now and list them.
- **A7.** An event entry is decided by its own row in the contract between domains it cites: the contract exists, is accepted, and carries the fact in a row not marked *Proposed*. An event whose id the contract marks *Proposed*, or that cites no contract between domains, is proposed. It does not follow the operation that emits it.
- **A8 (personal-data flags).** A decided contract cell: the flag follows it. A conditional cell ("yes where it names a person"): `true`. The same fact marked two ways in one file: `true`. A bare "Open" or *Proposed* cell: change nothing. A decided "no" that a neighbouring contract contradicts: change nothing, and note it for later work.
- **A9.** Every operation with `ai_agent: unattended` has `on_behalf_of: required` unless a recorded exception under rule 9 of the runtime-access policy covers it. Named fixes: `standards-publication-and-versioning/list-standards-in-force`, `team-and-consolidated-bookkeeping/check-team-accounts`, `vision-and-mission-stewardship/read-vision-and-mission`. If one of your files has another unattended operation with `not_applicable` and you find no recorded exception, fix it too and name it in your notes.

The pre-check columns of your list (`../lists/<part>.md`) give, for each operation, the cited terms and codes that are not decided. Under A1, A2 and A6 every operation with an entry there is proposed, unless your own edit removes the cause (a stale number corrected to a decided term, a dropped code removed).

## The Board's answers on the open choices

- **Billing (B32).** `billing-operations/issue-invoice`, `billing-operations/record-payment-collection`, `payment-dispute-handling/issue-chargeback-response`, `refund-and-credit-issuance/issue-credit-or-refund`: no value changes. The four stay proposed; each `open_note` names Shared Operations 15 and conflict 15 and says that how far the rule reaches is open.
- **TMLU content and AI agents (B31).** No value changes beyond what C-04 and K-09 state for the Technical Team and for a Management Team member's read. The operations Part B names stay proposed and `open: true`; each note says that how far the rule reaches is open.
- **Contract cells the flag review doubts (B33).** New-member onboarding (members' commitments), payroll processing (the employee's team), advancement outcome intake (role and team), engagement measurement (signals): the tool design follows the accepted contract cell; note the cell for later work. The five board-reporting rows are applied as Data Management & Security holds them (A8, conditional cell) unless Strategy & Governance's consent file objects with a source; then they are "open". The host-agreement fact: no change.
- **Funding envelope (B13).** No change on who sets a venture's envelope. `investment-case-management.yaml`: apply only what the consent outcome settled.
- **Descriptions (B38).** In your notes, give the exact fix for each wrong hand-written description you found in `permissions.yaml` or `access-capabilities.yaml`. Do not read the rest.

## Part B, as settled (apply the ones on your files)

- **B1.** Remove `expense-advice/hand-over-team-budget` and the event `team-budget-for-sourcing`, on both sides.
- **B2.** `finance-system-configuration.yaml`: remove the consumes entry for `records-to-preserve-named`.
- **B3, B9, B11, B14, B18, B19, B28:** open; change nothing, note for later work.
- **B4.** Remove `escalated-chargeback-takeover/approve-takeover` and `health-and-safety-obligation-tracking/approve-health-and-safety-content`.
- **B5.** `enterprise-risk-register.yaml`: add a consumes entry for `team-risk-report-handed-over`, mirroring the emitting entry; it is proposed on both sides.
- **B6.** The two recruiting-partner consumes entries for `vendor-assessment-result-approved` are proposed; the emitting side stays open.
- **B7.** `partner-recommendation-approved` is proposed on both sides; its fact adds "and the check results".
- **B8.** `facilitation-requested` and `facilitation-ended` are proposed.
- **B10.** The events with no consuming entry stay open, except: `risk-insight-issued` and `screened-candidates` are already consumed in Business Support's designs; and Strategy & Governance applies its own fix for the counterparty financial findings event.
- **B12.** No file change; the difference is parked in the Business Support domain map (not by you).
- **B15.** Reword the realization notes as the rows give (the four Finance notes, emergency referral, mandatory-change tooling, and the Knowledge Engineering notes where the row gives text); the values do not change. The four notes that name technologies and have no agreed text stay, noted as open.
- **B16.** `decision-record-practice-approved`, `accessibility-practice-offered` and `agent-observability-tooling-offered` are proposed on both sides.
- **B17.** `fault-warning-issued` stays proposed on both sides; `delivery-pipeline-operation.yaml` gains a consumes entry for it, proposed.
- **B20.** Product Team Finance adds consumes entries for `shared-vendor-listed` on `request-contract` and `propose-order`. The entry to the Product Team is decided; the entry to Business Support is proposed. The purchase-for-payment fact is reworded on both sides as the rows give.
- **B21.** Remove `pt.undecided.product-marketing-disclosure-gate` from the five operations that cite it. The code is retired in the Product Team error vocabulary (not by you).
- **B22.** Rename the fact "Approved review outcome" to "Review marks" in the four withdraw operations; `register-version-published` is proposed.
- **B23, B24, B25, B26, B27, B29, B30, B34:** apply as the rows and your consent file give. B24: the long-absence input comes from Payroll & benefits as a fact only (Human Resources 16, mgmt-079). B25: remove "for an incident in its own tooling". B26: the note names Placed person admission. B27: `help-content-currency.yaml` gains the consumes entry; the rest stays open. B30: note the fix to `bss:access/satisfaction-result-reading` (the People-practice trainer is removed; People Enablement 6); do not edit the assembled file.
- **B35.** Where a line only says the flags are unreviewed, replace it with: "Data Management & Security reviewed the personal-data and AI-agent flags in approval round 7 (16 December 2026): the rows a script or a reviewer marked doubtful were checked against the contracts, not every row. A flag whose contract cell is open or *Proposed* stays a proposal." Where a line waits for Data Management & Security to decide an open cell, keep the open question and reword only the reason: "No decision settles this flag; the round 7 review left it a proposal."
- **B36.** No change.
- **B37.** Stale text in accepted contracts is not changed in this round: list it in your notes.
