# Apply 3: Human Resources (`mgmt-human-resources`)

Step 1 of `APPLY-3.md`, for the Human Resources domain only. All the files below are `status: draft`. No checks were run because this environment had no shell. Ids, paths and error codes were checked by search instead. The stewards must run the eight checks and `python3 scripts/generate_tools.py`: caller roles, events, outputs and guarantee lists changed in several operations files.

My files describe no team escalation, so the E-0 to E-3 wording needed no fix. CLAUDE.md now states that the Management agents decide a team's unresolved matter (binding, except on a hiring decision). Nothing in my domain says otherwise.

## Changed

All paths are under `ontologies/management/`.

**New cross-domain contracts** (`knowledge-catalog/contracts/`):

- `talent-acquisition-to-bss-membership-hiring-hire-outcomes.md`: carries approval, decline on a published condition and the selected person's withdrawal to the Business Support Team (mgmt3-057, mgmt3-058 (c)).
- `talent-acquisition-to-tech-membership-hiring-hire-outcomes.md`: carries the same three outcomes to the Technical Team (A7). The receiver is `tech:capability/hiring-within-corporate-procedures`.
- `employment-separation-to-responsibilities-tmlus-case-start-notice.md` (mgmt3-015).
- `employment-separation-to-pt-responsibilities-tmlus-case-start-notice.md` (pt3-013).
- `employment-separation-to-bss-responsibilities-tmlus-case-start-notice.md` (bss3-015).
- `employment-separation-to-tech-responsibilities-tmlus-case-start-notice.md` (tech3-015).

**New hire intake** (mgmt3-057, mgmt3-058, mgmt3-059, mgmt3-064 A, P-43):

- `tools/operations/new-hire-intake.yaml`:
  - Outcomes now go to every hiring team.
  - A withdrawn record is closed as "withdrawn, not used".
  - Six emits entries were added.
  - No hire is approved until the conditions of employment are published.
- `contracts/new-hire-intake.md`: new guarantees 13 and 14.
- `specifications/new-hire-intake.feature`: three new scenarios, and wider Examples.
- `capabilities/new-hire-intake.md`.
- `contracts/conditions-of-employment-publication.md`: new guarantee 6 (mgmt3-064 A). New Related rows: insurance programme management and risk assessment and treatment each `precedes` this capability (mgmt3-027).

**Bonus payout** (pt3-049, P-47, P-59, A10):

- `contracts/bonus-payout.md`: new guarantee 9 (a revision is made by a new record, and a difference is never recovered) and guarantee 10 (the bonus counts in the regular rate for overtime, US federal).
- `specifications/bonus-payout.feature`: three new scenarios.
- `tools/operations/bonus-payout.yaml`.
- `capabilities/bonus-payout.md`.
- `policies/bonus-and-the-regular-rate-of-pay.md`: new section "How Durion applies it (draft)".

**Aggregate people-risk reporting** (P-15, mgmt3-025):

- `contracts/aggregate-people-risk-reporting.md`: a group of fewer than 5 people is not reported.
- `capabilities/aggregate-people-risk-reporting.md`: the capability is no longer used at stage 5 of the key-person dependency journey.
- `specifications/aggregate-people-risk-reporting.feature`.
- `tools/operations/aggregate-people-risk-reporting.yaml`.
- `contracts/organizational-well-being-to-enterprise-risk-aggregate-people-risk.md`.

**Termination case start** (mgmt3-015 and the team mirrors):

- `tools/operations/termination-decision.yaml`: four emits entries for `mgmt:event/termination-decision/case-start-notified`, one for each new contract.
- `contracts/termination-decision.md`.

**Offboarding** (mgmt3-042 B, P-45, R-24):

