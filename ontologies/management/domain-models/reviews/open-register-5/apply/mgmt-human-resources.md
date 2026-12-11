---
id: mgmt:review/open-register-5-apply/mgmt-human-resources
status: draft
owner: Management Team
---

# Fifth open register, apply step 1: mgmt-human-resources

## Changed

All paths under `ontologies/management/`.

- **mgmt5-031** (applied): `knowledge-catalog/contracts/employment-agreements.md` guarantee 7 and the `open_note` of `record-withdrawn-hire-closure`'s neighbour in `tools/operations/employment-agreements.yaml` now name `record-withdrawn-hire-closure`, with the rename recorded. The verb list is unchanged.
- **mgmt5-020** (applied): `knowledge-catalog/contracts/corrective-outcome-decisions.md` guarantee 9 gets the agreed sentence: a holder of the Employment and separation officer role who made or approved the pay decision a wage complaint is about decides as if named in it. The error row "Every holder ... is named" is widened to "named, or made or approved the pay decision it is about". `knowledge-catalog/capabilities/corrective-outcome-decisions.md` open question 8 is closed.
- **mgmt5-017, mgmt5-018** (applied in my files): `knowledge-catalog/contracts/complaint-investigation.md` guarantee 9 and open question 1, `knowledge-catalog/capabilities/complaint-investigation.md` open question 1, and the `open_note` in `tools/operations/complaint-investigation.yaml` now say: the engagement starts at stage 2; Employment & separation asks Procurement to engage the firm as a corporate purchase on the row "Employment & separation to Procurement"; the findings go to the deciding role only. The stale "role not yet in the graph" wording is removed.
- **mgmt5-009** (applied): `knowledge-catalog/contracts/offboarding.md` (output row of the leaver signal, guarantee 7, the `mgmt.undecided.leaver-signal-not-defined` row), `knowledge-catalog/capabilities/offboarding.md` open question 2, and a note on the leaver-signal output of `request-leaver-recovery` in `tools/operations/offboarding.yaml`. The leaver signal to Workplace technology & support carries only the person reference and the leaving date, never the reason. Where the leaver holds the Workplace technology administrator role, it starts `reassign-emergency-access-custody`. When the signal is given is still open.
- **mgmt5-034 and P-11** (applied): `tools/operations/offboarding.yaml`, the input "The renewed request for a decision on an overdue device" of `record-device-not-returned-decision`. The request repeats at most every 30 calendar days until a decision is recorded or the device is returned.
- **X12** (applied in my files): "Hiring decisions stay with the team that hires." in the `carries` text and the line-34 quote of `knowledge-catalog/contracts/talent-acquisition-to-people-practice-training-materials-role-and-pay-frameworks.md`, and in footnote 3 of `knowledge-catalog/policies/hiring-within-corporate-procedures.md`. The context-map row is the cartographer's (below).
- **mgmt5-072, mgmt5-085 (`bonus-payout`)** (applied): the Technical contract `tech:catalog/contract/team-budget-profit-share-allocation-to-payroll-benefits-bonus-allocations` now exists. `tools/operations/bonus-payout.yaml` gets a `consumes` entry for `tech:event/profit-share-allocation/bonus-allocations-agreed` on `record-bonus-allocations`, plus a conditional input from `tech:subdomain/team-budget-profit-share-allocation`. The stale open question is closed. `knowledge-catalog/contracts/bonus-payout.md` open question 7 is closed for the Technical Team.
- **mgmt5-069** (applied): wrote the descriptions and set `described: true` for `mgmt:permission/employment-agreements/record-withdrawn-hire-closure` (`tools/permissions.yaml`) and `mgmt:access/employment-agreements` (`tools/access-capabilities.yaml`).
- **P-10 (mgmt5-050)** (applied): The Board kept its choice to decide later. Recorded in `knowledge-catalog/contracts/role-and-pay-frameworks.md` guarantee 12, `knowledge-catalog/capabilities/role-and-pay-frameworks.md` open question 1 and `knowledge-catalog/policies/published-roles-and-base-pay.md`. One South Carolina rate per role applies in every US state until Durion knows its people's states and has its first operating budget. No band figure is given.
- **tech5-042 part 2** (applied as a note only): the `open_note` of `record-placement-decline` in `tools/operations/technical-team-placement.yaml` says how Human Resources knows who was declined. It is the decline fact Talent acquisition receives. Employment & separation sends the end of employment (date and person reference, no reason) only for a declined person. No operation or event is added, because no source names one (Open points).

## Graph changes needed

In `ontologies/management/knowledge-graph/graph.yaml`. The steward makes these edits (mgmt5-017, mgmt5-018).

