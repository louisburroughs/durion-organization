# Apply notes: bss-people-enablement (fifth open register, step 1)

Sources: `BOARD-ANSWERS.md` (R-04), `FINAL-SET.md` (bss5-040, bss5-053, bss5-054, bss5-055, X11, tech5-044, tech5-055), `ROUND-2-OUTCOME.md` section 5, `README.md` W rows. The Product Team's request event ids for bss5-054 are taken from `round-1/pt-management.md` (the ids FINAL-SET says "stay"). The paths below are under `ontologies/business-support/`.

## Changed

- **bss5-053 (legal hold pauses feedback deletion):** the operation is `dispose-expired-feedback`. It was renamed from `delete-expired-feedback` in the fourth apply, and the sources still use the old name.
  - `knowledge-catalog/contracts/people-practice-materials-feedback.md`: new guarantee 7, an error row for `bss.declined.records-under-legal-hold`, open question 3 marked decided, and a source added.
  - `knowledge-catalog/specifications/people-practice-materials-feedback.feature`: new scenario "A legal hold pauses the deletion of feedback".
  - `knowledge-catalog/capabilities/people-practice-materials-feedback.md`: exceptions line and open question 3 updated.
  - `tools/operations/people-practice-materials-feedback.yaml`: `dispose-expired-feedback` now has guarantees [6, 7], errors `bss.declined.records-under-legal-hold`, a reworded `when_not_to_use`, and an updated `open_note`.
