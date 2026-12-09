---
id: mgmt:domain-model/review/open-register/apply/tech-delivery-practices-tooling
status: draft
owner: Management Team (Governance)
---

# Open register apply: tech-delivery-practices-tooling

Items carried: T items tech-074, tech-075, tech-076, tech-077, tech-078 (named first), tech-042 (changes my files), and W rows tech-027, tech-031, tech-033, tech-034, tech-035 (named first). Items checked and not mine: tech-030 and tech-032 (named after another agent; no placeholder code in my contracts, and `permissions.yaml` and `access-capabilities.yaml` are shared assembled files), bss-057 (Option A lands in Reusable frameworks & components, nothing in my files), tech-071 and tech-072 (c) (journey changes belong to `tech-ai-agent-engineering` and `tech-architecture-standards`; the DPT 4 journey change was applied in the survey pass). Paths are relative to `ontologies/technical/` except where stated. Every changed file is still `status: draft` and lists the item in its `sources`. No capability is added (none of my items adds one). `validate_catalog.py`, `validate_tools.py` and `generate_tools.py` were not run (no shell tool in this pass).

## Changed

| Item | File | What changed |
| --- | --- | --- |
| tech-075 | knowledge-catalog/capabilities/release-and-roll-back-practice.md | Open question 3 closed: a lesson from a release or roll-back incident is a direct input on the DevOps row "pipeline tooling, CI checks", two-way, no innovation intake; "Not settled" note added |
| tech-075, tech-033 | knowledge-catalog/contracts/release-and-roll-back-practice.md | Lesson input row from DevOps; guarantees 7 (lessons) and 8 (roll-back tooling released directly, Semantic Versioning, approver other than the builder); error rows for the lesson and the undecided release practice replaced by the two DPT 4 codes; open questions 3 and 5 closed |
| tech-075, tech-033 | knowledge-catalog/specifications/release-and-roll-back-practice.feature | Two scenarios added (lesson comes in directly; roll-back tooling released directly, versioned, second approver) |
| tech-075, tech-033 | tools/operations/release-and-roll-back-practice.yaml | Lesson input from `pt:subdomain/devops` (conditional); `pt.undecided.incident-lessons-to-technical-team-not-agreed` and `tech.undecided.pipeline-tooling-release-practice-not-defined` removed; publish operation gains guarantee 8, the two DPT 4 codes and a wider `what_is_approved` |
| tech-075, tech-074 | knowledge-catalog/contracts/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks.md | Required table gains the two-way "lessons from release incidents" row and the DevOps capacity-planning route (through the SRE row and this row) |
| tech-074 | knowledge-catalog/contracts/reliability-observability-practices-to-sre-observability-practices-tooling.md | Ends fixed (Technical end Reliability & observability practices; Product Team end SRE only; two-way; DevOps has no end and uses "pipeline tooling, CI checks"); open question 5 closed; Required row now names lessons coming back |
| tech-074 | knowledge-catalog/capabilities/capacity-planning-practice.md, contracts/capacity-planning-practice.md, specifications/capacity-planning-practice.feature, tools/operations/capacity-planning-practice.yaml | "SRE and DevOps on the row" reworded to SRE, DevOps reading through SRE and the pipeline row; approve output to `pt:subdomain/sre` |
| tech-074, tech-042 | knowledge-catalog/capabilities/backup-and-recovery-practice.md, contracts/backup-and-recovery-practice.md, specifications/backup-and-recovery-practice.feature, tools/operations/backup-and-recovery-practice.yaml | Same DevOps/SRE rewording; tech-042: this capability drafts the requirements, `backup-and-recovery-requirements-proposal` only submits, Records management & retention and Security policy & risk review before Standards; guarantee 8, new output row, new scenario, new operation `propose-backup-recovery-requirements` (kind command, verb propose); route-in question 4 partly closed |
| tech-074, tech-076 | knowledge-catalog/capabilities/incident-practice-guidance.md, contracts/incident-practice-guidance.md | Lessons row is the existing row made two-way (context-map "still to be added" removed); tech-076: a practice names where a security cause passes to Security operations, the security-event format is a published constraint, Technical tooling forwards nothing at run time, triage stays in Business Support; input row, guarantee 9 |
| tech-076 | knowledge-catalog/specifications/incident-practice-guidance.feature; tools/operations/incident-practice-guidance.yaml | One scenario added; propose operation gains guarantee 9 |
| tech-077 | knowledge-catalog/capabilities/observability-pattern-adoption.md, contracts/observability-pattern-adoption.md | The consultation by the Observability tooling engineer runs on the existing "observability patterns" row, made two-way; "no row runs this way" removed |
| tech-078 | knowledge-catalog/capabilities/mandatory-change-tooling.md, contracts/mandatory-change-tooling.md, specifications/mandatory-change-tooling.feature | Late tooling: Shared services management is told on the same row as for a late method; entry open question 8 and contract open question 6 closed; guarantee 9; scenario added; error row now `tech.not-ready.mandatory-change-tooling-late` |
| tech-078 | knowledge-catalog/contracts/ci-cd-practices-pipeline-tooling-to-shared-services-management-tooling-for-a-mandatory-change.md | Error row for the late notice |
| tech-078, tech-031 | tools/operations/mandatory-change-tooling.yaml | `tech.undecided.fixed-date-cannot-be-met` removed from the propose operation; new command `issue-late-tooling-notice` (approval before effect); new query `query-tooling-check-result` (DPT 6) |
| tech-033 | knowledge-catalog/capabilities/contract-compatibility-checking.md, contracts/contract-compatibility-checking.md, tools/operations/contract-compatibility-checking.yaml | Open question 7 (who approves a release) closed by DPT 4: direct, Semantic Versioning, approver other than the builder; guarantee 5; publish operation gains an approval block; open question 1 (who runs it in the Product Team) stays open |
| tech-033 | knowledge-catalog/capabilities/mcp-catalog-refresh.md, contracts/mcp-catalog-refresh.md, tools/operations/mcp-catalog-refresh.yaml | A step is released like any pipeline tooling (guarantee 9, approval block, two DPT 4 codes); open question 2 partly closed (the "MCP generators" row stays open) |
| tech-033 | knowledge-catalog/capabilities/ontology-check-integration.md, contracts/ontology-check-integration.md, tools/operations/ontology-check-integration.yaml | Guarantee 8; publish operation carries the DPT 4 wording and the two codes |
| tech-031 | tools/operations/pipeline-tooling-provision.yaml; tools/operations/monitoring-tooling-provision.yaml | New command `issue-fault-warning` in each (E&I 4: the supplying subdomain warns adopters through the one register; guarantee 8; approval before effect) |
| tech-027 | none | No file of mine still cites `tech.undecided.pipeline-ontology-checks-route-to-teams`, `tech.undecided.ontology-check-failure-effect-not-defined` or `tech.undecided.guideline-route-to-standards-not-agreed` (the survey pass replaced them in my files; the remaining users are `pipeline-automation.md`, review notes, competency questions and Product Team files, not mine) |
| tech-035 | none | Confirmed: the graph already has `tech:capability/dependency-watch-tooling` `triggers` `bss:capability/vulnerability-tracking` (graph.yaml, typed edges); the Technical context map already has the rows at lines 188 and 189 |

