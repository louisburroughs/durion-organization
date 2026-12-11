---
id: mgmt:review/open-register-5/apply/mgmt-risk-compliance
status: draft
owner: Management Team (Risk & Compliance)
---

# Fifth open register apply, step 1: mgmt-risk-compliance

Risk & Compliance (Enterprise risk, Compliance, Disputes & claims). Only this domain's files were changed. No script was run except the read-only checks `validate_tools.py` and `validate_catalog.py`: neither reports an error in this domain's files, apart from the two new permissions that wait for `generate_tools.py`.

## Changed

All paths are under `ontologies/management/`.

- **P-01 (mgmt5-041), claims limit dollar amounts recalculated each year:** `knowledge-catalog/policies/disputes-and-claims-handled-in-disputes-claims.md` (point 7, open questions, footnote 7, sources); `knowledge-catalog/capabilities/dispute-settlement-and-resolution.md` (open question, sources); `knowledge-catalog/contracts/dispute-settlement-and-resolution.md` (open question 1, sources); `knowledge-catalog/contracts/defence-direction.md` (error row). No dollar figure is given; the first values are still set at the first operating budget.
- **P-06 (mgmt5-046), risk appetite wording:** the six sentences, levels and tolerance measures, `status: draft`, with the flag "needs evidence" on the level words, in `knowledge-catalog/capabilities/risk-appetite-reporting.md` (Exceptions, open question 1, sources). Short form in the Inputs rows and open questions of `contracts/risk-appetite-reporting.md`, `contracts/enterprise-risk-to-governance-risk-appetite-reporting.md` and `contracts/risk-assessment-and-treatment.md`. The thresholds are not set: they are for The Board to set after four quarterly team risk reports.
- **mgmt5-015, reserved-matter intake:** new operation `mgmt:operation/obligations-register-publication/record-reserved-matter-referral` (command; caller and approver `mgmt:role/compliance-officer`; approval before effect, because the capability is AI-led and human-approved; guarantees 5, 6, 11; marked open, a Proposal) in `tools/operations/obligations-register-publication.yaml`. The referral input is removed from `hand-over-identification-request`. The input's `from` is `open`, because the tool check accepts only a graph node there; its note names the team-level row word for word. Updated `contracts/obligations-register-publication.md` (Inputs row, open question 8, sources) and `capabilities/obligations-register-publication.md` (the referral bullet, sources).
- **mgmt5-016, trade matter intake:** new operation `mgmt:operation/trade-compliance-programme/record-referred-trade-matter` (command; caller `mgmt:role/trade-compliance-officer`; AI-assisted, so no approval block; guarantees 4 and 7; marked open, a Proposal) in `tools/operations/trade-compliance-programme.yaml`. The referred matter is removed from `hand-over-counsel-question`'s input. `contracts/trade-compliance-programme.md` gets a new guarantee 7, an updated Inputs row and a source line.
- **mgmt5-010 and mgmt5-011, C-06 route:** `contracts/compliance-to-records-management-retention-records-to-preserve.md`. `propose-hold-scope` is named as the receiving operation. The "Nothing else back" row becomes the confirmation: the notice to suspend disposal from `approve-hold-scope`, with no new event or row. Open questions 1 and 2 are marked decided, and the Links and sources are updated.
- **mgmt5-012 and mgmt5-013 (L4-21), fraud branch:** `capabilities/controller-fraud-outside-investigation.md` (the stale bullet "told only what to preserve" is replaced, open question 6 is settled, sources). `contracts/controller-fraud-outside-investigation.md` (open question 6, sources). `specifications/controller-fraud-outside-investigation.feature`: the last step of the scenario "Compliance holds the hold notice and only what to preserve leaves Compliance" now reads that Accounting & financial reporting gets nothing about the hold.
- **pt5-030, recovery results:** I agree, as the receiving side, `pt:catalog/contract/sre-to-enterprise-risk-recovery-results` and the event `pt:event/recovery-exercising/recovery-results-reported`. I added the `consumes` entry, operation `propose-continuity-plan`, in `tools/operations/corporate-continuity-planning.yaml` and updated its open question. In `contracts/corporate-continuity-planning.md` I updated the Inputs row, open question 3 and the sources.
- **mgmt5-033:** recorded in `contracts/corporate-continuity-planning.md` open question 3 that there is no cross-domain contract for rows 1 and 2.
- **tech5-034 and mgmt5-081, team-report contracts:**
  - The Technical contract `contracts/enterprise-risk-to-tech-project-management-team-risk-report.md` was written by `tech-team-management`. I agreed its Proposal and updated open question 1.
  - I added the `consumes` entry for `tech:event/team-risk-reporting/team-risk-report-approved` in `tools/operations/enterprise-risk-register.yaml`.
  - I added an `emits` entry for `risk-insight-issued` on that contract in `tools/operations/risk-insight-sharing.yaml`.
  - **New:** `contracts/enterprise-risk-to-pt-project-management-team-risk-report.md`, the Product Team's team-report contract, in the Business Support contract's form. Its event id is a Proposal: `pt:event/team-risk-reporting/team-risk-report-handed-over`. I added an `emits` entry for `risk-insight-issued` on it in `risk-insight-sharing.yaml` and updated that file's open question.
