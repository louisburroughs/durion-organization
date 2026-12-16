# Round 7 apply worklist: tech-knowledge-engineering-b

Your own rows are in `../findings/tech-knowledge-engineering-b.md`: apply every one. Below are the rows other reviewers wrote on your tool designs (the other side of an event, another part of your own domain, and the flag review by Data Management & Security). A row reads `findings file:line`, then the row. Apply them as `CHANGES.md` says.

Your files:

- `ontologies/technical/tools/operations/ontology-rule-correction-method.yaml`
- `ontologies/technical/tools/operations/pipeline-ontology-checks.yaml`
- `ontologies/technical/tools/operations/practitioner-observation-method.yaml`
- `ontologies/technical/tools/operations/practitioner-research-safeguards.yaml`
- `ontologies/technical/tools/operations/product-ontology-guideline-drafting.yaml`
- `ontologies/technical/tools/operations/registry-and-data-catalog-alignment.yaml`
- `ontologies/technical/tools/operations/research-method-piloting.yaml`
- `ontologies/technical/tools/operations/reverse-engineer-existing-product.yaml`
- `ontologies/technical/tools/operations/rule-correctness-review-method.yaml`
- `ontologies/technical/tools/operations/semantic-model-registration.yaml`
- `ontologies/technical/tools/operations/shared-model-adoption-support.yaml`
- `ontologies/technical/tools/operations/shared-model-fault-notification.yaml`
- `ontologies/technical/tools/operations/story-to-capability-decomposition-method.yaml`

## `ontologies/technical/tools/operations/ontology-rule-correction-method.yaml`

- `pt-product-ontology-a:145` | tech:event/ontology-rule-correction-method/method-version-approved (other side) | 2 | contract `tech:catalog/contract/ontology-engineering-methods-to-catalog-stewardship-change-control-rule-correction-method`, Exposed row "That the method was revised or withdrawn" (names this event) | Other side: the home file states the fact as "The approved correction method"; the Product Team's side (`catalog-error-correction.yaml`) and the contract row that names the event state "That the method was revised or withdrawn". The Product Team's side is right as written. The home file's text is open: for `tech-knowledge-engineering`. |

## `ontologies/technical/tools/operations/reverse-engineer-existing-product.yaml`

- `pt-product-ontology-a:138` | tech:event/reverse-engineer-existing-product/method-version-approved | 1 | contract `tech:catalog/contract/ontology-engineering-methods-to-domain-modeling-context-mapping-ontology-methods-coaching`, row "The reverse engineering method and tooling" (when available: *Proposed*) | Proposed in part (as consumed by propose-inventory): when a version is available rests on a proposed term. That drafts come only at the team's request is decided (Product Ontology 17). |

## `ontologies/technical/tools/operations/rule-correctness-review-method.yaml`

- `pt-product-ontology-b:82` | tech:event/rule-correctness-review-method/method-set (consumed in rule-correctness-review) | 1 | contract tech ontology-quality-validation-tooling-to-catalog-stewardship-change-control-method-for-checking-that-a-rule-is-right, Exposed "A version of the method for checking that a rule is right" (kind of fact *Proposed*; "its content is a *Proposed* outline, not agreed") | Proposed: the row that carries the fact is *Proposed* in what the method says. That the method governs a review is decided (Product Ontology 12). |

## `ontologies/technical/tools/operations/shared-model-adoption-support.yaml`

- `pt-product-ontology-b:106` | tech:event/shared-model-adoption-support/candidate-models-found (consumed in shared-model-registration) | 1 | contract tech shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry, Exposed "*Proposed.* The candidate models for a search" | Proposed: the row that carries the fact is *Proposed*. |

## Rows on your team's assembled files (note the ones in your own domain in `notes/`; do not edit the assembled files)

- `tech-knowledge-engineering-a:22` | permissions.yaml, tech:permission/adr-and-ddr-practice/propose-decision-record-practice (description) | 3 | contract guarantee 6; operation purpose | "Draft a new or revised practice for recording ADRs and DDRs, for the Specification practice coach to approve; a draft is offered to no team." -> "Draft a new or revised practice for recording DDRs, linked to ADR practice, for the Specification practice coach to approve; a draft is offered to no team." |
- `tech-knowledge-engineering-a:23` | permissions.yaml, tech:permission/adr-and-ddr-practice/read-decision-record-practice (description) | 3 | contract guarantee 6 | "Read the approved practice for recording architecture and domain decisions, to record a product's decisions." -> "Read the approved DDR practice and its link to ADR practice, to record a product's domain decisions." |
- `tech-knowledge-engineering-a:102` | permissions.yaml, tech:permission/ontology-practice-assessment/list-assessment-inputs (description) | 3 | same contract, guarantee 5 (Knowledge Engineering 9) | "takes nothing from a Product Team." -> "takes nothing from a Product Team that has not chosen to share its results." |
