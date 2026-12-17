# Round 7 apply notes: mgmt-risk-compliance-a

Files edited: 13 of 14 (`control-remediation-follow-up.yaml` needed no change). No check was run. Paths: operations files are `ontologies/management/tools/operations/<slug>.yaml`; contracts are `ontologies/management/knowledge-catalog/contracts/<slug>.md`.

Result: 67 operations (63 proposed, 4 decided), 31 events (12 proposed, 19 decided). Two operations were removed (B4) and one consumes entry was added (B5).

Decided operations: `controller-fraud-outside-investigation/hand-over-investigation-findings`, `escalated-chargeback-takeover/read-taken-over-claim`, `emergency-declaration-and-coordination/read-declared-emergency`, `enterprise-risk-register/record-team-report-overdue`. The last two are decided by A3: their only open point was not their own and moved to the file's `open_questions` (part d). The findings file listed both as proposed; the reading changes that. If either should stay proposed, it needs a row in the marks file.

## (a) Changes other files need

1. **Assembled files, Management** (`ontologies/management/tools/permissions.yaml`, `access-capabilities.yaml`): reassemble. Two permissions go with their operations: `mgmt:permission/escalated-chargeback-takeover/approve-takeover` and `mgmt:permission/health-and-safety-obligation-tracking/approve-health-and-safety-content`. I did not read the hand-written descriptions of the access bundles that held them; a description that speaks of accepting a takeover, or of approving health and safety content, needs that part removed. No exact text is given here because the descriptions were not read.
2. **Assembled descriptions, worklist rows** (`mgmt-team-management-b` lines 46, 60, 61, 70 and 81): none is in the Risk & Compliance domain. They are Team Management's bundles and are left to `mgmt-team-management`. Line 81 (`mgmt:access/team-risk-reporting`) does not misstate Enterprise risk: the insight comes back on the team-report row.
3. **Role label in generated text:** the prose of four files now says "Disputes and claims lead" where it said "Disputes and claims coordinator" (the role id `mgmt:role/disputes-and-claims-coordinator` is unchanged). A generated or hand-written description that copies an operation's purpose follows on reassembly: `defence-direction/hand-over-case-direction` and `insurance-programme-management/record-insurer-answer`.
4. **Error vocabulary** (`ontologies/management/knowledge-catalog/contracts/errors.md`): nothing to change now. After the removals, check whether `mgmt.undecided.filing-signatory-not-named` is still cited by a tool design; I did not search the other files. `mgmt.undecided.corporate-emergency-review-not-assigned` is still cited by `continuity-plan-exercising/record-findings` (part c, row 1).
5. **Other side of three events I mark proposed.** I mark these proposed because the row of the contract between domains is *Proposed* in part, beyond its personal-data cell (A7 with A5). The worklist carries no row from the emitting side, so the two sides may differ unless the emitting side's marks say the same:
   - `pt:event/customer-data-loss-handling/report-of-actions-taken` (`pt-product-development`; `ontologies/product-team/knowledge-catalog/contracts/sre-to-enterprise-risk-report-of-actions-after-customer-data-loss.md`, Exposed, "*Proposed:* Open: what else it contains").
   - `tech:event/technical-risk-reporting/technical-risk-reported` (`tech-architecture-standards`; `ontologies/technical/knowledge-catalog/contracts/architecture-decision-practice-adrs-to-enterprise-risk-technical-risk.md`, Exposed, "*Proposed:* Open: how a risk is described and rated").
   - `mgmt:event/aggregate-people-risk-reporting/aggregate-people-risk-reported` (`mgmt-human-resources`; `organizational-well-being-to-enterprise-risk-aggregate-people-risk.md`, Exposed, "*Proposed:* Open: which signals it must contain" and "how often").
6. **B2** (`finance-system-configuration.yaml`, `mgmt-finance-investor-relations`): the consumes entry for `records-to-preserve-named` is theirs to remove. My file's `open_questions` still says that entry "no longer applies to this branch"; once it is removed that clause is history, not a fault.
7. **B5, other side:** the new consumes entry in `enterprise-risk-register.yaml` uses the fact wording of my findings row, which needs agreement from `pt-management`: "The Product Team's agreed risk report for the quarter, or 'no risk', in the team's own terms; key-person risk in aggregate only".
8. No glossary, graph or context-map change is needed by these edits.

