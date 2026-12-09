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
| DPT 2 | Product Team | `pt:journey/on-call-arrangement` stage 2: replace `uses` incident-practice-guidance with `uses` `tech:capability/reliability-practice-guidance` (applied) |
| DPT 3 | Technical | `tech:journey/incident-practice-learning` stage 3: remove `uses` product-team-innovation-intake and the stage-3 gap (applied) |
| DPT 3 | Technical | `tech:journey/agent-incident-learning` stage 2: replace product-team-innovation-intake with incident-practice-guidance (needs agreement from `tech-ai-agent-engineering`) (applied: `tech-ai-agent-engineering` agrees: its notes list the same change) |
| DPT 1 | Product Team | `pt:journey/production-environment-establishment`: add `uses` backup-and-recovery-practice (stage 4) and incident-practice-guidance (stage 6) (applied) |
| DPT 2, 3 | Technical | Typed edges: remove product-team-innovation-intake `precedes` reliability-practice-guidance and reliability-practice-guidance `parallel_with` incident-practice-guidance; add incident-practice-guidance `precedes` reliability-practice-guidance (applied) |
| DPT 3 | Product Team / Technical | Add `pt:capability/post-incident-review` `triggers` `tech:capability/incident-practice-guidance` (applied: technical: nothing to change in the Technical graph; the edge starts at a Product Team node, so it belongs to the Product Team graph) (applied: product-team) |
| DPT 4 | Technical | `tech:journey/pipeline-tooling-development`: remove `uses` cross-context-validation (stage 4) and innovation-packaging (stage 5) and the stage-5 gap; release sits in stage 3; replace pipeline-tooling-provision `precedes` cross-context-validation with `precedes` recommendation-and-adoption-register (applied) |
| DPT 5 | Product Team | `pt:journey/contract-change-implementation`: insert a stage after 4 using `tech:capability/documentation-and-permissions-checks` (release-deployment becomes stage 6); edges api-documentation `precedes` documentation-and-permissions-checks `precedes` release-deployment (applied) |
| DPT 6 | Technical | `tech:journey/mandatory-change-tooling-supply`: remove the stage-3 gap; reword mandatory-change-tooling mode reason (use is optional) (applied: mode reason: "before every team must use it" now reads "before it is offered to teams") |
| DPT 7 | Technical | agent-action-observability: reword description; remove gap at `tech:journey/agent-action-observability-provision` stage 2; replace agent-action-trail-tooling `precedes` agent-action-observability with agent-action-observability `requires` agent-action-trail-tooling (applied: the edge was replaced under AAE6) |
| other 8 | Technical | component-inventory-tooling: reword its relation to DevOps (still says "keeping of component record") (applied) |

## Error codes needed

| Decision | Team | Code | Meaning |
| --- | --- | --- | --- |
| DPT 4 | Technical | tech.declined.pipeline-tooling-release-approved-by-builder | The engineer who built the tooling cannot approve its release (applied) |
| DPT 4 | Technical | tech.not-ready.pipeline-tooling-release-not-versioned | A release without a Semantic Versioning number is not available (applied) |
| DPT 6 | Technical | tech.declined.mandatory-change-tooling-is-optional | No team may be required to use the mandatory-change tooling (applied) |
| DPT 1 to 7 | Technical | Retire (now unused): tech.undecided.reliability-practice-route-to-sre, tech.undecided.runbook-practice-line-with-incident-practice, tech.undecided.incident-practice-route-to-sre, tech.undecided.backup-recovery-practice-route-to-product-team, tech.undecided.capacity-planning-practice-route-to-product-team, tech.undecided.pipeline-tooling-release-practice-not-defined, tech.undecided.mandatory-change-completion-evidence, tech.undecided.mandatory-change-tooling-use-binding, tech.undecided.agent-trail-and-observability-split | Questions decided; check no other domain's file still uses them before retiring (not applied: tech.undecided.reliability-practice-route-to-sre is still used in competency-questions.md; tech.undecided.runbook-practice-line-with-incident-practice is still used in incident-practice-learning.md, competency-questions.md; tech.undecided.incident-practice-route-to-sre is still used in competency-questions.md; tech.undecided.backup-recovery-practice-route-to-product-team is still used in competency-questions.md; tech.undecided.capacity-planning-practice-route-to-product-team is still used in capacity-planning-practice-adoption.md, competency-questions.md; tech.undecided.pipeline-tooling-release-practice-not-defined is still used in release-and-roll-back-practice.md, release-and-roll-back-practice.yaml; tech.undecided.mandatory-change-completion-evidence is still used in competency-questions.md, delivery-pipeline-operation.md, automated-testing.md and 1 more; tech.undecided.mandatory-change-tooling-use-binding is still used in competency-questions.md, automated-testing.md, automated-testing.yaml; tech.undecided.agent-trail-and-observability-split is still used in agent-and-service-identity-lifecycle.md, agent-action-trail-tooling-release.md, competency-questions.md) |

