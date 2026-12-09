---
id: mgmt:domain-model/review/survey-knock-on/conflicts-open-points/leftovers/apply/tech-architecture-standards
status: draft
owner: tech-architecture-standards (Technical Team, Architecture & Standards)
---

# Leftovers apply notes: tech-architecture-standards (L4)

Source line added to every entry changed: `ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L4)`.

## Changed

| Point | File | Change |
|---|---|---|
| L4 | `ontologies/technical/knowledge-catalog/capabilities/shared-vendor-selection.md` | Starts-when bullet for a return; new Exceptions bullet (return with failed check and why, "returned: checks failed", Build-or-buy evaluation confirms or changes, existing row, only a failed check returns, Procurement's other vendor only a candidate, own-vendor excluded); open question 3 closed except the pass-but-will-not-sign case, which is parked |
| L4 | `.../contracts/shared-vendor-selection.md` | Guarantee 8 loses "or a different vendor Procurement wants"; new guarantee 9; new input "A return of the vendor"; `tech.undecided.selected-vendor-fails-later-check` row replaced by `tech.not-ready.vendor-selection-returned-checks-failed`; `tech.withdrawn.vendor-selection-withdrawn` no longer "how Procurement is told: open"; open question 3 closed |
| L4 | `.../specifications/shared-vendor-selection.feature` | Given of "A vendor that fails the vendor checks returns to the Technical Team" changed (no "different vendor"); new scenarios "A returned recommendation is confirmed again or replaced in Build-or-buy evaluation" and "Procurement may suggest another vendor only as a candidate for evaluation" |
| L4 | `.../contracts/component-sourcing-build-or-buy-to-procurement-selection-of-vendors-every-product-depends-on.md` | Exposed/Required/Permitted/Error rows for the return and the outcome after it on the existing row; open questions 3 and 4 settled in part |
| L4 | `.../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md` | "Not settled" bullet: the failed-check case is decided, only the will-not-sign case stays open |
| L4 | `.../capabilities/build-or-buy-evaluation.md`, `contracts/build-or-buy-evaluation.md` (guarantee 12), `specifications/build-or-buy-evaluation.feature` (new scenario "A returned recommendation is confirmed again or replaced here") | Build-or-buy evaluation confirms the same vendor after a remedy or approves a changed recommendation, back on the existing row, restarting the checks |
| L4 | `.../contracts/recommendation-and-adoption-register.md`, `tools/operations/recommendation-and-adoption-register.yaml` | Input "A change to a recommendation" covers the standing "returned: checks failed" |
| L4 | `ontologies/technical/tools/operations/shared-vendor-selection.yaml`, `build-or-buy-evaluation.yaml` | Guarantee lists (9; 12), new error on hand-over and read, `selected-vendor-fails-later-check` removed from withdraw, open notes updated; no new operation, verbs unchanged |

## Graph changes needed

None.

## Error codes needed

| Point | Code | Meaning |
|---|---|---|
| L4 | `tech.not-ready.vendor-selection-returned-checks-failed` | A selection is to be handed over or read as standing for contracting, and Procurement has returned the vendor for a failed check (supplier risk assessment, exit plan, or vendor security and privacy check). The recommendation stands as "returned: checks failed"; nothing is contracted. Caller: has Build-or-buy evaluation confirm the same vendor after a remedy or approve a changed recommendation. Used in `contracts/shared-vendor-selection.md`, the cross-domain contract and `shared-vendor-selection.yaml`. |
| L4 | `tech.undecided.selected-vendor-fails-later-check` (existing) | No longer used by any file of mine; may be retired or kept, steward's choice. `tech.withdrawn.vendor-selection-withdrawn` in `errors.md` should drop "How Procurement is told is open" (told on the existing row). |

## Context-map links implied

| Point | Row |
|---|---|
| L4 | Technical `context-map.md` line 236 (and its `.dot` if drawn) and Management `context-map.md` line 365: strike "or a different vendor Procurement wants"; the row becomes "A vendor that fails the supplier risk assessment or exit plan (or the vendor security and privacy check), returned for a new recommendation". Same link in both maps; apply once each. |
| L4 | The Technical Team's answer (same vendor confirmed again, or replaced) goes back on the existing "Selection of vendors every product depends on" row: no new link. |

## Domain map

| Point | Row |
|---|---|
| L4 | Management domain map open questions: park "a vendor that passes the checks but will not sign on acceptable terms" (L4 decision; Procurement's side, `mgmt-shared-operations`). Technical domain map: none (the recorded decision text needs no change). |

## Other domains' files

| Point | File | Change |
|---|---|---|
| L4 | Management catalog (`mgmt:capability/shared-vendor-contract-ownership` contract, supplier risk and exit planning entries) | Say that a failed check returns the vendor to the Technical Team with the failed check and why, nothing contracted meanwhile; "a different vendor Procurement wants" is no reason for return (`mgmt-shared-operations`) |
| L4 | Business Support Procurement Advisory entries on a vendor every product depends on | Same wording; not applicable to a Product Team's own vendor (`bss-procurement-advisory`) |
| L4 | Technical specs of other capabilities (`recommended-component-watch`, `component-intake`) | None needed; they cite the changed-recommendation route unchanged |

## Open points

| Point | Open point |
|---|---|
| L4 | A vendor that passes the checks but will not sign on acceptable terms: parked in the Management domain map; I accept it as a trigger to re-evaluate only if Procurement sends it. |
| L4 | `errors.md` meaning of `tech.withdrawn.vendor-selection-withdrawn` and the competency questions (lines 545, 621) still cite "how Procurement is told" as open; not updated here. |
