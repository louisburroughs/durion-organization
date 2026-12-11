# Apply notes: bss-procurement-advisory (fifth open register, step 1)

Domain: Procurement Advisory (Sourcing & purchasing advice, Vendor management advice). Capabilities owned: sourcing-options-advice, quote-comparison, budget-and-limit-guidance, purchase-requirements-definition, vendor-selection-guidance, vendor-performance-review-guidance, renewal-and-exit-advice, vendor-security-requirements-guidance, vendor-dependency-advice.

## Changed

- **bss5-027** `business-support/tools/operations/quote-comparison.yaml`: new operation `bss:operation/quote-comparison/publish-quote-comparison-template` (verb publish; caller and after-effect approver `bss:role/procurement-guidance-curator`; guarantees 6, 10; contract open question 9 for where it is published). Input note and open question updated. Contract `contracts/quote-comparison.md` open question 1 names the operation. Its permission `bss:permission/quote-comparison/publish-quote-comparison-template` is not yet in `permissions.yaml`: the main session regenerates.
- **mgmt5-028** `tools/operations/sourcing-options-advice.yaml`: `consumes` entry `mgmt:event/shared-vendor-contract-ownership/shared-vendor-listed` on `issue-sourcing-options`, counterpart `mgmt:subdomain/procurement`. No cross-domain contract exists for the row Procurement to Sourcing & purchasing advice, so `cross_domain_contract` points to the emitter's `mgmt:catalog/contract/shared-vendor-contract-ownership` (precedent: other consumes entries citing a capability contract). Input note, open questions and open_note updated. Contract and entry `sourcing-options-advice.md` (input table, open question 2, Context) now say the list arrives as that event; what stays open is how the vendors held for every product are known.
- **bss5-014** `contracts/renewal-and-exit-advice.md` (error section and open question 13) and `capabilities/renewal-and-exit-advice.md` (open question 5): the literal code `bss.undecided.vendor-check-required` removed; no file of this domain names it now.
- **bss5-012** `tools/permissions.yaml`: descriptions written, `described: true`, for `budget-and-limit-guidance/propose-…`, `…/approve-…`, `quote-comparison/issue-corrected-quote-comparison`, `renewal-and-exit-advice/issue-advice-not-ready-warning`. `tools/access-capabilities.yaml`: label and description for `bss:access/budget-and-limit-guidance`, `bss:access/quote-comparison`, `bss:access/renewal-and-exit-advice`.
- **bss5-049, R-05 (bss5-072)** `contracts/budget-and-limit-guidance.md` open question 2 and `capabilities/budget-and-limit-guidance.md` open question 4: stage 3 of `bss:journey/over-limit-purchase-advice` stated as settled (team-spending-decisions edge goes; above-limit-purchase-decision stays with above-limit-contract-signature after it; the Financial controller leaves; CEO decides, Corporate secretary records and returns); graph change left to the steward.
- **C-02 (bss5-061)** all nine tool designs, nine contracts' input tables, and the capability entries' "can a vendor be an individual" open questions: now "a vendor may be one person, a sole trader, recorded by trading name only; privacy requirements apply to that vendor record (The Board, C-02, bss5-061)". No `personal_data` flag changed: whether a trading-name-only record is personal data is left open for Privacy & data protection.
- **bss5-092** two-boards sweep: every "The Board" in this domain's 36 files is a decision citation; nothing to change.

## Graph changes needed

- `bss:journey/over-limit-purchase-advice` stage 3: remove `uses` edge to `mgmt:capability/team-spending-decisions`; keep `mgmt:capability/above-limit-purchase-decision` and `mgmt:capability/above-limit-contract-signature` (bss5-049).
- Same stage: remove `mgmt:role/financial-controller`; accountable `mgmt:role/chief-executive-officer`, contributing `mgmt:role/corporate-secretary` (R-05).
- No new role.

## Error codes needed

- Retire `bss.undecided.vendor-check-required` (bss5-014) once the other citers drop it (see below).
- None added or widened. `bss.undecided.shared-vendor-pointer-source` stays: it covers the vendors held for every product, still on no row.

## Context-map links implied

- Procurement (Management Team, Shared Operations) to Sourcing & purchasing advice (Business Support, Procurement Advisory), "Procurement's published list of shared vendors": already drawn in the Business Support map; label could name the event `shared-vendor-listed` (mgmt5-028). Mirror in the Management map to check (cartographer).

## Other domains' files

- `mgmt-shared-operations`: `management/tools/operations/shared-vendor-contract-ownership.yaml`: add `emits` entry for `mgmt:event/shared-vendor-contract-ownership/shared-vendor-listed` on `record-shared-vendor-listing`, counterpart `bss:subdomain/sourcing-purchasing` (mgmt5-028), so the consumes entry here is mirrored.
- `bss-people-enablement`: drop `bss.undecided.vendor-check-required` from `business-support/knowledge-catalog/contracts/external-training-programme-sourcing.md`, `capabilities/external-training-programme-sourcing.md`, `tools/operations/external-training-programme-sourcing.yaml` (bss5-014).
- `bss-data-management-security`: drop the same code from `business-support/knowledge-catalog/contracts/vendor-security-requirements.md` (bss5-014); and say whether a sole trader's trading-name-only record is personal data (C-02), which decides the `personal_data` flags in this domain's designs.

## W rows

- Done: bss5-027, bss5-014 (this domain's part), bss5-012 (this domain's TODOs), bss5-092 (nothing found), mgmt5-028 consumes entry.
- Not done: bss5-090 (research, the research librarian's under E-01); bss5-011 (nothing left for this domain).

## Open points

- No cross-domain contract for Procurement to Sourcing & purchasing advice; whose it is to write is not named.
- Where the quote-comparison template is published, and the template text itself, not recorded.
- Personal-data flags for a sole-trader vendor (C-02), for Privacy & data protection.

## Stage 2

- **Rows from other domains addressed to my files:** none. A search of every file in `apply/` for `bss-procurement-advisory` and this domain's nine capability slugs found only my own notes; the steward and cartographer notes name no change to my files.
- **Tool-check error fixed (applied):** `business-support/tools/operations/quote-comparison.yaml`, `bss:operation/quote-comparison/publish-quote-comparison-template` failed "an AI-autonomous command is unattended with review after effect" (named in `apply/steward-management.md`). Added `mode: deterministic`, the capability's graph secondary mode (`mode_secondary: [deterministic]`): publishing the fixed table of contract guarantee 10 (P-15, bss4-069) takes no AI judgment, and the Procurement guidance curator stays the caller and the after-effect approver. Precedent: `renewal-and-exit-advice.yaml`, `issue-advice-not-ready-warning`. Steward to confirm the mode with the points to confirm.
- **Checks:** `validate_catalog.py` reports 0 errors; `validate_tools.py` now passes (OK). Its warning that `bss:permission/quote-comparison/publish-quote-comparison-template` had a TODO description is fixed: description written in `business-support/tools/permissions.yaml`, `described: true` (applied).
- **Checked, nothing to do:** the steward applied the stage 3 graph change for `bss:journey/over-limit-purchase-advice` (bss5-049, R-05). `mgmt-shared-operations` added the `shared-vendor-listed` output to `bss:subdomain/sourcing-purchasing` (mgmt5-028), mirroring my `consumes` entry. `bss.undecided.vendor-check-required` is no longer in `vendor-security-requirements.md` or `external-training-programme-sourcing.md`.
- **Still needed from a steward / main session:** run `generate_tools.py --check` after the mode change; `competency-questions.md` still cites `bss.undecided.vendor-check-required` (steward-business-support open point 2).
