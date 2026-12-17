# Round 7 apply worklist: pt-product-ontology-a

Your own rows are in `../findings/pt-product-ontology-a.md`: apply every one. Below are the rows other reviewers wrote on your tool designs (the other side of an event, another part of your own domain, and the flag review by Data Management & Security). A row reads `findings file:line`, then the row. Apply them as `CHANGES.md` says.

Your files:

- `ontologies/product-team/tools/operations/actor-role-and-journey-modeling.yaml`
- `ontologies/product-team/tools/operations/agent-tool-exposure.yaml`
- `ontologies/product-team/tools/operations/api-documentation.yaml`
- `ontologies/product-team/tools/operations/approved-knowledge-publishing.yaml`
- `ontologies/product-team/tools/operations/bounded-context-mapping.yaml`
- `ontologies/product-team/tools/operations/bundle-indexing-and-competency-testing.yaml`
- `ontologies/product-team/tools/operations/capability-and-specification-writing.yaml`
- `ontologies/product-team/tools/operations/catalog-change-control.yaml`
- `ontologies/product-team/tools/operations/catalog-error-correction.yaml`
- `ontologies/product-team/tools/operations/catalog-version-history.yaml`
- `ontologies/product-team/tools/operations/change-impact-tracing.yaml`
- `ontologies/product-team/tools/operations/contract-definition.yaml`
- `ontologies/product-team/tools/operations/domain-agent-scoping.yaml`
- `ontologies/product-team/tools/operations/evidence-handoff.yaml`
- `ontologies/product-team/tools/operations/existing-knowledge-inventory.yaml`
- `ontologies/product-team/tools/operations/glossary-drafting.yaml`

## `ontologies/product-team/tools/operations/approved-knowledge-publishing.yaml`

- `pt-customer-experience-b:32` | pt:event/approved-knowledge-publishing/published-language-for-grounded-answers | 1 | contracts/catalog-stewardship-change-control-to-customer-support-grounded-answers.md, Exposed row "That the published language has changed" (*Proposed*) | Proposed in part: "The published language" is a decided row; "that it has changed" is a *Proposed* row. |
- `pt-customer-experience-b:80` | pt:event/approved-knowledge-publishing/published-language-as-approved-knowledge | 1 | contracts/catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge.md, Exposed row "That the published language has changed" (*Proposed*) | Proposed in part: "The published language" is a decided row; "that it has changed" is a *Proposed* row. |
- `pt-go-to-market-b:60` | pt:event/approved-knowledge-publishing/published-language-for-accurate-positioning (consumed) | 1 | contracts/catalog-stewardship-change-control-to-marketing-accurate-positioning.md, Exposed rows "The published language" and "That the published language has changed" | The first row is decided; the second, "and that it has changed", is *Proposed* |

## `ontologies/product-team/tools/operations/bundle-indexing-and-competency-testing.yaml`

- `tech-knowledge-engineering-a:90` | tech:event/ontology-freshness-measurement/freshness-tooling-offered | 1 | contract ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling, Exposed row 3 | Proposed: the row's kind of fact is *Proposed*. |
- `tech-knowledge-engineering-a:120` | tech:event/ontology-freshness-measurement/freshness-tooling-offered (product-team bundle-indexing-and-competency-testing.yaml) | 1 | same contract, Exposed row 3 | The kind of fact is *Proposed*. |

## `ontologies/product-team/tools/operations/catalog-change-control.yaml`

- `tech-knowledge-engineering-a:78` | tech:event/ontology-consistency-checking/consistency-checks-available | 1 | contract ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling, Exposed row 1 | Proposed: the row's "When it is available" is *Proposed* (capability precondition 3 is open until the quality criteria are set). |
- `tech-knowledge-engineering-a:119` | tech:event/ontology-consistency-checking/consistency-checks-available (product-team catalog-change-control.yaml) | 1 | ontology-validation-tooling contract, Exposed row 1 | "When it is available" is *Proposed*. |

## `ontologies/product-team/tools/operations/existing-knowledge-inventory.yaml`

- `tech-knowledge-engineering-a:123` | tech:event/reverse-engineer-existing-product/method-version-approved (product-team existing-knowledge-inventory.yaml) | 1 | ontology-methods-coaching contract, Exposed row 3 | "When it is available" is *Proposed*. |

## Rows on your team's assembled files (note the ones in your own domain in `notes/`; do not edit the assembled files)

- `pt-go-to-market-b:100` | ontologies/product-team/tools/permissions.yaml, `pt:permission/product-launch-coordination/record-launch-decision` | 3 | contracts/product-launch-coordination.md, P5, G6 (Go-to-Market 10) | The decision is the team's consensus, and it may go without an area. Description: "Record a person's go or no-go judgement on a launch once every area has confirmed readiness." -> "Record the team's consensus that a launch goes, waits, or goes without an area that is not ready; no AI agent may record it." |
- `pt-go-to-market-b:101` | permissions.yaml, `pt:permission/subscription-order-handling/record-subscription-order` | 3 | ops/subscription-order-handling.yaml, record-subscription-order ("It activates nothing"); contract G7 | Description: "Activate a customer's subscription from an agreed order, on the plan and price agreed; cannot set a price or a term." -> "Take an order on a signed contract confirmed in the register, as taken and not active; cannot set a price or a term." |
- `pt-go-to-market-b:102` | permissions.yaml, `pt:permission/opportunity-management/record-opportunity-outcome` | 3 | contracts/opportunity-management.md, G5 (Go-to-Market 2) | Description: "Record that a sales opportunity has ended as won or as lost." -> "Record that a sales opportunity has ended as won or as lost, or is closed on a blocked trade-screening result." |
- `pt-go-to-market-b:103` | permissions.yaml, `pt:permission/subscription-order-handling/record-subscription-end` | 3 | contracts/subscription-order-handling.md, G13 (pt5-063) | Description: "End a customer's subscription at off-boarding or product retirement." -> "End a customer's subscription at off-boarding or product retirement, or record the end central billing has already made." |
- `pt-management-a:70` | pt:permission/member-selection-and-hiring/check-selection-readiness | 3 | `ontologies/product-team/tools/permissions.yaml`, description (line 3707); decision of 5 December 2026 (the need is not agreed by a consensus decision of its own); the operation's own `purpose` | `See whether the team has agreed it needs a new member and whether a vacancy is open, before selection starts.` -> `See whether a vacancy the team agreed by consensus to open is open, before selection starts.` |
- `pt-management-a:71` | pt:permission/member-selection-and-hiring/request-partner-search | 3 | `ontologies/product-team/tools/permissions.yaml`, description (line 3737); the operation's `purpose` | `description: TODO` -> `description: Ask Business Support to find recruiting partners that fit a hiring need; it chooses no partner and buys nothing.` (then `described: true`) |
- `pt-management-a:72` | pt:permission/member-selection-and-hiring/request-partner-engagement-help | 3 | `ontologies/product-team/tools/permissions.yaml`, description (line 3747); the operation's `purpose` | `description: TODO` -> `description: Ask Business Support for help engaging the recruiting partner the team chose by consensus; it signs nothing and commits no spending.` (then `described: true`) |
