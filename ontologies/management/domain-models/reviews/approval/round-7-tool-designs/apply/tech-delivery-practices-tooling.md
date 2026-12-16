# Round 7 apply worklist: tech-delivery-practices-tooling

Your own rows are in `../findings/tech-delivery-practices-tooling.md`: apply every one. Below are the rows other reviewers wrote on your tool designs (the other side of an event, another part of your own domain, and the flag review by Data Management & Security). A row reads `findings file:line`, then the row. Apply them as `CHANGES.md` says.

Your files:

- `ontologies/technical/tools/operations/agent-action-observability.yaml`
- `ontologies/technical/tools/operations/api-documentation-standards.yaml`
- `ontologies/technical/tools/operations/backup-and-recovery-practice.yaml`
- `ontologies/technical/tools/operations/capacity-planning-practice.yaml`
- `ontologies/technical/tools/operations/component-inventory-tooling.yaml`
- `ontologies/technical/tools/operations/contract-compatibility-checking.yaml`
- `ontologies/technical/tools/operations/dependency-watch-tooling.yaml`
- `ontologies/technical/tools/operations/documentation-and-permissions-checks.yaml`
- `ontologies/technical/tools/operations/incident-practice-guidance.yaml`
- `ontologies/technical/tools/operations/mandatory-change-tooling.yaml`
- `ontologies/technical/tools/operations/mcp-catalog-refresh.yaml`
- `ontologies/technical/tools/operations/monitoring-tooling-provision.yaml`
- `ontologies/technical/tools/operations/observability-pattern-adoption.yaml`
- `ontologies/technical/tools/operations/ontology-check-integration.yaml`
- `ontologies/technical/tools/operations/openapi-specification-generation.yaml`
- `ontologies/technical/tools/operations/permissions-file-tooling.yaml`
- `ontologies/technical/tools/operations/pipeline-tooling-provision.yaml`
- `ontologies/technical/tools/operations/release-and-roll-back-practice.yaml`
- `ontologies/technical/tools/operations/reliability-practice-guidance.yaml`

## `ontologies/technical/tools/operations/agent-action-observability.yaml`

- `pt-product-development-b:50` | tech:event/agent-action-observability/agent-observability-tooling-offered | 1 | `ontologies/technical/knowledge-catalog/contracts/reliability-observability-practices-to-sre-observability-practices-tooling.md`, Exposed | Proposed: no Exposed row names agent observability tooling; the nearest row ("An offered version of the monitoring tooling") has a *Proposed* "when available". Needs agreement from `tech-delivery-practices-tooling`. |

## `ontologies/technical/tools/operations/monitoring-tooling-provision.yaml`

- `pt-product-development-b:74` | tech:event/monitoring-tooling-provision/monitoring-tooling-version-offered | 1 | `ontologies/technical/knowledge-catalog/contracts/reliability-observability-practices-to-sre-observability-practices-tooling.md`, Exposed, row "An offered version of the monitoring tooling" | Proposed in part: "when available" is *Proposed* (once the Observability tooling engineer has approved the version). The fact is decided (tech4-061). |

## `ontologies/technical/tools/operations/observability-pattern-adoption.yaml`

- `pt-product-development-b:75` | tech:event/observability-pattern-adoption/observability-practice-offered | 1 | same contract, Exposed, row "An offered observability practice" | Proposed in part: "when available" is *Proposed*. |

## Rows on your team's assembled files (note the ones in your own domain in `notes/`; do not edit the assembled files)

- `tech-knowledge-engineering-a:22` | permissions.yaml, tech:permission/adr-and-ddr-practice/propose-decision-record-practice (description) | 3 | contract guarantee 6; operation purpose | "Draft a new or revised practice for recording ADRs and DDRs, for the Specification practice coach to approve; a draft is offered to no team." -> "Draft a new or revised practice for recording DDRs, linked to ADR practice, for the Specification practice coach to approve; a draft is offered to no team." |
- `tech-knowledge-engineering-a:23` | permissions.yaml, tech:permission/adr-and-ddr-practice/read-decision-record-practice (description) | 3 | contract guarantee 6 | "Read the approved practice for recording architecture and domain decisions, to record a product's decisions." -> "Read the approved DDR practice and its link to ADR practice, to record a product's domain decisions." |
- `tech-knowledge-engineering-a:102` | permissions.yaml, tech:permission/ontology-practice-assessment/list-assessment-inputs (description) | 3 | same contract, guarantee 5 (Knowledge Engineering 9) | "takes nothing from a Product Team." -> "takes nothing from a Product Team that has not chosen to share its results." |
