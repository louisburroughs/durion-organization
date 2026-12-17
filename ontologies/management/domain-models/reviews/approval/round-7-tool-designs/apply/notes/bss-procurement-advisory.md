# Round 7 apply notes: bss-procurement-advisory

Files edited: the nine tool designs of Procurement Advisory in `ontologies/business-support/tools/operations/`. No value of `mode`, `provider` or `realization` was changed, and no `status`, `steward`, `version`, `decision` or `proposed` field was written. I could run no check; each edited passage was read again.

Standing after the edits: 29 operations, 28 proposed and 1 decided (`renewal-and-exit-advice/issue-advice-not-ready-warning`); 13 event entries, 10 proposed and 3 decided (`pt:event/product-purchasing/budget-and-limit-guidance-request`, consumes; `bss:event/budget-and-limit-guidance/budget-and-limit-guidance`, emits; `bss:event/vendor-security-requirements/vendor-assessment-result-approved`, consumes).

One change from my findings, under the one reading: my findings marked `pt:event/product-purchasing/budget-and-limit-guidance-request` proposed "in one part only", for the *Proposed* personal-data cell of the Required row "The team's planned buying". Under A5 that cell alone does not make an event proposed, so the event is decided (the contract between domains, Required row "A request for the advice", names the event id and the consuming operation; pt4-052). Its flag was not changed (A8: a *Proposed* cell changes nothing).

A6 re-read: I left no operation decided on a narrow reading. The one decided operation uses only rows and terms that carry no *Proposed* part (Inputs "The notice date", Outputs "Advice-not-ready warning", preconditions 1 and 2, guarantees 2, 3 and 7, code `bss.not-ready.renewal-and-exit-advice-not-approved`).

A3: I moved no open point to `open_questions`. Every operation still `open: true` is also proposed for a draft code, a *Proposed* term or row, or an open point of its own.

A9: every operation with `ai_agent: unattended` in the nine files already has `on_behalf_of: required`. Nothing to fix.

B35: no line in the nine files says only that the flags are unreviewed. `quote-comparison.yaml`, `open_questions` item 7 ("marked as holding no personal data on an assumption that is to be reviewed (contract open question 6)") rests on an open contract question and was left as it is.

## (a) Changes other files need

1. **Error vocabulary** (`ontologies/business-support/knowledge-catalog/contracts/errors.md`, the row for `bss.undecided.requirements-definition-at-contract-drafting`): no tool design and no contract cites the code after this apply (it was removed from `purchase-requirements-definition/issue-purchase-requirements-drafts`; contract `purchase-requirements-definition`, open question 1, "Settled"). Status cell: `draft` -> `retired`. I found no other file under `ontologies/business-support/` that cites it; the other teams' files were not searched.
2. **Assembled files** (`permissions.yaml`, `access-capabilities.yaml`, `lexicon.yaml`): regenerate after the apply. The removed error code and the reworded `when_to_use` of `read-vendor-check-result` are the only changes of mine an assembled file could carry. No hand-written description of my nine capabilities was found wrong (B38); I read the `permissions.yaml` descriptions only for budget and limit guidance, purchase requirements definition, quote comparison and the not-ready warning, and did not read every description in `access-capabilities.yaml`. The record should say they were not read in full.
3. **Rows on the team's assembled files** in my worklist (from `bss-legal`, `bss-marketing-analytics-enablement`, `bss-service-management`, `bss-team-management-a`): none is in the Procurement Advisory domain. They are for those domains' notes; I note none.
4. **Graph, glossary, context map:** nothing needed from my edits.

## (b) Stale text met in accepted contracts or entries (later work; not changed)

1. Seven capability contracts still call the row "sourcing and vendor advice" one-way in their Inputs rows and open questions: `purchase-requirements-definition`, `quote-comparison`, `renewal-and-exit-advice` (Inputs row "Request for advice"; open question 3), `sourcing-options-advice`, `vendor-dependency-advice`, `vendor-performance-review-guidance`, `vendor-selection-guidance`. Both context maps show it two-way (contract `sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice`, "Context-map link realized"; pt4-052). Listed under B19 and B37.
2. Contract `vendor-security-requirements-guidance`, open question 4, still asks whether the row "vendor security requirements" also carries a signed-off result. Contract `security-policy-risk-to-vendor-management-vendor-security-requirements` now carries it (Exposed row "The signed-off check result, read-only"; C-27; bss3-024). Listed under B37.
3. Contract `sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice`, Required row "The team's planned buying": the personal-data cell is *Proposed* (open question 4). No change; the flag stays a proposal.

