---
id: mgmt:domain-model/review/survey-knock-on/conflicts-open-points/apply/stage2-technical
status: draft
owner: knowledge-steward (Technical Team)
---

# Stage 2, Technical Team: open points P1 and P4

Notes read: `tech-architecture-standards.md`, `tech-talent-development.md`, `tech-team-management.md`, plus the Technical rows in the other notes (`mgmt-human-resources.md`, `mgmt-shared-operations.md`, `bss-procurement-advisory.md`). No generator was run; no Decisions from review row was changed.

| Notes file | Conflict | Section | Row (short) | Applied / already done / not applied: reason |
|---|---|---|---|---|
| tech-architecture-standards | P4 | Graph | `tech:capability/shared-vendor-selection` description: Procurement confirms the checks, contracts with the vendor | Applied in `ontologies/technical/knowledge-graph/graph.yaml`; validate_graphs: 0 errors, 0 warnings |
| tech-architecture-standards | P4 | Error codes | None | Nothing to apply. `errors.md` line 179 (`tech.declined.not-a-shared-component-vendor`) concerns a Product Team's own vendor and does not say Procurement selects: no change |
| tech-architecture-standards | P4 | Domain map | Line 120, "Procurement selects only among vendors..." | Applied in `ontologies/technical/domain-models/domain-map.md` (cites open points, point 4); no "verb not decided" text was found there |
| tech-architecture-standards | P4 | Other domains' files | `capability-map.md` line 220 is generated from the graph | Not applied: generated file, no generator run. It still carries the old wording until `generate_capability_maps.py` is run |
| tech-architecture-standards | P4 | Other domains' files | Management `vendor-sourcing-and-selection.md`, `shared-vendor-contract-ownership.md` | Not applied: Management's files, outside this team's folder |
| tech-architecture-standards | P4 | Changed (agent's own pass) | Entry, specification, contract, tool design for `shared-vendor-selection` | Already done: each carries the OUTCOME.md (point 4) source line or reworded text (checked) |
| tech-talent-development | P1 | Graph | Possible decline ending on `tech:journey/graduate-intake` | Not applied: row names no exact change and no id ("if ... has an admission stage") |
| tech-talent-development | P1 | Domain map | Text saying a declined placement returns to Employment & separation | Not applied: no such text outside the Decisions from review row 138, which must not be changed |
| tech-talent-development | P1 | Other domains' files | `member-selection.md` line 82 | Already done: tech-team-management closed open question 5 and added the source line (checked) |
| tech-talent-development | P1 | Changed (agent's own pass) | `graduate-intake` entry and contract, `new-hire-onboarding` entry | Already done (source lines present). `graduate-intake.feature` has no source line (specifications carry none); its two added scenarios are present |
| tech-team-management | P1 | Graph | Optional stage note on `tech:journey/graduate-and-developing-employee-placement`, "Admission to membership" | Not applied: marked optional, no exact property or stage id given |
| tech-team-management | P1 | Domain map | Row 138 ends "how a declined placement returns is open" | Not applied: a Decisions from review row; the decision is already in `decisions-steward-survey.md` |
| tech-team-management | P1 | Other domains' files | `graduate-intake.md` (lines 79, 124), `new-hire-onboarding.md` (line 58), contract `graduate-intake.md` (line 110) | Already done by tech-talent-development (checked: decision stated, applicant-record and journey limits included) |
| mgmt-human-resources | P1 | Graph, journey `mgmt:journey/technical-team-placement` return path | Management graph | Not applied: not the Technical graph (Management steward) |
| mgmt-human-resources | P1 | Other domains' files | State the decline as a team-level record; further placement is a new admission consensus | Already done in `graduate-intake` and `new-hire-onboarding` (checked) |
| mgmt-human-resources | P1 | Other domains' files | `tech-team-management`: admission may be declined; the team decides whether and when a further placement may be asked | Already done in `member-selection.md` open question 5 |
| tech-team-management / tech-talent-development / mgmt-human-resources | P1 | Context-map links | Technical Membership & hiring (or Onboarding & capability assessment) to Management Talent acquisition: declined placement returned | Not applied: context-map-cartographer's work. The notes disagree on the Technical subdomain, which is left to the cartographer's file |
| tech-architecture-standards / mgmt-shared-operations | P4 | Context-map links | Reword the "Selection of vendors every product depends on" row, both teams | Not applied: context-map-cartographer's work |
| mgmt-shared-operations | P4 | Error codes | `mgmt.not-permitted.shared-vendor-not-evaluated-by-technical-team` meaning | Not applied: Management's code, not in Technical `errors.md` |
| mgmt-shared-operations | P4 | Other domains' files | Technical cross-domain contract with Procurement (`component-sourcing-build-or-buy-to-procurement-selection-of-vendors-every-product-depends-on.md`, line 57: Procurement does not "Select the vendor") | Not applied: names no exact change; the line already says Procurement does not select the vendor and is consistent with P4 |
| bss-procurement-advisory | P4 | Other domains' files | Tech build-or-buy and vendor recommendation entries | Already done / no exact change: `shared-vendor-selection` states the recommendation and that the choice binds on technical fit |

## Open points left (not decided, not applied)

- P4: whether an earlier selection falls automatically when a vendor returns, and how Procurement learns of it (entry and contract open question 3).
- P1: which Membership & hiring capability records the admission and the decline; whether and when a further placement may be asked (a Technical Team decision, no limit set).

## Check results for the Technical files

- `python3 scripts/validate_graphs.py`: 4 graph files, 0 errors, 0 warnings.
- `python3 scripts/validate_catalog.py`: 0 errors in the Technical files (one error line is reported overall; see below).
- `python3 scripts/validate_tools.py`: 2 errors, both Management's: `mgmt:permission/technical-team-placement/record-placement-decline` is missing from Management's `permissions.yaml` and `access-capabilities.yaml` (needs `generate_tools.py`, not run here). Technical files: none.
- Left for the generators (not run): `capability-map.md` line 220 and the `index.md` files.
