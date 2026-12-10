---
id: tech:domain-model/review/open-register-2/confirm-apply/tech-delivery-practices-tooling
status: draft
owner: Technical Team (Delivery Practices & Tooling; domain agent tech-delivery-practices-tooling)
---

# Confirm-apply notes: Delivery Practices & Tooling (10 December 2026)

Step 2 of [`BRIEF.md`](BRIEF.md), for the three subdomains of Delivery Practices & Tooling only (CI/CD practices & pipeline tooling; Reliability & observability practices; API documentation & contract tooling). Sources: [`../CONFIRMATIONS.md`](../CONFIRMATIONS.md), [`../LEFT-OPEN.md`](../LEFT-OPEN.md), [`lists-technical.md`](lists-technical.md) and the other three lists (none names this agent except `lists-product-team.md` line 196, the same `pt.undecided.ci-rejection-of-stale-documentation` citation as below). Nothing was committed. No graph, `errors.md`, glossary, domain map, context map or generated file was edited.

Points 1, 2, 3, 5, 9, 10, 13, 14, 19 and 20 touch no file of this domain (checked: none of their capabilities, codes or rows is in CI/CD, Reliability & observability or API documentation & contract tooling). Points 8 and 21 are not this agent's.

## Changed

| File | Change | Basis |
| --- | --- | --- |
| `ontologies/technical/knowledge-catalog/contracts/monitoring-tooling-provision.md` | New guarantee 9 (agent observability is not part of this capability; what is fitted is the released trail component); removed the `tech.undecided.monitoring-and-agent-observability-split` error row; promise-nothing sentence no longer names that line; `parallel_with` row's reason reworded; open question 2 marked *Closed*; source line for Delivery Practices & Tooling 7 added | Point 16; decisions Delivery Practices & Tooling 7 and AI & Agent Engineering 6 |
| `ontologies/technical/knowledge-catalog/capabilities/monitoring-tooling-provision.md` | New settled exception "Agent observability sits next door"; the "not settled" bullet for the line with Agent action observability removed; open question 2 marked *Closed* | Same |
| `ontologies/technical/tools/operations/monitoring-tooling-provision.yaml` | `propose-monitoring-tooling-version`: the code removed from `errors`; `when_not_to_use` and `open_note` no longer say the line is open | Same |
| `ontologies/technical/knowledge-catalog/capabilities/agent-action-observability.md` | Open question 6 (line with Monitoring tooling provision) marked *Closed*; its "not settled" bullet removed | Same decisions (consistency with the change above; no code involved) |
| `ontologies/technical/knowledge-catalog/contracts/agent-action-observability.md` | Open question 6 marked *Closed* | Same |
| `ontologies/technical/knowledge-catalog/capabilities/mandatory-change-tooling.md` | Open question 8's history text no longer names `tech.undecided.fixed-date-cannot-be-met` by id (says Team Management 14 settles it), so the code has no citation in this domain's files | Point 16 (code owned by `tech-team-management`; this edit is only the citation in this domain's entry) |
| `ontologies/technical/tools/operations/observability-pattern-adoption.yaml` | Added `consumes` `tech:event/observability-pattern-design/observability-pattern-made-available` on `propose-observability-practice` (its input "An observability pattern" from Reference architectures & patterns) | Point 23 (warning in `tech-architecture-standards`'s list; the missing side was this domain's) |
| `ontologies/technical/tools/operations/ontology-check-integration.yaml` | Added `consumes` `tech:event/pipeline-ontology-checks/ontology-checks-released` on `propose-pipeline-steps` (its input "A release of the pipeline ontology checks") | Point 23 (warning in `tech-knowledge-engineering`'s list) |
| `ontologies/technical/tools/operations/documentation-and-permissions-checks.yaml` | Added `consumes` `tech:event/standards-check-definition/standards-check-definition-confirmed` on `propose-check-rules` (its input "A confirmed standards check definition") | Point 23 (warning in `tech-architecture-standards`'s list) |
| `ontologies/technical/tools/operations/contract-compatibility-checking.yaml` | New `events:` block: `consumes` `tech:event/capability-and-cross-domain-contract-method/contract-method-approved-for-tooling` on `publish-compatibility-check` (its input "The approved contract method"); first open question reworded (consumes one event, emits none) | Point 23 (warning in `tech-knowledge-engineering`'s list) |

Not run here (no shell in this pass): `validate_tools.py`, `generate_tools.py`. The four new `consumes` entries use existing cross-domain contracts, graph-node counterparts and operations of the same file, so they should pass; the main session's run confirms.

## Graph changes needed

None. (The `parallel_with` edge between Monitoring tooling provision and Agent action observability stays: both are still in stage 3 and neither takes an input from the other.)

## Error codes needed

Point 16, codes owned by this agent. Steward's match **confirmed** (retire):

- retire `tech.undecided.monitoring-and-agent-observability-split` (Delivery Practices & Tooling 7, AI & Agent Engineering 6; citations removed above)
- retire `tech.undecided.agent-trail-and-observability-split` (same decisions; no citation outside record files)
- retire `tech.undecided.incident-practice-route-to-sre` (Delivery Practices & Tooling 1; record files only)
- retire `tech.undecided.reliability-practice-route-to-sre` (Delivery Practices & Tooling 1; record files only)
- retire `tech.undecided.backup-recovery-practice-route-to-product-team` (Delivery Practices & Tooling 1; record files only)
- retire `tech.undecided.capacity-planning-practice-route-to-product-team` (Delivery Practices & Tooling 1; record files only)
- retire `tech.undecided.runbook-practice-line-with-incident-practice` (Delivery Practices & Tooling 2; record files only)
- retire `tech.undecided.mandatory-change-completion-evidence` (Delivery Practices & Tooling 6, Architecture & Standards 14) once `pt-product-development` removes its citations (below)
- retire `tech.undecided.mandatory-change-tooling-use-binding` (Delivery Practices & Tooling 6, Architecture & Standards 14) once `pt-product-development` removes its citations (below)

Steward's match **rejected** (keep open; move to the doubtful list):

- `tech.undecided.agent-activity-route-to-security-monitoring`. Delivery Practices & Tooling 7 settles only that the tooling can export; the code asks whether agent activity reaches Security monitoring and by which row, and AI & Agent Engineering 6 leaves that to Business Support ("as Business Support decides"); no row links Reliability & observability practices with Security operations & incident response. Kept in `agent-action-observability` (contract and tool design). Settles when `bss-data-management-security` decides and the cartographer draws a row.

Doubtful codes owned by this agent, all **kept open**:

- `api-contract-tooling-route-to-teams`: tech2-032 closed it for Contract compatibility checking only; no row carries OpenAPI generation or permissions file tooling to a team (Delivery Practices & Tooling 4 names pipeline tooling, not API documentation tooling).
- `documentation-check-rejection-effect-not-defined`: waits on `pt.undecided.ci-rejection-of-stale-documentation` (point 15e).
- `compatibility-failure-effect-not-defined`: tech2-032 keeps results inside the team; whether a failure stops a release is not said.
- `mandatory-change-tooling-route`: Delivery Practices & Tooling 4 settles the half "tooling reaches the Product Teams" (directly on "pipeline tooling, CI checks"); the half "declared change or method reaches CI/CD practices & pipeline tooling" has no row (entry, open question 4). The steward may narrow the meaning to that half.
- `release-practice-route-to-devops`: tech-075 and Delivery Practices & Tooling 4 name tooling on "pipeline tooling, CI checks"; release practice (as distinct from tooling) is not named, and Delivery Practices & Tooling 1 widens only the SRE/DevOps row for reliability practice from Reliability & observability practices, while Release and roll-back practice sits in CI/CD practices & pipeline tooling.
- `approved-backup-requirements-route-to-practice`: tech-042 and tech2-030 draw the row the other way (practice to Technical standards).

Not owned here but cited in this domain's entry: `tech.undecided.fixed-date-cannot-be-met` (owner `tech-team-management`): its citation in `mandatory-change-tooling.md` is removed; retirement is the owner's call.

Competency questions citing the retired codes (`ontologies/technical/domain-models/competency-questions.md`, and `product-team/.../competency-questions.md` for the two mandatory-change codes) need the retest flag (mgmt-099 rule): steward.

## Context-map links implied

None new. For the record: `agent-activity-route-to-security-monitoring` stays open until a row from Reliability & observability practices to Security operations & incident response is decided (Business Support's decision, not drawn now).

## Domain map

None.

## Other domains' files

| Owner | File | Change |
| --- | --- | --- |
| `pt-product-development` | `product-team/knowledge-catalog/capabilities/automated-testing.md`, `contracts/automated-testing.md`, `tools/operations/automated-testing.yaml` | Remove `tech.undecided.mandatory-change-tooling-use-binding` (and `mandatory-change-completion-evidence` where cited): use of the tooling is optional; the check result is accepted evidence or the team declares the change with its own proof, either to Shared services management (Delivery Practices & Tooling 6; Architecture & Standards 14) |
| `pt-product-development` | `capabilities/delivery-pipeline-operation.md`, `contracts/delivery-pipeline-operation.md`, `tools/operations/delivery-pipeline-operation.yaml` | Remove `tech.undecided.mandatory-change-completion-evidence`, same decisions |
| `pt-product-development` | DevOps tool designs, nearest `delivery-pipeline-operation.yaml` (and `release-planning-and-rollback.yaml` for the release practice tooling) | Point 23: add `consumes` for `tech:event/pipeline-tooling-provision/pipeline-tooling-released`, `tech:event/documentation-and-permissions-checks/checks-available`, `tech:event/ontology-check-integration/pipeline-steps-available`, `tech:event/mcp-catalog-refresh/catalog-refresh-step-offered`, `tech:event/component-inventory-tooling/inventory-tooling-available`, `tech:event/dependency-watch-tooling/watch-tooling-available`, `tech:event/release-and-roll-back-practice/release-and-roll-back-tooling-available`, all on `tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks`, counterpart `tech:subdomain/ci-cd-practices-pipeline-tooling`. Which PT operation takes each is the owner's choice; the PT contracts that already name the row as an input are `delivery-pipeline-operation`, `release-planning-and-rollback`, `release-deployment` and `feature-implementation`. Component inventory: the inventory itself sits in Product engineering (Delivery Practices & Tooling other 8), the tooling is used by DevOps |
| `pt-product-development` | SRE tool designs: `reliability-monitoring.yaml` (monitoring tooling, observability practice) and `production-ai-agent-oversight.yaml` (agent observability tooling) | Point 23: add `consumes` for `tech:event/monitoring-tooling-provision/monitoring-tooling-version-offered`, `tech:event/observability-pattern-adoption/observability-practice-offered`, `tech:event/agent-action-observability/agent-observability-tooling-offered`, on `tech:catalog/contract/reliability-observability-practices-to-sre-observability-practices-tooling`, counterpart `tech:subdomain/reliability-observability-practices`. `pt:catalog/contract/reliability-monitoring` already lists "Observability practices and tooling" as an input |
| `tech-ai-agent-engineering` | MCP tool generation tool design (nearest `mcp-tool-catalog-generation.yaml`) | Point 23: add `consumes` for `tech:event/openapi-specification-generation/openapi-generation-tooling-released` and `tech:event/permissions-file-tooling/permissions-file-tooling-released`, on `tech:catalog/contract/api-documentation-contract-tooling-to-mcp-tool-generation-openapi-yaml-permissions-yaml`, counterpart `tech:subdomain/api-documentation-contract-tooling` |
| `mgmt-shared-operations` | `management/tools/operations/mandatory-cross-team-change-coordination.yaml` | None needed: it already consumes `tech:event/mandatory-change-tooling/change-tooling-published` (line 245 when checked), so that warning should clear on the next run |
| `tech-architecture-standards`, `tech-knowledge-engineering` | their lists' warnings for `observability-pattern-made-available`, `standards-check-definition-confirmed`, `ontology-checks-released`, `contract-method-approved-for-tooling` | Fixed on this side (consumers added above); nothing for them to do |
| `tech-team-management` | `tech.undecided.fixed-date-cannot-be-met` | The citation in `mandatory-change-tooling.md` is gone; the remaining ones are theirs |
| Technical steward | `errors.md` | The retirements above; move `agent-activity-route-to-security-monitoring` to doubtful |

## Open points

- **Point 15, no replacement named:** `pt.undecided.ci-rejection-of-stale-documentation` is still cited by `ontologies/technical/knowledge-catalog/capabilities/documentation-and-permissions-checks.md` (open question 2; also the tool design's open questions say a rejection's effect is undecided, without the code id). No decision names a replacement and `pt-product-ontology` did not agree to retire it (pt2-008). Nothing removed. For The Board: retire it with no replacement (a rejection's effect is the team's own pipeline choice, as Knowledge Engineering 2 says for ontology checks), or name a replacement. This agent's view, not a decision: the Knowledge Engineering 2 reading would let both this code and `tech.undecided.documentation-check-rejection-effect-not-defined` retire together; needs agreement from `pt-product-ontology`.
- `tech.undecided.agent-activity-route-to-security-monitoring` rejected as settled (above); waits on `bss-data-management-security`.
- From LEFT-OPEN (unchanged here): tech2-021 (the fault warning of `mandatory-change-tooling` crosses on a row labelled for the tooling; no scenario for the two new commands; needs `mgmt-shared-operations`); tech2-030 (how the corporate continuity plan reaches the drafting); tech2-032 (the "pipeline tooling, CI checks" cross-domain contract's Exposed table lists only the dependency watch tooling; the seven DevOps events above need it to list their releases too); tech2-003 (role).
- `validate_tools.py` and `generate_tools.py` not run in this pass (no shell); the main session runs them.

## Proposals for The Board

None: points 8 and 21 are not this agent's.
