# Round 7 apply worklist: tech-architecture-standards-a

Your own rows are in `../findings/tech-architecture-standards-a.md`: apply every one. Below are the rows other reviewers wrote on your tool designs (the other side of an event, another part of your own domain, and the flag review by Data Management & Security). A row reads `findings file:line`, then the row. Apply them as `CHANGES.md` says.

Your files:

- `ontologies/technical/tools/operations/accessibility-practice-guidance.yaml`
- `ontologies/technical/tools/operations/adr-method-and-templates.yaml`
- `ontologies/technical/tools/operations/ai-agent-standards-proposal.yaml`
- `ontologies/technical/tools/operations/architecture-demonstration.yaml`
- `ontologies/technical/tools/operations/backup-and-recovery-requirements-proposal.yaml`
- `ontologies/technical/tools/operations/billing-service-sourcing.yaml`
- `ontologies/technical/tools/operations/build-or-buy-evaluation.yaml`
- `ontologies/technical/tools/operations/business-decision-traceability.yaml`
- `ontologies/technical/tools/operations/component-adoption-support.yaml`
- `ontologies/technical/tools/operations/component-advisory-and-withdrawal.yaml`
- `ontologies/technical/tools/operations/component-intake.yaml`
- `ontologies/technical/tools/operations/component-maintenance-and-release.yaml`
- `ontologies/technical/tools/operations/decision-input-to-standards.yaml`
- `ontologies/technical/tools/operations/design-method-guidance.yaml`
- `ontologies/technical/tools/operations/design-system-maintenance.yaml`

## `ontologies/technical/tools/operations/accessibility-practice-guidance.yaml`

- `pt-product-development-a:132` | tech:event/accessibility-practice-guidance/accessibility-practice-offered (other side; home `ontologies/technical/tools/operations/accessibility-practice-guidance.yaml`) | 1 | `tech:catalog/contract/design-systems-ux-practices-to-product-design-ux-design-methods-systems`, Exposed and open question 1 | Other side: the contract the event cites has no row for accessibility practice, so the event is proposed on both sides. My side is stated correctly and mirrors it (accessibility-design.yaml). |

## `ontologies/technical/tools/operations/design-method-guidance.yaml`

- `pt-product-development-b:104` | tech:event/design-method-guidance/design-method-offered | 1 | `ontologies/technical/knowledge-catalog/contracts/design-systems-ux-practices-to-product-design-ux-design-methods-systems.md`, Exposed, row "An offered design method" | Proposed in part: "when available" is *Proposed* (once the Design system steward has accepted it). The fact is decided. |

## Rows on your team's assembled files (note the ones in your own domain in `notes/`; do not edit the assembled files)

- `tech-knowledge-engineering-a:22` | permissions.yaml, tech:permission/adr-and-ddr-practice/propose-decision-record-practice (description) | 3 | contract guarantee 6; operation purpose | "Draft a new or revised practice for recording ADRs and DDRs, for the Specification practice coach to approve; a draft is offered to no team." -> "Draft a new or revised practice for recording DDRs, linked to ADR practice, for the Specification practice coach to approve; a draft is offered to no team." |
- `tech-knowledge-engineering-a:23` | permissions.yaml, tech:permission/adr-and-ddr-practice/read-decision-record-practice (description) | 3 | contract guarantee 6 | "Read the approved practice for recording architecture and domain decisions, to record a product's decisions." -> "Read the approved DDR practice and its link to ADR practice, to record a product's domain decisions." |
- `tech-knowledge-engineering-a:102` | permissions.yaml, tech:permission/ontology-practice-assessment/list-assessment-inputs (description) | 3 | same contract, guarantee 5 (Knowledge Engineering 9) | "takes nothing from a Product Team." -> "takes nothing from a Product Team that has not chosen to share its results." |
