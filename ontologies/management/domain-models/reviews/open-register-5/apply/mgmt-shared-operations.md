# Apply notes: mgmt-shared-operations (fifth open register, step 1)

Domain: Shared Operations (Standards, Shared services management, Workplace technology & support, Procurement). Sources: `FINAL-SET.md`, `ROUND-2-OUTCOME.md` sections 2 and 5, `BOARD-ANSWERS.md` (P-11, C-02), `README.md` W rows. No script was run.

## Changed

Paths are under `ontologies/management/` unless given in full.

- **mgmt5-007, mgmt5-008, mgmt5-009, mgmt5-033 (break-glass):**
  - `tools/operations/break-glass-access-custody.yaml`:
    - `record-emergency-access-use` now has three outputs "That emergency access was used", one to each team's Responsibilities & TMLUs (`pt:`, `bss:`, `tech:`). Each carries only the account id, the date of the use and the hand-over to an authorised holder.
    - New `events`: three `emits` entries of `mgmt:event/break-glass-access-custody/emergency-access-used`, one per emergency-access contract.
    - A `consumes` entry for `bss:event/responsibility-allocation/emergency-access-requested` on `request-emergency-access-use` (mgmt5-071).
    - New operation `mgmt:operation/break-glass-access-custody/reassign-emergency-access-custody`. It takes the leaver notice from `mgmt:subdomain/employment-separation`: the person reference and the leaving date, never the reason. Caller `mgmt:role/workplace-technology-administrator`; `ai_agent: none`; guarantee 10. It raises a new code.
    - The `list-held-critical-accounts` note now says the row needs no cross-domain contract (mgmt5-033). Open notes and open questions are brought up to date.
  - `knowledge-catalog/contracts/break-glass-access-custody.md`:
    - A leaver-notice input and a custodian output.
    - The event added to the "record of the use" output.
    - New guarantee 10: custody is held by the role, and is reassigned when a holder leaves.
    - A new error row.
    - Open question 5 and Links: mgmt5-007 and mgmt5-033. Open question 6 updated.
  - The three emergency-access contracts `knowledge-catalog/contracts/workplace-technology-support-to-{pt,bss,tech}-responsibilities-tmlus-emergency-access.md`: each gets an Exposed row and an "Event back" line, a new source, and a rewritten open question 1. In the bss contract, the `consumes` entry is now marked as added.
  - `knowledge-catalog/capabilities/break-glass-access-custody.md`: open question 9 updated; new open question 12 (mgmt5-009).
  - `knowledge-catalog/specifications/break-glass-access-custody.feature`: two scenarios added.
