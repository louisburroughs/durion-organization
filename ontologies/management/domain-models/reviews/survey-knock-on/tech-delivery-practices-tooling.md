---
id: mgmt:domain-model/review/survey-knock-on/tech-delivery-practices-tooling
status: draft
owner: Management Team (Governance)
---

# Survey knock-on: Delivery Practices & Tooling (Technical Team)

Pass 1 notes for the decisions in `ontologies/technical/domain-models/decisions-steward-survey.md`, Delivery Practices & Tooling rows. Rows skipped: "Same as" rows (other 9, 11, 12, 13, 14) and other 10 (answered by another domain, `pt-customer-experience`). Every changed file is still `status: draft` and lists the decision in its sources. Paths below are relative to `ontologies/technical/`.

## Changed

| Decision | File | What changed |
| --- | --- | --- |
| DPT 1, 2, 3 | knowledge-catalog/capabilities/reliability-practice-guidance.md | Route to SRE and DevOps on the renamed row; runbook practice sits here; lessons come via Incident practice guidance; open questions 1 to 3 closed; on-call stage 2 added to Used by |
| DPT 1, 2, 3 | knowledge-catalog/contracts/reliability-practice-guidance.md | Lesson input via Incident practice guidance; guarantees 6 (runbook practice) and 7 (lessons route) added; three undecided error rows removed; related edge now incident-practice-guidance `precedes` this, replacing `parallel_with` and the intake edge |
| DPT 2, 3 | knowledge-catalog/specifications/reliability-practice-guidance.feature | Header updated; two scenarios added (runbook practice drafted here; lesson arrives through Incident practice guidance) |
| DPT 1, 2, 3 | tools/operations/reliability-practice-guidance.yaml | Propose takes the lesson from Incident practice guidance; publish outputs to SRE; guarantees updated; undecided errors removed; list op no longer open |
| DPT 1, 2, 3 | knowledge-catalog/capabilities/incident-practice-guidance.md | Lessons from post-incident reviews come in directly; points to the runbook practice; open questions 3, 4, 6 closed |
| DPT 1, 2, 3 | knowledge-catalog/contracts/incident-practice-guidance.md | Lesson input from SRE (conditional); outputs to Reliability practice guidance and a pointer to runbook practice; guarantees 7 and 8; route and pt lesson error rows removed |
| DPT 2, 3 | knowledge-catalog/specifications/incident-practice-guidance.feature | Two scenarios added (lesson comes in directly; runbook practice pointed to) |
| DPT 1, 2, 3 | tools/operations/incident-practice-guidance.yaml | Propose input from SRE and output to Reliability practice guidance; guarantees updated; route and lesson errors removed |
| DPT 1 | knowledge-catalog/contracts/reliability-observability-practices-to-sre-observability-practices-tooling.md | Carries "reliability and observability practices & tooling"; source capabilities widened (recovery, incident, capacity planning); new exposed row; DevOps added; open question on the DevOps end |
| DPT 1 | knowledge-catalog/capabilities/backup-and-recovery-practice.md | Route closed; production-environment-establishment stage 4 added to Used by |
| DPT 1 | knowledge-catalog/contracts/backup-and-recovery-practice.md | Route error row removed; output to SRE on the renamed row; requirements still on the standards path |
| DPT 1 | knowledge-catalog/specifications/backup-and-recovery-practice.feature | Route scenario/header brought in line with the decision |
| DPT 1 | tools/operations/backup-and-recovery-practice.yaml | Outputs to SRE; route error removed; list op no longer open |
| DPT 1 | knowledge-catalog/capabilities/capacity-planning-practice.md | Route closed |
| DPT 1 | knowledge-catalog/contracts/capacity-planning-practice.md | Route error row removed; output on the renamed row |
| DPT 1 | knowledge-catalog/specifications/capacity-planning-practice.feature | Route scenario/header brought in line with the decision |
| DPT 1 | tools/operations/capacity-planning-practice.yaml | Approve output to DevOps; route error removed; list op no longer open |
| DPT 4 | knowledge-catalog/capabilities/pipeline-tooling-provision.md | Release is direct, Semantic Versioning, approved by an engineer other than the builder; open questions 1 and 3 closed |
| DPT 4 | knowledge-catalog/contracts/pipeline-tooling-provision.md | Precondition 4 and guarantee 7; two proposed codes in plain text; release-for-validation output and undecided error removed; related edge now `precedes` recommendation-and-adoption-register |
| DPT 4 | knowledge-catalog/specifications/pipeline-tooling-provision.feature | Three scenarios added (builder cannot approve; direct and versioned; unversioned not available) |
| DPT 4 | tools/operations/pipeline-tooling-provision.yaml | Approve and publish note the second engineer; guarantees updated; validation output and two undecided errors removed; ops no longer open |
| DPT 4 | knowledge-catalog/contracts/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks.md | Exposed row "A release of pipeline tooling" added; open question 3 closed |
| DPT 4, other 8 | knowledge-catalog/capabilities/component-inventory-tooling.md | Shipped component inventory sits in Product engineering, used by DevOps, tooling from CI/CD; release per DPT 4; open questions 2 and 4 closed |
| DPT 4, other 8 | knowledge-catalog/contracts/component-inventory-tooling.md | Same, in inputs, outputs and guarantees |
| DPT 4, other 8 | tools/operations/component-inventory-tooling.yaml | Publish op approval block (Pipeline tooling engineer, before effect) |
| DPT 4 | tools/operations/dependency-watch-tooling.yaml | Publish op approval block and Semantic Versioning note |
| DPT 4, 5 | knowledge-catalog/capabilities/documentation-and-permissions-checks.md | Used in the contract-change journey after the documentation update, before deployment, in the team's own pipeline |
| DPT 4, 5 | knowledge-catalog/contracts/documentation-and-permissions-checks.md | Guarantees 7 and 8 |
| DPT 5 | knowledge-catalog/specifications/documentation-and-permissions-checks.feature | Two scenarios added |
| DPT 4, 5 | tools/operations/documentation-and-permissions-checks.yaml | Publish op approval block and guarantee 8; check op names the contract change and guarantee 7 |
| DPT 4, 6 | knowledge-catalog/capabilities/mandatory-change-tooling.md | Use optional; check result is accepted evidence, or the team's own proof; open questions 1, 2, 3, 5 closed |
| DPT 4, 6 | knowledge-catalog/contracts/mandatory-change-tooling.md | Guarantees 7 and 8; new output "The tooling's check result"; proposed code in plain text; evidence and use-binding error rows removed |
| DPT 6 | knowledge-catalog/specifications/mandatory-change-tooling.feature | Two scenarios added |
| DPT 4, 6 | tools/operations/mandatory-change-tooling.yaml | Approvals by an engineer other than the builder; optional use noted; evidence and binding errors removed; open questions updated |
| DPT 6 | knowledge-catalog/contracts/ci-cd-practices-pipeline-tooling-to-shared-services-management-tooling-for-a-mandatory-change.md | Exposed evidence row; permitted interactions; evidence error row removed; open questions 1 and 3 closed |
| DPT 7 | knowledge-catalog/capabilities/agent-action-observability.md | Built on the one trail component; adds practices, dashboards, alerts; export to Security monitoring; open question 1 closed, 2 partly |
| DPT 7 | knowledge-catalog/contracts/agent-action-observability.md | Input "The agent action trail component" (always); export output; guarantees 7 and 8; split error row removed; related edge now `requires` agent-action-trail-tooling |
| DPT 7 | knowledge-catalog/specifications/agent-action-observability.feature | Two scenarios added (built on the one component; export to Security monitoring) |
| DPT 7 | tools/operations/agent-action-observability.yaml | Trail component input; guarantees updated; split error removed; open notes and questions name the export as decided and its acceptance as Business Support's |

