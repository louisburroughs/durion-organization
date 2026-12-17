# Round 7 apply notes: mgmt-shared-operations-a

Files changed: 10 of 14 (`ai-agent-standards-approval`, `backup-and-recovery-requirements-approval`, `break-glass-access-custody`, `company-software-administration`, `corporate-purchasing`, `corporate-vendor-management`, `device-provisioning-and-lifecycle`, `joiner-and-leaver-setup`, `mandatory-cross-team-change-coordination`, `product-ontology-guideline-approval`). Not changed: `certification-and-external-audits`, `equipment-disposal`, `regulatory-requirements-translation`, `renewal-and-licence-tracking` (kind 1 rows only).

After the edits: 71 operations, 66 proposed and 5 decided; 15 event entries, 5 proposed and 10 decided. Nothing was checked by script; each edited passage was read again.

Short names: "SO n" is `ontologies/management/domain-models/decisions-steward-survey.md`, Shared Operations n. "Findings" is `findings/mgmt-shared-operations-a.md`.

## Changes from the findings' counts (the one reading, A6 and A7)

The findings gave 65 proposed operations and 2 proposed events. Read again under A6 (strict) and A7:

- `device-provisioning-and-lifecycle/request-device-purchase` is now **proposed**. It uses the input row "The request for a device for a new employee", which the contract marks *Proposed* in part ("which facts about the person it carries"). I had read it narrowly.
- Three event entries are now **proposed**, because the contract between domains carries the fact in a row *Proposed* in part: `tech:event/ai-agent-standards-proposal/ai-agent-requirements-proposed` and `tech:event/backup-and-recovery-requirements-proposal/backup-and-recovery-requirements-proposed` (what the requirements hold is open; worklist rows `tech-architecture-standards-a:31` and `:43`), and `mgmt:event/corporate-purchasing/purchase-passed-for-payment` (what else it must carry is open; worklist row `mgmt-finance-investor-relations-b:132`). The other side should mark the same three.
- `mgmt:event/corporate-vendor-management/contract-facts-handed-over` stays **decided** under A5: the only *Proposed* part of its row is the personal-data cell.
- `renewal-and-licence-tracking/check-licence-availability` was read again and stays decided: its input row, output row, precondition 1, guarantee 1 and both codes are decided.

## (a) Changes other files need

- **Assembled files** (`permissions.yaml`, `access-capabilities.yaml`, `lexicon.yaml`): no hand-written description of this part's bundles was found wrong. The regeneration should pick up: `joiner-and-leaver-setup/record-leaver-account-closure` now cites guarantees 6, 11 and 12; `product-ontology-guideline-approval/approve-guideline` now lists `mgmt.not-ready.cto-agreement-not-given`; `company-software-administration/record-software-setup`, input "The approval of the set-up", is now `required: conditional`.
- **The five rows on the Management assembled file in the worklist** (`mgmt:access/own-deadlock-handling`, `management-decision-record-keeping`, `team-decision-recording`, `team-hiring-within-procedures`, `team-risk-reporting`) are Team Management's bundles, not Shared Operations'. I hold no fix for them; they are for `mgmt-team-management`.
- **Error vocabulary** (`ontologies/management/knowledge-catalog/contracts/errors.md`): no change needed by my edits. Checked: `mgmt.not-ready.cto-agreement-not-given` is accepted and names `mgmt:catalog/contract/product-ontology-guideline-approval`; `mgmt.not-ready.vendor-exit-not-decided` is accepted and names `mgmt:catalog/contract/corporate-vendor-management`; `mgmt.not-ready.licence-not-bought`, `mgmt.not-ready.legal-hold-check-not-cleared`, `mgmt.not-ready.device-return-period-not-passed`, `mgmt.not-ready.receipt-not-confirmed`, `mgmt.not-ready.vendor-escalation-not-decided` and `mgmt.not-ready.emergency-access-custodian-not-named` are accepted.
- **Glossary, graph, context map:** none.

## (b) Stale text met in accepted contracts and entries (later work; not changed)