- **mgmt5-034, mgmt5-051 (The Board's P-11, draft, figure not checked against law):**
  - `request-overdue-device-decision` repeats every 30 calendar days until a decision is recorded or the device is returned. Each repeat carries the device id and the overdue flag only.
  - Files: `tools/operations/workplace-asset-register.yaml`; `knowledge-catalog/contracts/workplace-asset-register.md` (guarantee 9); `knowledge-catalog/contracts/workplace-technology-support-to-employment-separation-device-not-returned.md` (Exposed row and open question 2); `knowledge-catalog/capabilities/workplace-asset-register.md`; `knowledge-catalog/specifications/workplace-asset-register.feature` (one scenario added).
- **mgmt5-027, mgmt5-028 (shared vendors):**
  - `tools/operations/shared-vendor-contract-ownership.yaml`:
    - The `record-shared-vendor-listing` input now takes `from: mgmt:subdomain/payables`, with the condition from mgmt5-027.
    - New output to `bss:subdomain/sourcing-purchasing`.
    - Two `emits` entries of `mgmt:event/shared-vendor-contract-ownership/shared-vendor-listed`:
      - to `pt:subdomain/purchasing-outside-services`, under `procurement-to-purchasing-outside-services-contracts-with-shared-vendors`;
      - to `bss:subdomain/sourcing-purchasing`, under the capability contract, matching the existing `consumes` entry in `business-support/tools/operations/sourcing-options-advice.yaml`.
  - `knowledge-catalog/contracts/shared-vendor-contract-ownership.md`: new input row, the list output reworded, open question 7 updated, new source.
  - `knowledge-catalog/contracts/procurement-to-purchasing-outside-services-contracts-with-shared-vendors.md`: Exposed row and event line for the list.
- **mgmt5-005 and mgmt5-017 (Procurement side):**
  - `knowledge-catalog/capabilities/corporate-purchasing.md`: open question 5 closed (the team purchase sits in Team spending decisions and is paid through Team purchase payment). Open question 4 records the R-02 engagement route.
  - `knowledge-catalog/contracts/corporate-purchasing.md`: new input "The engagement of the outside employee relations investigator", guarantee 14 widened, new source.
  - `tools/operations/corporate-purchasing.yaml`: new conditional input on `propose-purchase-order`, from `mgmt:subdomain/employment-separation`.
- **mgmt5-026 (tooling route):**
  - Contract open question 4 is closed in `knowledge-catalog/contracts/mandatory-cross-team-change-coordination.md` (plus a new source) and in `knowledge-catalog/capabilities/mandatory-cross-team-change-coordination.md`.
  - In `tools/operations/mandatory-cross-team-change-coordination.yaml`: the `record-method-and-tooling` `when_not_to_use` and `open_note` are updated.
- **mgmt5-040, mgmt5-080, tech5-033 part (1):**
  - New cross-domain contract `knowledge-catalog/contracts/workplace-technology-support-to-reusable-frameworks-components-corporate-adoption.md`. It has no event, because the Workplace technology administrator calls `tech:operation/recommendation-and-adoption-register/record-adoption` directly. That is a Proposal.
  - `tools/operations/workplace-technology-planning.yaml`: new output on `approve-system-requirements` to `tech:subdomain/reusable-frameworks-components`.
  - `knowledge-catalog/contracts/workplace-technology-planning.md`: new output row, Links, new source.
- **mgmt5-023, mgmt5-024, mgmt5-025, X1, tech5-052 (Standards):** a new row in `domain-models/domain-map.md`, Decisions from review, after the fifth-register row. It records the three approvals with the two exact lines to add. It also says that a proposal file is marked approved only after this row is recorded.
- **mgmt5-032:** confirmed in the open question of `tools/operations/service-agreement-management.yaml`.
- **C-02 (draft):** `knowledge-catalog/capabilities/corporate-vendor-management.md`, open question 8. A vendor may be a sole trader, recorded by trading name only, and the privacy requirements apply to that record.
- **mgmt5-068:** three Shared Operations questions retested in `domain-models/competency-questions.md`:
  - `mgmt-benefits-01`: still partly answered.
  - `mgmt-controltest-cert-01`: still partly answered.
  - `mgmt-obligation-01`: answered.
- **mgmt5-069:** written by hand, before the generator run, and marked `described: true`:
  - In `tools/access-capabilities.yaml`, labels and descriptions for three bundles: `mgmt:access/break-glass-access-custody`, `mgmt:access/shared-vendor-contract-ownership` and `mgmt:access/workplace-asset-register`.
  - In `tools/permissions.yaml`, descriptions for three permissions: `list-held-critical-accounts`, `record-shared-vendor-listing` and `request-overdue-device-decision`.
- **mgmt5-086 (two-boards sweep):** "then The Board" became "then the board of directors" in the Management Team's own disagreement route (the CEO or the CTO, then the board of directors). Changed in `knowledge-catalog/capabilities/service-agreement-management.md` (2), `knowledge-catalog/contracts/service-agreement-management.md` (2), `knowledge-catalog/specifications/service-agreement-management.feature` (1) and `tools/operations/service-agreement-management.yaml` (1). Decision citations were kept.

## Graph changes needed

- None for roles. `mgmt:role/workplace-technology-administrator` and `mgmt:role/employee-relations-investigator` exist. `mgmt:role/outside-employee-relations-investigator` is for `mgmt-human-resources` (mgmt5-018).
- Proposed, for the steward: a `relates_to` edge from `mgmt:capability/break-glass-access-custody` to `mgmt:subdomain/employment-separation`, for the leaver notice (mgmt5-009).
- Proposed, for the steward: a `relates_to` edge from `mgmt:capability/workplace-technology-planning` to `tech:subdomain/reusable-frameworks-components`, for the corporate adoption (mgmt5-040).
- New Document node for the new contract `mgmt:catalog/contract/workplace-technology-support-to-reusable-frameworks-components-corporate-adoption`, if contracts are kept as nodes.

## Error codes needed

- **Add** `mgmt.not-ready.emergency-access-custodian-not-named`: a holder of the Workplace technology administrator role leaves and no other holder remains, so no custodian of emergency access can be recorded. The caller has a holder of the role named, then asks again (mgmt5-009). It is cited now in `break-glass-access-custody.yaml` and in its contract.
- **Rename** (`knowledge-steward`, mgmt5-029): `mgmt.undecided.service-agreement-disagreement` becomes `mgmt.declined.service-agreement-change-not-agreed`. Not done here: the steward changes the four citing files, two of which are mine (`contracts/service-agreement-management.md`, `service-agreement-management.yaml`).
- **Steward to decide:** the cause of `mgmt.undecided.mandatory-change-method-and-tooling-route` is settled (mgmt5-026). It is still cited in the `mandatory-cross-team-change-coordination` contract (error row) and tool design (two operations). It was not retired here, because no source names a replacement.

## Context-map links implied

- **New** (mgmt5-017): Employment & separation (Human Resources) to Procurement (Shared Operations), both Management Team. Label: "Engagement of the outside employee relations investigator as a corporate purchase (R-02)".
- **New, waits** (mgmt5-028): Procurement (Management Team) to Component sourcing, build or buy (Technical Team), one way. Label: "Procurement's published list of shared vendors". It waits for `tech-team-management`'s agreement and a named pattern.
- **No new row** (mgmt5-027, X15): use reaches Procurement on the existing Payables to Procurement row.
- **Widen** (mgmt5-026): the Technical row CI/CD practices & pipeline tooling to the Product Teams gets "; the tooling for a mandatory change, as help to meet it". That row belongs to `tech-delivery-practices-tooling`.
- **Existing rows used:**
  - Employment & separation to Workplace technology & support, "Leaver signal" (mgmt5-009).
  - Workplace technology & support to Reusable frameworks & components (mgmt4-055).
  - The three break-glass rows are already two-way.

## Other domains' files

- `ontologies/_templates/contract.md`: remove the `TEMPLATE STATUS: Proposed` comment (mgmt5-023). For the steward or main session.
- `ontologies/_templates/errors.md`: add the line recorded in the domain map (mgmt5-024). For the steward or main session.
- `ontologies/_schemas/README.md`: add the line recorded in the domain map (mgmt5-025). For the steward or main session.
- `ontologies/technical/tools/operations/responsibility-cover-planning.yaml` (`tech-team-management`): add the `emits` entry for `tech:event/responsibility-cover-planning/emergency-access-requested` under `mgmt:catalog/contract/workplace-technology-support-to-tech-responsibilities-tmlus-emergency-access`. This team then adds the `consumes` entry (mgmt5-071).
- `ontologies/{business-support,product-team}/tools/operations/responsibility-allocation.yaml` and `ontologies/technical/tools/operations/responsibility-cover-planning.yaml`: add a `consumes` entry for `mgmt:event/break-glass-access-custody/emergency-access-used`. Proposals: `bss:` and `pt:operation/responsibility-allocation/record-emergency-access-use`; the Technical Team's operation is not named.
- `ontologies/product-team/tools/operations/` (the `pt-finance` file for Purchasing & outside services): `consumes` entry for `mgmt:event/shared-vendor-contract-ownership/shared-vendor-listed`. The consuming operation is not named.
- `ontologies/technical/tools/operations/recommendation-and-adoption-register.yaml` (`tech-architecture-standards`): cite `mgmt:catalog/contract/workplace-technology-support-to-reusable-frameworks-components-corporate-adoption` in the note on the input "A corporate adoption of a recommended item", and replace the first open question ("no cross-domain contract"). Mirror it in the register contract's Links.
- `ontologies/management/tools/operations/team-spending-decisions.yaml` and its entry and contract (`mgmt-team-management`): the X13 wording and the output to `team-purchase-payment` (mgmt5-005).
- `ontologies/management/domain-models/reviews/open-register-5/apply` (`mgmt-human-resources`): the leaver notice carries the person reference and the leaving date only (mgmt5-009). Employment & separation's consuming operation for the repeated overdue request is not named.
- `mgmt-finance-investor-relations`: confirm that the payment record on Payables to Procurement carries the vendor and the kind of service (mgmt5-027).

## W rows

**Done:**

| W row | What |
| --- | --- |
| mgmt5-068 | Retested, Shared Operations part (3 questions) |
| mgmt5-069 | Descriptions written before the generator run |
| mgmt5-071 | Management side (bss event consumed) |
| mgmt5-080 | Contract written |
| mgmt5-086 | Sweep done in this domain's files |
| mgmt5-085 | Nothing waiting in this domain's files: the `mandatory-cross-team-change-coordination` mirror entries and the late-tooling contract citations are already in place |
| mgmt5-056 | Recorded in the new contract's Owner section |

**Partly done:**

| W row | What is left |
| --- | --- |
| mgmt5-069 | `generate_tools.py` must run (main session). It adds `reassign-emergency-access-custody` to the break-glass bundle and keeps `described: true` (mgmt5-039). The new permission still needs its description. |
| mgmt5-070 | Only the bss request event was added. The `consumes` entries for `emergency-access-used` and `shared-vendor-listed` are other teams' (see Other domains' files). |

