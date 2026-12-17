# Round 7 apply worklist: pt-product-ontology-b

Your own rows are in `../findings/pt-product-ontology-b.md`: apply every one. Below are the rows other reviewers wrote on your tool designs (the other side of an event, another part of your own domain, and the flag review by Data Management & Security). A row reads `findings file:line`, then the row. Apply them as `CHANGES.md` says.

Your files:

- `ontologies/product-team/tools/operations/knowledge-graph-authoring.yaml`
- `ontologies/product-team/tools/operations/mcp-catalog-generation.yaml`
- `ontologies/product-team/tools/operations/meaning-approval.yaml`
- `ontologies/product-team/tools/operations/model-decision-record.yaml`
- `ontologies/product-team/tools/operations/ontology-bundle-setup.yaml`
- `ontologies/product-team/tools/operations/permissions-catalog-maintenance.yaml`
- `ontologies/product-team/tools/operations/practitioner-interviews-and-observation.yaml`
- `ontologies/product-team/tools/operations/rag-source-curation.yaml`
- `ontologies/product-team/tools/operations/research-privacy-safeguards.yaml`
- `ontologies/product-team/tools/operations/rule-classification-and-state-modeling.yaml`
- `ontologies/product-team/tools/operations/rule-correctness-review.yaml`
- `ontologies/product-team/tools/operations/scope-change-modeling.yaml`
- `ontologies/product-team/tools/operations/shared-asset-dependency-tracking.yaml`
- `ontologies/product-team/tools/operations/shared-model-registration.yaml`
- `ontologies/product-team/tools/operations/strategic-domain-modeling.yaml`

## `ontologies/product-team/tools/operations/knowledge-graph-authoring.yaml`

- `tech-knowledge-engineering-a:60` | tech:event/knowledge-graph-and-catalog-method/method-version-approved (fact) | 3 | contract ontology-engineering-methods-to-domain-modeling-context-mapping-ontology-methods-coaching, Exposed row 2 | Decided. The fact is worded "The approved method"; the row is "The knowledge graph and catalog method". "The approved method" -> "The knowledge graph and catalog method", in this file and in the consuming `ontologies/product-team/tools/operations/knowledge-graph-authoring.yaml` (needs agreement from `pt-product-ontology`). |

## `ontologies/product-team/tools/operations/model-decision-record.yaml`

- `pt-product-ontology-a:144` | tech:event/adr-and-ddr-practice/decision-record-practice-approved (other side) | 1 | contract `tech:catalog/contract/specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates`, Exposed (three rows: Gherkin practice, contract method, story-to-capability method; no row for a decision record practice) | Other side: the contract cited carries no decision record practice, so the event is proposed. For `tech-knowledge-engineering` (home) and the Product Team's consuming file `model-decision-record.yaml` (list b). |
- `tech-knowledge-engineering-a:18` | tech:event/adr-and-ddr-practice/decision-record-practice-approved | 1 | contract specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates, Exposed | Proposed: the Exposed table has rows for the Gherkin practice, the contract method and the story-to-capability method, and none for the decision record practice. Adding the row is open (needs agreement from `pt-product-ontology`). |
- `tech-knowledge-engineering-a:118` | tech:event/adr-and-ddr-practice/decision-record-practice-approved (product-team model-decision-record.yaml) | 1 | specification-contract-templates contract, Exposed | No row carries the decision record practice. |

## `ontologies/product-team/tools/operations/rule-correctness-review.yaml`

- `tech-knowledge-engineering-a:121` | tech:event/rule-correctness-review-method/method-set (product-team rule-correctness-review.yaml) | 1 | method-for-checking-that-a-rule-is-right contract, Exposed | The only row is *Proposed*. |

## `ontologies/product-team/tools/operations/shared-model-registration.yaml`

- `tech-knowledge-engineering-a:122` | tech:event/shared-model-adoption-support/candidate-models-found (product-team shared-model-registration.yaml) | 1 | shared-model-registry contract, Exposed row 2 | The row is *Proposed*. |
- `tech-knowledge-engineering-b:65` | tech:event/shared-model-adoption-support/candidate-models-found | 1 | accepted contract `shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry`, Exposed, row "*Proposed.* The candidate models for a search" | Proposed: the contract between the two domains carries the fact only in a *Proposed* row. |

## `ontologies/product-team/tools/operations/strategic-domain-modeling.yaml`

- `pt-product-evolution:114` | pt:event/proposed-ontology-drafting/proposed-ontology-approved (emits) | 1 | the same contract between domains, Exposed, row "The proposed ontology" | Proposed in part: what the proposed ontology contains is *Proposed*. The fact and when it is available are decided. |

## Rows on your team's assembled files (note the ones in your own domain in `notes/`; do not edit the assembled files)

- `pt-go-to-market-b:100` | ontologies/product-team/tools/permissions.yaml, `pt:permission/product-launch-coordination/record-launch-decision` | 3 | contracts/product-launch-coordination.md, P5, G6 (Go-to-Market 10) | The decision is the team's consensus, and it may go without an area. Description: "Record a person's go or no-go judgement on a launch once every area has confirmed readiness." -> "Record the team's consensus that a launch goes, waits, or goes without an area that is not ready; no AI agent may record it." |
- `pt-go-to-market-b:101` | permissions.yaml, `pt:permission/subscription-order-handling/record-subscription-order` | 3 | ops/subscription-order-handling.yaml, record-subscription-order ("It activates nothing"); contract G7 | Description: "Activate a customer's subscription from an agreed order, on the plan and price agreed; cannot set a price or a term." -> "Take an order on a signed contract confirmed in the register, as taken and not active; cannot set a price or a term." |
- `pt-go-to-market-b:102` | permissions.yaml, `pt:permission/opportunity-management/record-opportunity-outcome` | 3 | contracts/opportunity-management.md, G5 (Go-to-Market 2) | Description: "Record that a sales opportunity has ended as won or as lost." -> "Record that a sales opportunity has ended as won or as lost, or is closed on a blocked trade-screening result." |
- `pt-go-to-market-b:103` | permissions.yaml, `pt:permission/subscription-order-handling/record-subscription-end` | 3 | contracts/subscription-order-handling.md, G13 (pt5-063) | Description: "End a customer's subscription at off-boarding or product retirement." -> "End a customer's subscription at off-boarding or product retirement, or record the end central billing has already made." |
- `pt-management-a:70` | pt:permission/member-selection-and-hiring/check-selection-readiness | 3 | `ontologies/product-team/tools/permissions.yaml`, description (line 3707); decision of 5 December 2026 (the need is not agreed by a consensus decision of its own); the operation's own `purpose` | `See whether the team has agreed it needs a new member and whether a vacancy is open, before selection starts.` -> `See whether a vacancy the team agreed by consensus to open is open, before selection starts.` |
- `pt-management-a:71` | pt:permission/member-selection-and-hiring/request-partner-search | 3 | `ontologies/product-team/tools/permissions.yaml`, description (line 3737); the operation's `purpose` | `description: TODO` -> `description: Ask Business Support to find recruiting partners that fit a hiring need; it chooses no partner and buys nothing.` (then `described: true`) |
- `pt-management-a:72` | pt:permission/member-selection-and-hiring/request-partner-engagement-help | 3 | `ontologies/product-team/tools/permissions.yaml`, description (line 3747); the operation's `purpose` | `description: TODO` -> `description: Ask Business Support for help engaging the recruiting partner the team chose by consensus; it signs nothing and commits no spending.` (then `described: true`) |
