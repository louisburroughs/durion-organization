# Round 7 apply notes: pt-management-b

Files changed: 8 of 13 (`team-decision-record`, `team-rebuild-cooperation`, `team-risk-reporting`, `tmlu-negotiation`, `tmlu-record-keeping`, `tmlu-review`, `trade-off-reporting`, `work-planning`). Not changed: `new-member-onboarding`, `progress-tracking`, `responsibility-allocation`, `team-process-improvement`, `technical-team-member-selection`.

After the edits: 55 operations, 48 proposed and 7 decided; 14 events, 3 proposed and 11 decided.

Decided operations: team-process-improvement `list-process-changes`, `record-agreed-process-change`, `hand-over-agreed-change-for-sharing`; team-risk-reporting `propose-team-risk-report`, `approve-team-risk-report`, `read-team-risk-report`, `record-risk-insight`.

## What changed against the findings, under the one reading

- **A5.** Three events my findings held proposed are now decided: `pt:event/bonus-structure-design/bonus-structure-agreed` (tmlu-negotiation), `pt:event/work-planning/planned-work` and `pt:event/roadmap-item-handoff/roadmap-items-handed-off` (work-planning). In each contract between domains the only *Proposed* part of the row is its personal-data cell. The three `personal_data: false` values stay proposals (bare Open or *Proposed* cell: nothing changed, A8).
- **A7 and B8.** `pt:event/tmlu-negotiation/facilitation-requested` is proposed (consent file, part 1). `facilitation-ended` is proposed. `team-risk-report-handed-over` is proposed (B5).
- **A6.** I read strictly in the review. I read the seven decided operations again against their contracts' terms and rows: none cites a term or uses a row marked *Proposed* in whole or in part. The key-person input of `propose-team-risk-report` has an Open personal-data cell only (A5); its flag stays `true`.
- **A3.** `team-risk-reporting/read-team-risk-report`: the open point was who else may read (whether the Enterprise risk officer reads the report directly). It is not the operation's own. I moved it to the file's `open_questions`, set `open: false` and emptied the `open_note`. Precondition 3, guarantees 1 and 7 and both codes are decided, so the operation is decided. The caller `mgmt:role/enterprise-risk-officer` stays in the callers as a proposal with the mode; no decision names it. If the coordinator reads this point as the operation's own, set it back to `open: true` and add it to the marks.
- **A3, not applied elsewhere.** Every other `open: true` operation either has another cause (a *Proposed* term, a draft code, a *Proposed* row) or its open point is a question of its own contract about what the operation itself does. `team-rebuild-cooperation/hand-over-formed-member` names two points: the missing contract between domains (not its own) and a person chosen who does not join (contract open question 7, held as its own). I left it `open: true` with both points in the note.
- **A9.** Every unattended operation in the 13 files already has `on_behalf_of: required`. Nothing to fix.
- **B31.** `tmlu-review/propose-commitment-comparison` stays proposed and `open: true`; its `open_note` now ends: "How far the rule that no AI agent reads the content of a TMLU reaches (C-04; K-09) is open (approval round 7, 16 December 2026)." No value changed. The point my consent file left for the apply: `pt.declined.outside-tmlu-review` is cited by `propose-commitment-comparison` and `record-review-result`.
- **B33.** No row on my files. The new-member-onboarding row is the Management Team's file.
- **B34.** Both kind 5 fixes applied (`tmlu-negotiation/request-facilitation` and `tmlu-review/request-review-facilitation`, the team's request input: `personal_data: false` -> `true`).
- **B35.** Four lines reworded (below).

## (a) Changes other files need

1. `ontologies/product-team/tools/permissions.yaml` (hand-written descriptions; rows of `findings/pt-management-a.md`, lines 70 to 72, in my domain; part a may list them too):
   - `pt:permission/member-selection-and-hiring/check-selection-readiness`: `See whether the team has agreed it needs a new member and whether a vacancy is open, before selection starts.` -> `See whether a vacancy the team agreed by consensus to open is open, before selection starts.`
   - `pt:permission/member-selection-and-hiring/request-partner-search`: `description: TODO` -> `description: Ask Business Support to find recruiting partners that fit a hiring need; it chooses no partner and buys nothing.`, then `described: true`.
   - `pt:permission/member-selection-and-hiring/request-partner-engagement-help`: `description: TODO` -> `description: Ask Business Support for help engaging the recruiting partner the team chose by consensus; it signs nothing and commits no spending.`, then `described: true`.
   - I found no wrong description for the 13 files of this part. I did not read the descriptions in full (B38).
2. `ontologies/product-team/tools/permissions.yaml` and `access-capabilities.yaml` (assembled): reassemble after this apply. Two input facts changed from `personal_data: false` to `true`; both operations already carried a `true` fact, so no permission should change its personal-data mark.
3. `ontologies/management/knowledge-catalog/contracts/enterprise-risk-to-pt-project-management-team-risk-report.md`, Proposals: "*Proposal (`mgmt-risk-compliance`), needs agreement from `pt-management`:* the report travels as `pt:event/team-risk-reporting/team-risk-report-handed-over` ...". `pt-management` agrees the id (consent file, B5). The event becomes decided when the contract's next version drops the mark. No new text is given here; it is the Management contract's steward's to write.
4. `ontologies/business-support/knowledge-catalog/contracts/tmlu-facilitation-to-responsibilities-tmlus-tmlu-negotiation-reviews.md`, open question 6: the id `pt:event/tmlu-negotiation/facilitation-requested` waits for Business Support's confirmation and its consumes entry. `pt-management` agrees the id as its side emits it (consent file, B8). No text given.
5. No change is needed to the error vocabulary, a glossary, a graph or a context map from this part.

## (b) Stale text in accepted contracts and entries (later work; not changed)

- `ontologies/product-team/knowledge-catalog/contracts/tmlu-record-keeping.md`, open question 1: still calls the event id of the original's hand-over "a Proposed id". The id is agreed (fifth open register, pt5-029).
- `ontologies/product-team/knowledge-catalog/contracts/team-risk-reporting.md`, the paragraph under Error behaviour: "retiring the code is the Product Team steward's" for `pt.undecided.team-risk-reporting-cycle-not-defined`. Whether the code has since been retired was not checked in this round.
- `ontologies/product-team/knowledge-catalog/contracts/team-risk-reporting.md`, Links: calls the event id "proposed ... adopted in the tool design", while Outputs row 2 names the id with no mark and the Management contract still marks it a Proposal. The three places should say the same thing once the mark is dropped.

## (c) Rows not applied, and why

- All kind 1 rows of `findings/pt-management-b.md` and `bss-coaching-advice:66`: they change no file; they are in the marks. Exceptions under the one reading are listed above (three events decided by A5; `read-team-risk-report` decided by A3).
- `bss-team-management-a:85` (technical-team-member-selection): it asks for no change to my file ("Nothing in the home file misstates our side"). It is about Business Support's own files. Carried as open.
- Worklist rows `pt-go-to-market-b:100` to `103`: not in my domain (Go-to-Market). Not noted further.
- Worklist rows `pt-management-a:70` to `72`: the assembled file is not edited; the exact fixes are in (a).
- `team-risk-reporting.yaml`: the `open_note` of `hand-over-team-risk-report` and `open_questions` item 1 still say Enterprise risk "adds" its consumes entry. B5 adds that entry in this round, on the Management side. No row gives a new text, so I left both.
- `tmlu-negotiation.yaml`: the comment above `facilitation-requested` and `open_questions` item 1 still say Business Support "is to confirm the id and consume it". That is still true (B8), so nothing changed.
- `tmlu-review.yaml`, `open_questions` item 1 ("the row 'coaching' has no cross-domain contract"): not checked against the Business Support catalog in this round; left.
- B35 on mixed lines: where a line held more than the statement that the flags are unreviewed, I replaced only that statement and kept the rest:
  - `team-risk-reporting.yaml`, last `open_questions` item: "No review of the personal-data flags by Data Management & Security has been done; the key-person input is flagged true. Data Management & Security reviews it before any product is chosen (pt-038)." -> the B35 sentence, then "The key-person input is flagged true. Data Management & Security reviews it before any product is chosen (pt-038)."
  - `tmlu-record-keeping.yaml`, last `open_questions` item: "TMLU records are personal data held in the team; no review ... has been done." -> "TMLU records are personal data held in the team." then the B35 sentence.
  - `trade-off-reporting.yaml`, last `open_questions` item (it waits on an open cell): "No review by Data Management & Security has been done." -> "No decision settles this flag; the round 7 review left it a proposal."
  - `work-planning.yaml`, last `open_questions` item (the contract cell is *Proposed*): "; no review by Data Management & Security has been done." -> ". No decision settles this flag; the round 7 review left it a proposal."
  - `team-risk-reporting.yaml`, `realization_note`: "Data Management and Security reviews the personal-data flags" is a condition kept from open register pt-038, not a statement that the flags are unreviewed. Left.

## (d) Each `open: true` set to `false`

| Operation | Reading | Decision it cites | Decided or proposed after |
|---|---|---|---|
| team-risk-reporting/propose-team-risk-report | A4 (findings row 39) | P-22, P-32, P-40; pt5-022 (the note already cites them) | decided |
| team-risk-reporting/record-risk-insight | A4 (findings row 43) | pt5-066, mgmt5-035, mgmt5-081; mgmt4-041 (the note already cites them) | decided |
| team-risk-reporting/read-team-risk-report | A3 | none: the point (whether the Enterprise risk officer reads the report directly) moved to the file's `open_questions` | decided |
| tmlu-record-keeping/hand-over-tmlu-original | A4 | Q-033, Q-036, C-01, P-44, R-41, pt3-013, mgmt3-015; pt4-029 and pt5-029 for the event id (all in the note) | proposed: guarantee 2 is *Proposed* in part (A6) |

`hand-over-tmlu-original` was not a row of my findings. After the findings' own fix to its note (the event id is agreed), the note names only settled points, so A4 applies.

## Other edits made, from the findings (exact texts are in the findings rows)

- `team-decision-record.yaml`: `propose-decision-entry`, `open_note` (row 24).
- `team-rebuild-cooperation.yaml`: seven texts (rows 30, 32, 34, 36, 37).
- `tmlu-negotiation.yaml`: three texts on the member as a party (row 51).
- `tmlu-record-keeping.yaml`: one input note (row 55), one `open_note` (row 56), three texts on the agreed event id (row 62). The comment above the event keeps its first sentence and is reflowed to two lines.
- `tmlu-review.yaml`: three texts on the member as a party (row 68).