- **bss5-054 (return notice and the Product Team's request events):**
  - `knowledge-catalog/contracts/recruiting-partner-sourcing-to-membership-hiring-fitting-partners.md`:
    - `carries` widened.
    - New Exposed row for `bss:event/recruiting-partner-engagement-support/partner-contract-signed`.
    - The Required rows name `pt:event/member-selection-and-hiring/partner-search-requested` and `.../partner-engagement-help-requested`.
    - Open questions 2 and 3 settled.
  - `tools/operations/recruiting-partner-engagement-support.yaml`: consumes `partner-engagement-help-requested` on `request-engagement-support`, and emits `partner-contract-signed` from `record-signed-contract`. The `open_note` and `open_questions` were updated.
  - `tools/operations/recruiting-partner-search.yaml`: consumes `partner-search-requested` on `propose-partner-recommendation`. Open question updated.
  - `knowledge-catalog/contracts/recruiting-partner-engagement-support.md` and `recruiting-partner-search.md`: open question 1 settled and sources added. The search contract also records bss5-055 A.
- **bss5-026, tech5-044 A and R-04 (Technical requests):**
  - `tools/operations/preliminary-candidate-screening.yaml`: consumes `tech:event/member-selection/candidate-screening-requested`. The tech input note and the open question were updated. `tech:role/membership-coordinator` was added to the callers of `read-screening-result`.
  - `tools/operations/hiring-and-interviewing-training.yaml`: consumes `tech:event/member-selection/hiring-practice-training-requested`. The tech input note and the open question were updated. `tech:role/membership-coordinator` was added to the callers of `read-current-materials`.
  - `knowledge-catalog/contracts/candidate-screening-support-to-tech-membership-hiring-screened-candidates.md` and `people-practice-training-materials-to-tech-membership-hiring-training.md`: the Required row names the event and the role (R-04). The event and role open questions are settled, and sources were added.
  - `knowledge-catalog/contracts/preliminary-candidate-screening.md` (open question 8), `knowledge-catalog/contracts/hiring-and-interviewing-training.md` (open question 6) and `knowledge-catalog/capabilities/preliminary-candidate-screening.md` (open question 11): "Technical event not named" is replaced by the settled event and role.

## Graph changes needed

- None for roles. `tech:role/membership-coordinator` and `tech:role/talent-pathway-steward` already exist in `technical/knowledge-graph/graph.yaml`.
- bss5-040 B drops the `requires` contract row and adds no edge. Nothing in my graph changes.

## Error codes needed

- **Widen** `bss.declined.records-under-legal-hold` in `contracts/errors.md`. Its "Raised by" cell should add `bss:catalog/contract/people-practice-materials-feedback` (`dispose-expired-feedback`, bss5-053). Its note already says "Likely shared with bss-data-management-security".
- **Retire** `bss.undecided.vendor-check-required` (bss5-014). My files no longer cite it in any contract table or `errors` list. Only prose remains saying it "is no longer cited", in the external-training-programme-sourcing contract (open question 6), the capability entry (open question 6) and the tool design's `open_note`. Its other citers are outside my domain: `renewal-and-exit-advice` (Procurement) and `vendor-security-requirements.md` (Data Management & Security).
- No code to add.

## Context-map links implied

- Recruiting partner sourcing (Business Support) and Membership & hiring (Product Team). Widen the existing bss3-025 row label in both maps with "the agreed terms and the signed partner contract back to Membership & hiring" (bss5-054). Pending from the fourth register: also say "the check results (vendor and privacy)".
- Recruiting partner sourcing (Business Support) and Membership & hiring (Management Team, Team Management domain). New two-way row (bss5-055 A, X11). Content as the Product Team row, with the request going out from `mgmt:capability/team-hiring-within-procedures`. It carries advice only, and Procurement's supplier risk result stays the one that counts. Mirror it in both maps.
- Business Support to Technical Team Management: an open host service row (tech5-055 A). The cartographer draws it from the Technical side. I name no subdomain pair for it, because the source names none.

## Other domains' files

| File | Change | Owner |
| --- | --- | --- |
| `ontologies/business-support/knowledge-catalog/capabilities/retention-schedule-management.md`, line 84 ("Feedback on people-practice materials") | Append: "A legal hold pauses the deletion (fifth open register, bss5-053)." This completes bss5-030, since the period is already listed. | `bss-data-management-security` |
| `ontologies/business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md`, rule 2 | Add bss5-053 to the list of particular records whose deletion a hold pauses. | `bss-data-management-security` |
| `ontologies/business-support/knowledge-catalog/contracts/data-protection-impact-checks.md`, line 82 | Drop the `requires` row to `recruiting-partner-search`. Keep precondition 3 as the journey's stage order (bss5-040 B). | `bss-data-management-security` |
| Product Team `member-selection-and-hiring` tool design | Add `request-partner-search` and `request-partner-engagement-help`, emitting `pt:event/member-selection-and-hiring/partner-search-requested` and `partner-engagement-help-requested`. Consume `partner-contract-signed` in `read-fitting-recruiting-partners` (bss5-054). | `pt-management` |
| Technical member-selection tool design | Emit `tech:event/member-selection/candidate-screening-requested` and `hiring-practice-training-requested`, called by `tech:role/membership-coordinator` (tech5-044, R-04). | `tech-team-management` |
| Management `team-hiring-within-procedures` | Name the request operation and event for the bss5-055 row. | `mgmt-team-management` |

## W rows done and not done

- bss5-026: done (my side).
- bss5-030: not mine to edit. The period is already listed, and the hold clause is given above for `bss-data-management-security`.
- bss5-014: done (my side; no citation is left).
- bss5-012: done. No TODO permission or access capability in `permissions.yaml` or `access-capabilities.yaml` belongs to my capabilities.
- bss5-092 (two-boards sweep): done. A grep of my 67 files finds "The Board" only in decision citations, so nothing needed changing.
- bss5-001, bss5-004, bss5-011: nothing left (as `README.md` says).
- bss5-089 is for `research-librarian`.

## Open points

- The Management Team's bss5-055 row has no cross-domain contract, request event, calling role or `consumes` entry. No source names them. Once `mgmt-team-management` names the request, I would write a `recruiting-partner-sourcing-to-mgmt-membership-hiring-fitting-partners` contract.
- The Product Team and Technical request events are Proposal ids and warn "consumed, not emitted" until their owners emit them.
- The bss5-053 source names the operation `delete-expired-feedback`; the live id is `dispose-expired-feedback`.
- The main session still has to run `generate_tools.py` to pick up the new events and callers. `validate_tools.py` currently stops on a YAML error in `ontologies/product-team/tools/permissions.yaml`, line 3477, which is not in my domain.

## Stage 2

Rows applied:
- From `apply/bss-procurement-advisory.md` (bss5-014): the literal code `bss.undecided.vendor-check-required` is dropped from `business-support/knowledge-catalog/contracts/external-training-programme-sourcing.md` (open question 6), `capabilities/external-training-programme-sourcing.md` (open question 6) and `tools/operations/external-training-programme-sourcing.yaml` (`open_note`). Each now says "the former vendor-check error code is no longer cited here (bss5-014)". (applied)
- From `apply/bss-data-management-security.md` (bss5-053): the hold check was already on the live operation `dispose-expired-feedback` (step 1; the row's `delete-expired-feedback` is the pre-rename id), so no second operation was added. The part still missing, "cite the schedule entry", is done: the `open_note` now cites the entry "Feedback on people-practice materials" of `bss:catalog/capability/retention-schedule-management`, and the bss5-030 open point is closed. (applied)

Rows not applied: none.

Validators (run in stage 2): `validate_catalog.py` reports 0 errors. `validate_tools.py` reports 3 errors, none in my files (`quote-comparison.yaml`, Management's `break-glass-access-custody.yaml` with the verb `reassign`, and `risk-insight-sharing.yaml`).

Still needed from a steward (`steward-business-support`):
- `contracts/errors.md`, line 471: the retired `bss.undecided.vendor-check-required` row still lists `bss:catalog/contract/external-training-programme-sourcing` in "Raised by". No contract table or `errors` list of mine cites the code now.
- `capabilities/retention-schedule-management.md`, line 100 (owned by `bss-data-management-security`): it names `bss:operation/people-practice-materials-feedback/delete-expired-feedback`. The live id is `dispose-expired-feedback`.