- **P-16 (bss5-065):** `capabilities/enterprise-risk-register.md` now says that a merge sends no reason, and that a reason comes only when a line is withheld (periods and "withheld under P-15" only). The number of periods is for The Board to set.
- **bss5-058 (X2), bss5-059, pt5-044:** `capabilities/enterprise-risk-register.md` gets one bullet covering three points. "Security" means one thing in every team's report: a summary line that points to Security policy & risk, not a rated team-risk entry. The one-report-a-quarter rule applies to the Technical Team. The Product Team sends only its quarterly report.
- **pt5-022:** its condition is met. The enterprise risk register entry (the P-32 bullet) and its contract (guarantee 13) state P-32. No file was changed for it.
- **mgmt5-069:** I wrote the 16 TODO permission descriptions of this domain's operations in `tools/permissions.yaml` and marked them `described: true`. The two new permissions appear only after `generate_tools.py`, and their descriptions are still to be written.
- **mgmt5-086, two-boards sweep:** I searched every entry, contract, specification, policy and tool design of this domain's 27 capabilities, plus the Enterprise risk and Compliance cross-domain contracts, for "The Board". Every hit is a decision citation ("confirmed by The Board…", "The Board, C-14"), which is kept. No human-team step said "to The Board", so no wording changed.

## Graph changes needed

None. No role answer names a role missing from the graph. The new operations are not graph nodes.

## Error codes needed

- **Widen (meaning only):** `mgmt.not-permitted.fraud-hold-notice-outside-compliance`. Its meaning in `knowledge-catalog/contracts/errors.md` still says Accounting & financial reporting "is told only what to preserve". Under mgmt5-012 and L4-21 it should read: "Anything about the hold (the hold notice, the hold request, the Compliance officer's judgement or which records to preserve) is asked for by, or is to go to, Accounting & financial reporting where it may be implicated. Compliance keeps the notice, and what to preserve goes to Records management & retention." The steward's.
- Nothing to retire or add. The new operations cite no new code.

## Context-map links implied

1. **mgmt5-015** (Management map, Management Team side; team-level): "Any team (the subdomain that refers, named in the message) | Compliance | A reserved matter the team refers itself after Business Support's compliant-path design named it reserved (Q-046; referred, not escalated) | Into the Management Team".
2. **mgmt5-012 and mgmt5-014**, Management map row Compliance to Accounting & financial reporting (now line 87). Label: "Fraud-prevention strategy; from an outside fraud investigation, only the established loss amount and the control failures to correct (never the findings in full); on a hold on finance records, the hold request with the Compliance officer's recorded judgement (R-01). Where Accounting may be implicated, nothing about the hold travels on this row: not the hold request, not the judgement and not what to preserve. All of it goes to Records management & retention (C-06)." Note column: "Accounting & financial reporting is always treated as implicated when the Financial controller is suspected (L4-21)".
3. **mgmt5-014**, the matching rows: Management map line 432 (Business Support Team, Compliance) and Business Support map line 415 (Records management & retention). Replace "Accounting & financial reporting is told only what to preserve" with "Accounting & financial reporting is given nothing about the hold (L4-21; C-06; fifth open register mgmt5-012); the notice is also Compliance's confirmation that the hold is placed (mgmt5-010)".
4. **bss5-047**, the existing legal-hold row Business Support Team and Compliance, in both maps. Add the R-01 wording, keeping "never the matter behind it" (L4-21). Add the two-way line "Regulatory & compliance advisory | Legal's question whether Accounting may be implicated in a hold on finance records ⇄ the Compliance officer's judgement (R-01) | Two-way", mirrored in the Management map.
5. **P-16**: Service usage & demand reporting (Business Support; Team usage reporting) to Enterprise risk (Management): "Reason a confidential-service line was withheld under P-15: the periods and 'withheld under P-15' only, never a count or a team | Into the Management Team". Draw it in both maps.
6. **mgmt5-081**: no new row. The Product Team row (Management map line 333; Product Team map line 285) now has `mgmt:catalog/contract/enterprise-risk-to-pt-project-management-team-risk-report`.