## Graph changes needed

| Item | Team graph | Change (exact ids) |
| --- | --- | --- |
| tech-075 | Product Team | Add edge `pt:capability/post-incident-review` `triggers` `tech:capability/release-and-roll-back-practice`, `props.basis: ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-075)`, note "a lesson from a release or roll-back incident, the same route as DPT 3"; needs agreement from `pt-product-development` |
| tech-042 | Technical | Add edge `tech:capability/backup-and-recovery-practice` `precedes` `tech:capability/backup-and-recovery-requirements-proposal` (the draft is submitted by the proposal capability); needs agreement from `tech-architecture-standards` |
| tech-034 | Technical | `tech:journey/agent-incident-learning` stage 2 ("Sharing of the findings with the Technical Team"): remove the stage `gap` ("No capability carries post-incident findings ... the innovation intake is the nearest route"); remove the edge `tech:journey/agent-incident-learning` `uses` `pt:capability/innovation-sharing` at stage 2 (the edge `uses` `tech:capability/incident-practice-guidance` at stage 2 already exists). Needs agreement from `tech-ai-agent-engineering` |
| tech-034 | Technical | `tech:journey/delivery-tooling-fault-response`: reword the stage 1 `gap` ("No fault-notification capability exists for delivery tooling ...") to "A fault in delivery tooling is warned about by the subdomain that supplied it, through the one register, not through Adopter fault notification (Experimentation & Innovation 4)"; add `uses` edges at stage 3 ("Warning of adopters") to `tech:capability/pipeline-tooling-provision` and `tech:capability/monitoring-tooling-provision`; replace role `tech:role/innovation-disseminator` at stage 3 with `tech:role/observability-tooling-engineer`. Needs agreement from `tech-experimentation-innovation` (roles are Proposals) |
| tech-035 | Technical | None: the `triggers` edge is already in the graph |
| tech-074, tech-076, tech-077, tech-078 | Technical | None (the changes are context-map rows; capability `relates_to` edges to `pt:subdomain/devops`, `bss:subdomain/security-operations-incident-response` and `mgmt:subdomain/shared-services-management` already exist) |

