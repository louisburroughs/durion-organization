# Round 7 apply worklist: pt-customer-experience-a

Your own rows are in `../findings/pt-customer-experience-a.md`: apply every one. Below are the rows other reviewers wrote on your tool designs (the other side of an event, another part of your own domain, and the flag review by Data Management & Security). A row reads `findings file:line`, then the row. Apply them as `CHANGES.md` says.

Your files:

- `ontologies/product-team/tools/operations/account-expansion.yaml`
- `ontologies/product-team/tools/operations/account-health-monitoring.yaml`
- `ontologies/product-team/tools/operations/customer-account-reviews.yaml`
- `ontologies/product-team/tools/operations/customer-breach-notice-delivery.yaml`
- `ontologies/product-team/tools/operations/customer-discovery-research.yaml`
- `ontologies/product-team/tools/operations/customer-experience-design.yaml`
- `ontologies/product-team/tools/operations/customer-need-synthesis.yaml`
- `ontologies/product-team/tools/operations/customer-off-boarding.yaml`
- `ontologies/product-team/tools/operations/customer-onboarding.yaml`
- `ontologies/product-team/tools/operations/customer-training-delivery.yaml`
- `ontologies/product-team/tools/operations/feedback-collection-and-consolidation.yaml`
- `ontologies/product-team/tools/operations/feedback-loop-closure.yaml`
- `ontologies/product-team/tools/operations/help-content-currency.yaml`

## `ontologies/product-team/tools/operations/account-health-monitoring.yaml`

- `pt-go-to-market-b:30` | pt:event/new-account-handover/new-account-handed-over | 1 | contracts/sales-customer-contracts-to-customer-success-accounts-new-accounts.md, Exposed row "The new account and its agreed terms" | The row's PD cell is *Proposed* (open: whether the customer or a contact is a person) (only this) |

## `ontologies/product-team/tools/operations/customer-need-synthesis.yaml`

- `pt-product-evolution:125` | pt:event/customer-need-synthesis/need-stated (consumes) | 1 | `pt:catalog/contract/customer-feedback-discovery-to-product-roadmap-improvement-feedback-needs`, Exposed, row "Stated needs" | Proposed in part: when a need is available (and whether a person confirms it first) is *Proposed*. The fact is decided (Q-140). |

## `ontologies/product-team/tools/operations/customer-off-boarding.yaml`

- `bss-data-management-security-b:86` | bss:event/subscription-end-data-handling/data-rules-for-customer-off-boarding | 1 | `records-management-retention-to-customer-success-accounts-data-rules-for-customer-off-boarding.md`, Exposed row "The approved data rules" ("When it is available": *Proposed:* once the Records manager has approved them) | The fact is a decided row; when it is available, the approval that starts the event, is a proposed cell. Proposed for that part. |

## `ontologies/product-team/tools/operations/feedback-collection-and-consolidation.yaml`

- `pt-product-evolution:31` | pt:event/feedback-collection-and-consolidation/improvement-feedback-evidence-issued (consumes) | 1 | `pt:catalog/contract/customer-feedback-discovery-to-product-roadmap-improvement-feedback-needs`, Exposed, row "Feedback evidence on a delivered improvement" | Proposed in part: the sending operation's id and the minimum numbers of customers and people (P-26, not yet set) are *Proposed*. The fact, the event id (pt5-054) and that only this capability consumes it are decided. |

## Rows on your team's assembled files (note the ones in your own domain in `notes/`; do not edit the assembled files)

- `pt-go-to-market-b:100` | ontologies/product-team/tools/permissions.yaml, `pt:permission/product-launch-coordination/record-launch-decision` | 3 | contracts/product-launch-coordination.md, P5, G6 (Go-to-Market 10) | The decision is the team's consensus, and it may go without an area. Description: "Record a person's go or no-go judgement on a launch once every area has confirmed readiness." -> "Record the team's consensus that a launch goes, waits, or goes without an area that is not ready; no AI agent may record it." |
- `pt-go-to-market-b:101` | permissions.yaml, `pt:permission/subscription-order-handling/record-subscription-order` | 3 | ops/subscription-order-handling.yaml, record-subscription-order ("It activates nothing"); contract G7 | Description: "Activate a customer's subscription from an agreed order, on the plan and price agreed; cannot set a price or a term." -> "Take an order on a signed contract confirmed in the register, as taken and not active; cannot set a price or a term." |
- `pt-go-to-market-b:102` | permissions.yaml, `pt:permission/opportunity-management/record-opportunity-outcome` | 3 | contracts/opportunity-management.md, G5 (Go-to-Market 2) | Description: "Record that a sales opportunity has ended as won or as lost." -> "Record that a sales opportunity has ended as won or as lost, or is closed on a blocked trade-screening result." |
- `pt-go-to-market-b:103` | permissions.yaml, `pt:permission/subscription-order-handling/record-subscription-end` | 3 | contracts/subscription-order-handling.md, G13 (pt5-063) | Description: "End a customer's subscription at off-boarding or product retirement." -> "End a customer's subscription at off-boarding or product retirement, or record the end central billing has already made." |
- `pt-management-a:70` | pt:permission/member-selection-and-hiring/check-selection-readiness | 3 | `ontologies/product-team/tools/permissions.yaml`, description (line 3707); decision of 5 December 2026 (the need is not agreed by a consensus decision of its own); the operation's own `purpose` | `See whether the team has agreed it needs a new member and whether a vacancy is open, before selection starts.` -> `See whether a vacancy the team agreed by consensus to open is open, before selection starts.` |
- `pt-management-a:71` | pt:permission/member-selection-and-hiring/request-partner-search | 3 | `ontologies/product-team/tools/permissions.yaml`, description (line 3737); the operation's `purpose` | `description: TODO` -> `description: Ask Business Support to find recruiting partners that fit a hiring need; it chooses no partner and buys nothing.` (then `described: true`) |
- `pt-management-a:72` | pt:permission/member-selection-and-hiring/request-partner-engagement-help | 3 | `ontologies/product-team/tools/permissions.yaml`, description (line 3747); the operation's `purpose` | `description: TODO` -> `description: Ask Business Support for help engaging the recruiting partner the team chose by consensus; it signs nothing and commits no spending.` (then `described: true`) |