- `mgmt:journey/management-member-complaint-investigation`:
  - **Stage 2** ("Check that no investigator is the subject"): remove the `gap`. Suggested stage text: "When every holder of the Employee relations investigator role is the subject of the complaint or named in it, Employment & separation asks Procurement to engage the outside employee relations investigator (R-02; mgmt5-017)." Roles stay `mgmt:role/employee-relations-investigator`. No source names a Procurement role for this stage.
  - **Stage 4** (Investigation): add `mgmt:role/outside-employee-relations-investigator`.
  - **Stage 5** (Passing of findings): add `mgmt:role/outside-employee-relations-investigator`, which passes findings to the deciding role only. This follows the candidate wording "as written (both answers)" of mgmt5-017.
- **mgmt5-019**: I confirm the union of edges now in the graph for `mgmt:role/outside-employee-relations-investigator`. It has `relates_to` edges to the Human Resources domain (home, Employment & separation), to Strategy & Governance, to `complaint-investigation`, to `governance-report-handling` and to `management-member-complaint-intake`. I add none.
- No new role nodes.

## Error codes needed

Management `knowledge-catalog/contracts/errors.md` (steward):
- **Widen** `mgmt.not-ready.executive-or-board-outcome-not-decided`: "...or every holder of the Employment and separation officer role is named in the complaint, or made or approved the pay decision it is about (mgmt5-020)."
- **Narrow** `mgmt.undecided.leaver-signal-not-defined`: only *when* the leaver signal is given stays open. What it carries to Workplace technology & support is settled: the person reference and the leaving date, never the reason (mgmt5-009). The row about a context-map row stays.
- **Retire** `mgmt.undecided.outcome-decider-named-in-complaint`. Replacement: `mgmt.not-ready.executive-or-board-outcome-not-decided` (R-02; mgmt5-020, fifth open register, 11 December 2026). Grep finds it only in `errors.md` and as a "replaces" mention in `corrective-outcome-decisions.md`.
- No new codes.

## Context-map links implied

Rows for the cartographer, both sides where they cross a team:
1. Management, internal: **Employment & separation → Procurement** (Human Resources → Shared Operations, both Management Team). Label: "Engagement of the outside employee relations investigator as a corporate purchase, when every holder of Employee relations investigator is the subject of the complaint or named in it (R-02; mgmt5-017)."
2. Management, external parties: **Outside employee relations investigator ↔ Employment & separation**. Label: "Engagement and the case papers in; findings out to the deciding role only (R-02; mgmt5-017)". Two-way, through an anti-corruption layer. This was my round-1 wording. The settled text names only the Procurement row and "findings to the deciding role only", so draw it only if the cartographer finds it rests on the settled item.
3. Management ↔ Technical: **Employment & separation (Management Team) → Membership & hiring (Technical Team)**. Label: "End of employment of a person the Technical Team declined: date and person reference only, no reason (tech5-042 part 2)." Mirror it in the Technical map.
4. **X12**: Management map, "Other Durion teams", row "Business Support Team | Talent acquisition". Replace "Hiring decisions stay with the Product Teams." with "Hiring decisions stay with the team that hires." This is a wording change to a table row.

## Other domains' files

- `ontologies/management/domain-models/context-map.md`, row "Business Support Team | Talent acquisition": the X12 wording (cartographer).
- `ontologies/management/tools/operations/break-glass-access-custody.yaml` (`mgmt-shared-operations`): `reassign-emergency-access-custody` should take as input the leaver signal from `mgmt:subdomain/employment-separation`, carrying the person reference and the leaving date only (mgmt5-009). The same file's overdue request `request-overdue-device-decision` (Workplace asset register) repeats at P-05's interval (mgmt5-034, P-11). It should name its event id so that `record-device-not-returned-decision` can consume it.
- `ontologies/technical/tools/operations/placed-person-admission.yaml` (`tech-team-management`): the note on the input "the date the person's employment ended" (line 157) can say that Employment & separation sends it only for a person the Technical Team declined (tech5-042 part 2). Its event id is still to be named.
- `ontologies/management/tools/operations/tmlu-procedure-stewardship.yaml` (`mgmt-strategy-governance`): the `consumes` entry for `pt:event/tmlu-record-keeping/tmlu-original-handed-over` and `tech:event/tmlu-record-keeping/tmlu-original-handed-over` on `record-original-custody` (pt5-029). I agree the Product Team's proposed event id. The Human Resources side of the case-start notice (`mgmt:event/termination-decision/case-start-notified` and its four contracts) is already written.

## W rows done and not done