## Error codes needed

| Item | Team | Code | Meaning |
| --- | --- | --- | --- |
| tech-078 | Technical | `tech.not-ready.mandatory-change-tooling-late` | The tooling for a declared mandatory change cannot be ready by its fixed date; Shared services management has been told on the same row as for a late method; nothing unapproved is made available to save time. Used by `mandatory-change-tooling` (contract, tool design) and the cross-domain contract to Shared services management |
| tech-075, tech-033 | Technical | Use of existing `tech.not-ready.pipeline-tooling-release-not-versioned` and `tech.declined.pipeline-tooling-release-approved-by-builder` | Now also used by `release-and-roll-back-practice`, `mcp-catalog-refresh` and `ontology-check-integration` (already defined; only the "used by" text of their rows can be widened) |
| tech-075, tech-033 | Technical | Retire `tech.undecided.pipeline-tooling-release-practice-not-defined` (mgmt-099 rule) | No contract or tool design of mine uses it any more; remaining mentions are `competency-questions.md` (lines 1253, 2323, 2496, 2687 cite it or the lessons code: flag those questions for retest) and review notes, which do not block retiring. Keep the row, mark it retired, replacement: the two DPT 4 codes |
| tech-078 | Technical | `tech.undecided.fixed-date-cannot-be-met` stays | Still used by `team-work-planning` (not mine); the Technical `errors.md` meaning ("who is told") can note that Shared services management is told (tech-078); no retirement |

## Context-map links implied

| Item | From | To | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| tech-074 | tech Reliability & observability practices | pt SRE | Rename to "reliability and observability practices & tooling" (if not yet applied), make two-way (lessons from post-incident reviews back), remove DevOps as an end (both maps); state in the row's note the DevOps route: through the SRE row and the "pipeline tooling, CI checks" row | Open host service, two-way |
| tech-075 | tech CI/CD practices & pipeline tooling | pt DevOps | Existing row "pipeline tooling, CI checks" marked two-way ("lessons from release incidents back"), both maps | Open host service with a voluntary return; needs agreement from `pt-product-development` |
| tech-076 | tech Reliability & observability practices | bss Security operations & incident response | New row: the security-event format as a published constraint from Business Support, and a practice naming where a security cause passes to Security operations; no run-time forwarding by Technical tooling; both maps and diagrams | Published language (constraint) from Business Support; needs agreement from `bss-data-management-security` |
| tech-077 | tech Reference architectures & patterns | tech Reliability & observability practices | Existing row "observability patterns" made two-way: add "consultation on a pattern by the Observability tooling engineer role, before it is approved" | Customer-supplier, two-way (Technical map only) |
| tech-078 | tech CI/CD practices & pipeline tooling | mgmt Shared services management | Existing row "The tooling for a mandatory change": wording adds that Shared services management is told on the same row when the tooling cannot be ready by the fixed date (both maps; needs agreement from `mgmt-shared-operations`) | Existing, reworded |
| tech-042 | tech Reliability & observability practices | tech Technical standards | New Technical-internal row: drafted backup and recovery requirements (the proposal capability only submits) | Customer-supplier (Technical map only) |
| tech-035 | tech CI/CD practices & pipeline tooling | bss Security operations & incident response | Dependency-watch findings for vulnerability tracking: already in the Technical map (lines 188, 189); nothing to add | Already drawn |

## Domain map

