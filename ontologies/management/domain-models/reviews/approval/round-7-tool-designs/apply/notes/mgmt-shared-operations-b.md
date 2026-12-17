# Round 7 apply notes: mgmt-shared-operations-b

Files edited: 12 of 14 (`service-standards-alignment.yaml` and `sourcing-strategy-and-spend-overview.yaml` needed no change). After the edits: 73 operations, 65 proposed and 8 decided; 23 event entries, 11 proposed and 12 decided. Paths below are under `ontologies/management/` unless a team is named.

The 8 decided operations: service-agreement-management `read-agreement-in-force`, `record-service-agreement`, `record-agreement-renewal`; service-standards-alignment `check-realigned-agreement`; shared-vendor-contract-ownership `record-shared-vendor-listing`; standards-publication-and-versioning `publish-retirement`, `hand-over-service-standard`; supplier-risk-and-exit-planning `record-vendor-return`.

## What differs from my findings, and why

The findings give way to `CHANGES.md` on these points.

- **A6, strict re-read of the 11 operations the findings took as decided.** Three become proposed, each because it uses a row the contract marks *Proposed* in part:
  - `standards-exception-and-non-conformance-handling/read-decision`: its input row "The request for an exception" (the "From" cell: "*Proposed:* Open: from other teams, no row").
  - `workplace-asset-register/record-device-asset-status` and `workplace-asset-register/request-overdue-device-decision`: their output row "The register brought up to date" (the "To" cell: "*Proposed:* Open: who else is told").
  - The other eight were read again and stay decided (list above).
- **A5 and A6 on events.** The findings took an event as decided when only timing was *Proposed*. Under A5 a timing cell follows A6, so `mgmt:event/technical-standards-approval/proposal-approved` and `proposal-returned` are now proposed: the Technical contract's Required row "Standards' decision on the proposal" reads "*Proposed:* Open: by when".
- **A5 on the personal-data cell.** `mgmt:event/shared-vendor-contract-ownership/contract-facts-handed-over` is now decided: the only *Proposed* part of its row is the personal-data cell. Its flag stays `true` (A8: a *Proposed* cell changes nothing). The operation `hand-over-contract-facts` stays proposed and `open: true`: when a vendor issue becomes a claim is its own open point (mgmt3-044).
- **A7 on the overdue-device event.** The findings called both events of `workplace-asset-register.yaml` decided. The row from Human Resources is right: the contract between domains marks the id of `overdue-device-decision-requested` a *Proposal*, so the entry is proposed. `device-asset-status-decided` stays decided.

## (a) Changes other files need

- **Assembled files** (`tools/permissions.yaml`, `tools/access-capabilities.yaml`, `tools/lexicon.yaml`): regenerate. What changes in them from my edits: `on_behalf_of` of `standards-publication-and-versioning/list-standards-in-force`; the event fact "The Technical Team's advice" -> "The exception advice" on `tech:event/standards-exception-advice/exception-advice-given` (the operation input of the same name is unchanged); the error lists of `service-performance-review/approve-review` and `workplace-technology-planning/approve-system-requirements`.
- **Hand-written descriptions (B38):** the five rows on the worklist (`mgmt:access/own-deadlock-handling`, `management-decision-record-keeping`, `team-decision-recording`, `team-hiring-within-procedures`, `team-risk-reporting`) are Team Management bundles, none in Shared Operations; they are for that domain's part. I found no wrong description in my own domain's bundles, and I did not read them in full.
- **`knowledge-catalog/contracts/errors.md`:** no row to change. `mgmt.undecided.service-withdrawal-moves-responsibility` is still marked "to be reworded" in the contract; no source gives the new wording.
- **Marks script:** `shared-vendor-contract-ownership.yaml` has two emits entries with the id `mgmt:event/shared-vendor-contract-ownership/shared-vendor-listed`. Only the one with `counterpart: "bss:subdomain/sourcing-purchasing"` is proposed; the one to `pt:subdomain/purchasing-outside-services` is decided (B20). The marks table has one row for the id, and its note says which entry.
- **Graph, glossary, context map:** nothing.

## (b) Stale text met in accepted contracts or entries (later work; not changed)

- `knowledge-catalog/contracts/workplace-technology-support-to-employment-separation-device-not-returned.md`: "Event (*Proposal*, fifth open register, stage 2, at `mgmt-human-resources`' request)" and open question 1, "Still open: the event id for the renewed request". `offboarding.yaml` already consumes the event under that id. Until the contract's steward drops the mark, the event stays proposed on both sides.
- `knowledge-catalog/contracts/technical-standards-approval.md`, Error behaviour, row `bss.undecided.security-policy-handover-message`: "no context-map row carries it to Standards", while the same contract's open question 3 names the row "Published security policies, for the check before a decision".
- `knowledge-catalog/contracts/procurement-to-purchasing-outside-services-contracts-with-shared-vendors.md`: "The Product Team's consuming operation is not named" and "Receiving capability: *Proposed:* Open" go out of date once Product Team Finance adds its consumes entries (B20).
- `knowledge-catalog/contracts/service-agreement-management.md`, Error behaviour, row `mgmt.undecided.service-withdrawal-moves-responsibility`: "to be reworded: the route is decided, Service Management 6"; the code is still draft.
- Agent names in accepted contracts (wording): `mgmt-human-resources` (device-not-returned contract), `mgmt-risk-compliance` (the two contracts to Enterprise risk and to Disputes & claims), `tech-experimentation-innovation` (service-agreement-management, guarantee 14), `pt-finance` (shared-vendor contract with Purchasing & outside services, open question 1).
- Two decided operations use fact names that are not rows of their contract's tables under that name: `record-service-agreement` ("The providing team's agreement"; the contract has "Service catalog owner's agreement" and "The Technical Team's service levels and agreement") and `record-vendor-return` (its two inputs and its output; the contract carries the return in guarantees 5 and 11). The consent took both as decided and I left them so; the fact names want aligning.