- `ontologies/management/knowledge-catalog/contracts/product-ontology-guideline-approval.md`, Error behaviour, row `mgmt.undecided.guideline-proposal-route`: the row itself says the code is "to be reworded or retired", since the route is decided (Architecture & Standards 4). No replacement is recorded.
- `ontologies/management/knowledge-catalog/contracts/joiner-and-leaver-setup.md`, guarantee 4: "only payroll, finance or billing access needs an approval, and it is granted in Identity & access management (Shared Operations 13)". The Board's R-16 and K-08 say the owning function's role approves and Identity & access management checks and grants as a separate step. The sentence can be read either way; it should name the approver.
- `ontologies/management/knowledge-catalog/contracts/renewal-and-licence-tracking.md`, Outputs, row "The licence need shown for purchase" ("*Proposed:* Open: who states the need to purchasing") against `joiner-and-leaver-setup.md`, Outputs, row "The need for a purchase of a missing licence" (decided, SO 13), which already sends the need to Corporate purchasing from the joiner setup. The open point may be settled; no decision says so in words.
- Flag review, `findings/flags-mgmt-b.md` lines 19 and 20 (A8, a decided "no" a neighbouring contract contradicts: no change): "That the legal hold check has cleared" is "no" in the device and joiner contracts and "yes where it names the person" in the equipment disposal contract; "Access nobody else holds" and "A sole-held account for custody" are "no" in the joiner contract though each is tied to one leaver.

## (c) Rows not applied, or applied in part, and why

- Findings, `product-ontology-guideline-approval/check-guideline-proposal` and `decline-guideline`, code `mgmt.undecided.guideline-proposal-route`: the row says "open"; no replacement is in the record. The code stays listed and both operations stay proposed.
- Findings, `joiner-and-leaver-setup/request-missing-licence`: `open` set to `false` and the note replaced as given. Whether the operation should now list `mgmt.not-ready.licence-not-bought` is "open" in the row; not added.
- Findings, `joiner-and-leaver-setup`, `open_questions`, second item: reworded as given. Whether the joiner signal now has a context-map row was not checked in the review and is not in the row's text, so the input note of `record-joiner-signal` ("no context-map row carries it") and its `open_note` are unchanged.
- Findings, `mandatory-cross-team-change-coordination`, `open_questions`, third item: reworded as given. Whether to add an operation for a team's request for a later date is "open"; none added.
- Findings, `renewal-and-licence-tracking/record-licence-need`: the row is a note for consent with no text; unchanged (see (b)).
- Findings, `corporate-vendor-management/record-vendor-exit`: the sentence was removed as given. The row's open check is now done: the code's row in `errors.md` names this contract.
- Findings, `product-ontology-guideline-approval/approve-guideline`: the code was added, its condition checked (accepted, and its row names this contract).
- Worklist rows on the other side of five events (`tech-architecture-standards-a:31` and `:43`, `tech-team-management:75`, `mgmt-finance-investor-relations-b:132`, `pt-management-a:63`): kind 1, no text to change; all five are in the marks file.
- B15: the realization notes of `certification-and-external-audits` and `regulatory-requirements-translation` say the outside service is "instructed through Business Support Legal". B15 names the four Finance notes, and no row gives text for these two, so they are unchanged. Open, for later work.
- B35: none of the 14 files has a line saying the flags are unreviewed or waiting for Data Management & Security; nothing to replace.
- A9: every unattended operation in the 14 files already has `on_behalf_of: required`; no fix.
- A3: no open point was moved to `open_questions` beyond the four operations below. The other operations with `open: true` also cite a draft code, a *Proposed* term or row, or a code on a *Proposed* error row, so they stay proposed whatever is moved. In particular `record-readiness-notice`, `record-what-gives-way`, `record-team-progress`, `record-method-and-tooling` and `read-change-progress` cite `mgmt.not-found.mandatory-change-not-found`, an accepted code whose error row the contract marks *Proposed* (A2).
- Layout: in `company-software-administration/record-software-setup` the new `when_to_use` text is wrapped over three lines inside the same folded block; nothing else moved.

## (d) `open: true` set to `false`

| Operation | Decision it cites |
|---|---|
| `mgmt:operation/device-provisioning-and-lifecycle/record-device-recovery` | The Board, C-20 (10 December 2026), and SO 14; contract precondition 4, guarantees 6 and 7. |
| `mgmt:operation/device-provisioning-and-lifecycle/record-device-not-returned` | The Board, C-20 (10 December 2026) and P-45 (third open register); contract preconditions 4 and 5, guarantees 7 and 8. That a person, never an AI agent, records it is named by no decision and stays a proposal with the mode. |
| `mgmt:operation/joiner-and-leaver-setup/request-missing-licence` | SO 13; contract precondition 1 and guarantee 5. |
| `mgmt:operation/joiner-and-leaver-setup/record-leaver-account-closure` | The Board, C-23 (10 December 2026); SO 14 and 15; conflict 25; contract guarantees 6, 11 and 12. Its approval block is decided: guarantee 12 names the approver. Its `open_note` was left as it stood, since it already cites C-23 and SO 15. |

The fifth decided operation, `mgmt:operation/renewal-and-licence-tracking/check-licence-availability`, was already `open: false`.