| Item | Team | Open question closed, or text that now states an old position |
| --- | --- | --- |
| tech-042, tech-074 to tech-078 | Technical | Checked: the Technical domain map has no open question on these points and no text naming "SRE and DevOps" or "late method"; the Decisions-from-review row "Who sets the backup and recovery requirements every product must meet?" (the Technical Team proposes, Standards approves) already agrees with tech-042; nothing changed |

## Other domains' files

| Item | Agent | File | What it needs |
| --- | --- | --- | --- |
| tech-075 | `pt-product-development` | Product Team graph; contracts `release-planning-and-rollback` (open question 5), the DevOps and post-incident-review files; context map row "pipeline tooling, CI checks" | The edge `post-incident-review` `triggers` `release-and-roll-back-practice`; the two-way row; the Product Team side of the lessons input |
| tech-074 | `pt-product-development` | Product Team context map; `reliability-monitoring` contract; DevOps capacity planning contract (`capacity-and-cost-planning`) | Row ends: SRE only, two-way; DevOps reaches the practices through SRE and the pipeline row |
| tech-076 | `bss-data-management-security` | Business Support context map and security-monitoring contract | Publish the security-event format as a constraint on the new row; accept the practice's hand-over point |
| tech-042 | `bss-data-management-security`; `tech-architecture-standards` | Records management & retention and Security policy & risk review of the draft; `backup-and-recovery-requirements-proposal` entry, contract and tool design | Review step before Standards; the proposal capability only submits and receives the draft from `backup-and-recovery-practice` |
| tech-077 | `tech-architecture-standards` | Cross-domain contract `reference-architectures-patterns-to-reliability-observability-practices-observability-patterns` and Reference architecture publication files | Add the return flow to the contract; remove "one-way" wording |
| tech-078 | `mgmt-shared-operations` | `mandatory-cross-team-change-coordination` contract; Management context map row | Accept the late-tooling notice on the existing row |
| tech-034 | `tech-ai-agent-engineering`; `tech-experimentation-innovation` | `agent-incident-learning` and `delivery-tooling-fault-response` journeys | Agree the stage changes listed under Graph changes needed |
| tech-031 | `tech-knowledge-engineering`, `tech-architecture-standards`, `tech-experimentation-innovation` | Their operations files | The other operations in tech-031 (KE 3, KE 6, A&S 8, A&S 12) are theirs; E&I 4's warn operation is added here for the two subdomains I supply (pipeline and monitoring tooling); `ontology-check-integration` and `mandatory-change-tooling` already carry the warning as guarantee text but have no separate warn operation (the supplying subdomain is the same; no operation added, listed under Open points) |

## Open points

| Item | Why it could not be carried through |
| --- | --- |
| tech-031 | New operations (`propose-backup-recovery-requirements`, `issue-late-tooling-notice`, `query-tooling-check-result`, two `issue-fault-warning`) need their permissions assembled by `python3 scripts/generate_tools.py`; not run in this pass. `issue-fault-warning` is not added to `ontology-check-integration` and `mandatory-change-tooling` (their faults run through the same warning; the E&I 4 text names pipeline, monitoring and contract tooling): left for the steward |
| tech-033 | Not applied to `openapi-specification-generation` (its open questions are the route to Product Teams, OpenAPI version and incomplete documentation, not a release approval or versioning; its release question is a different one) and `monitoring-tooling-provision` (the decision names pipeline tooling and the Pipeline tooling engineer; monitoring tooling is approved by the Observability tooling engineer and its open question 4 is what the approval checks). Both stay as they are |
| tech-033 | Contract-compatibility checking: whether the check reaches teams only by the CI/CD row stays open (open question 1, the Contract and tool curator runs it, not DevOps) |
| tech-027 | The three retired-candidate codes are still cited outside my files (Technical competency questions, `pipeline-automation.md`, review notes, Product Team files); retiring is the stage 2 steward's work after those are updated |
| tech-075, tech-074, tech-076 | Rows and edges that need another agent's agreement are marked in the files ("needs agreement from ..."); none is treated as agreed |
| tech-078 | The decision says "the same row as for a late method"; I could not find a single named row for the late method in my files, so the contract says "the same row as for a late method" without naming it. The cartographer or `tech-architecture-standards` should name it |
| tech-071, tech-072 (c) | Not mine; nothing applied |
| tech-030, tech-032 | Not applied: no "Code to be defined" placeholder remains in my contracts; the TODO descriptions are in `permissions.yaml` and `access-capabilities.yaml`, shared files assembled by the generator |
