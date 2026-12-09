---
id: mgmt:domain-model/review/survey-knock-on/conflicts/apply/tech-architecture-standards
status: draft
owner: Management Team (Governance)
---

# Applying conflicts 14, 21 and 22: Architecture & Standards (Technical Team)

Source of the decisions: `ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md`.

## Changed

| Conflict | File | What changed |
|---|---|---|
| 22 | `ontologies/technical/knowledge-catalog/capabilities/shared-vendor-selection.md` | Opening text now says the Technical Team recommends and its choice binds on technical fit; Procurement selects only among vendors the Technical Team has evaluated, holds the contract and signs; supplier risk assessment and exit plan stay conditions of signing; a failing vendor returns to the Technical Team. Open question 3 split into decided and not decided. Source added. |
| 22 | `ontologies/technical/knowledge-catalog/specifications/shared-vendor-selection.feature` | Two scenarios added (Procurement selects only among evaluated vendors; a failing vendor returns to the Technical Team). Source added. |
| 22 | `ontologies/technical/knowledge-catalog/contracts/shared-vendor-selection.md` | Guarantee 8 added; open question 3 split into decided and not decided. Source added. |
| 22 | `ontologies/technical/tools/operations/shared-vendor-selection.yaml` | `hand-over-vendor-selection` cites guarantee 8; open note says what is handed over is the recommendation. |
| 14 | none | The Technical files stay as they are (`shared-vendor-selection` already puts the gates outside it). |
| 21 | none | The Technical files stay as they are; they only submit and decide nothing. |

## Graph changes needed

| Conflict | Team graph | Change |
|---|---|---|
| 22 | technical | Optional: reword the label or description of `tech:capability/shared-vendor-selection` from "selects" to "recommends" (id unchanged). |
| 21 | management | None: `mgmt:journey/technical-standard-approval` stays as it is. |

## Error codes needed

| Conflict | Team | Code | Meaning |
|---|---|---|---|
| 22 | technical | `tech.declined.selection-holds-no-contract-and-runs-no-change` (existing) | Optional: its meaning may add that a vendor Procurement would replace goes back to the Technical Team. No new code. |

## Context-map links implied

| Conflict | From | To | Message or service | Pattern |
|---|---|---|---|---|
| 22 | Management Team, Procurement | Technical Team, Component sourcing (build or buy) | A vendor that fails the supplier risk assessment or exit plan, or a different vendor Procurement wants, returns for a new recommendation | Customer/supplier; not drawn today in the Technical map (the graph's supplier-risk trigger has no row, entry open question 6) |
| 22 | Technical context-map row "Selection of vendors every product depends on" (line 211) and its diagram | | Reword to "recommends; Procurement selects among evaluated vendors, holds the contract and signs" | Redraw label, both teams' maps |
| 14 | Technical Team | Product Team (`pt-product-development`) | Row reads "each team agrees its switch-over by consensus; its release is approved under PD 9" | Reworded as PD proposes |

## Domain map

| Conflict | Team | Text |
|---|---|---|
| 22 | Technical | The older row on selection of shared vendors (Component sourcing) says "recommends"; the choice binds on technical fit. The Management row (line 121) agrees. |
| 21 | Technical | Standards approval row for Technical standards (A&S 4): note only that Standards decides every proposal in its one decision, with the AI agent and backup and recovery approvals as review steps before it. |

## Other domains' files

| Conflict | Agent | File | What it needs |
|---|---|---|---|
| 14 | `pt-product-development` | `release-deployment` (entry, specification, contract) | A switch-over release needs the team's recorded consensus to switch and the Product engineer's approval to deploy; the approval may not override a consensus not to switch. |
| 22 | `mgmt-shared-operations` | Procurement's vendor sourcing and selection capability files | Procurement selects only among vendors the Technical Team has evaluated; failing vendor returns to the Technical Team. The verb on Procurement's step is open. |
| 22 | `bss-procurement-advisory` | advisory files on vendor selection | Same wording (stood aside). |
| 21 | `mgmt-shared-operations` | Standards approval capability files | One decision with reasons; review steps before it. |

## Open points

| Conflict | Why |
|---|---|
| 22 | The verb on Procurement's step ("selects" or "recommends") is open. |
| 22 | Whether the earlier selection falls automatically when a vendor returns, and how Procurement learns of it, is not decided. |
| 14 | No Technical file changes. The wording is for `pt-product-development`. |
| 21 | No Technical file changes; nothing to apply here. |
