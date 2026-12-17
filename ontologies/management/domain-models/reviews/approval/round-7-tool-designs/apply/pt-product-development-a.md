# Round 7 apply worklist: pt-product-development-a

Your own rows are in `../findings/pt-product-development-a.md`: apply every one. Below are the rows other reviewers wrote on your tool designs (the other side of an event, another part of your own domain, and the flag review by Data Management & Security). A row reads `findings file:line`, then the row. Apply them as `CHANGES.md` says.

Your files:

- `ontologies/product-team/tools/operations/accessibility-design.yaml`
- `ontologies/product-team/tools/operations/architecture-and-framework-selection.yaml`
- `ontologies/product-team/tools/operations/automated-testing.yaml`
- `ontologies/product-team/tools/operations/backup-and-restore-operation.yaml`
- `ontologies/product-team/tools/operations/billing-integration-operation.yaml`
- `ontologies/product-team/tools/operations/capacity-and-cost-planning.yaml`
- `ontologies/product-team/tools/operations/customer-data-loss-handling.yaml`
- `ontologies/product-team/tools/operations/customer-environment-and-data-migration.yaml`
- `ontologies/product-team/tools/operations/customer-environment-closure.yaml`
- `ontologies/product-team/tools/operations/customer-integration-building.yaml`
- `ontologies/product-team/tools/operations/delivery-pipeline-operation.yaml`
- `ontologies/product-team/tools/operations/feature-implementation.yaml`
- `ontologies/product-team/tools/operations/go-live-readiness-check.yaml`
- `ontologies/product-team/tools/operations/imposed-change-assessment.yaml`
- `ontologies/product-team/tools/operations/incident-response.yaml`
- `ontologies/product-team/tools/operations/live-product-maintenance.yaml`
- `ontologies/product-team/tools/operations/on-call-and-operating-procedures.yaml`

## `ontologies/product-team/tools/operations/accessibility-design.yaml`

- `tech-architecture-standards-a:15` | tech:event/accessibility-practice-guidance/accessibility-practice-offered | 1 | `tech:catalog/contract/design-systems-ux-practices-to-product-design-ux-design-methods-systems`, Exposed table (two rows: an offered design method; a released design system version) and OQ 1 | Proposed: the contract's Exposed table has no row for offered accessibility practice; whether it is added or needs its own row is open (OQ 1). |
- `tech-architecture-standards-a:114` | tech:event/accessibility-practice-guidance/accessibility-practice-offered (in `ontologies/product-team/tools/operations/accessibility-design.yaml`) | 1 | Same contract as the emitting side, Exposed table and OQ 1 | Proposed on both sides for the same reason: the contract has no Exposed row for accessibility practice yet. |

## `ontologies/product-team/tools/operations/feature-implementation.yaml`

- `pt-management-b:75` | pt:event/work-planning/planned-work | 1 | `pt:catalog/contract/project-management-to-product-engineering-planned-work`, Exposed row 1 (personal data cell *Proposed*) | Proposed in one part: the fact is a decided row; `personal_data: false` rests on a *Proposed* cell. It is also emitted by a proposed operation (approve-work-plan). |

## Rows on your team's assembled files (note the ones in your own domain in `notes/`; do not edit the assembled files)

- `pt-go-to-market-b:100` | ontologies/product-team/tools/permissions.yaml, `pt:permission/product-launch-coordination/record-launch-decision` | 3 | contracts/product-launch-coordination.md, P5, G6 (Go-to-Market 10) | The decision is the team's consensus, and it may go without an area. Description: "Record a person's go or no-go judgement on a launch once every area has confirmed readiness." -> "Record the team's consensus that a launch goes, waits, or goes without an area that is not ready; no AI agent may record it." |
- `pt-go-to-market-b:101` | permissions.yaml, `pt:permission/subscription-order-handling/record-subscription-order` | 3 | ops/subscription-order-handling.yaml, record-subscription-order ("It activates nothing"); contract G7 | Description: "Activate a customer's subscription from an agreed order, on the plan and price agreed; cannot set a price or a term." -> "Take an order on a signed contract confirmed in the register, as taken and not active; cannot set a price or a term." |
- `pt-go-to-market-b:102` | permissions.yaml, `pt:permission/opportunity-management/record-opportunity-outcome` | 3 | contracts/opportunity-management.md, G5 (Go-to-Market 2) | Description: "Record that a sales opportunity has ended as won or as lost." -> "Record that a sales opportunity has ended as won or as lost, or is closed on a blocked trade-screening result." |
- `pt-go-to-market-b:103` | permissions.yaml, `pt:permission/subscription-order-handling/record-subscription-end` | 3 | contracts/subscription-order-handling.md, G13 (pt5-063) | Description: "End a customer's subscription at off-boarding or product retirement." -> "End a customer's subscription at off-boarding or product retirement, or record the end central billing has already made." |
- `pt-management-a:70` | pt:permission/member-selection-and-hiring/check-selection-readiness | 3 | `ontologies/product-team/tools/permissions.yaml`, description (line 3707); decision of 5 December 2026 (the need is not agreed by a consensus decision of its own); the operation's own `purpose` | `See whether the team has agreed it needs a new member and whether a vacancy is open, before selection starts.` -> `See whether a vacancy the team agreed by consensus to open is open, before selection starts.` |
- `pt-management-a:71` | pt:permission/member-selection-and-hiring/request-partner-search | 3 | `ontologies/product-team/tools/permissions.yaml`, description (line 3737); the operation's `purpose` | `description: TODO` -> `description: Ask Business Support to find recruiting partners that fit a hiring need; it chooses no partner and buys nothing.` (then `described: true`) |
- `pt-management-a:72` | pt:permission/member-selection-and-hiring/request-partner-engagement-help | 3 | `ontologies/product-team/tools/permissions.yaml`, description (line 3747); the operation's `purpose` | `description: TODO` -> `description: Ask Business Support for help engaging the recruiting partner the team chose by consensus; it signs nothing and commits no spending.` (then `described: true`) |
