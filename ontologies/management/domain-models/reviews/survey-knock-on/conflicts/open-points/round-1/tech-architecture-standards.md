---
id: mgmt:domain-model/review/survey-knock-on/conflicts/open-points/round-1/tech-architecture-standards
status: draft
owner: Management Team (Governance)
---

# Open points, Round 1: tech-architecture-standards

Member of P4 only.

## P4 (conflict 22): the verb for Procurement's step

**Answer.** "Confirms" is the verb I can live with, with "contracts with" for the contract step that follows it. I cannot accept "selects" without the limit that it is only among vendors the Technical Team has evaluated, and I do not need "recommends" for Procurement, because that word belongs to the Technical Team's step.

**Basis.**
- Decision, Conflict 22: `ontologies/technical/domain-models/decisions-steward-survey.md` (line 166). The Technical Team recommends and its choice binds on technical fit. Procurement acts only among vendors the Technical Team has evaluated, holds the contract and signs. Supplier risk assessment and exit plan stay conditions of signing. A failing vendor, or a vendor Procurement would rather have, goes back to the Technical Team.
- `ontologies/management/domain-models/reviews/survey-knock-on/conflicts/facilitation.md` (Conflict 22): the verb was left open, and I stood aside on it as it sits in Procurement's domain.
- My applied files: `.../conflicts/apply/tech-architecture-standards.md`. `tech:capability/shared-vendor-selection` already uses "recommends" and hands over a recommendation.
- Procurement's side: `ontologies/management/knowledge-catalog/capabilities/vendor-sourcing-and-selection.md` and `shared-vendor-contract-ownership.md`. I did not restate them.

**Proposal** (inside my domain only: the Technical Team's own wording).
- In Technical files, the Technical step is always "recommends" (it binds on technical fit), and Procurement's step is described as "confirms the vendor among those the Technical Team has evaluated, then contracts with it and signs".
- Why "confirms": it states that Procurement checks commercial and risk conditions (supplier risk, exit plan, price, terms) and does not re-decide technical fit. "Selects" would suggest a free choice, which is what conflict 22 decided against. "Recommends" would suggest Procurement's step does not bind, yet it holds the contract.
- Procurement keeps its own capability name (`vendor-sourcing-and-selection`) if it wants. Only the verb describing the step in the recommended-vendor case changes. That is for `mgmt-shared-operations`.

**What I could not accept.**
- "Selects" with no qualifier: it contradicts the decision that the Technical Team's choice binds on technical fit.
- Any verb that lets Procurement pick a vendor Technical has not evaluated, or skip the vendor checks.
- Any wording under which Procurement replaces a vendor without it returning to the Technical Team.

**Changes in my domain if adopted.**
- Reword the opening text of `ontologies/technical/knowledge-catalog/capabilities/shared-vendor-selection.md`, and the matching text of its specification and contract, to name Procurement's step with the agreed verb.
- Optionally reword the label of `tech:capability/shared-vendor-selection` ("recommends"; id unchanged; graph edit via the knowledge steward).
- Reword the row "Selection of vendors every product depends on" in the Technical context map and its diagram, in both teams' maps.
- Technical domain map row on shared vendor selection: use the agreed verb.
- Not decided here: whether an earlier selection falls automatically when a vendor returns, and how Procurement learns of it (open in my apply notes).

**Cross-team conflicts.** None new. The verb is a naming question inside Procurement's domain (`mgmt-shared-operations`, `bss-procurement-advisory`). Its answer would change no journey's stages, no capability's owner and no specification's outcome. If the members do not agree, park it in the Management domain map's open questions. Any agreed verb needs agreement from `mgmt-shared-operations` and `bss-procurement-advisory`.
