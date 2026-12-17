# Round 7 apply notes: mgmt-human-resources-a

Files changed: 13 of 20 (advancement-outcome-intake, aggregate-people-risk-reporting, benefits-administration, bonus-payout, complaint-intake, complaint-investigation, corrective-outcome-decisions, employee-hr-enquiries, employee-record-keeping, employment-agreements, engagement-measurement, exit-feedback-collection, governance-report-handling). After the edits: 82 operations (79 proposed, 3 decided) and 10 events (4 proposed, 6 decided).

Decided operations: `complaint-investigation/check-investigator-independence`, `employee-record-keeping/check-work-location`, `hr-payroll-system-configuration/record-configuration-change-test`.

Decided events: `tech:event/profit-share-allocation/bonus-allocations-agreed`, `code-in-force-for-investigations`, `complaint-about-a-management-team-member`, `condition-required-by-insurer-or-risk-position`, `conditions-published`, `employee-findings-handed-over`.

## Changes from my findings (the one reading)

- **A6, re-read.** `corrective-outcome-decisions/read-corrective-outcome` was left decided in my findings because the *Proposed* part of guarantee 1 ("never by an AI agent") rests on the mode. Under A6 (strict) it is proposed: it cites a guarantee that is *Proposed* in part. No file change; it is in the marks.
- **A5 and A7, events.** My findings counted 9 of 10 events decided. Three more are now proposed, because the row that carries the fact is *Proposed* in part:
  - `tech:event/advancement-and-transfer-reporting/advancement-or-transfer-outcome-reported` (the other side's row `tech-talent-development:15`: the "when it is available" cell and the role held afterwards).
  - `pt:event/bonus-structure-design/bonus-allocations-agreed` (the other side's row `pt-finance:23`: the period).
  - `mgmt:event/aggregate-people-risk-reporting/aggregate-people-risk-reported` (contract `organizational-well-being-to-enterprise-risk-aggregate-people-risk`, Exposed, row "The approved people-risk report": which signals it must contain and how often are *Proposed*). This is my own re-reading, by the same rule as the two rows above. The consuming entry in `enterprise-risk-register.yaml` is Risk & Compliance's file: it should carry the same mark, or the two sides differ.
- **A9.** Every unattended operation in the 20 files already has `on_behalf_of: required`. Nothing to fix.

## (a) Changes other files need

- **Error vocabulary** (`ontologies/management/knowledge-catalog/contracts/errors.md`): none from this part. No code was removed or replaced.
- **Glossary, graph, context map:** none.
- **Assembled files, hand-written descriptions:** no wrong description was found in the Human Resources bundles of `permissions.yaml` or `access-capabilities.yaml`; they were searched for stale wording, not read in full (B38). The five rows on my worklist (`mgmt:access/own-deadlock-handling`, `management-decision-record-keeping`, `team-decision-recording`, `team-hiring-within-procedures`, `team-risk-reporting`) are bundles of Team Management, not of Human Resources: they belong in that domain's notes, with the old and new text its rows give.
- **Regenerated files:** four operations changed `open: true` to `open: false` (section d), so `permissions.yaml` changes when it is reassembled, if it carries the open mark.

## (b) Stale text in accepted contracts or entries (later work; not changed)

- `ontologies/management/knowledge-catalog/contracts/advancement-outcome-intake.md`, Inputs, "The published role the employee holds after the move" and "The team the employee has moved to": the personal-data cell says "no"; both facts are about one identified employee (B33; `flags-mgmt-a:17`). The tool design keeps `personal_data: false`, following the cell.
- `ontologies/management/knowledge-catalog/contracts/engagement-measurement.md`, Outputs, row "Engagement signals": the personal-data cell says "no"; the tool design marks the fact `true` (B33; `flags-mgmt-b:12`). See section (c).
- `ontologies/management/knowledge-catalog/contracts/employee-hr-enquiries.md`, open question 6 says complaint intake has no contract; `mgmt:catalog/contract/complaint-intake` is accepted (round 6).
- `ontologies/management/knowledge-catalog/contracts/complaint-investigation.md`, open question 1 (who investigates when the investigator is the subject) is settled by its own guarantee 9 (R-02).
- `ontologies/management/knowledge-catalog/contracts/bonus-payout.md`: the tool design cited "open question 3" for the other teams' allocations; the question is number 7 in the accepted contract. Corrected in the tool design only.

## (c) Rows not applied, and why

- **`flags-mgmt-b:12`, engagement-measurement, "Engagement signals" (`record-engagement-signals` output, `hand-over-engagement-signals` input).** Not changed: both stay `personal_data: true`. The row says "open" and gives no text. The apply instructions can be read two ways here: B33 says the tool design follows the accepted contract cell (which says "no"), and step 1 says a row that says "open" changes nothing. I did not lower a personal-data flag on an unclear instruction: the level of aggregation is not set (entry, open question 4), so the record held could show one person. If the first reading is meant, the change is `personal_data: true` -> `personal_data: false` on those two lines, and the `open_note` of `record-engagement-signals` ("The output stays flagged as personal data because ...") would then need new text, which no row gives. This needs a decision before the script runs.
- **`flags-mgmt-a:17`, advancement-outcome-intake/record-outcome.** Open; nothing changed. The flags already follow the contract cell ("no").
- **B11, `complaint-about-a-management-team-member` (complaint-investigation, events entry 2).** Open; nothing changed. The entry still names `record-findings` as the consuming operation, though the complaint is taken in before the investigation opens. No source names the right operation; it needs Strategy & Governance. The event itself is decided by its own contract row (A7).
- **B35 in `complaint-intake.yaml`.** The line did not only say that the flags were unreviewed, so it was not replaced whole. Old: "A complaint is personal data about at least two people; how long the record is kept is open, and no review of the personal-data flags by Data Management & Security has been done." New: the first two clauses kept, ending "is open.", followed by the B35 sentence unchanged. In the other seven files the line was replaced whole with the B35 text.
- **Realization notes that say an outside adviser or counsel is "instructed through Business Support Legal"** (benefits-programme-design, collective-separation-measures, employment-agreements, employment-eligibility-verification; complaint-investigation says "brought in through Business Support Legal"). B15 names only the four Finance notes and gives no text for these. Not changed; open, for later work.
- **Open-question numbers in `advancement-outcome-intake.yaml`.** The `open_note` of `hand-over-outcome` cites contract open question 4 and that of `read-outcome` cites open question 5, while my findings cite questions 5 and 4 for the same points. No row gives a fix and I did not re-read the contract's numbering; left as written.
- **A3, moving an open point.** Apart from `complaint-investigation/check-investigator-independence` (section d), I moved no open point out of an `open_note`: every other `open: true` operation is proposed on a term, a row or a code as well, and no row gives the text to move.

## (d) `open: true` set to `false`

| Operation | Rule | Decision the note cites | Still proposed? |
|---|---|---|---|
| `complaint-intake/hand-over-complaint` | A4 | Third open register, R-25 (mgmt3-102), The Board, 10 December 2026 | Yes: `mgmt.undecided.complaint-withdrawn` is draft |
| `complaint-investigation/check-investigator-independence` | A3 and A4 | Contract guarantee 9; fourth open register, R-02; mgmt4-049; mgmt5-017 | No: decided. The point that no operation or event carries the engagement request moved to the file's `open_questions` (entry 2) |
| `governance-report-handling/check-report-route` | A4 | Fourth open register, R-02; complaint investigation contract, guarantee 9; mgmt4-049 | Yes: `mgmt.not-ready.governance-report-not-received` is draft |
| `aggregate-people-risk-reporting/approve-people-risk-report` | A4 | Risk & Compliance 7; Q-044; P-15; contract guarantees 8 and 9; mgmt4-048 | Yes: precondition 3 and guarantee 2 are *Proposed*, and one code is draft |
| `employment-agreements/record-agreement-acceptance` | A4 | Contract guarantee 7; mgmt4-045; mgmt5-031 | Yes: `mgmt.undecided.signing-authority-not-named` is draft |

The last two had no row in my findings. I applied A4 to them because each `open_note` names only settled points; if A4 is meant only for operations a findings row names, set both back to `open: true`.

## Other edits made (all from my findings rows)

- `bonus-payout.yaml`: the `open_note` of `record-bonus-allocations`, and `open_questions` entries 1 and 4, as the rows give.
- `complaint-investigation.yaml`: `open_questions` entries 1 and 2, as the rows give.
- `corrective-outcome-decisions.yaml`: the note of the third input of `record-corrective-outcome`, and `open_questions` entry 2, as the rows give.
- `employee-hr-enquiries.yaml`: the `open_note` of `hand-over-complaint`, first sentence, as the row gives.

No operation or event entry was removed or added. No `mode`, `provider`, `realization`, flag or `ai_agent` value was changed.
