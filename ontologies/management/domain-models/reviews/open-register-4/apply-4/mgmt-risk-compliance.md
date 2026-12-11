# Apply 4, Step 1: mgmt-risk-compliance

Risk & Compliance (Enterprise risk, Compliance, Disputes & claims), 11 December 2026. Everything changed is `status: draft`. Paths are under `ontologies/management/` unless stated. No checks were run: this agent has no shell, so `generate_tools.py`, `validate_catalog.py`, `validate_tools.py` and `generate_catalog_index.py` are still to run in Step 2.

## Changed

**P-02 (mgmt4-062): six risk-appetite categories.** The six categories (delivery and product; financial, including cash, capital, revenue concentration and fraud; technology and AI; security and privacy; legal and compliance; people and continuity, including key-person risk in aggregate, well-being and the continuity plan) are written in. Each category's sentence, level and tolerances are left open. No figure is given.
- `knowledge-catalog/capabilities/risk-appetite-reporting.md`, `knowledge-catalog/contracts/risk-appetite-reporting.md`, `knowledge-catalog/contracts/enterprise-risk-to-governance-risk-appetite-reporting.md`, `knowledge-catalog/contracts/risk-assessment-and-treatment.md`
- `tools/operations/risk-appetite-reporting.yaml`, `tools/operations/risk-assessment-and-treatment.yaml` (notes only)

**P-01 (mgmt4-061): settlement authority.** Disputes & claims decides a matter up to 1% of the annual operating budget. The CEO decides between 1% and 5%. A matter above 5% is material and goes to the board. The insurer's consent is needed where the policy requires it. The dollar amounts are set when the first operating budget is approved, and the flag "figure not checked" is kept.
- `knowledge-catalog/capabilities/dispute-settlement-and-resolution.md`, `knowledge-catalog/contracts/dispute-settlement-and-resolution.md` (guarantee 6, a material-matter output, the error row narrowed), `knowledge-catalog/specifications/dispute-settlement-and-resolution.feature` (new Scenario Outline on the three bands; new scenario "No limit is applied in dollars before the first operating budget")
- `knowledge-catalog/capabilities/supplier-claim-pursuit.md`, `knowledge-catalog/contracts/supplier-claim-pursuit.md`, `knowledge-catalog/capabilities/defence-direction.md`, `knowledge-catalog/contracts/defence-direction.md`
- `tools/operations/dispute-settlement-and-resolution.yaml`, `tools/operations/supplier-claim-pursuit.yaml` (notes)
- `knowledge-catalog/policies/disputes-and-claims-handled-in-disputes-claims.md`: point 7 (settlement authority) and point 8 (R-01, below) added.

**P-04 (mgmt4-064), R-01 (mgmt4-073), C-06: outside investigation of fraud implicating Accounting.**
- The investigator is chosen by comparing at least two firms (P-04).
- Before a hold on finance records is requested, the Compliance officer judges whether the matter is "implicated" and records that judgement in the hold request (R-01).
- On this branch the Records manager places the hold, and "what to preserve" goes to Records management & retention (C-06), no longer to Accounting & financial reporting.
- Files changed:
  - `knowledge-catalog/capabilities/controller-fraud-outside-investigation.md`
  - `knowledge-catalog/contracts/controller-fraud-outside-investigation.md`: new input; outputs re-routed; precondition 7; guarantees 14 and 15; guarantee 12 reworded.
  - `knowledge-catalog/specifications/controller-fraud-outside-investigation.feature`: three new scenarios and one renamed.
  - `tools/operations/controller-fraud-outside-investigation.yaml`
- New cross-domain contract `knowledge-catalog/contracts/compliance-to-records-management-retention-records-to-preserve.md` (from `mgmt:subdomain/compliance` to `bss:subdomain/records-management-retention`). It supersedes `knowledge-catalog/contracts/compliance-to-accounting-financial-reporting-records-to-preserve.md`, which is now `status: retired`. The id is kept, as ids must be.
- R-01 is also a conditional input on legal-hold requests in these files:
  - `tools/operations/lawsuit-and-claim-intake.yaml` (approve-legal-hold-request) and `tools/operations/government-inquiry-response.yaml` (request-legal-hold)
  - `knowledge-catalog/contracts/lawsuit-and-claim-intake.md` and `knowledge-catalog/contracts/government-inquiry-response.md`

