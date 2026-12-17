# Round 7 apply notes: tech-architecture-standards-a

Files changed: 14 of 15. Not changed: `component-adoption-support` (kind 1 rows only).

After the edits: 63 operations, all 63 proposed; 9 event entries, 6 proposed and 3 decided (`component-release-published`, `design-system-released` and `billing-integration-released`, all in `component-maintenance-and-release`). Nothing was checked by script; each edited passage was read again.

"Findings" is `findings/tech-architecture-standards-a.md`. Paths are under `ontologies/technical/tools/operations/` unless a row says otherwise.

## The one reading, read again

- **A6 (strict) and A7.** My review already held the six events whose Exposed row is *Proposed* in part as proposed, so no count changes. The three decided events sit in rows with no *Proposed* part (checked again in the two contracts between domains).
- **A2.** `component-intake/check-component-intake` and `component-maintenance-and-release/read-component-release` stay proposed: each cites an accepted code on an error row its contract marks *Proposed*.
- **A9.** Every unattended operation in the 15 files already has `on_behalf_of: required`. No fix.
- **A8.** No flag row was written on these files. No personal-data flag changed.

## What was applied

| File | Where | Change |
|---|---|---|
| accessibility-practice-guidance | open_questions, item 1 | "exposes design methods only" -> "exposes design methods and released design system versions" |
| accessibility-practice-guidance, design-method-guidance | open_questions, last item | B35 text. The line did not only say the flags are unreviewed, so its footing is kept as a last sentence: "The personal-data flags are false on the footing that the capability offers practice (methods) and handles no user's data." |
| ai-agent-standards-proposal, backup-and-recovery-requirements-proposal, billing-service-sourcing, build-or-buy-evaluation, business-decision-traceability, decision-input-to-standards | open_questions, last item | B35 text, replacing "No review of the personal-data flags by Data Management & Security has been done." |
| adr-method-and-templates | propose-adr-method, input "The decision record practice", note | "What the link carries is not defined (contract open question 1)." -> "The link carries identifiers only, in both directions (tech-057, 9 December 2026)." |
| adr-method-and-templates | open_questions, item 1 | Removed (settled by tech-057). |
| ai-agent-standards-proposal | propose-agent-requirements-draft, first input, note; open_questions, item 1 | The context-map row is named, as the findings give. |
| ai-agent-standards-proposal | open_questions, item 3 | Replaced with the "Settled (Shared Operations 1)" text. `mgmt-shared-operations` consented (its consent file, B29). |
| architecture-demonstration | propose-demonstration, open_note | "Contract open question 3: no row carries the sandbox in. Which data may enter the sandbox is settled (K-21; P-21)." It stays `open: true` (open question 3). |
| architecture-demonstration | open_questions, item 2 | Replaced with the "Decided (Experimentation & Innovation 6)" text. |
| backup-and-recovery-requirements-proposal | decline-backup-requirements-draft, output fact | "Drafted backup and recovery requirements" -> "Drafted backup and recovery requirements, declined" |
| backup-and-recovery-requirements-proposal | open_questions, item 3 | Replaced as the findings give. `mgmt-shared-operations` consented (B29). |
| build-or-buy-evaluation | open_questions, item 1 | The request row is named, as the findings give. |
| component-advisory-and-withdrawal | propose-component-advisory, input "The rating of the vulnerability" | from "open" -> "bss:subdomain/security-policy-risk"; required open -> conditional; note reworded. See the point under (c). |
| component-intake | open_questions, item 3 | Last sentence removed (the permission is in the assembled file). |
| component-maintenance-and-release | open_questions, items 1, 2 and 3 | Item 1 removed; the last sentence of item 2 removed; ", which has no entry yet" removed from item 3. |
| decision-input-to-standards | issue-decision-input, input "Shared Product Team decision records", note; open_questions, item 2 | The row is in both context maps, as the findings give. |
| design-system-maintenance | open_questions, item 5 | Removed. |

## (a) Changes other files need

