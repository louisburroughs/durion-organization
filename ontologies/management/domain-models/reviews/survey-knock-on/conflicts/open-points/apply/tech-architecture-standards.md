---
id: mgmt:domain-model/review/survey-knock-on/conflicts/open-points/apply/tech-architecture-standards
status: draft
owner: Management Team (Governance)
---

# Open points applied: tech-architecture-standards (P4 only)

Decision: `open-points/OUTCOME.md` point 4. The Technical Team recommends and its choice binds on technical fit; Procurement confirms that the vendor checks are met and contracts with the vendor (holds the contract and signs; Legal drafts); a vendor that fails the checks returns to the Technical Team; this is for vendors every product depends on only.

## Changed

| Point | File | Change |
|---|---|---|
| 4 | `ontologies/technical/knowledge-catalog/capabilities/shared-vendor-selection.md` | Opening text: Procurement "confirms" the checks and "contracts with" the vendor; confirmation is of the checks, not of the choice; scope limit to shared vendors added; "selects" stays for the corporation's own purchases. Open question 3: verb settled by P4. Source line added. |
| 4 | `ontologies/technical/knowledge-catalog/specifications/shared-vendor-selection.feature` | Scenario "Procurement selects only among vendors the Technical Team has evaluated" replaced by "Procurement confirms the vendor checks and contracts with the recommended vendor" (same intent, new verb, adds that the confirmation is of the checks). Source line added. |
| 4 | `ontologies/technical/knowledge-catalog/contracts/shared-vendor-selection.md` | Guarantee 8 reworded with the agreed verb and the scope limit; "verb not decided" sentence removed; scenario names updated; source line added. |
| 4 | `ontologies/technical/tools/operations/shared-vendor-selection.yaml` | `hand-over-vendor-selection` open_note reworded (confirms the checks, contracts with the vendor). |

## Graph changes needed

| Point | Id | Change |
|---|---|---|
| 4 | `tech:capability/shared-vendor-selection` (Technical graph) | `description`: replace "Procurement selects only among vendors the Technical Team has evaluated, holds the contract and signs" with "Procurement confirms that the vendor checks (supplier risk assessment and exit plan) are met, contracts with the vendor, holds the contract and signs". Label and id unchanged. |

## Error codes needed

None.

## Context-map links implied

| Point | Row | Change |
|---|---|---|
| 4 | Technical context map, Management Team, "Component sourcing (build or buy) / Selection of vendors every product depends on / Out to the team" (table, line 211, and diagram), and the matching row in the Management context map (Technical Team / Procurement) | No link added or removed. Reword the description, where it uses "selects", to: the Technical Team recommends; Procurement confirms the vendor checks and contracts with the vendor. Both teams' sides. |

## Domain map

| Point | File | Change |
|---|---|---|
| 4 | `ontologies/technical/domain-models/domain-map.md` (line 120, shared vendor selection row) | Replace "Procurement selects only among vendors the Technical Team has evaluated" with the agreed wording; close any "verb not decided" text by citing P4. Do not change Decisions from review rows already added. |

## Other domains' files

| Point | File | Change |
|---|---|---|
| 4 | `ontologies/technical/domain-models/capability-map.md` (line 220) | Generated from the graph: regenerate after the graph description changes; do not hand-edit. |
| 4 | Management `vendor-sourcing-and-selection.md` and `shared-vendor-contract-ownership.md` (`mgmt-shared-operations`) | Procurement's own step is described with "confirms the checks" and "contracts with"; their capability name may stay. Needs agreement from `mgmt-shared-operations` and `bss-procurement-advisory`. |
| 4 | `ontologies/technical/knowledge-catalog/contracts/errors.md` (lines 179 to 189) | Check whether any meaning text still says Procurement "selects"; not edited by this agent (outside the allowed files). |

## Open points

| Point | Question |
|---|---|
| 4 | Not decided here, and not part of P4: whether an earlier selection falls automatically when a vendor returns, and how Procurement learns of it (entry open question 3, contract open question 3). Left open. |
