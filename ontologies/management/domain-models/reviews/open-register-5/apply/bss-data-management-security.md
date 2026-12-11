---
id: mgmt:review/open-register-5-apply/bss-data-management-security
status: draft
owner: Business Support Team
---

# Apply notes: bss-data-management-security (fifth open register, step 1)

The sources are `BOARD-ANSWERS.md`, `FINAL-SET.md`, `ROUND-2-OUTCOME.md` section 5, `ROUND-3-OUTCOME.md` and `README.md` section W. All edits are in this domain's own files (Data governance & stewardship, Privacy & data protection, Records management & retention, Security policy & risk, Security operations & incident response, Identity & access management). Nothing is committed.

## Changed

All paths are under `ontologies/business-support/`.

- **mgmt5-010 (a), with W bss5-023 and mgmt5-012:**
  - `tools/operations/legal-hold-handling.yaml`:
    - `propose-hold-scope` takes a second input, "Which records to preserve under a hold on finance records", from `mgmt:subdomain/compliance`. It is conditional, has no personal data and comes on contract `mgmt:catalog/contract/compliance-to-records-management-retention-records-to-preserve`. The operation's guarantees are now `[1, 2, 10, 15]`.
    - New `consumes` entry for `mgmt:event/controller-fraud-outside-investigation/records-to-preserve-named`.
    - The Compliance output note on `approve-hold-scope` now says that this notice is the confirmation back to Compliance.
    - The events open question is updated.
  - `knowledge-catalog/contracts/legal-hold-handling.md`:
    - The input row names the contract, the event and the receiving operation.
    - Guarantee 15 now names its confirmation and its scenario.
    - "Cross-domain contracts it relies on" names the contract.
    - Open question 11 is marked settled.
  - `knowledge-catalog/specifications/legal-hold-handling.feature`: new scenario for guarantee 15, "On a hold on finance records the Records manager places, what to preserve comes here and a confirmation goes back to Compliance" (W bss5-023).
  - `knowledge-catalog/capabilities/legal-hold-handling.md`: one sentence for the fifth open register.
- **bss5-040 B:**
  - `knowledge-catalog/contracts/data-protection-impact-checks.md`:
    - The `requires` row to `recruiting-partner-search` is dropped.
    - Precondition 3 is reworded as the stage order of `bss:journey/recruiting-partner-engagement` (stage 2 before stage 3).
- **bss5-034 C:**
  - `knowledge-catalog/capabilities/data-protection-impact-checks.md`: "Used by" now reads stage 4 of `bss:journey/anonymised-pattern-sharing`, not stage 2. This capability holds the re-identification check, and it receives only the pattern after the coach has stripped it.
  - `tools/operations/data-protection-impact-checks.yaml`: the note on the request input on `propose-privacy-check-result` says the same.
- **P-14 A, R-06 A, bss5-041, pt5-059, X16, P-21 A, C-02 A and P-26 A:** `knowledge-catalog/policies/privacy-requirements-published-once-for-every-team.md`:
  - New points:
    - **Point 15:** the masking method, who masks it and the masking statement. The Privacy officer is accountable for the method; the Data steward contributes.
    - **Point 16:** public data about an identifiable person stays out of a tools-development sandbox. Marked "needs evidence".
    - **Point 17:** a sole-trader vendor is recorded by trading name only, and the privacy requirements apply to that vendor record.
  - Open question 7 is settled.
  - New open question 9 records the two minimums for aggregated feedback. They are for The Board to set; no figure is given.
  - Sources and footnote 12 are added.
- **R-06 A:** `knowledge-catalog/capabilities/data-classification.md`, Roles: the Data steward's part in masking.
- **pt5-064 A (X4), W bss5-030, bss5-053 A, P-15 A, bss5-036 A, P-17 A, P-24 A, P-20 A and pt5-062 A:** `knowledge-catalog/capabilities/retention-schedule-management.md`, Exceptions, has a new block of schedule entries. The research-records entry is the one the Product Team cites by id ("Research records"). It states P-12, P-52 as K-20 reads it, and C-03. P-15's figure and the P-17 length are left for The Board. Sources are updated.
- `knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md`, open question 1: names the fifth-register entries.
- **tech5-064 A and X20:**
  - `tools/operations/vulnerability-tracking.yaml`: conditional input on `record-advisory` from `tech:subdomain/api-documentation-contract-tooling`.
  - `knowledge-catalog/contracts/vulnerability-tracking.md`: the input row names the new row.
  - No `consumes` entry yet: the Technical side has not named an event or a contract (see Open points).