## Other domains' files

| File | Change | Owner |
| --- | --- | --- |
| `ontologies/business-support/tools/operations/legal-hold-handling.yaml` | `propose-hold-scope`: add the input "Which records to preserve" from `mgmt:subdomain/compliance`, on contract `mgmt:catalog/contract/compliance-to-records-management-retention-records-to-preserve`, and a `consumes` entry for `mgmt:event/controller-fraud-outside-investigation/records-to-preserve-named` (mgmt5-010) | `bss-data-management-security` |
| `ontologies/business-support/knowledge-catalog/contracts/legal-hold-handling.md` | Open question 11: the receiving operation is `propose-hold-scope`, and the confirmation is the `approve-hold-scope` notice (mgmt5-010) | `bss-data-management-security` |
| `ontologies/technical/tools/operations/team-risk-reporting.yaml` | `emits` `tech:event/team-risk-reporting/team-risk-report-approved` from `approve-team-risk-report`, and `record-risk-insight` `consumes` `mgmt:event/risk-insight-sharing/risk-insight-issued`, both on `mgmt:catalog/contract/enterprise-risk-to-tech-project-management-team-risk-report` (tech5-034) | `tech-team-management` |
| `ontologies/product-team/tools/operations/team-risk-reporting.yaml` | `emits` `pt:event/team-risk-reporting/team-risk-report-handed-over` (Proposal) from `hand-over-team-risk-report`, and `record-risk-insight` `consumes` `risk-insight-issued`, both on `mgmt:catalog/contract/enterprise-risk-to-pt-project-management-team-risk-report`. Remove `pt.undecided.team-risk-reporting-cycle-not-defined` from `propose-team-risk-report` (pt5-022) | `pt-management` |
| `ontologies/product-team/knowledge-catalog/contracts/team-risk-reporting.md` | Line 91 error row and the open question that wait on Enterprise risk's policy content: the condition is met (pt5-022); link the new team-report contract | `pt-management` |
| `ontologies/product-team/knowledge-catalog/contracts/sre-to-enterprise-risk-recovery-results.md` | Take off the Proposal mark and close open question 1: the receiving side agrees, and the `consumes` entry is in `corporate-continuity-planning.yaml` (pt5-030) | `pt-product-development` |
| `ontologies/management/knowledge-catalog/{capabilities,contracts,specifications}/risk-appetite-setting.*` | Carry P-06: each category's sentence, level and tolerance measures, as in `capabilities/risk-appetite-reporting.md`; thresholds for The Board after four quarterly team risk reports | `mgmt-strategy-governance` |
| `ontologies/management/knowledge-catalog/policies/people-risk-reported-in-aggregate-only.md` | Point 5: add the P-16 sentence (a merged confidential-service line sends no reason; a withheld line sends periods and "withheld under P-15" only) | `mgmt-human-resources` (shared policy) |
| `ontologies/management/knowledge-catalog/contracts/errors.md` | Widen `mgmt.not-permitted.fraud-hold-notice-outside-compliance` as above | steward (Management) |

## W rows done and not done

- **Done:** mgmt5-014 (label wording above; the cartographer edits the rows), mgmt5-069 (this domain's 16 existing TODO descriptions), mgmt5-081 (the Product Team contract written and the Technical one wired), mgmt5-086 (sweep: nothing to change), pt5-022 (condition confirmed met; retiring the code is the Product Team's), pt5-030 (ids agreed, `consumes` added).
- **Not done:**
  - mgmt5-068: per the register, Risk & Compliance's seven questions were already retested; none is flagged new for this domain.
  - mgmt5-069 for the two new permissions: they wait for `generate_tools.py`.
  - mgmt5-077: the research notes need the research librarian's licence check first (E-02).
  - mgmt5-081 for the Management Team's own row (Project management to Enterprise risk): see Open points.

## Open points

1. **P-06:** the financial category names three measures, but P-22 (third open register) allows "up to two measurable tolerances". Either P-22's limit is widened or one measure is dropped. A question for The Board.
2. **P-06:** the level words (averse, cautious, open) still need evidence. The appetite still needs the board of directors' approval before precondition 1 of `risk-appetite-reporting` holds.
3. **mgmt5-081:** the Management Team's own team-report row runs between two Management domains (Team Management and Risk & Compliance). No decision says whether it gets a cross-domain contract; the mgmt5-033 decision covered only the break-glass and recovery rows. To settle with `mgmt-team-management`. Until then `mgmt:operation/team-risk-reporting/record-risk-insight` has no `consumes` entry.
4. **P-16:** no source names which Enterprise risk operation takes in the withheld-line reason (probably `record-risk-report`, but not decided). No `consumes` entry was added.
5. **No scenario yet** for `record-reserved-matter-referral`, `record-referred-trade-matter` or the new guarantee 7 of `trade-compliance-programme`. What Compliance does with a recorded referral that is not a new or changed obligation is still open (`obligations-register-publication` contract, open question 8).
6. **P-01:** the dollar values still wait for the first operating budget. Jurisdiction-dependent points stay parked under E-03.

