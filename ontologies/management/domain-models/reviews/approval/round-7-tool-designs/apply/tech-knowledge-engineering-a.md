# Round 7 apply worklist: tech-knowledge-engineering-a

Your own rows are in `../findings/tech-knowledge-engineering-a.md`: apply every one. Below are the rows other reviewers wrote on your tool designs (the other side of an event, another part of your own domain, and the flag review by Data Management & Security). A row reads `findings file:line`, then the row. Apply them as `CHANGES.md` says.

Your files:

- `ontologies/technical/tools/operations/adr-and-ddr-practice.yaml`
- `ontologies/technical/tools/operations/ai-assisted-interview-method.yaml`
- `ontologies/technical/tools/operations/ambiguity-criteria-writing.yaml`
- `ontologies/technical/tools/operations/capability-and-cross-domain-contract-method.yaml`
- `ontologies/technical/tools/operations/domain-modeling-and-context-mapping-method.yaml`
- `ontologies/technical/tools/operations/gherkin-acceptance-criteria-method.yaml`
- `ontologies/technical/tools/operations/knowledge-graph-and-catalog-method.yaml`
- `ontologies/technical/tools/operations/model-adoption-record.yaml`
- `ontologies/technical/tools/operations/model-reuse-compatibility-assessment.yaml`
- `ontologies/technical/tools/operations/ontology-consistency-checking.yaml`
- `ontologies/technical/tools/operations/ontology-coverage-measurement.yaml`
- `ontologies/technical/tools/operations/ontology-freshness-measurement.yaml`
- `ontologies/technical/tools/operations/ontology-method-coaching.yaml`
- `ontologies/technical/tools/operations/ontology-practice-assessment.yaml`

## `ontologies/technical/tools/operations/adr-and-ddr-practice.yaml`

- `pt-product-ontology-a:144` | tech:event/adr-and-ddr-practice/decision-record-practice-approved (other side) | 1 | contract `tech:catalog/contract/specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates`, Exposed (three rows: Gherkin practice, contract method, story-to-capability method; no row for a decision record practice) | Other side: the contract cited carries no decision record practice, so the event is proposed. For `tech-knowledge-engineering` (home) and the Product Team's consuming file `model-decision-record.yaml` (list b). |
- `pt-product-ontology-b:36` | tech:event/adr-and-ddr-practice/decision-record-practice-approved (consumed in model-decision-record) | 1 | contract tech specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates, Exposed (three rows: Gherkin practice, contract method, story-to-capability method) | Proposed: the contract's Exposed table has no row for the decision record practice; it names `tech:capability/adr-and-ddr-practice` only as a source capability and names no event. Whether the practice crosses on this contract is open; needs agreement from `tech-knowledge-engineering`. |

## `ontologies/technical/tools/operations/ontology-consistency-checking.yaml`

- `pt-product-ontology-a:82` | tech:event/ontology-consistency-checking/consistency-checks-available | 1 | contract `tech:catalog/contract/ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling`, row "A release of the consistency checks" (when available: *Proposed*; the quality criteria are open) | Proposed in part (as consumed by check-ontology): when a release is available rests on a proposed term. That the team takes the checks by its own choice is decided. |

## `ontologies/technical/tools/operations/ontology-freshness-measurement.yaml`

- `pt-product-ontology-a:67` | tech:event/ontology-freshness-measurement/freshness-tooling-offered | 1 | contract `tech:catalog/contract/ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling`, row "A version of the freshness tooling" (kind of fact *Proposed*; the freshness criteria are open) | Proposed in part (as consumed by check-bundle): what the tooling reports is proposed until the freshness criteria are set. |