- `contracts/offboarding.md`: a new output to Workplace technology & support carries the device id and asset status. A device counts as not returned after 10 business days.
- `tools/operations/offboarding.yaml`: `record-device-not-returned-decision` gains that output. The event id is proposed in a note only (see Other domains' files).

**Corrective outcome decisions** (R-21): the Employment and separation officer decides the outcome. Changed:

- `tools/operations/corrective-outcome-decisions.yaml`
- `contracts/corrective-outcome-decisions.md` (new guarantee 9)
- `specifications/corrective-outcome-decisions.feature` (new scenario)
- `capabilities/corrective-outcome-decisions.md`

**Complaint intake** (R-25):

- `contracts/complaint-intake.md`: new guarantee 13.
- `tools/operations/complaint-intake.yaml`.
- `capabilities/complaint-intake.md`.
- `specifications/complaint-intake.feature`: new scenario.

**Role and pay frameworks** (P-41, R-33):

- `contracts/role-and-pay-frameworks.md`:
  - New guarantee 12: one US rate for now.
  - New guarantee 13: the board sets a successor CEO's or CTO's base pay, and the Corporate secretary records it.
- `specifications/role-and-pay-frameworks.feature`: two new scenarios.
- `policies/published-roles-and-base-pay.md`: new points 7 and 8.
- `capabilities/role-and-pay-frameworks.md`.
- `capabilities/pay-and-reward-decisions.md`.
- `contracts/pay-and-reward-decisions.md`.

**Retention and waiting periods** (P-43, P-73, P-74):

- `contracts/employment-eligibility-verification.md` and `tools/operations/employment-eligibility-verification.yaml`.
- `contracts/pre-employment-background-check.md` and `tools/operations/pre-employment-background-check.yaml`.
- `contracts/technical-team-placement.md` and `tools/operations/technical-team-placement.yaml`.

**Budget procedures** (P-19):

- `policies/hiring-within-corporate-procedures.md`: new point 7.
- `capabilities/hiring-procedures.md`.

**Descriptions** (mgmt3-023):

- `tools/permissions.yaml`: 11 Human Resources descriptions written.
- `tools/access-capabilities.yaml`: 8 Human Resources labels and descriptions written: advancement outcome intake, HR/payroll system configuration, new hire intake, offboarding, pay and reward decisions, payroll tax withholding, Technical Team placement and termination decision.
- All 19 are marked `described: true`.

## Graph changes needed

- Remove the stage-5 `uses` edge `mgmt:journey/mgmt-key-person-dependency` → `mgmt:capability/aggregate-people-risk-reporting`. Reword the journey outcome to say that any remaining dependency goes into the team's own risk report (mgmt3-025, D-04).
- Add two `precedes` edges to `mgmt:capability/conditions-of-employment-publication`:
  - from `mgmt:capability/insurance-programme-management`;
  - from `mgmt:capability/risk-assessment-and-treatment`.
  - Condition on each: "only where an insurer or the risk position requires a condition of employment". Keep the existing `relates_to` edges (mgmt3-027).
- Add `mgmt:role/employment-and-separation-officer` to stage 6 of `mgmt:journey/workplace-leaver-recovery` (mgmt3-031).
- Add `owned_by` `mgmt:capability/corrective-outcome-decisions` → `mgmt:role/employment-and-separation-officer` (R-21). No `owned_by` edge exists today. The investigator `mgmt:role/employee-relations-investigator` stays a contributor (`relates_to`).
- Close the stage-2 gap of `mgmt:journey/conduct-complaint` (R-25).
- Add `Document` nodes and `documented_by` edges for the six new contracts, if the convention requires them for cross-domain contracts.
- Add typed edges for the new events, if the steward wants them in the graph:
  - `mgmt:capability/new-hire-intake` `triggers` `bss:capability/hiring-under-corporate-procedures`;
  - `mgmt:capability/new-hire-intake` `triggers` `tech:capability/hiring-within-corporate-procedures`;
  - `mgmt:capability/termination-decision` `triggers` the TMLU record-keeping capability of each team.
- No new roles are needed.

## Error codes needed

- **Narrow** `mgmt.undecided.outcome-decider-named-in-complaint` to mean "the Employment and separation officer is named in the complaint" (R-21).
- **Narrow** `mgmt.undecided.intake-recipient-named-in-complaint` to mean "no holder of the intake role is free of the complaint" (R-25).
- **Reword** `mgmt.undecided.high-wage-area-adjustment` to say that a high-wage-area adjustment will be decided later and one US rate applies meanwhile (P-41).
- **Keep** `mgmt.not-ready.termination-case-not-prepared`, `mgmt.declined.published-condition-not-met`, `mgmt.withdrawn.selected-person-withdrew` and `mgmt.undecided.conditions-not-defined`. The new contracts cite them, and all are already defined in `knowledge-catalog/contracts/errors.md`.
- **No code to add** for a bonus difference that is not recovered (P-47): it is a guarantee, not a failure.

## Context-map links implied

- **Talent acquisition (Management) → Membership & hiring (Business Support):** widen the label of Management context-map row 157 to "approval, decline or the selected person's withdrawal" (mgmt3-057). Mirror it in the Business Support map.
- **Talent acquisition (Management) ⇄ Membership & hiring (Technical):** make the link two-way, carrying hire outcomes back to the Technical Team. Change Technical context map line 284 and its Management mirror at line 441 (A7).
- **Workplace technology & support ⇄ Employment & separation (both Management):** make the C-20 row (Management line 174) two-way. The return direction carries the device id and asset status (mgmt3-042 B).
- **Employment & separation (Management) → Responsibilities & TMLUs in each team:** the case-start notice to the Management, Product, Business Support and Technical Teams. Check that each row exists in both teams' maps. If any is missing, add it with the label "termination case-start notice".

## Other domains' files

- **Business Support:** `ontologies/business-support/tools/operations/hiring-under-corporate-procedures.yaml`. `record-hire-outcome` needs consumes entries for the three hire-outcome events under `talent-acquisition-to-bss-membership-hiring-hire-outcomes` (bss3-013). It also needs a consumes entry for `case-start-notified` in its TMLU record-keeping operation (bss3-015).
- **Technical:** `ontologies/technical/tools/operations/hiring-within-corporate-procedures.yaml` needs consumes entries for the three events under `talent-acquisition-to-tech-membership-hiring-hire-outcomes`. Its TMLU record-keeping operation needs a consumes entry for `case-start-notified` (tech3-015). The Technical Team must also write the A10 / tech3-040 contract for the bonus rows.
- **Product Team:** `ontologies/product-team/tools/operations/tmlu-record-keeping.yaml`, `hand-over-tmlu-original`, needs a consumes entry for `case-start-notified` under `employment-separation-to-pt-responsibilities-tmlus-case-start-notice` (pt3-013).
- **`mgmt-team-management`:**
  - `tools/operations/team-hiring-within-procedures.yaml`, `hand-over-selected-member`, needs input facts for the three hire outcomes. No contract exists between the two Management domains, so there is no events entry.
  - Its TMLU record-keeping operation needs to consume `case-start-notified` under `employment-separation-to-responsibilities-tmlus-case-start-notice`.
- **`mgmt-shared-operations`:** write the contract for the two-way C-20 row and its events:
  - the existing device-not-returned signal;
  - the return of the device id and asset status. The proposed event id is `mgmt:event/offboarding/device-not-returned-decided`.
  - When that contract exists, I add the events entry in `offboarding.yaml` (mgmt3-018, mgmt3-042).
- **`mgmt-risk-compliance`:** add the fewer-than-5 reporting threshold (P-15) to `knowledge-catalog/policies/people-risk-reported-in-aggregate-only.md`.
- **Steward:**
  - Record as accepted the tool-check warnings that pt3-035 left.
  - Competency questions were not retested (mgmt3-021): they are outside the Step 1 file list.

## Collisions with points to confirm

- **P-58 against bonus payout guarantee 6.** P-58 says leavers are paid pro rata. Guarantee 6 (Human Resources 13) checks that the person is a current employee on payroll. The two disagree. I changed nothing; The Board must say which rule wins.
- **R-21 wording.** R-21 says "the CEO and the CTO". Earlier wording in complaint handling says "C-level executives". I used R-21's wording only where R-21 applies. The wider wording is left for confirmation.
- **R-17** is not mine. I made no change for it.
- My items touch none of points 1 to 6 in FINAL-SET section 9 directly.

## Open points

- Who decides an outcome, or receives a complaint, when every holder of the role is named in it. R-21 and R-25 name no fallback.
- Which Employment & separation operation closes a withdrawn hire record. The output is written, but no receiving operation is named.
- Whether the P-15 threshold also applies to engagement and exit-feedback aggregates.
- State and provincial law was not checked: P-43 retention, P-45 device recovery, P-59 overtime and P-58 pro rata. E-01 stays parked.
- The evidence for P-43 and P-47 is still to be added to the RAG (E-05).
- The pt3-049 revision of a bonus record has no operation of its own. It sits in the existing record operation's guarantees.
- The Technical Team's contract for A10 / tech3-040 is not written, so `bonus-payout.yaml` has no event for those rows.