## Stage 2

Rows addressed to `mgmt-risk-compliance` in the other notes in `apply/`. Paths are under `ontologies/management/`.

### Rows applied

- **bss5-022, from `bss-team-management`** (applied). `tools/operations/emergency-declaration-and-coordination.yaml`: a `consumes` entry for `bss:event/escalation-to-management-team/emergency-referred` on `record-emergency-declaration`, contract `bss:catalog/contract/consensus-decisions-escalation-to-enterprise-risk-emergency-referral`, counterpart `bss:subdomain/consensus-decisions-escalation`. The referral input's note and the events open question now name Business Support's Consensus decisions & escalation.
- **mgmt5-081, from `mgmt-team-management`** (applied). New `knowledge-catalog/contracts/enterprise-risk-to-project-management-team-risk-report.md` (cross-domain, inside the Management Team, draft) for the existing row Project management to Enterprise risk (context map section 1), in the form of the other teams' report contracts. It names `mgmt:operation/team-risk-reporting/record-risk-insight` as the consumer of `risk-insight-issued`. The report's event id is a Proposal: `mgmt:event/team-risk-reporting/team-risk-report-handed-over`, needing agreement from `mgmt-team-management`. `tools/operations/risk-insight-sharing.yaml`: a fourth `emits` entry for `risk-insight-issued` on the new contract, counterpart `mgmt:subdomain/project-management`; the open question is updated. `knowledge-catalog/contracts/risk-insight-sharing.md`: the Outputs row names the Management consumer, Links list all four team-report contracts, sources added. This closes step 1 open point 3.
- **pt5-030, from `pt-product-development`** (already done in step 1): the `consumes` entry is in `corporate-continuity-planning.yaml`. `continuity-plan-exercising.yaml` reads the recovery results from the plan's inputs, not from the row, so it needs no `consumes` entry.
- **tech5-034, from `tech-team-management`** (already done in step 1): the `emits` entry on the Technical contract is in `risk-insight-sharing.yaml`.
- **mgmt5-081 for the Product Team, from `pt-management`** (already done in step 1): `enterprise-risk-to-pt-project-management-team-risk-report.md`.

### Rows not applied

- **pt5-022, from `pt-management`: a `policies/` entry stating P-32** (not applied: no source names a policy file, and APPLY.md lets a policy answer go into the capability entry it governs). P-32 is stated in `capabilities/enterprise-risk-register.md` (Exceptions, the P-32 bullet, which calls itself "Enterprise risk's policy content") and in `contracts/enterprise-risk-register.md` guarantee 13. The condition of pt5-022 is met; retiring the code is the Product Team's.
- **P-16, from `bss-service-management`: the receiving operation and role for the withheld-line reason** (not applied: no source names them). Step 1 open point 4 stands.
- **mgmt5-012, from `steward-business-support` and `bss-data-management-security`: the Business Support scenario "In an outside fraud investigation Compliance holds the hold notice"** (not applied: the file is Business Support's and no source gives the new wording). This domain's own scenario was changed in step 1.

### Still needed from a steward or another agent

- `mgmt-team-management`: in `tools/operations/team-risk-reporting.yaml`, agree or rename the Proposal event `mgmt:event/team-risk-reporting/team-risk-report-handed-over` and add an `emits` entry from `hand-over-team-risk-report`, and a `consumes` entry for `risk-insight-issued` on `record-risk-insight`, both on `mgmt:catalog/contract/enterprise-risk-to-project-management-team-risk-report`. Then this domain adds the `consumes` entry for the report in `enterprise-risk-register.yaml`.
- Steward (Management): a `documented_by` Document node for `mgmt:contract/enterprise-risk-to-project-management-team-risk-report`, if kept for the other team-report contracts (ends `mgmt:subdomain/project-management`, `mgmt:subdomain/enterprise-risk`).
- `continuity-plan-exercising.yaml` open question 3 still says a Product Team's recovery results cross no context-map row, while its input note names the row SRE to Enterprise risk (mgmt4-056). No row asked for a change; left for this domain's next pass.
