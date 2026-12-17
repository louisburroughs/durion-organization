# Round 7 apply worklist: pt-customer-experience-b

Your own rows are in `../findings/pt-customer-experience-b.md`: apply every one. Below are the rows other reviewers wrote on your tool designs (the other side of an event, another part of your own domain, and the flag review by Data Management & Security). A row reads `findings file:line`, then the row. Apply them as `CHANGES.md` says.

Your files:

- `ontologies/product-team/tools/operations/incident-intake-and-reporting.yaml`
- `ontologies/product-team/tools/operations/ontology-grounded-answering.yaml`
- `ontologies/product-team/tools/operations/renewal-management.yaml`
- `ontologies/product-team/tools/operations/service-credit-and-refund-decisions.yaml`
- `ontologies/product-team/tools/operations/stopped-service-customer-handling.yaml`
- `ontologies/product-team/tools/operations/support-demand-planning.yaml`
- `ontologies/product-team/tools/operations/support-issue-pattern-capture.yaml`
- `ontologies/product-team/tools/operations/support-launch-readiness-confirmation.yaml`
- `ontologies/product-team/tools/operations/support-performance-measurement.yaml`
- `ontologies/product-team/tools/operations/support-request-handling.yaml`
- `ontologies/product-team/tools/operations/support-service-design.yaml`
- `ontologies/product-team/tools/operations/user-guide-and-help-content-authoring.yaml`

## `ontologies/product-team/tools/operations/ontology-grounded-answering.yaml`

- `pt-product-ontology-a:45` | pt:event/approved-knowledge-publishing/published-language-for-grounded-answers | 1 | contract catalog-stewardship-change-control-to-customer-support-grounded-answers, rows "The published language" (decided) and "That the published language has changed" (*Proposed*) | Proposed in part: "and that it has changed" rests on the *Proposed* row. The published language itself is decided. |

## `ontologies/product-team/tools/operations/service-credit-and-refund-decisions.yaml`

- `mgmt-finance-investor-relations-b:131` | pt:event/service-credit-and-refund-decisions/decided-credit-or-refund (consumed in refund-and-credit-issuance) | 1 | pt customer-success-accounts-to-revenue-collection-billing-operations-service-credits-and-refunds-decided.md, first table, row "The decided credit or refund" | Proposed in part: the row's kind of fact carries "*Proposed:* Open: what else it carries" and its personal-data cell is *Proposed*. That the decided credit or refund crosses on this contract is decided. |
- `mgmt-strategy-governance-a:27` | pt:event/service-credit-and-refund-decisions/above-limit-credit-or-refund-requested (consumes) | 1 | pt contract customer-success-accounts-to-governance-above-limit-credit-or-refund, Exposed row 1 (sending operation and personal-data cell *Proposed*) | Proposed in part: the fact and the event id are decided (pt5-053); the sending operation's name and the personal-data answer are Proposed. |
- `mgmt-strategy-governance-a:28` | mgmt:event/above-limit-price-decision/price-exception-decided (emits, both entries) | 1 | same pt contract, Required row 1 (consuming operation and personal-data cell *Proposed*) | Proposed in part: the fact, the single event for both answers and its id are decided (pt3-025, mgmt3-047); the consuming operation's name and the personal-data answer are Proposed. |

## `ontologies/product-team/tools/operations/user-guide-and-help-content-authoring.yaml`

- `pt-product-ontology-a:47` | pt:event/approved-knowledge-publishing/published-language-as-approved-knowledge | 1 | contract catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge, same two rows | Proposed in part, as above. |

## Rows on your team's assembled files (note the ones in your own domain in `notes/`; do not edit the assembled files)

- `pt-go-to-market-b:100` | ontologies/product-team/tools/permissions.yaml, `pt:permission/product-launch-coordination/record-launch-decision` | 3 | contracts/product-launch-coordination.md, P5, G6 (Go-to-Market 10) | The decision is the team's consensus, and it may go without an area. Description: "Record a person's go or no-go judgement on a launch once every area has confirmed readiness." -> "Record the team's consensus that a launch goes, waits, or goes without an area that is not ready; no AI agent may record it." |
- `pt-go-to-market-b:101` | permissions.yaml, `pt:permission/subscription-order-handling/record-subscription-order` | 3 | ops/subscription-order-handling.yaml, record-subscription-order ("It activates nothing"); contract G7 | Description: "Activate a customer's subscription from an agreed order, on the plan and price agreed; cannot set a price or a term." -> "Take an order on a signed contract confirmed in the register, as taken and not active; cannot set a price or a term." |
- `pt-go-to-market-b:102` | permissions.yaml, `pt:permission/opportunity-management/record-opportunity-outcome` | 3 | contracts/opportunity-management.md, G5 (Go-to-Market 2) | Description: "Record that a sales opportunity has ended as won or as lost." -> "Record that a sales opportunity has ended as won or as lost, or is closed on a blocked trade-screening result." |
- `pt-go-to-market-b:103` | permissions.yaml, `pt:permission/subscription-order-handling/record-subscription-end` | 3 | contracts/subscription-order-handling.md, G13 (pt5-063) | Description: "End a customer's subscription at off-boarding or product retirement." -> "End a customer's subscription at off-boarding or product retirement, or record the end central billing has already made." |
- `pt-management-a:70` | pt:permission/member-selection-and-hiring/check-selection-readiness | 3 | `ontologies/product-team/tools/permissions.yaml`, description (line 3707); decision of 5 December 2026 (the need is not agreed by a consensus decision of its own); the operation's own `purpose` | `See whether the team has agreed it needs a new member and whether a vacancy is open, before selection starts.` -> `See whether a vacancy the team agreed by consensus to open is open, before selection starts.` |
- `pt-management-a:71` | pt:permission/member-selection-and-hiring/request-partner-search | 3 | `ontologies/product-team/tools/permissions.yaml`, description (line 3737); the operation's `purpose` | `description: TODO` -> `description: Ask Business Support to find recruiting partners that fit a hiring need; it chooses no partner and buys nothing.` (then `described: true`) |
- `pt-management-a:72` | pt:permission/member-selection-and-hiring/request-partner-engagement-help | 3 | `ontologies/product-team/tools/permissions.yaml`, description (line 3747); the operation's `purpose` | `description: TODO` -> `description: Ask Business Support for help engaging the recruiting partner the team chose by consensus; it signs nothing and commits no spending.` (then `described: true`) |
