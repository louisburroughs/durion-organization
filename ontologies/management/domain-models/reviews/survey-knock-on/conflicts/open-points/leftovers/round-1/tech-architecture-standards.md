---
id: mgmt:domain-model/review/survey-knock-on/conflicts-open-points/leftovers/round-1/tech-architecture-standards
status: draft
owner: tech-architecture-standards (Technical Team, Architecture & Standards)
---

# Round 1: tech-architecture-standards

Member of point L4 only. Every answer is a proposal until The Board confirms it.

## L4 (from point 4): a vendor that fails Procurement's checks

### Answer

When Procurement returns a vendor every product depends on because it fails the supplier risk assessment or exit plan, the Technical Team's recommendation does not fall by itself and is not silently deleted: it stops standing for contracting from the moment of the return, and Component sourcing then either re-recommends or confirms the same vendor again (for example after the vendor remedies the failure). Each side learns on the two context-map rows that already exist: Procurement to the Technical Team (row "A vendor that fails the supplier risk assessment or exit plan ... returned for a new recommendation") and the Technical Team to Procurement (row "Selection of vendors every product depends on"). "A different vendor Procurement wants" is no longer a reason for a return, because Procurement now confirms the checks and not the choice.

### Basis

- Open point 4 (P4), `ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md`; recorded in `ontologies/technical/domain-models/decisions-steward-survey.md` (Open point 4): "Procurement's confirmation is of the checks, not of the Technical Team's choice. A vendor that fails the checks returns to the Technical Team." It names one reason only, a failure of the checks.
- Conflict 22, `ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md`: Procurement "selects only among vendors the Technical Team has evaluated"; the checks stay conditions of signing.
- Technical catalog: `ontologies/technical/knowledge-catalog/capabilities/shared-vendor-selection.md` (open question 3, "Not decided: whether the earlier selection then falls automatically and how the return is recorded") and `contracts/shared-vendor-selection.md` (guarantee 8; error `tech.withdrawn.vendor-selection-withdrawn`, "Open: how Procurement is told"; open question 3).
- `capabilities/build-or-buy-evaluation.md` (lines 52, 69, 70): a changed recommendation is approved in Build-or-buy evaluation (`tech:capability/build-or-buy-evaluation`); a withdrawn outcome stops pending intake. `capabilities/recommended-component-watch.md` (lines 69, 70): the watch only finds and proposes; it selects no replacement.
- Technical context map, `ontologies/technical/domain-models/context-map.md` lines 235 and 236 (the two rows into the Technical Team); the outgoing row "Selection of vendors every product depends on" to Management. Management side: `ontologies/management/domain-models/context-map.md` line 365.

### Proposal

Labelled invention, inside the Technical Team only. It builds on the files above; it needs agreement from `mgmt-shared-operations` (Procurement's side of both rows) and, for the wording of the Management line, `bss-procurement-advisory`.

1. **Status of the recommendation.** Treat the return as a trigger, not as a withdrawal. The recommendation record (`tech:capability/recommendation-and-adoption-register`) shows it as "returned: checks failed", with the failed check named (supplier risk assessment or exit plan), and no hand-over for contracting stands on it. Nothing is contracted in the meantime, as P4 already says. Then `tech:capability/build-or-buy-evaluation` (the one sourcing decision point, Architecture & Standards 13) records one of two outcomes: the same vendor is confirmed again once the failure is remedied, or a changed recommendation is approved and `tech:capability/shared-vendor-selection` selects a replacement. Only the second ends the earlier recommendation. This answers the open question in the entry and keeps one decision point. No new capability is needed.
2. **How each side learns.** No new link. The return carries, on the existing row into the Technical Team, which check failed and why. The Technical Team's answer, whether a re-confirmed vendor, a replacement or a withdrawal, goes back on the existing row to Procurement. Reusing the row also settles the "Open: how Procurement is told" in the `tech.withdrawn.vendor-selection-withdrawn` error.
3. **"A different vendor Procurement wants".** Not a reason for a return. A preference is not a failed check, and Procurement may not choose a vendor the Technical Team has not evaluated. Reword the row on both maps to: "A vendor that fails the supplier risk assessment or exit plan, returned for a new recommendation". If Procurement thinks another vendor should be considered, it may offer it as a candidate for evaluation; the Technical Team decides whether to evaluate it. That is an input to Build-or-buy evaluation, not a return.
4. **Left for Procurement to say, not decided here.** A vendor that passes the checks but cannot be contracted (terms cannot be agreed). P4 does not say it returns to the Technical Team. Whether it does is Procurement's side; I only say the Technical Team can accept it as a trigger to re-evaluate if Procurement sends it.

### What I could not accept

Nothing so far. I could not accept an automatic fall of the recommendation on the return (it would drop a decision that may stand again after a remedy, and bypass Build-or-buy evaluation as the one decision point), and I could not accept keeping "a different vendor Procurement wants" as a return reason (it contradicts "the checks, not the choice" in P4 and would let Procurement choose in effect).

### Changes in my domain if adopted

- `ontologies/technical/domain-models/context-map.md` line 236 (table; the `.dot` diagram too if the row is drawn): reword as in proposal 3.
- `ontologies/technical/knowledge-catalog/specifications/shared-vendor-selection.feature`: scenario "A vendor that fails the vendor checks returns to the Technical Team": drop "Procurement wants a different vendor" from the Given; add a scenario for the re-evaluation outcome (confirmed again, or replaced).
- `ontologies/technical/knowledge-catalog/contracts/shared-vendor-selection.md`: guarantee 8 (drop "or a different vendor Procurement wants"), open question 3 and the error `tech.withdrawn.vendor-selection-withdrawn` (how Procurement is told); the matching entry `capabilities/shared-vendor-selection.md` (open question 3 and the "Exceptions" list) and the cross-domain contract `component-sourcing-build-or-buy-to-procurement-selection-of-vendors-every-product-depends-on.md`.
- Register: a "returned" status for a recommendation in `recommendation-and-adoption-register` (its contract and entry).
- Technical domain map line 120 (the recorded decision text) is quoted from the survey and needs no change if only the context-map row changes.

## Cross-team conflicts

- `ontologies/management/domain-models/context-map.md` line 365 still lists "or a different vendor Procurement wants" as a reason for return, as does the Technical map (line 236). Both rows are the same link and must change together. What the answer would change: none of a journey's stages, a capability's owner or a specification's outcome beyond the Technical specification scenario above; so it needs no steward decision beyond L4's own. If Management or Procurement Advisory want the "different vendor" reason kept, that is for `mgmt-shared-operations` to say; I would then ask what distinguishes it from Procurement choosing.
- Procurement's treatment of a vendor that passes the checks but cannot be contracted is not recorded in either map. Park it in the Management domain map's open questions (it changes no stage or owner).

## Not read

I did not read the other members' files in `leftovers/round-1/`.
