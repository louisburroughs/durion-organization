# Round 7 apply worklist: tech-architecture-standards-b

Your own rows are in `../findings/tech-architecture-standards-b.md`: apply every one. Below are the rows other reviewers wrote on your tool designs (the other side of an event, another part of your own domain, and the flag review by Data Management & Security). A row reads `findings file:line`, then the row. Apply them as `CHANGES.md` says.

Your files:

- `ontologies/technical/tools/operations/licence-clearance-record-keeping.yaml`
- `ontologies/technical/tools/operations/observability-pattern-design.yaml`
- `ontologies/technical/tools/operations/pattern-catalog-curation.yaml`
- `ontologies/technical/tools/operations/recommendation-and-adoption-register.yaml`
- `ontologies/technical/tools/operations/recommended-component-watch.yaml`
- `ontologies/technical/tools/operations/reference-architecture-publication.yaml`
- `ontologies/technical/tools/operations/security-policy-incorporation.yaml`
- `ontologies/technical/tools/operations/shared-vendor-selection.yaml`
- `ontologies/technical/tools/operations/standard-billing-integration.yaml`
- `ontologies/technical/tools/operations/standards-check-definition.yaml`
- `ontologies/technical/tools/operations/standards-exception-advice.yaml`
- `ontologies/technical/tools/operations/standards-proposal-drafting.yaml`
- `ontologies/technical/tools/operations/standards-publication-and-guidance.yaml`
- `ontologies/technical/tools/operations/technical-risk-reporting.yaml`
- `ontologies/technical/tools/operations/vendor-and-licence-assessment.yaml`

## `ontologies/technical/tools/operations/pattern-catalog-curation.yaml`

- `tech-experimentation-innovation:74` | tech:event/portability-pattern-capture/portability-pattern-approved | 1 | `knowledge-catalog/contracts/technology-portability-migration-methods-to-reference-architectures-patterns-portability-patterns.md`, Exposed, "An approved portability pattern" (When it is available: *Proposed*); capability contract, guarantee 1 and Outputs "An approved portability pattern" (part) | Proposed in part: the fact is a decided row, but when it is available ("once the Portability method steward has approved it") and "with the transfer records it draws on" are *Proposed*. Decided part: the gate of Experimentation & Innovation 10 |

## `ontologies/technical/tools/operations/shared-vendor-selection.yaml`

- `mgmt-shared-operations-b:50` | tech:event/shared-vendor-selection/shared-vendor-selected (consumes) | 1 | tech contract component-sourcing-build-or-buy-to-procurement-selection-of-vendors-every-product-depends-on, row "The selection of the vendor" (part *Proposed*) | Proposed in part: what the selection holds beyond the vendor and component, and its personal-data flag, are *Proposed*. |
- `tech-architecture-standards-a:113` | tech:event/shared-vendor-selection/shared-vendor-selected (emitting file `ontologies/technical/tools/operations/shared-vendor-selection.yaml`) | 2 | `tech:catalog/contract/component-sourcing-build-or-buy-to-procurement-selection-of-vendors-every-product-depends-on`, Exposed row "The selection of the vendor"; consuming file `shared-vendor-contract-ownership.yaml` | The consuming side uses the contract's name; the emitting side says "The selection, handed over for contracting". Open: which name the emitting file keeps is for its own review (list b); no text given here. |

## `ontologies/technical/tools/operations/standards-exception-advice.yaml`

- `mgmt-shared-operations-b:64` | tech:event/standards-exception-advice/exception-advice-given (consumes) | 1 | tech contract technical-standards-to-standards-retirement-proposals-and-exception-advice, row "The exception advice" (part *Proposed*: what it holds) | Proposed in part: that the advice is given is decided; what it holds is *Proposed*. The four events this file emits are decided. |

## `ontologies/technical/tools/operations/standards-proposal-drafting.yaml`

- `mgmt-shared-operations-b:81` | tech:event/standards-proposal-drafting/standard-proposed (consumes) | 1 | tech contract technical-standards-to-standards-proposed-and-approved-standards, row "A proposed standard or revision" (part *Proposed*: what it holds) | Proposed in part: what a proposal holds is open. The two events this file emits (proposal-approved, proposal-returned) are decided: only "by when" is *Proposed* on their row. |
- `mgmt-shared-operations-b:82` | tech:event/standards-proposal-drafting/retirement-proposed (consumes) | 1 | tech contract technical-standards-to-standards-retirement-proposals-and-exception-advice, row "A proposal to retire a standard" (part *Proposed*: what it holds, whether it names a successor) | Proposed in part. |

## Rows on your team's assembled files (note the ones in your own domain in `notes/`; do not edit the assembled files)

- `tech-knowledge-engineering-a:22` | permissions.yaml, tech:permission/adr-and-ddr-practice/propose-decision-record-practice (description) | 3 | contract guarantee 6; operation purpose | "Draft a new or revised practice for recording ADRs and DDRs, for the Specification practice coach to approve; a draft is offered to no team." -> "Draft a new or revised practice for recording DDRs, linked to ADR practice, for the Specification practice coach to approve; a draft is offered to no team." |
- `tech-knowledge-engineering-a:23` | permissions.yaml, tech:permission/adr-and-ddr-practice/read-decision-record-practice (description) | 3 | contract guarantee 6 | "Read the approved practice for recording architecture and domain decisions, to record a product's decisions." -> "Read the approved DDR practice and its link to ADR practice, to record a product's domain decisions." |
- `tech-knowledge-engineering-a:102` | permissions.yaml, tech:permission/ontology-practice-assessment/list-assessment-inputs (description) | 3 | same contract, guarantee 5 (Knowledge Engineering 9) | "takes nothing from a Product Team." -> "takes nothing from a Product Team that has not chosen to share its results." |