## Context-map links implied

| Decision | From | To | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| DPT 1 | tech Reliability & observability practices | pt SRE | Rename row "observability practices & tooling" to "reliability and observability practices & tooling" (both maps) | Open host service (applied: technical) |
| DPT 1 | tech Reliability & observability practices | pt DevOps | Reliability and observability practices & tooling (capacity planning, recovery) | Open host service (applied: technical) |
| DPT 3 | pt SRE | tech Reliability & observability practices | Lessons from post-incident reviews | Voluntary input (applied: technical) |
| DPT 7 | tech Reliability & observability practices | bss Security operations & incident response | Export of observed agent activity (tooling a team uses) | As Business Support decides (needs agreement from `bss-data-management-security`) (not applied: technical: no coupling pattern agreed; the row needs agreement from bss-data-management-security) (not applied: business-support, no coupling pattern is given) |
| DPT 6 | pt Project management | mgmt Shared services management | Evidence of a mandatory change, on the existing row "progress back" | Wording check only (applied: management, already present) |

## Domain map

| Decision | Team | Open question closed, or text that now states an old position |
| --- | --- | --- |
| DPT 1 to 7, other 8 | Technical | Check the Technical domain map for open questions on: the route to SRE, runbook line, incident lessons, pipeline tooling release, mandatory-change evidence and binding, trail and observability split, shipped component inventory; and for text naming the row "observability practices & tooling" (applied: checked; the domain map has no open question on these points and no text naming "observability practices & tooling", so nothing changed) |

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

## Pass 2: rows from other domains

Rows addressed to this agent in the other agents' "Other domains' files" sections. Paths are relative to `ontologies/technical/`. Following the caller's instruction to edit only this domain's files and this notes file, the ` (applied)` / ` (not applied: ...)` marks were not written into the other agents' notes files; this table records the outcome of each row instead. `validate_catalog.py` and `validate_tools.py` were not run in this pass (no shell tool available).