- **W bss5-092 (two-boards sweep):** `knowledge-catalog/capabilities/policy-non-conformance-handling.md` now reads "A team does not send the matter to the board of directors itself." Every other "The Board" in this domain's catalog entries, specifications, contracts, policies and tool designs is a decision citation, so it is kept. A grep of this domain's graph nodes finds no "Board".
- **W bss5-013:** `domain-models/competency-questions.md`, `bss-transfer-01` (access revocation) is retested and is still partly answered. The retired code is replaced by `bss.not-ready.team-move-not-confirmed`. Gap 1 is closed and gap 2 narrows. No other question flagged for this domain's capabilities is left. No question still cites `bss.undecided.privacy-check-before-pattern-sharing`.
- **Checks run:** `validate_tools.py` and `validate_catalog.py` report no error in the files changed here. Other teams' errors remain.

## Graph changes needed (exact ids)

- `bss:journey/anonymised-pattern-sharing`, stage 4 gap: delete "which capability holds the check is open (contract open question 3)". The `uses` edge to `bss:capability/data-protection-impact-checks` at stage 4 already exists (bss5-034 C).
- No new role nodes. R-06 names `bss:role/privacy-officer` and `bss:role/data-steward`, which both exist, and an unnamed Product Team role, which is `pt-product-development`'s to name.
- No edge to remove for bss5-040. The `requires` edge `bss:capability/data-protection-impact-checks` to `bss:capability/recruiting-partner-search` was never in the graph (bss4-028).

## Error codes needed

- **Widen** `bss.declined.records-under-legal-hold`: add `people-practice-materials-feedback` to the contracts that use it, through `delete-expired-feedback` (bss5-053). The meaning is unchanged.
- **Retire:** none from this domain. **Add:** none.

## Context-map links implied

| Row | Subdomains | Teams | Label | Source |
| --- | --- | --- | --- | --- |
| 1 | Compliance to Records management & retention | Management to Business Support | Widen the existing legal-hold row to also carry "Which records to preserve under a hold on finance records the Records manager places, never the matter behind it", and back "the notice to suspend disposal (confirmation)". | mgmt5-010; the contract asks for the widening |
| 2 | API documentation & contract tooling to Security operations & incident response | Technical to Business Support | "Security-relevant finding about API documentation and contract tooling, once", with a Business Support mirror. | tech5-064, X20 |
| 3 | Records management & retention, two-way with Knowledge acquisition & practitioner research | Business Support and Product Team | "Retention schedule and legal holds for research records ⇄ report that research records were kept or disposed of". Business Support is upstream; the pattern is for the owners to name. | pt5-065 |
| 4 | Records management & retention to Mentoring & skill growth | Business Support to Technical | Add Mentoring & skill growth to the existing Technical hold-notice row. Marked personal data where the notice names a member; the Technical row names `record-feedback-legal-hold` as the consumer. | bss5-056 A, X5 |

## Other domains' files

| Owner | File | Change |
| --- | --- | --- |
| `pt-product-ontology`, `pt-customer-experience` | Product Team `knowledge-catalog/contracts/research-privacy-safeguards.md` | Guarantee 4 cites `bss:catalog/capability/retention-schedule-management` ("Research records") and states no period of its own; close open question 5 (pt5-064, pt5-065). |
| `pt-product-ontology`, `pt-customer-experience` | Product Team `knowledge-catalog/contracts/usability-testing.md` | Guarantee 6 cites the same entry (pt5-064). |
| `pt-product-development` | Product Team `usability-testing.yaml` | `dispose-research-material` checks for a legal hold before each disposal and leaves a disposal record with no content (pt5-061). |
| `pt-product-development` | Product Team `backup-and-restore-operation` | Guarantee 9 and its scenario (pt5-062). |
| `pt-product-development` | Product Team `sandbox-environment-provisioning.yaml` | `hand-over-product-material` cites privacy point 15 and records the method version (P-14). |
| `bss-people-enablement` | `tools/operations/people-practice-materials-feedback.yaml` | Add `delete-expired-feedback`: skips held pieces and declines with `bss.declined.records-under-legal-hold` (bss5-053); cite the schedule entry. |
| `bss-marketing-analytics-enablement` and the owning subdomains | The archive operations | The retention note cites the "Retired reference material" entry in `retention-schedule-management` (bss5-036, P-15). |
| `bss-coaching-advice` | `anonymised-pattern-sharing` contract | Open question 3: the check is held by `data-protection-impact-checks` (bss5-034). |
| Technical side (`tech-delivery-practices-tooling`) | — | Name the event and write the cross-domain contract for the tech5-064 finding row. This domain then adds `consumes` on `record-advisory`. |