## (c) Rows not applied, and why

1. **`vendor-dependency-advice.yaml`, `open_questions`** (my findings, guarantee 9): open. Guarantee 9 (supplier-risk guidance and a checklist on a team's request) is decided and no operation or event gives it. Whether it is a new operation or part of the advice operations is not in the record, so no text was added.
2. **`purchase-requirements-definition.yaml`, scope** (my findings): the comment block was changed as the row gives. Which journey and stage the design is now scoped to stays open; I added none.
3. **Worklist row `pt-finance:59`** (`bss:event/vendor-security-requirements/vendor-assessment-result-approved`, `fact`: "(passed, not passed)" -> "(passed, not passed or not yet done)"): not applied to my file. The consumes entry in `vendor-security-requirements-guidance.yaml` does not hold the old text; its fact reads "That a vendor assessment result has been signed off in Security policy & risk; read-only here, to be explained, never changed". The row's text belongs to another file's entry.
4. **Worklist rows on `mgmt:event/shared-vendor-contract-ownership/shared-vendor-listed`** (`mgmt-shared-operations-a:115`, `mgmt-shared-operations-b:49`, `pt-finance:75`; B20): no file change on my side. The consumes entry in `sourcing-options-advice.yaml` is marked proposed; the new consumes entries are the Product Team's. No contract between domains is written for the row from Procurement to Sourcing & purchasing advice; that stays open.
5. **Worklist kind 1 rows** (`pt-finance:58`, `:73`, `:101`, `:112`; `bss-data-management-security-b:92`): no file change; each event is in the marks file as proposed.
6. **B1** (`expense-advice/hand-over-team-budget` and `team-budget-for-sourcing`): the edit is in `expense-advice.yaml`, not one of my files. No Procurement Advisory tool design consumed the event, so nothing was removed on my side.
7. **B19:** which contract should carry vendor advice stays open. The five vendor advice events are proposed; no text was changed in their entries.
8. **`realization_note` of the nine files:** each names a kind of platform, not a product; no row gives new text and none was changed (B15).

## (d) `open: true` set to `false`

1. `bss:operation/renewal-and-exit-advice/issue-advice-not-ready-warning` (A4). The note named only settled points: the deterministic part with review after sending (second open register bss2-052), and the timing (P-06, third open register bss3-054; fourth open register bss4-040; contract guarantee 7 and open question 11, "Settled"). The last sentence of the note, "Open only as the capability's other operations are.", was removed; the rest of the note stays and cites those decisions.

## Edits made, by file

- `budget-and-limit-guidance.yaml`: scope comment "stage 3" -> "stage 4"; `open_note` of propose (open question 3, who gives the guidance is settled, round 4b); `open_note` of approve ("entry open question 11" -> "10"); `open_questions` item 1 (the event id and the two-way row). In item 1 the quoted words "A request for the advice" are written with single quote marks, to keep the line valid inside its double quotes.
- `purchase-requirements-definition.yaml`: scope comment; the code `bss.undecided.requirements-definition-at-contract-drafting` removed from `errors`; `open_note` of issue; `open_questions` item 1.
- `quote-comparison.yaml`: `open_questions` items 1, 4 and 6.
- `renewal-and-exit-advice.yaml`: `open` and `open_note` of the not-ready warning; `open_questions` item 1.
- `sourcing-options-advice.yaml`: `open_questions` item 1.
- `vendor-dependency-advice.yaml`: `open_note` of propose (open question 1 is settled, round 3); `open_questions` item 1.
- `vendor-performance-review-guidance.yaml`: `open_questions` item 1.
- `vendor-security-requirements-guidance.yaml`: `when_to_use` of `read-vendor-check-result` (a subdomain no longer acts); last sentence of its `open_note` removed.
- `vendor-selection-guidance.yaml`: note of the input "Compared quotes"; `open_questions` item 1.