**Not done:**

| W row | Reason |
| --- | --- |
| mgmt5-071 | The Technical request event is not named on its side |
| mgmt5-074 | `bss-data-management-security` reviews the flag |

## Open points

1. The `personal_data` flag of `emergency-access-used` is set to `true` to be safe, because an account id may point to its holder. It is for `bss-data-management-security` to review, with mgmt5-074.
2. Who names a new holder of the Workplace technology administrator role, when none remains, is not recorded.
3. Corporate adoption: whether the Workplace technology planner's approval is enough instruction for the administrator's entry is not recorded (new contract, open question 2). No event was written, as a Proposal.
4. `mgmt-rolepay-01` (code `mgmt.undecided.configuration-change-testing`) was not retested here. The HR/payroll load is not a Shared Operations capability, though the system platform is. For `mgmt-human-resources` to confirm.
5. The `tech:` row Procurement to Component sourcing, and a non-Product team's request to use a provider not yet paid for, stay without a row (mgmt5-028; X15).
6. The validators will fail until the steward adds `mgmt.not-ready.emergency-access-custodian-not-named` and `generate_tools.py` is run.

## Stage 2

Paths are under `ontologies/management/` unless given in full. Rows searched: every `apply/*.md` for `mgmt-shared-operations` and this domain's 27 capability slugs.

