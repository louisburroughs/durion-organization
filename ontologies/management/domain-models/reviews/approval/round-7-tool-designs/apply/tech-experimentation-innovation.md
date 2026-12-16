# Round 7 apply worklist: tech-experimentation-innovation

Your own rows are in `../findings/tech-experimentation-innovation.md`: apply every one. Below are the rows other reviewers wrote on your tool designs (the other side of an event, another part of your own domain, and the flag review by Data Management & Security). A row reads `findings file:line`, then the row. Apply them as `CHANGES.md` says.

Your files:

- `ontologies/technical/tools/operations/adopter-fault-notification.yaml`
- `ontologies/technical/tools/operations/adoption-documentation.yaml`
- `ontologies/technical/tools/operations/adoption-support.yaml`
- `ontologies/technical/tools/operations/cross-context-validation.yaml`
- `ontologies/technical/tools/operations/cross-team-migration-method.yaml`
- `ontologies/technical/tools/operations/innovation-adoption-register.yaml`
- `ontologies/technical/tools/operations/innovation-generalization.yaml`
- `ontologies/technical/tools/operations/innovation-packaging.yaml`
- `ontologies/technical/tools/operations/migration-method-development.yaml`
- `ontologies/technical/tools/operations/non-production-isolation.yaml`
- `ontologies/technical/tools/operations/portability-pattern-capture.yaml`
- `ontologies/technical/tools/operations/practical-experimentation.yaml`
- `ontologies/technical/tools/operations/product-team-innovation-intake.yaml`
- `ontologies/technical/tools/operations/research-agenda-setting.yaml`
- `ontologies/technical/tools/operations/research-partnership-coordination.yaml`
- `ontologies/technical/tools/operations/reuse-readiness-assessment.yaml`
- `ontologies/technical/tools/operations/sandbox-provisioning.yaml`
- `ontologies/technical/tools/operations/sandbox-upkeep.yaml`
- `ontologies/technical/tools/operations/technical-service-offering.yaml`
- `ontologies/technical/tools/operations/technology-scouting.yaml`
- `ontologies/technical/tools/operations/technology-transfer-experiments.yaml`
- `ontologies/technical/tools/operations/technology-transfer-support.yaml`
- `ontologies/technical/tools/operations/tooling-needs-gathering.yaml`

## `ontologies/technical/tools/operations/innovation-packaging.yaml`

- `tech-architecture-standards-a:75` | tech:event/innovation-packaging/packaged-innovation-handed-over (consumed in component-intake) | 1 | `tech:catalog/contract/packaging-dissemination-to-reusable-frameworks-components-reusable-components`, Exposed row "A packaged innovation" (part *Proposed*: what a package holds), OQ 1 | Proposed in part: the hand-over of an approved package is decided; what a package holds, and whether every packaged innovation other than agent tooling goes through Component intake (OQ 1), are open. The two sides use the same id, fact and contract. |

## `ontologies/technical/tools/operations/practical-experimentation.yaml`

- `bss-legal:172` | tech:event/practical-experimentation/unclear-licence-terms-referred | technical/tools/operations/practical-experimentation.yaml | Proposed on both sides (the Technical contract marks the id *Proposed*) |
- `flags-tech-b:11` | tech:operation/practical-experimentation/propose-experiment | 5 | `ontologies/technical/knowledge-catalog/contracts/practical-experimentation.md`, Inputs, row "The researcher's agreement to host a learning member" (Personal data: no); `ontologies/technical/knowledge-catalog/contracts/experiment-based-learning.md`, Inputs, row "The researcher's agreement to host" (Personal data: yes) | The same fact (a Technology researcher agrees to host a member whose development plan includes the experiment) is marked personal data in `experiment-based-learning/record-learning-experiment` and not marked here; each operation follows its own accepted contract, and the two contracts disagree. Open: which cell is right is not settled by a decision, so no text is given. |

## `ontologies/technical/tools/operations/product-team-innovation-intake.yaml`

- `pt-product-evolution:38` | pt:event/innovation-sharing/innovation-shared (emits) | 1 | `pt:catalog/contract/local-innovation-to-technology-research-experiments-innovations-discovered-locally`, Exposed, row "The shared innovation" | Proposed in part: what the write-up must contain is *Proposed* (open question 3). The fact and when it is available are decided. |

## `ontologies/technical/tools/operations/research-partnership-coordination.yaml`

- `bss-legal:171` | tech:event/research-partnership-coordination/research-agreement-requested | technical/tools/operations/research-partnership-coordination.yaml | Proposed on both sides (the Technical contract marks the id *Proposed*). The home file says `personal_data: false`; this side's input says `true` where a named signatory is a person: for Data Management & Security |

## Rows on your team's assembled files (note the ones in your own domain in `notes/`; do not edit the assembled files)

- `tech-knowledge-engineering-a:22` | permissions.yaml, tech:permission/adr-and-ddr-practice/propose-decision-record-practice (description) | 3 | contract guarantee 6; operation purpose | "Draft a new or revised practice for recording ADRs and DDRs, for the Specification practice coach to approve; a draft is offered to no team." -> "Draft a new or revised practice for recording DDRs, linked to ADR practice, for the Specification practice coach to approve; a draft is offered to no team." |
- `tech-knowledge-engineering-a:23` | permissions.yaml, tech:permission/adr-and-ddr-practice/read-decision-record-practice (description) | 3 | contract guarantee 6 | "Read the approved practice for recording architecture and domain decisions, to record a product's decisions." -> "Read the approved DDR practice and its link to ADR practice, to record a product's domain decisions." |
- `tech-knowledge-engineering-a:102` | permissions.yaml, tech:permission/ontology-practice-assessment/list-assessment-inputs (description) | 3 | same contract, guarantee 5 (Knowledge Engineering 9) | "takes nothing from a Product Team." -> "takes nothing from a Product Team that has not chosen to share its results." |