- **`ontologies/technical/tools/lexicon.yaml` (regenerate):** the fact "Drafted backup and recovery requirements, declined" is new on `decline-backup-requirements-draft`. The input of the same name without ", declined" stays.
- **`ontologies/technical/tools/permissions.yaml` and `access-capabilities.yaml`:** no hand-written description of these 15 capabilities was found wrong. About 20 of the 63 permission descriptions were read and none of `access-capabilities.yaml` (B38). The three description rows in my worklist (`adr-and-ddr-practice/propose-decision-record-practice`, `adr-and-ddr-practice/read-decision-record-practice`, `ontology-practice-assessment/list-assessment-inputs`) are Knowledge Engineering's, not Architecture & Standards'; I hold no fix for them.
- **Other side's files (theirs to change):** `ontologies/management/tools/operations/ai-agent-standards-approval.yaml`, event fact "The proposed AI agent requirements" -> "Proposed AI agent requirements"; `backup-and-recovery-requirements-approval.yaml`, "The proposed backup and recovery requirements" -> "Proposed backup and recovery requirements"; `enterprise-risk-register.yaml`, "The Technical Team's technical risk, reported" -> "The technical risk, reported"; `standards-exception-and-non-conformance-handling.yaml`, "The Technical Team's advice" -> "The exception advice".
- **Other side's marks:** the Product Team's consuming entries for `accessibility-practice-offered` and `design-method-offered`, and the Management consuming entries for the two requirements events and `standard-billing-service-sourced`, should be marked proposed as mine are.
- **Error vocabulary, glossary, graph, context map:** none.

## (b) Stale text met in accepted contracts and entries (later work; not changed)

- `ontologies/technical/knowledge-catalog/contracts/adr-method-and-templates.md`: guarantee 8 is cited by no operation of the tool design.
- `ontologies/technical/knowledge-catalog/contracts/reusable-frameworks-components-to-product-engineering-frameworks-standard-billing-integration.md`: the Exposed row is named "A release of a shared framework or component"; the event `component-release-published` calls the fact "A release of the shared component" on both sides. No row gives a fix, so the fact name is unchanged and the event is held decided, as in the findings.

## (c) Rows not applied, and why

- **Findings, `adr-method-and-templates`, guarantees of propose and approve (guarantee 8):** "open", no text given. Nothing changed.
- **Findings, `architecture-demonstration/propose-demonstration`, when_not_to_use:** "open", no text given. The sentence "Place no data in the sandbox while the rules for which data may enter are not stated." is stale against K-21 and P-21 and stays.
- **Findings, `billing-service-sourcing`, open_questions item 1:** not applied. The row needs agreement from `mgmt-finance-investor-relations`, whose consent file leaves B29 open (it did not find the row). The old text stays: "the Management side has no contract that emits them yet (cross-domain contract open question 3)." Proposed new text, for later: "which Management capability states them is open; the service is received in Billing service configuration (Confirmation 23; cross-domain contract open question 3)."
- **Point to confirm, `component-advisory-and-withdrawal`, the rating input:** applied, because the accepted contract's Inputs row "The rating of the vulnerability" is decided and says the same (Data Management & Security 6). The row needed agreement from `bss-data-management-security`, whose consent file leaves B29 "open" and says it found no record that Vulnerability tracking waits for the rating. That does not contradict the new note, but it is not an express agreement. If it should wait, restore: from "open", required open, note "Whether the advisory waits for Security risk assessment's rating is open."
- **Findings, `shared-vendor-selection/shared-vendor-selected` fact name:** not my file; it is in list b (consent file, section 1).
- **A3, moving an open point that is not the operation's own:** none moved. Every operation with `open: true` is proposed on other grounds as well (a *Proposed* term or a draft code), the points are already in each file's `open_questions`, and no row gives text. Candidates for later work, where the note names only who else may read or a missing row: `adr-method-and-templates/read-adr-method`, `build-or-buy-evaluation/read-build-or-buy-outcome`, `component-advisory-and-withdrawal/read-component-advisory`, `ai-agent-standards-proposal/read-agent-requirements-proposal`, `backup-and-recovery-requirements-proposal/read-backup-requirements-proposal`.
- **Realization notes (B15):** none of the 15 files has a note a row rewords. Each names a kind of platform, no product; unchanged.

## (d) `open: true` set to `false`

None.
