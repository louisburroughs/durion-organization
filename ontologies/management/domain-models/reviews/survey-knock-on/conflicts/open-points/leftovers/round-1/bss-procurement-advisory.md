---
id: mgmt:domain-model/review/survey-knock-on/conflicts-open-points/leftovers/round-1/bss-procurement-advisory
status: draft
owner: bss-procurement-advisory
---

# Leftovers, round 1: bss-procurement-advisory (L4)

Every answer is a proposal until The Board confirms it. I did not read the other members' round-1 files.

## L4: does the Technical Team's recommendation fall when a vendor fails Procurement's checks, how does each side learn, and is "a different vendor Procurement wants" still a reason for a return?

**Answer.** (1) "A different vendor Procurement wants" is no longer a reason for a return: Procurement confirms the checks and not the choice, so the only reason is that the recommended vendor fails the supplier risk assessment or exit plan; the two context-map rows should say so. (2) Proposal: the failing vendor stops being a vendor that can be contracted, but whether the Technical Team's recommendation falls, and how it is replaced, is the Technical Team's decision (through Build-or-buy evaluation, as for any changed recommendation); I take no side on the mechanism, and only ask that the return state which check failed and why, so that neither side has to guess.

**Basis.**
- `ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md`, point 4, and `ontologies/technical/knowledge-catalog/contracts/shared-vendor-selection.md` guarantee 8: "Procurement confirms that the vendor checks ... are met ... Its confirmation is of the checks, not of the Technical Team's choice." The same guarantee still ends "or a different vendor Procurement wants, goes back", which contradicts its own earlier sentences.
- Same contract, open question 3: "Not decided: whether the earlier selection then falls automatically, and how Procurement learns that a selection no longer stands." Also the error `tech.withdrawn.vendor-selection-withdrawn` ("Open: how Procurement is told") and `tech.undecided.selected-vendor-fails-later-check`.
- Same contract, precondition 2 and the "That a vendor must be replaced" input: a changed recommendation is approved in Build-or-buy evaluation (Architecture & Standards 13); reselection follows (`tech:journey/shared-vendor-reselection`).
- Context-map rows still carrying the old wording: `ontologies/management/domain-models/context-map.md` line 365; `ontologies/technical/domain-models/context-map.md` line 236. `apply/stage2-context-maps.md` line 22 already noted this for the steward.
- `ontologies/business-support/domain-models/domain-map.md`: Procurement Advisory gives advice only; a Product Team's own vendors are not in this flow. Vendor checks for shared vendors sit with `mgmt:capability/supplier-risk-and-exit-planning`'s owner in Management, not with me.

**Proposal** (invented; builds on the contract and context-map rows above; the wording is for the two owning teams).
- Row wording for both maps: "A vendor that fails the supplier risk assessment or exit plan, returned to the Technical Team for a changed recommendation." Delete "or a different vendor Procurement wants". If Procurement has a concern that is not one of the checks (price, relationship), it is an input to the Technical Team's evaluation, not a return.
- The return carries: which vendor, which check failed, the reason, and that nothing was contracted. Procurement sends it; the Technical Team's Component sourcing receives it and records it with the selection. That answers "how each side learns" in both directions: the return tells the Technical Team; a changed or withdrawn recommendation tells Procurement (on the existing hand-over link, in the reverse direction), so Procurement does not contract on a recommendation that no longer stands.
- The earlier recommendation for that vendor does not remain a basis for contracting once a check has failed; whether the Technical Team withdraws it or keeps it pending a remedy by the vendor is theirs to decide.
- Adopting it needs: `tech-architecture-standards` (the effect on the recommendation and on the code `tech.withdrawn.vendor-selection-withdrawn`) and `mgmt-shared-operations` (the content and sending of the return). Needs agreement from `tech-architecture-standards` and `mgmt-shared-operations`.

**What I could not accept.** Any wording that lets Procurement refuse the Technical Team's vendor for a reason other than a failed check, which would restore a choice by Procurement. Nor any reading that extends the return to a Product Team's own vendor, which Procurement does not confirm and I only advise on.

**Changes in my domain if adopted.** None to my files. Guidance on vendors every product depends on would point a Product Team to the Technical Team and Procurement for a returned or replaced selection and would not restate the rule.

## Cross-team conflicts

- `ontologies/technical/knowledge-catalog/contracts/shared-vendor-selection.md` guarantee 8 against itself and against `OUTCOME.md` point 4 ("a different vendor Procurement wants" versus "confirmation is of the checks, not of the choice"). It would change a specification's outcome (the contract's guarantee and the context-map rows), not a journey's stages or a capability's owner.
- `ontologies/management/domain-models/context-map.md` line 365 and `ontologies/technical/domain-models/context-map.md` line 236 carry the old wording; same effect as above.