**Enterprise risk register (mgmt4-040 option B, bss4-060, P-22/bss4-076, mgmt4-041, mgmt4-048, P-40).** Each team sends one risk report per quarter. A second report for the same quarter is declined, and a correction is taken as a note. A new risk raised between quarters waits for the next report, unless it cannot wait, in which case it is referred as an emergency. Security risks go through Security policy & risk. Every team uses the shared definition of team risk.
- `knowledge-catalog/contracts/enterprise-risk-register.md`: guarantees 14 and 15; error row for `mgmt.declined.team-risk-report-already-received`; OQ7.
- `knowledge-catalog/capabilities/enterprise-risk-register.md`: exception bullets. The entry already states P-32, which P-40 and pt4-082 rely on. How to merge the forms (mgmt4-048) is left to `mgmt-human-resources`.
- `knowledge-catalog/specifications/enterprise-risk-register.feature`: two new scenarios.
- `tools/operations/enterprise-risk-register.yaml`: guarantees 14 and 15, and the new error code.

**Risk insight event (mgmt4-041, bss4-061).** The tool design now emits `mgmt:event/risk-insight-sharing/risk-insight-issued`.
- `tools/operations/risk-insight-sharing.yaml`: new events block emitting the event.
- `knowledge-catalog/contracts/risk-insight-sharing.md` and `knowledge-catalog/contracts/enterprise-risk-to-bss-project-management-team-risk-report.md`: the event, the declined second report, and the error row.

**Continuity inputs (mgmt4-056).** Enterprise risk now takes three inputs:
- Standards sends backup and recovery requirements (row 1, option A).
- Workplace technology & support sends emergency access facts, never credentials (row 2).
- Product Team SRE (`pt:subdomain/sre`) sends recovery results, as a report and never as a gate (row 3).

The code `mgmt.undecided.continuity-input-link-not-agreed` was removed from my files.
- `knowledge-catalog/contracts/corporate-continuity-planning.md`, `knowledge-catalog/capabilities/corporate-continuity-planning.md`, `tools/operations/corporate-continuity-planning.yaml`
- `knowledge-catalog/contracts/continuity-plan-exercising.md`, `knowledge-catalog/capabilities/continuity-plan-exercising.md`, `tools/operations/continuity-plan-exercising.yaml`

**Reserved matters (bss4-049).** Obligations register publication receives every reserved matter a team refers. A trade matter passes on to the Trade compliance programme.
- `knowledge-catalog/contracts/obligations-register-publication.md` (guarantee 11), `knowledge-catalog/capabilities/obligations-register-publication.md`, `knowledge-catalog/specifications/obligations-register-publication.feature` (new scenario), `tools/operations/obligations-register-publication.yaml`
- `knowledge-catalog/contracts/trade-compliance-programme.md`, `tools/operations/trade-compliance-programme.yaml`

**Capital raise, stage 6 (mgmt4-051).** At stage 6 the Compliance check covers what is filed and anything changed since the stage 3 check.
- `knowledge-catalog/capabilities/outbound-disclosure-compliance-check.md`, `knowledge-catalog/contracts/outbound-disclosure-compliance-check.md`

**Competency questions (mgmt4-001).** Retest notes were added in `domain-models/competency-questions.md` to mgmt-supplierclaim-02, mgmt-lawsuit-02, mgmt-keypersoncontinuity-01, mgmt-standardapproval-03 (Enterprise risk part), mgmt-emergency-03, mgmt-peoplerisk-04 (stage 6 part) and mgmt-portfolio-04 (register part).

**TODO descriptions (mgmt4-002).**
- `tools/permissions.yaml`: 16 of my permissions described and marked `described: true`. They cover controller fraud (5), dispute settlement (2), emergency (3), the late-report follow-up in the enterprise risk register (1), government inquiry (3), insurance (1) and the obligations register (1).
- `tools/access-capabilities.yaml`: 7 of my access capabilities given a label and description and marked `described: true`.

## Graph changes needed

- Add an edge: `mgmt:journey/capital-raise` `uses` `mgmt:capability/outbound-disclosure-compliance-check`, with `props.stage: 6`. Edge note: "at stage 6 the check covers what is filed and anything changed since the stage 3 check" (mgmt4-051).
- Add a `Document` node for `mgmt:catalog/contract/compliance-to-records-management-retention-records-to-preserve`, with `documented_by` and `relates_to` edges like those of the contract it supersedes. Mark the old contract node (`...compliance-to-accounting-financial-reporting-records-to-preserve`) retired, and move or drop its edges to Accounting & financial reporting.
- Carried over from apply 3, if not yet done: relabel `mgmt:role/disputes-and-claims-coordinator` to "Disputes and claims lead" (R-18). The label changes, the id stays.
- No new roles.

## Error codes needed