## (b) Stale text met in accepted contracts and entries (later work; not changed)

1. `enterprise-risk-to-pt-project-management-team-risk-report.md`, Open questions, item 1: "Until it is named, `enterprise-risk-register.yaml` does not list it among the consumed events." The file now lists `pt:event/team-risk-reporting/team-risk-report-handed-over` (B5); the id is still a Proposal there.
2. `continuity-plan-exercising.md`, Error behaviour: the row for `mgmt.undecided.corporate-emergency-review-not-assigned` still stands, though open question 1 is marked decided (second open register, mgmt2-042).
3. `control-testing.md`, guarantee 7 ("recorded as control status without rework or approval here") against the approval block the mode puts on `record-auditor-test-result`.
4. `government-inquiry-response.md`, Inputs, "The need for a legal hold" (personal data: no) against `tax-statutory-filings-to-compliance-the-need-for-a-legal-hold.md`, whose personal-data cell for the same fact is *Proposed*.
5. `emergency-declaration-and-coordination.md`, Error behaviour: the row for `mgmt.undecided.personal-data-in-emergency-record` cites "entry, open question 8", while the tool design's notes cite contract open question 7 for the same point. I did not read the contract's open-question list, so which number is right is not established.
6. `insurance-programme-management.md`: its open questions were renumbered in round 6; the tool design's numbers were corrected from my findings row. `record-insurer-answer` still cites "contract open question 1" for the consent terms and `open_questions` item 6 cites the same number; the row gave no fix for those two, and I did not re-read the list.

## (c) Rows not applied, and why

1. `continuity-plan-exercising/record-findings`, kind 2 (remove `mgmt.undecided.corporate-emergency-review-not-assigned`): open in the row. The contract's error table still carries the code, so it stays cited.
2. `control-testing/record-auditor-test-result`, kind 2 (approval block against guarantee 7): open in the row. It follows the mode, which this round does not approve.
3. `emergency-declaration-and-coordination` (file), kind 3: no event tells Business Support's Consensus decisions & escalation that its referral was declared. Open (B25); no text.
4. `mgmt:event/tax-assessment-handling/need-for-a-legal-hold`, kind 2 (event `personal_data: true`, operation input `false`): open in the row, and A8 does not settle it. The input follows a decided contract cell ("no"); the event rests on a cell the contract between domains marks *Proposed*, where A8 says change nothing. Aligning both to `true` would contradict the decided cell. Left as it is, for later work.
5. Kind 4 row on six files (a subdomain acts): the row gives no text because the accepted contracts use the same wording. Nothing changed, except the one sentence the separate row on `record-emergency-closure` gives.
6. Worklist rows `bss-data-management-security-b:52`, `pt-management-a:62` and `tech-team-management:34` (the three emergency referral events proposed because the personal-data cell is *Proposed*): not marked. Under A5 a row whose only *Proposed* part is its personal-data cell does not make an event proposed, and the consent outcome says so for these events on both sides. The flags stay `true` (A8: a bare Open cell, change nothing).
7. `controller-fraud-outside-investigation/issue-investigator-instruction`, output note: the row offers "remove the sentence, or name the consumer: open". The sentence was removed. The consuming operation's id is still not named in my file; it is `bss-data-management-security`'s to state.
8. B15: no row gives text for a realization note in my files, so none was reworded. `defence-direction.yaml` says outside counsel is "instructed through Business Support Legal or as the recorded decisions on who instructs counsel say"; whether that needs the same rewording as the four Finance notes is open (conflict 26).
9. B35 in `enterprise-risk-register.yaml`, `realization_note`: "Data Management & Security reviews the personal-data flags before any product is chosen" is a condition on a later choice, not a statement that the flags are unreviewed. Left.

## (d) `open: true` set to `false`

Under A4 (the note names only settled points; the note already cites the decision, so its text is unchanged):