**Rows applied:**

- **Validator error, `steward-management.md` (mgmt5-009)** (applied): the operation's verb `reassign` is not allowed. Renamed to `mgmt:operation/break-glass-access-custody/hand-over-emergency-access-custody` (verb hand-over), with its permission, in `tools/operations/break-glass-access-custody.yaml` (open_note says why), `tools/permissions.yaml` (id, operation, description, `described: true`), `tools/access-capabilities.yaml` (bundle list), `knowledge-catalog/contracts/break-glass-access-custody.md` (guarantee 10) and `knowledge-catalog/capabilities/break-glass-access-custody.md` (open question 12).
- **`tech-team-management.md`, mgmt5-071** (applied): `consumes` entry for `tech:event/responsibility-cover-planning/emergency-access-requested` on `request-emergency-access-use` in `tools/operations/break-glass-access-custody.yaml` (open question 2 updated). `knowledge-catalog/contracts/workplace-technology-support-to-tech-responsibilities-tmlus-emergency-access.md`: sending operation `tech:operation/responsibility-cover-planning/request-emergency-access`, the event (*Proposal*), the consuming operation `tech:operation/responsibility-cover-planning/record-emergency-access-use`, Links; open question 1 closed. Break-glass contract open question 5 updated.
- **`pt-management.md`, mgmt5-008** (applied): `knowledge-catalog/contracts/workplace-technology-support-to-pt-responsibilities-tmlus-emergency-access.md`, "Event back" and open question 1 now name `pt:operation/responsibility-allocation/record-emergency-access-use` (a Proposal, mgmt5-008).
- **`bss-team-management.md`** (applied): `knowledge-catalog/contracts/workplace-technology-support-to-bss-responsibilities-tmlus-emergency-access.md`, "Event back" and open question 1 now say `bss:operation/responsibility-allocation/record-emergency-access-use` is written.
- **`mgmt-human-resources.md`, mgmt5-034/P-11** (applied): `request-overdue-device-decision` now emits `mgmt:event/workplace-asset-register/overdue-device-decision-requested` (*Proposal*, id named here at that agent's request) on `workplace-technology-support-to-employment-separation-device-not-returned`, counterpart Employment & separation. Changed: `tools/operations/workplace-asset-register.yaml` (events, open_note) and the contract's line under the renewed request. The leaver-notice input of the hand-over operation was already in place (step 1).
- **`mgmt-team-management.md`, mgmt5-005** (applied): open question 5 was closed in step 1. Added: the confirmation of need and budget from Team budget no longer applies to the Management Team's own team purchase. Changed: `knowledge-catalog/capabilities/corporate-purchasing.md` (open question 1) and `knowledge-catalog/contracts/corporate-purchasing.md` (capital-decision input row).
- **`bss-data-management-security.md`, mgmt5-074** (applied): the `list-held-critical-accounts` output note now gives the review's condition. The flag stays `false` because accounts are listed by system and kind of account. Where an account identifier names a person, the flag is `true`.
- **Already done in step 1, checked**: `bss-procurement-advisory.md` (the `emits` of `shared-vendor-listed` to `bss:subdomain/sourcing-purchasing`); `tech-delivery-practices-tooling.md` (mandatory-change contract open question 4); `tech-architecture-standards.md` (the mgmt5-080 contract, and Standards' decisions on mgmt5-023/024/025 in the domain map).

**Rows not applied:** none addressed to this domain's files.

**Still needed from others:**

- `mgmt-human-resources`: `tools/operations/offboarding.yaml` line 128 note still names `reassign-emergency-access-custody`. Change it to `hand-over-emergency-access-custody`. Also add a `consumes` entry for `mgmt:event/workplace-asset-register/overdue-device-decision-requested` on `record-device-not-returned-decision`. Until then the tool check warns "no tool design consumes it".
- Main session: run `generate_tools.py`. The permission keeps its description because it is marked `described: true`.
- `bss-data-management-security`: say whether any critical account's identifier names a person. If one does, `list-held-critical-accounts`' output flag must become `true`.
- Checks after these edits: `validate_tools.py` OK, 0 errors. The only warning in this domain's files is the overdue event that no tool design consumes yet. `validate_catalog.py` reports 0 errors.
