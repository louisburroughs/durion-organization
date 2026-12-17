# Round 7 apply worklist: pt-product-development-b

Your own rows are in `../findings/pt-product-development-b.md`: apply every one. Below are the rows other reviewers wrote on your tool designs (the other side of an event, another part of your own domain, and the flag review by Data Management & Security). A row reads `findings file:line`, then the row. Apply them as `CHANGES.md` says.

Your files:

- `ontologies/product-team/tools/operations/plan-service-level-confirmation.yaml`
- `ontologies/product-team/tools/operations/post-incident-review.yaml`
- `ontologies/product-team/tools/operations/product-design-system-upkeep.yaml`
- `ontologies/product-team/tools/operations/product-trade-classification.yaml`
- `ontologies/product-team/tools/operations/production-ai-agent-oversight.yaml`
- `ontologies/product-team/tools/operations/production-infrastructure-operation.yaml`
- `ontologies/product-team/tools/operations/recovery-exercising.yaml`
- `ontologies/product-team/tools/operations/release-deployment.yaml`
- `ontologies/product-team/tools/operations/release-planning-and-rollback.yaml`
- `ontologies/product-team/tools/operations/reliability-monitoring.yaml`
- `ontologies/product-team/tools/operations/sandbox-environment-provisioning.yaml`
- `ontologies/product-team/tools/operations/secure-coding.yaml`
- `ontologies/product-team/tools/operations/shipped-component-inventory.yaml`
- `ontologies/product-team/tools/operations/usability-testing.yaml`
- `ontologies/product-team/tools/operations/user-experience-design.yaml`
- `ontologies/product-team/tools/operations/vendor-data-recovery.yaml`

## `ontologies/product-team/tools/operations/production-ai-agent-oversight.yaml`

- `tech-delivery-practices-tooling:19` | tech:event/agent-action-observability/agent-observability-tooling-offered | 1 | SRE row contract, Exposed table | Proposed: the Exposed table has no row for offered agent observability tooling (its four rows are observability practice, other practices, "no practice offered" and a monitoring tooling version); the emitting operation is itself proposed |

## `ontologies/product-team/tools/operations/reliability-monitoring.yaml`

- `tech-delivery-practices-tooling:81` | tech:event/monitoring-tooling-provision/monitoring-tooling-version-offered | 1 | SRE row contract, Exposed row "An offered version of the monitoring tooling", "When it is available" marked *Proposed* | Proposed in part: the fact is a decided row (tech4-061); when it is available (after the Observability tooling engineer's approval) rests on the mode. The consuming side in `reliability-monitoring.yaml` takes the same mark |
- `tech-delivery-practices-tooling:87` | tech:event/observability-pattern-adoption/observability-practice-offered | 1 | SRE row contract, Exposed row "An offered observability practice", "When it is available" marked *Proposed* | Proposed in part: the fact is a decided row; when it is available rests on the mode. The consuming side in `reliability-monitoring.yaml` takes the same mark |

## `ontologies/product-team/tools/operations/user-experience-design.yaml`

- `tech-architecture-standards-a:94` | tech:event/design-method-guidance/design-method-offered | 1 | `tech:catalog/contract/design-systems-ux-practices-to-product-design-ux-design-methods-systems`, Exposed row "An offered design method" (part *Proposed*: when it is available) | Proposed in part: the fact is in the row; when it is available (once the Design system steward has accepted it) is proposed. |

## Rows on your team's assembled files (note the ones in your own domain in `notes/`; do not edit the assembled files)

- `pt-go-to-market-b:100` | ontologies/product-team/tools/permissions.yaml, `pt:permission/product-launch-coordination/record-launch-decision` | 3 | contracts/product-launch-coordination.md, P5, G6 (Go-to-Market 10) | The decision is the team's consensus, and it may go without an area. Description: "Record a person's go or no-go judgement on a launch once every area has confirmed readiness." -> "Record the team's consensus that a launch goes, waits, or goes without an area that is not ready; no AI agent may record it." |
- `pt-go-to-market-b:101` | permissions.yaml, `pt:permission/subscription-order-handling/record-subscription-order` | 3 | ops/subscription-order-handling.yaml, record-subscription-order ("It activates nothing"); contract G7 | Description: "Activate a customer's subscription from an agreed order, on the plan and price agreed; cannot set a price or a term." -> "Take an order on a signed contract confirmed in the register, as taken and not active; cannot set a price or a term." |
- `pt-go-to-market-b:102` | permissions.yaml, `pt:permission/opportunity-management/record-opportunity-outcome` | 3 | contracts/opportunity-management.md, G5 (Go-to-Market 2) | Description: "Record that a sales opportunity has ended as won or as lost." -> "Record that a sales opportunity has ended as won or as lost, or is closed on a blocked trade-screening result." |
- `pt-go-to-market-b:103` | permissions.yaml, `pt:permission/subscription-order-handling/record-subscription-end` | 3 | contracts/subscription-order-handling.md, G13 (pt5-063) | Description: "End a customer's subscription at off-boarding or product retirement." -> "End a customer's subscription at off-boarding or product retirement, or record the end central billing has already made." |
- `pt-management-a:70` | pt:permission/member-selection-and-hiring/check-selection-readiness | 3 | `ontologies/product-team/tools/permissions.yaml`, description (line 3707); decision of 5 December 2026 (the need is not agreed by a consensus decision of its own); the operation's own `purpose` | `See whether the team has agreed it needs a new member and whether a vacancy is open, before selection starts.` -> `See whether a vacancy the team agreed by consensus to open is open, before selection starts.` |
- `pt-management-a:71` | pt:permission/member-selection-and-hiring/request-partner-search | 3 | `ontologies/product-team/tools/permissions.yaml`, description (line 3737); the operation's `purpose` | `description: TODO` -> `description: Ask Business Support to find recruiting partners that fit a hiring need; it chooses no partner and buys nothing.` (then `described: true`) |
- `pt-management-a:72` | pt:permission/member-selection-and-hiring/request-partner-engagement-help | 3 | `ontologies/product-team/tools/permissions.yaml`, description (line 3747); the operation's `purpose` | `description: TODO` -> `description: Ask Business Support for help engaging the recruiting partner the team chose by consensus; it signs nothing and commits no spending.` (then `described: true`) |
