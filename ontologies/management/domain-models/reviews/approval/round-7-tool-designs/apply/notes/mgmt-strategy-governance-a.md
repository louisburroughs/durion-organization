# Round 7 apply notes: mgmt-strategy-governance-a

Files changed: 23 of 24. Unchanged, because no row changes its text: `conflict-of-interest-rule-setting`. Operations: 101 (93 proposed, 8 decided). Events: 41 (9 proposed, 32 decided). One event entry was added (`corporate-restructuring-and-transactions`, consumes the counterparty financial findings); no operation was added or removed. No check could be run here: the YAML was read again after each edit, not validated.

Decided operations (8), read again under A6 strict: `above-limit-price-decision/approve-price-exception`, `above-limit-purchase-decision/approve-purchase-exception`, `business-model-development/record-approved-business-model`, `corporate-bonus-rule-setting/record-decided-bonus-rules`, `escalated-deadlock-resolution/record-steps-already-taken`, `escalated-deadlock-resolution/read-escalated-decision`, `executive-decision-list/read-list`, `internal-corporate-announcements/list-announcements`.

## Where this differs from the findings (please confirm)

- **`industry-and-analyst-relations/withdraw-briefing`: decided -> proposed (A6 strict).** Its input "The prepared briefing" is a row the contract marks *Proposed* in part ("A draft *Proposed:* prepared with AI help"). The findings held `propose-briefing` proposed on the same row and left this one decided; that was the narrow reading. Nothing in the file changed.
- **Four event entries: proposed -> decided (A5).** `management-decision-returned` and `board-answer-returned`, on `bss:catalog/contract/consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated` and on `tech:catalog/contract/consensus-decisions-escalation-to-governance-hiring-decisions-escalated`. In both contracts the only *Proposed* part of the row "The outcome of the escalation" is its personal-data cell ("*Proposed:* Open"). Findings rows 131 and 132 called them proposed in part, before A5 was settled.
- **Three operations: proposed -> decided** (section d).
- Two points on the decided operations that the record does not settle either way, left as the consented findings have them: the input "The review of the request" of the two approve operations is no row of their contracts' Inputs tables (their outputs are decided rows); and the output of `read-escalated-decision` joins three decided Inputs rows ("The escalated decision", "The steps already taken", "That consensus facilitation has been tried") and is not a row of the Outputs table. If the round reads "decided rows" as needing the same fact name, these three become proposed.

## A9

Four unattended operations had `on_behalf_of: not_applicable`. No exception under rule 9 of `bss:catalog/policy/runtime-access-to-a-published-ontology` is recorded for any of them, so each is now `required`:

- `brand-usage-rules/read-brand-usage-rules`
- `corporate-brand-stewardship/read-corporate-brand`
- `corporate-performance-measurement/record-measure-value`
- `corporate-performance-measurement/read-measures`

Every other unattended operation in the 24 files already had `required`.

## (a) Changes other files need