| From | Decision | File | What changed, or why not |
| --- | --- | --- | --- |
| `bss-data-management-security` | DMS 1 | knowledge-catalog/capabilities/agent-action-observability.md; knowledge-catalog/contracts/agent-action-observability.md | Security operations watches agent activity; the holder (Product Team) forwards agreed security events through its own observability, the trail tooling records the trail, this capability forwards nothing (Exceptions; guarantee 8); sources added (applied) |
| `bss-data-management-security` | DMS 6 | knowledge-catalog/capabilities/dependency-watch-tooling.md; knowledge-catalog/contracts/dependency-watch-tooling.md; tools/operations/dependency-watch-tooling.yaml | A security-relevant finding triggers Vulnerability tracking, once; output to `bss:subdomain/security-operations-incident-response`; guarantee 8; related edge `parallel_with` replaced by `triggers` `bss:capability/vulnerability-tracking` (graph edge and the new context-map row still to follow); `tech.undecided.dependency-watch-handover-not-agreed` narrowed to advisories and licence advice and removed from the notify operation (applied) |
| `tech-experimentation-innovation` | E&I 5 | Same three dependency watch files | Carried with DMS 6: one route, no second security notice from the Technical side (applied) |
| `pt-product-development` | Product Development 5 | None | Agent evaluation tooling sits in Automation & agent tooling (`tech-ai-agent-engineering`); no capability of this domain provides it (not applied: no file of this domain) |
| `pt-product-development` | Product Development 3, 8 | knowledge-catalog/contracts/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks.md; knowledge-catalog/capabilities/pipeline-tooling-provision.md; knowledge-catalog/contracts/pipeline-tooling-provision.md; ontology-check-integration files (below) | An adopted check is an optional input the team's own pipeline enforces as one of Delivery pipeline operation's checks, a failure returns the change; only Management-approved standards bind. Cross-domain contract open question 2 closed; pipeline tooling guarantee 5 and open question 4 (partly) updated (applied) |
| `tech-knowledge-engineering` | KE2, KE3 | knowledge-catalog/capabilities/ontology-check-integration.md; knowledge-catalog/contracts/ontology-check-integration.md; knowledge-catalog/specifications/ontology-check-integration.feature; tools/operations/ontology-check-integration.yaml; cross-domain contract to DevOps | Route: packaged steps to DevOps on "pipeline tooling, CI checks", tools to Catalog stewardship on "ontology validation tooling"; the team sets blocking; non-conformance only under an approved standard. Guarantees 6 and 7; two scenarios added; `tech.undecided.pipeline-ontology-checks-route-to-teams` and `tech.undecided.ontology-check-failure-effect-not-defined` replaced by existing `tech.declined.outside-pipeline-ontology-checks` (both codes are still used by other domains' files, so not for retirement); publish operation closed, output to `pt:subdomain/devops`, event added on the DevOps cross-domain contract; new Exposed row on that contract (applied) |
| `pt-product-ontology` | PO 8, 19 | knowledge-catalog/capabilities/mcp-catalog-refresh.md; knowledge-catalog/contracts/mcp-catalog-refresh.md; knowledge-catalog/specifications/mcp-catalog-refresh.feature; tools/operations/mcp-catalog-refresh.yaml; cross-domain contract to DevOps | Step offered only for a generator version released after its permission-mapping test; on a fault, adopters warned at once with risk and workaround, advised not required to move; missing input left out, named, catalog marked incomplete; "stale" defined. Guarantees 6 to 8; two scenarios added; `tech.undecided.catalog-refresh-stale-input-handling-not-defined` removed from this design (still used by Tool-catalog refresh in pipelines); withdrawal row narrowed to withdrawn versions. The DevOps row for the step stays *Proposed* (applied) |
| `tech-ai-agent-engineering` | AAE6 | knowledge-catalog/capabilities/monitoring-tooling-provision.md; knowledge-catalog/contracts/monitoring-tooling-provision.md; agent-action-observability files | Monitoring tooling fits the trail only after sandbox demonstration and release and builds no trail (precondition 4, guarantee 7, open question 2 partly closed); agent-action-observability already carried it in pass 1 (source added) (applied) |
| `tech-architecture-standards` | A&S 4, 10, 11, 12 | knowledge-catalog/capabilities/observability-pattern-adoption.md; knowledge-catalog/contracts/observability-pattern-adoption.md; pipeline-tooling-provision and monitoring-tooling-provision entries | A&S 10: tooling released by its own domain, not through Component maintenance and release. A&S 11: Observability tooling engineer consulted on patterns, output added. A&S 12: input "Notice that a pattern is revised or withdrawn". A&S 4 not applied: the row says "possibly" and the decision names no specialist drafter of backup and recovery requirements (A&S open point). The consultation output runs against the one-way row "observability patterns" (needs a context-map link; needs agreement from `tech-architecture-standards`) (partly applied) |
| `tech-architecture-standards` | A&S 14 | knowledge-catalog/capabilities/mandatory-change-tooling.md; knowledge-catalog/contracts/mandatory-change-tooling.md | Tooling binds only if approved as a standard; evidence is the team's own record sent to Shared services management (guarantee 7, Exceptions). Not applied: being told of a late method is not extended to late tooling, so open question 8 stays (partly applied) |
| `tech-experimentation-innovation` | E&I 3 (content is decision E&I 4) | pipeline-tooling-provision, monitoring-tooling-provision, ontology-check-integration and mandatory-change-tooling entries; pipeline-tooling-provision and monitoring-tooling-provision contracts (guarantee 8) | A fault in tooling this domain supplied, not a packaged innovation, is warned about here using the one register, not through Adopter fault notification. The stage change on `tech:journey/delivery-tooling-fault-response` (stage 3) is a graph change, not this domain's file; no warn operation added (needs `permissions.yaml` regenerated) (applied) |

Open from this pass: a context-map link from Reliability & observability practices to Reference architectures & patterns (consultation on a pattern, A&S 11); a context-map row from CI/CD practices & pipeline tooling (or the team's DevOps) to Business Support's Security operations & incident response for security-relevant dependency watch findings (DMS 6); graph edge `tech:capability/dependency-watch-tooling` `triggers` `bss:capability/vulnerability-tracking` in place of `parallel_with`; `permissions.yaml`, `access-capabilities.yaml` and `lexicon.yaml` to be regenerated for the changed tool designs.