## (c) Rows not applied, or applied in part

- `bss:event/contract-drafting/shared-vendor-contract-draft` (consumes; B10): open, no text. The entry names `record-shared-vendor-contract`, which has no input "The approved draft contract", and the file's `open_questions` says the draft is not an operation here. Nothing changed. Its contract row is decided but for the personal-data cell, so the entry is not marked proposed.
- `standards-exception-and-non-conformance-handling/propose-assessment`: the sentence on codes still to be defined was removed. Whether an operation lists `mgmt.not-permitted.security-policy-exception-outside-standards` and `mgmt.not-permitted.legal-obligation-not-excepted`: open, nothing added.
- `technical-standards-approval/propose-decision`: note and `open_note` reworded. Whether `bss.undecided.security-policy-handover-message` is still needed there: open, the code stays listed.
- `vendor-sourcing-and-selection`, `open_questions` item 3: reworded. Whether an operation lists `mgmt.not-ready.vendor-checks-not-passed`: open, nothing added.
- `supplier-risk-and-exit-planning`, `open_questions` item 1 ("no context-map row or cross-domain contract carries supplier risk from Procurement to Enterprise risk"): out of date for the row (mgmt-071). Open, no text given; left as it is.
- `workplace-asset-register/request-overdue-device-decision`: the finding set `open: false` and dropped the word "Proposal". Neither was applied. `open` stays `true` because the note says the 30-day figure is not checked against any law (A4: evidence still needed does not qualify). "Proposal" stays because the contract between domains still marks the event id so (A7). Applied: "draft name." removed, and the agent name replaced ("at Human Resources' request), which offboarding's record-device-not-returned-decision consumes").
- `workplace-asset-register`, `open_questions` item 2: the first part was reworded as the finding gives. The finding's closing remark that both events are decided was not followed (see above).
- `service-agreement-management/record-service-agreement`: besides dropping "draft name.", the sentence "The event to the Technical Team is not written: one event id carries one counterpart here, and the Technical side's consumer is not named." was moved from the `open_note` to `open_questions` item 4 (A3: the point is not the operation's own).
- Worklist rows `bss-procurement-advisory:51` and `pt-finance:74`: marks only, no file change. Row `pt-finance:75` (B20): the consumes entries are added in Product Team Finance's files; nothing changes in mine, and I hold my consent to it.
- **B35:** no line in my files says the flags are unreviewed. One line waited on a privacy review: `service-performance-review/propose-review`, input "The satisfaction result", note "personal data pending Privacy & data protection's review." -> "No decision settles this flag; the round 7 review left it a proposal." The flag value is unchanged (the contract cell is *Proposed*).
- **A9:** `list-standards-in-force` fixed (`on_behalf_of: not_applicable` -> `required`). No other unattended operation in my 14 files has `not_applicable`.
- **Wording left:** `service-agreement-management/record-agreement-realignment`, `when_not_to_use`, still names an agent ("tech-experimentation-innovation's condition, C-22"). No row gives the replacement text, so it stays. Likewise `shared-vendor-contract-ownership/hand-over-contract-facts`, input "Experience of the vendor's service", note "with no context-map row yet": the contract names the row "Billing provider performance matters", but no row gives the new text.
- **Realization notes (B15):** none of my files is named; none changed. Several name a kind of platform, none a product or vendor.

## (d) `open: true` set to `false`

| Operation | Decision cited | Decided or proposed now |
|---|---|---|
| service-agreement-management/record-service-agreement | Q-111; The Board, C-21; P-46 (contract P4, P5, G4, G6, G11, G12) | decided |
| service-agreement-management/record-agreement-renewal | The Board, C-21; P-46; P-06 (contract P1, G4, G13, G15) | decided |
| shared-vendor-contract-ownership/record-shared-vendor-listing | The Board, P-16; mgmt5-027; mgmt5-028; Shared Operations 7 and L4-25 (contract G9, G11, G16) | decided |
| supplier-risk-and-exit-planning/approve-assessment-or-plan | Shared Operations 5; mgmt-071 (the row Enterprise risk and Procurement) | proposed (guarantee 3; a draft code) |
| workplace-asset-register/record-device-asset-status | mgmt3-042; mgmt4-010; The Board, P-05 | proposed (output row *Proposed* in part) |