| Operation | Decision the note cites | After the edit |
|---|---|---|
| `controller-fraud-outside-investigation/hand-over-investigation-findings` | The Board's confirmation of 10 December 2026, point 20 | decided |
| `control-testing/record-auditor-test-result` | steward survey Risk & Compliance 8 and 9; Strategy & Governance 8; confirmations of 10 December 2026, point 16 | proposed (draft code) |
| `dispute-settlement-and-resolution/request-service-credit-decision` | open register mgmt-041; steward survey Risk & Compliance 13 | proposed (draft code) |
| `emergency-declaration-and-coordination/record-joined-referral` | open register mgmt-041; steward survey Risk & Compliance 2 | proposed (draft code) |
| `emergency-declaration-and-coordination/record-emergency-closure` | open register mgmt-041 and mgmt-047; steward survey Risk & Compliance 1; R-15; mgmt2-042 | proposed (draft code) |
| `government-inquiry-response/request-legal-hold-release` | open register mgmt-041; steward survey Risk & Compliance 10; Data Management & Security 13 | proposed (*Proposed* input row) |
| `government-inquiry-response/request-inquiry-counsel` | open register mgmt-041; steward survey Risk & Compliance 14 | proposed (*Proposed* input row) |

Under A3 (the open point is not the operation's own; it moved to the file's `open_questions`, marked "moved from ... in approval round 7"):

| Operation | Point moved | After the edit |
|---|---|---|
| `emergency-declaration-and-coordination/read-declared-emergency` | who else may read an emergency record | decided |
| `enterprise-risk-register/record-team-report-overdue` | whether the reminder is a cross-domain event on each team's row | decided (guarantees 9 and 13; P-32) |
| `controller-fraud-outside-investigation/read-investigation` | which person reads in each subdomain (a role question) | proposed (precondition 4) |
| `corporate-continuity-planning/read-continuity-plan` | whether other domains and teams may read the plan | proposed (precondition 3, guarantees 1 and 2) |
| `dispute-settlement-and-resolution/read-dispute-outcome` | who else may read an outcome | proposed (draft code) |
| `government-inquiry-response/read-inquiry` | which roles may read an inquiry's record | proposed (*Proposed* output row) |

Not moved, though a reader question is part of the note: `defence-direction/read-case` (how privilege is kept is the read's own point) and `enterprise-risk-register/read-risk-register` (the summary's content and frequency are its own point). `fraud-prevention-strategy/read-fraud-prevention-strategy` has no `open` field at all; none was added.

## Other points

- **A6 re-read.** The two operations my review left decided were read again under the strict reading. `hand-over-investigation-findings`: precondition 3, guarantees 4, 5, 8, 9 and 11 and every input and output row are decided, with no *Proposed* part. `read-taken-over-claim`: precondition 3, guarantees 1 and 2, the output row and the code are decided. Its input "The wish to read the taken-over claim" is not a row of the contract's Inputs table at all (so nothing marks it *Proposed*); the same is true of the inputs of `read-declared-emergency` and `record-team-report-overdue`. If an input with no contract row makes an operation proposed, all three move to the marks file.
- **A2, one addition to the findings.** `enterprise-risk-register/read-risk-register` cites `mgmt.not-found.risk-not-in-register`, an accepted code on an error row the contract marks *Proposed*; the note in the marks file names it.
- **A9.** Every unattended operation in these files already has `on_behalf_of: required`. Nothing to fix.
- **A8.** One flag changed: `control-testing/propose-control-test-result`, input "Evidence of the control's working", `true` to `false` (B34).
- **B4.** `escalated-chargeback-takeover/approve-takeover` and `health-and-safety-obligation-tracking/approve-health-and-safety-content` are removed. Neither had an event entry. The one mention in a file note (`escalated-chargeback-takeover.yaml`, `open_questions` item 2) was cut.
- **B25.** "for an incident in its own tooling" is removed from the Technical referral's fact.
- **Layout.** One folded text gained a line (`government-inquiry-response/request-legal-hold`, `when_not_to_use`); six files gained one `open_questions` item each for a moved point (`controller-fraud-outside-investigation`, `corporate-continuity-planning`, `dispute-settlement-and-resolution`, `emergency-declaration-and-coordination`, `enterprise-risk-register`, `government-inquiry-response`).