## W rows done and not done

- **bss5-023:** done. Scenario written.
- **bss5-030:** done (schedule entry).
- **bss5-092 (two-boards sweep, this domain's files):** done.
- **bss5-013:** done for this domain's capabilities.
- **mgmt5-074** (`list-held-critical-accounts`, `false`). **Reviewed:** acceptable as `false` only if accounts are listed by system and kind of account. Where an account identifier names a person (for example a named administrator login), set it to `true`. `mgmt-shared-operations` applies this.
- **mgmt5-075** (`price-exception-decided`). **Reviewed:**
  - The event and the output to `pt:subdomain/customer-success-accounts` should both be `true`. They answer about one customer's credit or refund, and a customer may be an individual.
  - The output to `pt:subdomain/pricing-subscriptions` may stay `false` only if it names no customer.
  - `mgmt-strategy-governance` makes the event and the outputs agree.
- **tech5-026** (tech4-035 flags). **Reviewed, agree:**
  - `true` on the new event, the hand-over outputs, the decline notice and the hold notice.
  - `false` on the unnamed summary.
  - `false` on the deletion record, provided it carries no person reference.
- **pt5-023** (`mgmt:event/billing-operations/billing-and-revenue-data-made-available`, `true`). **Reviewed:** keep it `true`. Billing data identifies customers. Privacy point 13 limits only card data, and which other customer personal data may pass is still policy open question 5.
- **pt5-031:** **not done.** `pt-management` has not listed the flags (`apply-4/pt-management.md` gives no list).

## Open points

- **mgmt5-012 against guarantee 14:** the older scenario "In an outside fraud investigation Compliance holds the hold notice" still ends with "Accounting & financial reporting is told only which records to preserve". After mgmt5-012 A, that holds only where Accounting is not implicated, and there this capability places nothing. Left unchanged here because no source gives the new wording; it is for the steward or `mgmt-risk-compliance`.
- **Figures not set by any answer:**
  - P-15: the retention period for retired reference material.
  - P-17: the TMLU period length, research item bss5-091.
  - P-20: one period per sandbox record kind, after tech5-077.
  - P-26: the two minimums for aggregated feedback.
- **No contract or event yet for the tech5-064 row**, so no `consumes` entry.
- **Ids named before they exist.** `delete-expired-feedback` and `dispose-research-material` are named in the schedule as decided ids. Their tool designs are other domains' work.
- **Evidence still needed:**
  - P-21: is public personal information still personal data under US federal and state law and Canadian federal law?
  - What de-identification requires in law (bss5-082, E-01/E-02 research).
  - States are parked (E-03).
- **bss5-058:** no file of this domain changes. Guarantee 7 and `bss.declined.own-security-risk-not-reported-as-team-risk` stay. The security line under P-32's heading sits in each team's report (team management domains).
- **mgmt5-023, mgmt5-024 and mgmt5-025:** the template and schema lines are Standards' files, which `mgmt-shared-operations` and `tech-architecture-standards` record. This domain's condition (the personal-data lines in `_templates/errors.md` and `_schemas/README.md`) must reach the approved text.

## Stage 2

All paths are under `ontologies/business-support/`.

### Rows applied

- **`bss-coaching-advice` (bss5-034)** (applied):
  - `knowledge-catalog/contracts/data-protection-impact-checks.md`: new input "A stripped pattern to check" (from Team & individual coaching, personal data no, the coach's stripped pattern only) and new output "Check passed or not passed" (to Team & individual coaching). No content is kept.
  - `tools/operations/data-protection-impact-checks.yaml`: the same input on `propose-privacy-check-result` and the same output on `approve-privacy-check-result`. Both have `personal_data: false`.
- **`pt-finance`** (applied): `tools/operations/vendor-security-requirements.yaml` now has a `consumes` entry for `pt:event/outside-service-contracting/vendor-check-requested` on `bss:catalog/contract/security-policy-risk-to-purchasing-outside-services-vendor-check`. The operation is `propose-vendor-assessment-result`, the only operation that takes the request. The fact is copied from the emitter.
- **`tech-delivery-practices-tooling` (tech5-064)** (applied):
  - `tools/operations/vulnerability-tracking.yaml`, `record-advisory`: two `consumes` entries, `tech:event/contract-compatibility-checking/security-relevant-finding-referred` and `tech:event/openapi-specification-generation/security-relevant-finding-referred`. Both are on `tech:catalog/contract/api-documentation-contract-tooling-to-security-operations-incident-response-security-relevant-finding`, with counterpart `tech:subdomain/api-documentation-contract-tooling`. The input note is updated.
  - `knowledge-catalog/contracts/vulnerability-tracking.md`: the input row and "Cross-domain contracts it relies on" now name both events and the contract. This closes this note's step-1 open point "No contract or event yet for the tech5-064 row".
- **`bss-people-enablement` (bss5-053)** (applied):
  - `knowledge-catalog/capabilities/retention-schedule-management.md`, the older "Feedback on people-practice materials" line (now line 87, not 84): appended "A legal hold pauses the deletion (fifth open register, bss5-053)."
  - `knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md`, rule 2: bss5-053 added to the particular records whose deletion a hold pauses.
- **`bss-procurement-advisory` (bss5-014)** (applied): `knowledge-catalog/contracts/vendor-security-requirements.md`, open question 10, no longer names `bss.undecided.vendor-check-required`. It now says the code was retired in the fourth open register and is no longer cited here. The contract tables never cited it.

### Rows already done in step 1

- `bss-people-enablement`: the `requires` row to `recruiting-partner-search` in the DPIA contract was dropped in step 1 (bss5-040 B).
- `bss-marketing-analytics-enablement`: the "Retired reference material" schedule entry was written in step 1 (P-15 A). No figure is set.
- `mgmt-risk-compliance`: the `legal-hold-handling.yaml` input and `consumes` entry, and contract open question 11, were done in step 1 (mgmt5-010).
- `pt-product-ontology` (pt5-064): the "Research records" entry was written in step 1. Its id is `bss:catalog/capability/retention-schedule-management`, entry "Research records".

### Reviews asked of this domain (no file of this domain changes)

- **C-02, for `bss-procurement-advisory`:** The Board's answer (C-02 A) applies the privacy requirements to a sole trader's vendor record. It does not say whether a trading-name-only record is personal data in law; that needs evidence (P-21, E-01/E-02, US federal and Canada federal; states parked, E-03).
  - Until that evidence is in, follow bss4-054: a record or event that names the trading name only keeps `personal_data: false`.
  - A record that holds the individual's own name or contact details is `true`.
- **`emergency-access-used` (`mgmt-shared-operations`, mgmt5-074):** agree with `true`, because an account id may point to its holder. This is consistent with this note's step-1 review of `list-held-critical-accounts`.
- **pt5-031 flags (`pt-management`'s list):**
  - Agree with every flag as listed.
  - `record-hiring-ended`: `false` is acceptable only if it names the vacancy and no candidate or member. Otherwise keep `true`. Any change is `pt-management`'s.
  - This closes step 1's "pt5-031: not done".

### Rows not applied

- **Steward Business Support, still open 1 (mgmt5-012):** the older scenario in `legal-hold-handling.feature`, "In an outside fraud investigation Compliance holds the hold notice", is not applied. No source gives the new wording. It is for The Board or `mgmt-risk-compliance`.
- **Steward Business Support, still open 3:** `anonymised-pattern-sharing`, open question 3, is not applied. It is `bss-coaching-advice`'s file.

### Still needed from a steward or the main session

- **Main session:** run `generate_tools.py`. Three operations files changed: `data-protection-impact-checks`, `vendor-security-requirements` and `vulnerability-tracking`.
- **Cartographer:**
  - Coaching to Privacy row (bss5-034): "Stripped coaching pattern for the re-identification check; check passed or not", two-way, inside Business Support. The `bss-coaching-advice` notes imply it.
  - The tech5-064 row with its mirror.
- **Business Support steward:** widen `bss.declined.records-under-legal-hold` (bss5-053), as in step 1.
- **Checks:** this note records no check result. Stage 2 started `validate_tools.py` and `validate_catalog.py`, but neither result is written here. The main session's Step 3 checks still need to pass.