- **Retire** `mgmt.undecided.continuity-input-link-not-agreed` once the three rows of mgmt4-056 are drawn. It is still cited in `knowledge-catalog/capabilities/backup-and-recovery-requirements-approval.md` (about line 103) and `tools/operations/backup-and-recovery-requirements-approval.yaml` (about line 88), both `mgmt-shared-operations` files, and in the competency questions.
- **Narrow** `mgmt.undecided.settlement-decision-authority` and `mgmt.undecided.claim-pursuit-decision-authority` to "the dollar values of the 1% and 5% shares are not set until the first operating budget is approved".
- **Widen** `mgmt.declined.team-risk-report-already-received`: add `mgmt:catalog/contract/enterprise-risk-register` (and `team-risk-reporting`, per FINAL-SET) to "Raised by". Its "what next" follows option B: the first report stands, a correction goes in as a note, a new risk waits for the next quarter or is referred as an emergency.
- **Widen** `mgmt.declined.outside-investigator-not-qualified` to cover a failure of the P-04 selection method (fewer than two firms compared, or the board's confirmation missing when a founder or a board member is implicated).
- **Widen** `mgmt.not-permitted.fraud-hold-notice-outside-compliance`: add the new records-to-preserve contract to "Raised by".
- **Retire** `bss.undecided.reserved-matter-referral` (Business Support steward), now that bss4-049 is settled.

## Context-map links implied

- mgmt4-056, Management map, inside the team:
  - Standards to Enterprise risk: "backup and recovery requirements".
  - Workplace technology & support to Enterprise risk: "emergency access facts, never credentials".
- mgmt4-056, in both the Management and the Product Team maps: SRE (Product Teams) to Enterprise risk: "recovery results; a report, never a gate".
- C-06, widen two existing rows to add "which records to preserve when the Records manager places a hold on finance records":
  - Management map: the Business Support Team ↔ Compliance row on legal hold requests.
  - Business Support map: the Records management & retention row on legal hold requests.
- C-06: the Management row from Compliance to Accounting & financial reporting no longer carries "what to preserve" on this branch.
- mgmt4-041: no new row. The existing two-way team-risk-report rows carry the event.

## Other domains' files

- `mgmt-finance-investor-relations`: `tools/operations/finance-system-configuration.yaml` (about lines 324 to 328) consumes `records-to-preserve-named` on the retired contract. Remove that entry or repoint it.
- `bss-data-management-security`:
  - Add a consumes entry for `mgmt:event/controller-fraud-outside-investigation/records-to-preserve-named` on an operation of `bss:capability/legal-hold-handling`.
  - In `ontologies/business-support/knowledge-catalog/contracts/legal-hold-handling.md`, make OQ11 name the new contract.
- `bss-team-management`: add a consumes entry for `mgmt:event/risk-insight-sharing/risk-insight-issued` in `ontologies/business-support/tools/operations/team-risk-reporting.yaml`. The Product Team and Technical Team team-management agents can follow later.
- `pt-management`: retire `pt.undecided.team-risk-reporting-cycle-not-defined`, because the enterprise-risk-register entry states P-32.
- `mgmt-strategy-governance`: the risk-appetite-setting entry (about lines 61 and 84) and its contract (about line 88) should take the six categories.
- `mgmt-shared-operations`: the backup-and-recovery-requirements-approval entry and tool design should drop the retired code (see Error codes).
- `mgmt-team-management`: add Management team-risk-reporting's inputs to the P-32 list (mgmt4-042) and update its citation of the code.
- `mgmt-human-resources`: decide how the forms merge (mgmt4-048).
- Technical Team: the OQ2 of backup-and-recovery-requirements-proposal was left untouched.

## W rows done and not done

- mgmt4-012: **done**. The third open register was added to the sources of the catalog files changed for P-22. Tool designs have no sources field.
- mgmt4-001: **done for my questions** (7 retested; mgmt-supplierclaim-01 had already been retested by Finance).
- mgmt4-002: **done for my rows** (16 permissions, 7 access capabilities). `generate_tools.py` was not run first, because there is no shell. Step 2 should run it and check that the descriptions are kept.
- mgmt4-079 (E-07 research notes): **not done**. It needs `research-librarian` after the licence check (E-01 A, E-03).
- mgmt4-024 and mgmt4-030: S rows, so there is nothing to apply.
- tech4-051: nothing in my files (there is no off-boarding automation engineer in the Management graph or catalog).

## Open points

- To confirm: does the controller-fraud branch always count as "implicated" under R-01?
- On that branch, does anything still go to Accounting & financial reporting beyond the loss amount and the control failures?
- Which Business Support operation consumes the new records-to-preserve contract? Does a confirmation come back?
- Which context-map row carries a team's reserved-matter referral? Which operation takes it in? For now it is placed on hand-over-identification-request, marked "open".
- The trade-compliance input is placed on hand-over-counsel-question as the "nearest fit".
- The dollar figures for the 1% and 5% shares are set at the first operating budget.
- Each risk-appetite category's sentence, level and tolerances are not yet set.
- mgmt4-059: "no condition" on the Compliance check is recorded only in the round notes. It waits for a Standards decision.
- C15 is still parked.
- Checks not run: `generate_tools.py`, `validate_catalog.py`, `validate_tools.py`, and `generate_catalog_index.py` (the new contract needs the index regenerated).