- **Assembled files** (`ontologies/management/tools/permissions.yaml`, `access-capabilities.yaml`, `lexicon.yaml`): regenerate. What changes in them: the new input fact "The changed profit participation rule" on `record-approved-business-model`; the personal-data flags below; the four `on_behalf_of` values; the new consumed event. Hand-written descriptions: no wrong one was found for these 24 files; they were not read in full (B38).
- **The five rows on `access-capabilities.yaml` in my worklist** (`mgmt:access/own-deadlock-handling`, `management-decision-record-keeping`, `team-decision-recording`, `team-hiring-within-procedures`, `team-risk-reporting`): none is in Strategy & Governance; they are Team Management's and `notes/mgmt-team-management-a.md` section (a) carries the exact text. Nothing to add.
- **`ontologies/management/tools/operations/due-diligence-support.yaml`** (Finance & Investor Relations' file, not edited), `open_questions` item 1, last clause: "and no Strategy operation consumes the two events yet." -> "and `corporate-restructuring-and-transactions/propose-corporate-transaction-plan` consumes the findings event; no Strategy operation consumes the answer event yet." Needs agreement from `mgmt-finance-investor-relations`.
- **Error vocabulary:** no code added, removed or retired. `mgmt.not-ready.business-model-revision-awaits-profit-rule-change` (accepted) is now cited by `record-approved-business-model`.
- **Glossary, graph, context map:** no change needed by these edits.

Personal-data flags changed (`false` -> `true`): `above-limit-contract-signature/decline-signature`, output "The record of the signature decision" (flags-mgmt-a:10; one record, one marking); and the five board-reporting rows (flags-mgmt-a:12 to 16; A8, conditional cell; B33, no objection in my consent file): `read-board-decision` (input "A matter for the board's approval", output to `open`), `propose-board-pack` (input "A matter for the board's approval", output "The assembled board pack, for approval"), `approve-board-pack` (input "The assembled board pack, for approval"), `issue-board-pack` (output "The board pack"), `record-board-decision` (input "What the board decided on the matter", output "The board's oversight and approvals, brought back" to `open` only, output "The board's decisions, for the corporate record"). The three outputs to Team budget, Capital planning and Procurement stay `false`.

## (b) Stale text in accepted contracts and policies (later work; not changed)

- `ontologies/management/knowledge-catalog/contracts/disclosure-policy.md`, the summary paragraph: "one answer from Governance's half of the disclosure gate ... It promises nothing for Compliance's half of the gate". Its own guarantee 7 gives one gate and one decision, with Compliance's check as an input (Strategy & Governance 10).
- `ontologies/management/knowledge-catalog/contracts/above-limit-price-decision.md`, Outputs, row "The answer to the request", personal-data cell: "Data Management & Security's review still to come". The round 7 flag review has been done; the cell stays *Proposed*.
- The Management disclosure-gate policy, open list ("a Product Team's own messages to its customers"): stale against Marketing & Analytics Enablement 9 (B21; my consent file).
- `ontologies/management/knowledge-catalog/contracts/new-investor-relations-to-strategy-due-diligence-findings-and-answers.md`: both event ids are still marked *Proposed* (draft names), so the new consumed entry is proposed on both sides until the mark is dropped.

## (c) Rows not applied, and why

- **Findings row 136** (add a consumes entry for `bss:event/escalation-to-management-team/matter-escalated`) and **row 139** (add a consumes entry for `bss:event/escalation-process-history/steps-already-taken`): not applied. B10 and my consent file: both stay open. Row 139 also needs agreement from `bss-coaching-advice`.
- **Findings row 33** (`above-limit-purchase-decision/propose-purchase-review` has no input for the Management Team's own above-limit purchase): open, no text given (contract open question 5).
- **Findings row 163, second part** (`counterparty-answer-released`), **row 164** (`members-available-for-forming-or-rebuilding`) and **row 165** (`product-results-reported`): open, no source names the consuming operation (B10). The first part of row 163 was applied.
- **Findings row 62** names `what_is_approved` and **row 113** names `when_not_to_use` in the source column but give text for `when_to_use` only; only that text was applied.
- **A3 was used only where it changes the result** (section d). Operations that stay proposed on another ground kept `open: true` and their note, though the open point of some is not their own: for example `code-of-conduct-stewardship/read-code`, `conflict-of-interest-rule-setting/read-rule` and `disclosure-policy/read-policy` ("who else may read"), each proposed under A2 or A6 on a contract row. Moving those points would change no mark.
- **`board-reporting/issue-shared-emergency-notice`** and **`escalated-deadlock-resolution/issue-stall-notice`** stay `open: true` and proposed: the form of the notice, and the name and caller of the stall notice, are each the operation's own point (my consent file put both for consent; A3 keeps them).
- **Rows from other reviewers, marks only, no file change:** `bss-legal:145` and `:168`, `tech-team-management:38` and `:39`, `mgmt-risk-compliance-b:68`.
- **Stale text left because no row gives the fix:**
  - `corporate-restructuring-and-transactions.yaml`, `open_questions` item 1 ("No event is defined: ...") now stands beside one consumed event.
  - `board-reporting.yaml`: the `open_note` of `read-board-decision` ("the candidate roles") and of `issue-shared-emergency-notice` ("candidate roles only"); the roles were accepted in round 4a.
  - `disclosure-policy.yaml`: the `open_note` of `record-check-outcome` ("The halves combine into one decision") and `open_questions` item 2 ("the shared gate") still use the two-halves wording; the meaning is not wrong.
  - `corporate-bonus-rule-setting.yaml`: removing the one stale line left `open_questions: []`.

Wording that is mine, because no row gives it (please confirm or replace): the note on the new input of `record-approved-business-model` ("When the revision needs a rule changed (Strategy & Governance 2).", from the contract's "Needed?" cell); the reworded `open_note` of `read-escalated-decision`; the two sentences "Moved from ... in approval round 7: ..." in `open_questions`; and the reason reworded under B35 in `above-limit-price-decision.yaml`, `open_questions` item 1 ("Data Management & Security's review of the flag is still to come" -> "No decision settles this flag; the round 7 review left it a proposal.").

## (d) `open: true` set to `false`

- `escalated-deadlock-resolution/read-escalated-decision` (A4): the note named only settled points. What an escalation holds is settled (The Board, P-35, 11 December 2026), and who sends it is settled (E-1: every team but the Management Team), which is why the input names no single subdomain.
- `executive-decision-list/read-list` (A3): the open point is a missing context-map row (contract open question 3), not the operation's own. It moved to the file's `open_questions`. The operation rests on precondition 2, guarantees 4 and 7 and the Outputs row "The executive decision list in force", all decided.
- `internal-corporate-announcements/list-announcements` (A3): the open point is who else may read (entry open question 6). It moved to the file's `open_questions`. The operation rests on guarantees 1 and 2 and two Outputs rows not marked *Proposed*; it cites no code.
