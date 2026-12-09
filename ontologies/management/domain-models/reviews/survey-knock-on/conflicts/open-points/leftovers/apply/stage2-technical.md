---
id: mgmt:domain-model/review/survey-knock-on/conflicts-open-points/leftovers/apply/stage2-technical
status: draft
owner: Management Team (Governance)
---

# Stage 2, Technical Team (knowledge-steward)

No generator was run. Source: `leftovers/OUTCOME.md` (L1, L2, L4).

| Notes file | Conflict | Section | Row (short) | Applied / already done / not applied: reason |
|---|---|---|---|---|
| tech-team-management | L1 | Graph | Node `tech:capability/placed-person-admission` (human-only, secondary ai-assisted, in-house, candidate) | Applied, after `tech:capability/graduate-intake` |
| tech-team-management | L1 | Graph | `part_of` `tech:subdomain/membership-hiring`; `owned_by` `tech:role/membership-coordinator` | Applied |
| tech-team-management | L1 | Graph | `relates_to` from `tech:role/consensus-facilitator` and `tech:role/talent-pathway-steward` | Applied |
| tech-team-management | L1 | Graph | `relates_to` `mgmt:subdomain/talent-acquisition` | Applied |
| tech-team-management | L1 | Graph | `requires` `tech:capability/consensus-decision-making`; `precedes` `tech:capability/graduate-intake`; `triggers` `mgmt:capability/technical-team-placement` | Applied |
| tech-team-management | L1 | Graph | Journey `tech:journey/graduate-and-developing-employee-placement` `uses` the capability, stage 3 (existing `uses` of consensus at stage 3 kept) | Applied |
| tech-talent-development | L1 | Graph | `relates_to` `tech:capability/graduate-intake` and `tech:capability/new-hire-onboarding` | Applied |
| tech-talent-development | L1 | Graph | Stage 3 of the placement journey: add the capability beside consensus | Applied (same edge as above) |
| mgmt-human-resources | L1 | Graph | Edge `mgmt:capability/technical-team-placement` `relates_to` the new node | Not applied: Management graph, the Management steward's |
| tech-team-management | L1, L2 | Error codes | `tech.not-ready.placement-not-received`, `tech.not-ready.admission-consensus-not-reached`, `tech.not-ready.decline-reason-not-team-level` | Applied to `knowledge-catalog/contracts/errors.md` (draft, after `person-not-admitted-by-team`) |
| tech-architecture-standards | L4 | Error codes | `tech.not-ready.vendor-selection-returned-checks-failed` (reported by `validate_catalog.py`, meaning stated in the notes) | Applied |
| tech-architecture-standards | L4 | Error codes | Retire `tech.undecided.selected-vendor-fails-later-check`; drop "how Procurement is told is open" from `tech.withdrawn.vendor-selection-withdrawn` | Not applied: notes leave retirement to the steward's choice and nothing is named as a required change; rows left as they were |
| tech-team-management | L1 | Domain map | Add the capability to a capability list | Not applied: the domain map holds no capability list (capabilities are in the generated capability map) |
| tech-team-management | L1 | Domain map | State closure of "how a declined placement returns" | Already done: the L1 and Open point 1 rows of `decisions-steward-survey.md` state it; those rows not edited |
| tech-team-management | L2 | Domain map | Limit or waiting period, and retention of decline records, as open questions | Applied: replaced "There are no open questions left from review." with the two open points |
| tech-team-management | L1 | Context map | Reword the Technical-to-Talent acquisition row | Not this steward's: cartographer (`stage2-context-maps.md`) |
| tech-team-management | L1 | Other domains' files | Technical files (placed-person-admission entry, specification, contract, tool design; graduate-intake and new-hire-onboarding notes) | Already done by the owning agents (files exist and cite L1, L2) |
| tech-team-management | L1 | Other domains' files | Management placement entry, contract and specification | Not this team's folder (Management) |

## Check errors left in the Technical Team's files

None. `validate_graphs.py`: 0 errors, 0 warnings. `validate_catalog.py` and `validate_tools.py` report no error in `ontologies/technical`; the errors left are in Management (`mgmt.not-ready.repeat-ask-without-stated-change`) and Product Team (`pt.*` team-risk-reporting codes), not this team's.

Not done by design: `permissions.yaml`, `access-capabilities.yaml` and the catalog `index.md` files are not regenerated (no generator run); `python3 scripts/generate_tools.py` and `python3 scripts/generate_catalog_index.py` and `generate_capability_maps.py` will be needed to bring the generated files into line with the new node.