- mgmt5-018: done in my files. The graph edit is the steward's (above).
- mgmt5-069: done for the one HR permission and its bundle.
- mgmt5-070: not done. Three Human Resources events have no consumer: `hiring-procedures-published`, `roles-and-rates-published` and `conditions-published`. Their contract, `talent-acquisition-to-membership-hiring-procedures-and-hires`, names no consuming operation on the receiving teams' side, so this becomes a T row.
- mgmt5-072: done (the Technical contract exists).
- mgmt5-076: nothing for this agent. The research librarian adds the notes after the licence check.
- mgmt5-085 (`bonus-payout`): done for the Technical Team. The Business Support and Management Teams' bonus-allocation events still have no contract.
- mgmt5-086 (two-boards sweep): done. All 57 uses of "The Board" in Human Resources' 186 catalog and tool files are decision citations, so nothing was changed.
- pt5-029: Human Resources' side is done (from apply 3). What remains is Governance's `consumes` entry (above).

## Open points

1. **tech5-042 part 2**: no source names the operation or event by which Employment & separation sends the declined person's end of employment. *Proposal* (not applied): an output of `mgmt:operation/offboarding/record-departure`, sent only when Talent acquisition holds a decline from the Technical Team for the person. The event id is to be agreed with `tech-team-management`.
2. **mgmt5-017**: no operation or event id carries the engagement request from Employment & separation to Procurement, and no Procurement role is named for stage 2.
3. **mgmt5-020**: no specification scenario covers a decider who made or approved the pay decision. One should be added to `specifications/corrective-outcome-decisions.feature` once the contract wording is agreed. Not added, because no source words it.
4. **mgmt5-009**: when the leaver signal is given, and its event id, stay open.
5. **E-03** parks mgmt5-063, mgmt5-064 and mgmt5-065 (US state and Canadian provincial law on records, device deductions, and final pay, leave and overtime). No change.
6. I did not run `validate_catalog.py` to the end, because other agents' edits were in flight. The partial `validate_tools.py` run showed no error in the files changed here.

## Stage 2

**Rows applied**
- `apply/tech-team-management.md`, row 1 for `technical-team-placement.yaml` (tech5-018) (applied): `ontologies/management/tools/operations/technical-team-placement.yaml` gets a `consumes` entry for `tech:event/placed-person-admission/placement-declined` on `record-placement-decline`, under `tech:catalog/contract/membership-hiring-to-talent-acquisition-declined-placement`, mirroring the `emits` entry in `ontologies/technical/tools/operations/placed-person-admission.yaml`. The event id stays a Proposal of `tech-team-management` (comment on the entry). The stale open question "no event is defined for the decline" now names the event.
- `apply/mgmt-risk-compliance.md`, row for `people-risk-reported-in-aggregate-only.md` (P-16, bss5-065) (applied): point 5 of `ontologies/management/knowledge-catalog/policies/people-risk-reported-in-aggregate-only.md` gets the P-16 sentence: a merged confidential-service line sends no reason; a withheld line sends the periods and "withheld under P-15" only, never a count or a team. The number of periods stays for The Board to set. `BOARD-ANSWERS.md` (P-16) added to `sources`. Note: the policy's Owner section names `mgmt:subdomain/enterprise-risk` as owner, with Organizational well-being bound by it; I applied it because the row addresses this agent as a shared policy.

- `apply/mgmt-shared-operations.md`, row on the repeated overdue-device request (mgmt5-034, P-11) (applied): Shared Operations named the event in stage 2 (`mgmt:event/workplace-asset-register/overdue-device-decision-requested`, a Proposal, emitted by `request-overdue-device-decision`). `ontologies/management/tools/operations/offboarding.yaml` now consumes it on `record-device-not-returned-decision`, under `mgmt:catalog/contract/workplace-technology-support-to-employment-separation-device-not-returned`; the input note, the operation's open_note and the closing note say so.

**Rows not applied**
- `apply/tech-team-management.md`, row 1, second part (tech5-042 part 2) (not applied: no source names the event or operation for the end-of-employment fact for a declined person; my Proposal in Open point 1 stands, for agreement with `tech-team-management`).
- `apply/mgmt-shared-operations.md`, row on the leaver notice (mgmt5-009): already done in step 1; nothing more.
- `apply/mgmt-shared-operations.md`, Open point 4 (`mgmt-rolepay-01`, `mgmt.undecided.configuration-change-testing`): not retested here; no source names a change. Left open.

**Still needed from a steward**
- None. Graph and context map: nothing new from Stage 2.

**Checks**: `validate_tools.py` OK (0 errors) and `validate_catalog.py` 0 errors, run after the first two edits; the YAML of the third edit parses. The warning "overdue-device-decision-requested: no tool design consumes it" is cleared by the third edit.
