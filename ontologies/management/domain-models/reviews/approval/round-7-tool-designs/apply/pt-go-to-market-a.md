# Round 7 apply worklist: pt-go-to-market-a

Your own rows are in `../findings/pt-go-to-market-a.md`: apply every one. Below are the rows other reviewers wrote on your tool designs (the other side of an event, another part of your own domain, and the flag review by Data Management & Security). A row reads `findings file:line`, then the row. Apply them as `CHANGES.md` says.

Your files:

- `ontologies/product-team/tools/operations/analytics-data-preparation.yaml`
- `ontologies/product-team/tools/operations/billing-service-configuration.yaml`
- `ontologies/product-team/tools/operations/campaign-management.yaml`
- `ontologies/product-team/tools/operations/channel-performance-analysis.yaml`
- `ontologies/product-team/tools/operations/commercial-results-reporting.yaml`
- `ontologies/product-team/tools/operations/contract-signature-routing.yaml`
- `ontologies/product-team/tools/operations/customer-analysis.yaml`
- `ontologies/product-team/tools/operations/customer-contract-register.yaml`
- `ontologies/product-team/tools/operations/customer-dispute-referral.yaml`
- `ontologies/product-team/tools/operations/customer-screening-referral.yaml`
- `ontologies/product-team/tools/operations/customer-terms-negotiation.yaml`
- `ontologies/product-team/tools/operations/lead-generation.yaml`
- `ontologies/product-team/tools/operations/market-and-competitor-analysis.yaml`
- `ontologies/product-team/tools/operations/marketing-effectiveness-analysis.yaml`
- `ontologies/product-team/tools/operations/marketing-goal-setting.yaml`
- `ontologies/product-team/tools/operations/marketing-material-compliance-check.yaml`

## `ontologies/product-team/tools/operations/customer-contract-register.yaml`

- `pt-product-development-b:72` | pt:event/customer-contract-register/promised-service-levels | 1 | sales-customer-contracts-to-sre-service-levels-promised-to-each-customer.md, Exposed, row "The service levels promised to each customer" | Proposed in part: the row's personal-data value is *Proposed* (open; the event says `false`, which is for Data Management & Security's flag review). The fact and when it is available are decided. |
- `pt-product-development-b:73` | pt:event/customer-contract-register/promised-service-levels (operation) | 2 | reliability-monitoring.yaml, record-reliability-measurement, input "The service levels promised to each customer"; reliability-monitoring.md, precondition 3 | The event names the review, which does not take the promised levels; the measurement does. `operation: "pt:operation/reliability-monitoring/record-reliability-review"` -> `operation: "pt:operation/reliability-monitoring/record-reliability-measurement"`. For the two Technical events below the right operation is not plain from the record: open. |

## Rows on your team's assembled files (note the ones in your own domain in `notes/`; do not edit the assembled files)

- `pt-go-to-market-b:100` | ontologies/product-team/tools/permissions.yaml, `pt:permission/product-launch-coordination/record-launch-decision` | 3 | contracts/product-launch-coordination.md, P5, G6 (Go-to-Market 10) | The decision is the team's consensus, and it may go without an area. Description: "Record a person's go or no-go judgement on a launch once every area has confirmed readiness." -> "Record the team's consensus that a launch goes, waits, or goes without an area that is not ready; no AI agent may record it." |
- `pt-go-to-market-b:101` | permissions.yaml, `pt:permission/subscription-order-handling/record-subscription-order` | 3 | ops/subscription-order-handling.yaml, record-subscription-order ("It activates nothing"); contract G7 | Description: "Activate a customer's subscription from an agreed order, on the plan and price agreed; cannot set a price or a term." -> "Take an order on a signed contract confirmed in the register, as taken and not active; cannot set a price or a term." |
- `pt-go-to-market-b:102` | permissions.yaml, `pt:permission/opportunity-management/record-opportunity-outcome` | 3 | contracts/opportunity-management.md, G5 (Go-to-Market 2) | Description: "Record that a sales opportunity has ended as won or as lost." -> "Record that a sales opportunity has ended as won or as lost, or is closed on a blocked trade-screening result." |
- `pt-go-to-market-b:103` | permissions.yaml, `pt:permission/subscription-order-handling/record-subscription-end` | 3 | contracts/subscription-order-handling.md, G13 (pt5-063) | Description: "End a customer's subscription at off-boarding or product retirement." -> "End a customer's subscription at off-boarding or product retirement, or record the end central billing has already made." |
- `pt-management-a:70` | pt:permission/member-selection-and-hiring/check-selection-readiness | 3 | `ontologies/product-team/tools/permissions.yaml`, description (line 3707); decision of 5 December 2026 (the need is not agreed by a consensus decision of its own); the operation's own `purpose` | `See whether the team has agreed it needs a new member and whether a vacancy is open, before selection starts.` -> `See whether a vacancy the team agreed by consensus to open is open, before selection starts.` |
- `pt-management-a:71` | pt:permission/member-selection-and-hiring/request-partner-search | 3 | `ontologies/product-team/tools/permissions.yaml`, description (line 3737); the operation's `purpose` | `description: TODO` -> `description: Ask Business Support to find recruiting partners that fit a hiring need; it chooses no partner and buys nothing.` (then `described: true`) |
- `pt-management-a:72` | pt:permission/member-selection-and-hiring/request-partner-engagement-help | 3 | `ontologies/product-team/tools/permissions.yaml`, description (line 3747); the operation's `purpose` | `description: TODO` -> `description: Ask Business Support for help engaging the recruiting partner the team chose by consensus; it signs nothing and commits no spending.` (then `described: true`) |
