---
id: mgmt:domain-model/review/technical-standard-approval
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Approving a technical standard

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/technical-standard-approval` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-shared-operations-1`, `tech-architecture-standards-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-shared-operations-1` | Are AI agent requirements and backup and recovery requirements decided in their own approval capabilities, or only reviewed there and decided in Technical standards approval? mgmt:journey/technical-standard-approval uses them at stage 2 (receipt and review) and only Technical standards approval at stage 4 (decision); the Technical and Product Team journeys use them as the decision. | The stages of mgmt:journey/technical-standard-approval (whether the two capabilities appear at stage 4) and the owner of the decision; the outcome of both specifications' approval scenarios. |
| `mgmt-shared-operations-1` | Is the check against Business Support's security policies and Compliance's obligations (stage 3) a step of approving a standard, before the decision can be taken? | Whether stage 3 is a required step of the journey and a precondition of both approvals; adds a scenario to each specification. |
| `mgmt-shared-operations-1` | Is approving a standard a Management Team consensus decision or on the CEO/CTO list, and must the CTO agree? (Management domain map, open question 6.) | The approval scenarios' outcome (who decides) in both specifications, and the approver role in the tool designs. |
| `mgmt-shared-operations-1` | Do Product Teams comment on a proposed standard before Standards decides (journey gap, stage 2)? | Adds a consultation stage to mgmt:journey/technical-standard-approval and a scenario to both specifications. |
| `tech-architecture-standards-1` | Does AI agent standards proposal draft the requirements itself, or only take a draft from Agent requirements drafting (Automation & agent tooling) through the standards path? The journeys disagree (tech:journey/ai-agent-requirements-proposal stage 1 puts both together with a recorded gap; tech:journey/agent-requirements-proposal puts drafting at stage 3 and the proposal at stage 5). | The specification's outcome of tech:capability/ai-agent-standards-proposal (whether it drafts or receives a draft) and the stages of both Technical journeys |
| `tech-architecture-standards-1` | In mgmt:journey/technical-standard-approval, which capability decides AI agent requirements and backup and recovery requirements: the specific approvals named at stage 2, or Technical standards approval alone at stage 4? | The journey's stages (stage 2 versus stage 4) and which approval capability the cross-domain contract's receiving side names |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-shared-operations-1` | mgmt:subdomain/standards | tech:subdomain/technical-standards | Standards' decision (approval or return with reasons) on proposed AI agent and backup and recovery requirements; the row 'AI agent and backup-and-recovery requirements proposed for approval' is one-way into the Management Team in both maps |
| `mgmt-shared-operations-1` | tech:subdomain/domain-agent-methods | mgmt:subdomain/standards | The agent methods the AI agent requirements build on (graph relates_to) |
| `mgmt-shared-operations-1` | tech:subdomain/reliability-observability-practices | mgmt:subdomain/standards | The reliability practices the backup and recovery requirements build on (graph relates_to) |
| `mgmt-shared-operations-1` | mgmt:subdomain/standards | mgmt:subdomain/enterprise-risk | Approved backup and recovery requirements, against which the corporate continuity plan is checked (mgmt:journey/corporate-continuity-plan stage 2) |
| `mgmt-shared-operations-1` | mgmt:subdomain/standards | mgmt:subdomain/compliance | Approved AI agent requirements for the check in mgmt:journey/ai-agent-risk-reporting stage 4 (Compliance officer) |
| `mgmt-shared-operations-1` | mgmt:subdomain/standards | pt:subdomain/sre | Approved backup and recovery requirements and approved AI agent requirements; the Product Team rows for approved standards end in Product engineering |
| `mgmt-shared-operations-1` | mgmt:subdomain/standards | pt:subdomain/contracts-mcp-tool-catalog | Approved AI agent requirements for the check before a tool is exposed (pt:journey/agent-tool-exposure-request stage 2) |
| `tech-architecture-standards-1` | tech:subdomain/automation-agent-tooling | tech:subdomain/technical-standards | Drafted AI agent requirements (Agent requirements drafting) and agent framework and tooling knowledge (graph edge) |
| `tech-architecture-standards-1` | tech:subdomain/domain-agent-methods | tech:subdomain/technical-standards | The agent methods the AI agent requirements build on (graph edge) |
| `tech-architecture-standards-1` | mgmt:subdomain/enterprise-risk | tech:subdomain/technical-standards | The corporate continuity plan the backup and recovery requirements sit beside (graph edge; pt:journey/backup-and-recovery-assurance stage 1) |
| `tech-architecture-standards-1` | tech:subdomain/reliability-observability-practices | tech:subdomain/technical-standards | Reliability practices that bear on the backup and recovery requirements (graph edge) |
| `tech-architecture-standards-1` | mgmt:subdomain/standards | tech:subdomain/technical-standards | Standards' decision on proposed AI agent or backup and recovery requirements; the row is one-way (Technical to Management); only the general standards row is two-way, and only on the Technical map |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-shared-operations-1` | Whether any law bears on how AI agents in a software product must behave, how much autonomy they may have or how they are checked | US federal and the states involved (not listed); Canada federal and provinces | Statutes and regulator guidance on AI systems |
| `mgmt-shared-operations-1` | Whether any law, regulator, insurer or customer contract requires product backups or recovery of a given form or frequency | US federal and the states involved (not listed); Canada federal and provinces | Statutes and regulator guidance on data retention and availability; insurer and customer contract terms |
| `tech-architecture-standards-1` | Whether any law on AI systems constrains requirements for product AI agents' behaviour, autonomy and checks | US federal and the states involved (not listed); Canada federal and provincial | Statute or regulator guidance |
| `tech-architecture-standards-1` | Whether any law, regulator or customer contract requires given backup, retention or recovery terms for products holding customer data | US federal and the states involved (not listed); Canada | Statute, regulator guidance or standard contract terms |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `mgmt-shared-operations-1` | The Technical context map words the general standards row 'proposed ⇄ approved standards (Standards)', two-way; the Management map has 'Technical standards', out to the Technical Team. For AI agent and backup and recovery requirements both maps are one-way into the Management Team, so no row carries the decision back (ontologies/technical/domain-models/context-map.md; ontologies/management/domain-models/context-map.md). Would change: none of the journey stages; park in the Management domain map. |
| `mgmt-shared-operations-1` | tech:journey/agent-requirements-proposal puts Standards check definition (stage 4) before the approval decision (stage 6); mgmt:journey/technical-standard-approval (stage 6), tech:journey/ai-agent-requirements-proposal (stage 4) and pt:journey/backup-and-recovery-assurance (stage 3) put it after approval. Would change: a journey's stages (tech-architecture-standards and tech-ai-agent-engineering). |
| `mgmt-shared-operations-1` | mgmt:journey/technical-standard-approval uses AI agent standards approval and Backup and recovery requirements approval for review (stage 2) and Technical standards approval alone for the decision (stage 4); tech:journey/agent-requirements-proposal (stage 6), tech:journey/ai-agent-requirements-proposal (stage 3) and pt:journey/backup-and-recovery-assurance (stage 2) use them as the decision. Would change: a journey's stages and the decision's owner (for_steward, first question). |
| `mgmt-shared-operations-1` | The graph relates Backup and recovery requirements approval to pt:subdomain/sre and AI agent standards approval to pt:subdomain/product-engineering, while the Product Team contracts that rely on the requirements sit in DevOps, SRE and Contracts & MCP tool catalog and the context-map rows end in Product engineering (ontologies/product-team/domain-models/context-map.md). Would change: none; park in the Product Team domain map. |
| `tech-architecture-standards-1` | None with another team's map: both context maps carry 'AI agent and backup-and-recovery requirements proposed for approval' with the same wording and direction. Within the Technical Team, Agent requirements drafting (AI & Agent Engineering) and AI agent standards proposal (Architecture & Standards) cover overlapping work (recorded gap); needs agreement from tech-ai-agent-engineering. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-shared-operations-1` | 'Only approved standards bind teams' is cited by every Standards capability and has no catalog policy; a Standards policy could be written from the domain map's Standards row (not written here to avoid a clash with the run writing Technical standards approval). | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Whether a returned proposal may be revised and put forward again (tech.undecided.standard-proposal-resubmission-after-decline reused). | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | What AI agent requirements and backup and recovery requirements must hold; whether results recorded under earlier requirements are re-checked when they change. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Whether checking something against approved requirements sits in the approval capabilities (check operations here) or in reading the published standards (Standards publication and versioning). | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Outside this journey: pt:capability/backup-and-restore-operation (precondition 2), pt:capability/recovery-exercising (precondition 3) and pt:capability/agent-tool-exposure (precondition 2) depend on these approvals and have no requires edge to them. | ontologies/product-team/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | The same requirements are named three ways: 'Approved AI standards' (pt glossary), 'AI agent requirements' (tech glossary) and 'Approved AI agent requirements' (proposed here); one term should be chosen. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | The tool designs use realization not_decided; no sourcing proposal was made. | ontologies/management/domain-models/domain-map.md |
| `tech-architecture-standards-1` | What AI agent requirements and backup and recovery requirements hold (content), and what 'a form each Product Team can test against' requires. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Whether Product Teams are consulted before AI agent or backup and recovery requirements are submitted (could not become a routine gate). | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | No context-map rows from Automation & agent tooling, Domain agent methods or Reliability & observability practices into Technical standards; needs agreement from tech-ai-agent-engineering and tech-delivery-practices-tooling. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | No context-map row carries the corporate continuity plan from Enterprise risk to Technical standards; needs agreement from mgmt-risk-compliance. | ontologies/management/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Whether Standards' decision on these requirements returns on the general two-way standards row; the specific row is one-way. | ontologies/management/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Whether returned requirements may be redrafted and resubmitted. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Who holds the Standards proposer role. | ontologies/management/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Edges outside this journey not reported: agent-requirements-drafting precedes ai-agent-standards-proposal (tech:journey/agent-requirements-proposal); corporate-continuity-planning parallel_with backup-and-recovery-requirements-proposal (pt:journey/backup-and-recovery-assurance stage 1). | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Existing error codes reused here (tech.not-found.standard-proposal-draft-not-found, tech.not-ready.standard-proposal-not-approved, tech.declined.standard-proposal-draft-not-accepted, tech.declined.standard-proposal-binds-no-team, tech.not-found.standard-proposal-not-found, tech.undecided.standard-proposal-content-not-defined, tech.undecided.standards-consultation-before-submission, tech.undecided.standard-proposal-resubmission-after-decline) list only standards-proposal-drafting as raiser in errors.md; the two new contracts and the new cross-domain contract could be added to their 'raised by'. | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