## Graph changes needed

| Decision | Team graph | Change |
| --- | --- | --- |
| DPT 2 | Product Team | `pt:journey/on-call-arrangement` stage 2: replace `uses` incident-practice-guidance with `uses` `tech:capability/reliability-practice-guidance` |
| DPT 3 | Technical | `tech:journey/incident-practice-learning` stage 3: remove `uses` product-team-innovation-intake and the stage-3 gap |
| DPT 3 | Technical | `tech:journey/agent-incident-learning` stage 2: replace product-team-innovation-intake with incident-practice-guidance (needs agreement from `tech-ai-agent-engineering`) |
| DPT 1 | Product Team | `pt:journey/production-environment-establishment`: add `uses` backup-and-recovery-practice (stage 4) and incident-practice-guidance (stage 6) |
| DPT 2, 3 | Technical | Typed edges: remove product-team-innovation-intake `precedes` reliability-practice-guidance and reliability-practice-guidance `parallel_with` incident-practice-guidance; add incident-practice-guidance `precedes` reliability-practice-guidance |
| DPT 3 | Product Team / Technical | Add `pt:capability/post-incident-review` `triggers` `tech:capability/incident-practice-guidance` |
| DPT 4 | Technical | `tech:journey/pipeline-tooling-development`: remove `uses` cross-context-validation (stage 4) and innovation-packaging (stage 5) and the stage-5 gap; release sits in stage 3; replace pipeline-tooling-provision `precedes` cross-context-validation with `precedes` recommendation-and-adoption-register |
| DPT 5 | Product Team | `pt:journey/contract-change-implementation`: insert a stage after 4 using `tech:capability/documentation-and-permissions-checks` (release-deployment becomes stage 6); edges api-documentation `precedes` documentation-and-permissions-checks `precedes` release-deployment |
| DPT 6 | Technical | `tech:journey/mandatory-change-tooling-supply`: remove the stage-3 gap; reword mandatory-change-tooling mode reason (use is optional) |
| DPT 7 | Technical | agent-action-observability: reword description; remove gap at `tech:journey/agent-action-observability-provision` stage 2; replace agent-action-trail-tooling `precedes` agent-action-observability with agent-action-observability `requires` agent-action-trail-tooling |
| other 8 | Technical | component-inventory-tooling: reword its relation to DevOps (still says "keeping of component record") |

## Error codes needed

| Decision | Team | Code | Meaning |
| --- | --- | --- | --- |
| DPT 4 | Technical | tech.declined.pipeline-tooling-release-approved-by-builder | The engineer who built the tooling cannot approve its release |
| DPT 4 | Technical | tech.not-ready.pipeline-tooling-release-not-versioned | A release without a Semantic Versioning number is not available |
| DPT 6 | Technical | tech.declined.mandatory-change-tooling-is-optional | No team may be required to use the mandatory-change tooling |
| DPT 1 to 7 | Technical | Retire (now unused): tech.undecided.reliability-practice-route-to-sre, tech.undecided.runbook-practice-line-with-incident-practice, tech.undecided.incident-practice-route-to-sre, tech.undecided.backup-recovery-practice-route-to-product-team, tech.undecided.capacity-planning-practice-route-to-product-team, tech.undecided.pipeline-tooling-release-practice-not-defined, tech.undecided.mandatory-change-completion-evidence, tech.undecided.mandatory-change-tooling-use-binding, tech.undecided.agent-trail-and-observability-split | Questions decided; check no other domain's file still uses them before retiring |

## Context-map links implied

| Decision | From | To | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| DPT 1 | tech Reliability & observability practices | pt SRE | Rename row "observability practices & tooling" to "reliability and observability practices & tooling" (both maps) | Open host service (applied: technical) |
| DPT 1 | tech Reliability & observability practices | pt DevOps | Reliability and observability practices & tooling (capacity planning, recovery) | Open host service (applied: technical) |
| DPT 3 | pt SRE | tech Reliability & observability practices | Lessons from post-incident reviews | Voluntary input (applied: technical) |
| DPT 7 | tech Reliability & observability practices | bss Security operations & incident response | Export of observed agent activity (tooling a team uses) | As Business Support decides (needs agreement from `bss-data-management-security`) (not applied: technical: no coupling pattern agreed; the row needs agreement from bss-data-management-security) |
| DPT 6 | pt Project management | mgmt Shared services management | Evidence of a mandatory change, on the existing row "progress back" | Wording check only |

## Domain map

| Decision | Team | Open question closed, or text that now states an old position |
| --- | --- | --- |
| DPT 1 to 7, other 8 | Technical | Check the Technical domain map for open questions on: the route to SRE, runbook line, incident lessons, pipeline tooling release, mandatory-change evidence and binding, trail and observability split, shipped component inventory; and for text naming the row "observability practices & tooling" |

## Other domains' files

| Decision | Agent | File | What it needs |
| --- | --- | --- | --- |
| DPT 3 | `pt-product-development` | pt post-incident-review contract and tools; pt errors.md | Lessons go to Incident practice guidance directly (open question 2); pt.undecided.incident-lessons-to-technical-team-not-agreed unused |
| DPT 1, 2 | `pt-product-development` | pt reliability-monitoring, on-call and production-environment files | Inputs on the renamed row; on-call stage 2 uses Reliability practice guidance |
| DPT 5 | `pt-product-development` | pt contract-change journey files (api-documentation, release-deployment) | Checks run after documentation, before deployment (needs agreement) |
| DPT 6 | `mgmt-shared-operations` | mgmt mandatory-cross-team-change-coordination contract | Accept the check result or the team's own proof as evidence (needs agreement) |
| DPT 7 | `bss-data-management-security` | bss security-monitoring contract | Input for exported agent activity, as Business Support decides |
| DPT 3 | `tech-experimentation-innovation` | product-team-innovation-intake entry, contract and journeys | Incident lessons no longer pass through intake |
| DPT 4 | `tech-experimentation-innovation` | cross-context-validation, innovation-packaging | Pipeline tooling no longer passes through validation or packaging |
| DPT 7 | `tech-ai-agent-engineering` | agent-action-trail-tooling and agent-incident-learning files | One trail component; required by agent-action-observability; stage 2 of agent-incident-learning |

## Open points

| Decision | Why it could not be carried through |
| --- | --- |
| All | validate_catalog.py and validate_tools.py were not run: no shell tool was available in this pass |
| DPT 6 | The query operation for the tooling's check result is not added: a new operation needs its permission, which only scripts/generate_tools.py assembles |
| DPT 1 to 7 | permissions.yaml, access-capabilities.yaml and lexicon.yaml need regenerating (inputs, outputs and approvals changed) |
| DPT 1 | Which ends the "SRE and DevOps" row has in both context maps is to be confirmed |
| DPT 3 | release-and-roll-back-practice lessons left unchanged: the decision covers reliability incidents only |
| DPT 4 | Not applied to contract-compatibility-checking, mcp-catalog-refresh, ontology-check-integration, openapi-specification-generation or monitoring-tooling-provision release questions; to be checked |
| DPT 4, 6 | New error codes are written in plain text in contracts until errors.md defines them |
