# Round 7 apply worklist: pt-finance

Your own rows are in `../findings/pt-finance.md`: apply every one. Below are the rows other reviewers wrote on your tool designs (the other side of an event, another part of your own domain, and the flag review by Data Management & Security). A row reads `findings file:line`, then the row. Apply them as `CHANGES.md` says.

Your files:

- `ontologies/product-team/tools/operations/bonus-structure-design.yaml`
- `ontologies/product-team/tools/operations/budget-tracking-and-variance.yaml`
- `ontologies/product-team/tools/operations/financial-risk-reporting.yaml`
- `ontologies/product-team/tools/operations/marketing-fund-allocation.yaml`
- `ontologies/product-team/tools/operations/operating-budget-planning.yaml`
- `ontologies/product-team/tools/operations/outside-service-contracting.yaml`
- `ontologies/product-team/tools/operations/product-p-l-review.yaml`
- `ontologies/product-team/tools/operations/product-purchasing.yaml`
- `ontologies/product-team/tools/operations/profit-share-allocation.yaml`
- `ontologies/product-team/tools/operations/purchase-submission-for-payment.yaml`
- `ontologies/product-team/tools/operations/r-d-fund-allocation.yaml`
- `ontologies/product-team/tools/operations/revenue-and-cost-forecasting.yaml`
- `ontologies/product-team/tools/operations/team-vendor-exit-planning.yaml`
- `ontologies/product-team/tools/operations/team-vendor-management.yaml`

## `ontologies/product-team/tools/operations/bonus-structure-design.yaml`

- `pt-management-b:53` | pt:event/bonus-structure-design/bonus-structure-agreed | 1 | `pt:catalog/contract/profit-participation-allocation-to-responsibilities-tmlus-bonus-structure`, Exposed row 1 (personal data cell *Proposed:* Open) | Proposed in one part: the fact and the event id are decided (confirmation 23), but whether the structure holds personal data is a *Proposed* cell, so `personal_data: false` is a proposal. |

## `ontologies/product-team/tools/operations/outside-service-contracting.yaml`

- `bss-data-management-security-a:97` | bss:event/vendor-security-requirements/vendor-assessment-result-approved (other side; home file ontologies/product-team/tools/operations/outside-service-contracting.yaml) | 2 | contracts/security-policy-risk-to-purchasing-outside-services-vendor-check.md, Exposed, "The signed-off check result" | The home file's fact leaves out one of our three results: "(passed, not passed)" -> "(passed, not passed or not yet done)". |
- `bss-data-management-security-b:93` | pt:event/outside-service-contracting/vendor-check-requested | 1 | `security-policy-risk-to-purchasing-outside-services-vendor-check.md`, Required row "The request for a vendor check" ("*Proposed:* as `pt:event/outside-service-contracting/vendor-check-requested` ... draft name") | Proposed: the request is a decided row, but that it arrives as this event, under this name, is the proposed part of the row. The Product Team's tool design mirrors the id. |
- `bss-procurement-advisory:73` | bss:event/vendor-selection-guidance/vendor-selection-guidance (emits) | 1 | advice contract, Exposed row "*Proposed.* Vendor advice"; OQ 2 | Proposed: the advice contract marks vendor advice open. |
- `flags-pt-c:13` | pt:operation/outside-service-contracting/check-signature-limit | 5 | `ontologies/product-team/tools/operations/outside-service-contracting.yaml`, lines 177-179 against lines 149-151 and 216-218; contract `outside-service-contracting.md`, Outputs, row "The record of the agreed terms" (cell *Proposed*, open question 6) | The same fact is marked two ways in one file. Input "The record of the agreed terms": `personal_data: false` -> `personal_data: true`, as in `record-agreed-terms` and `hand-over-contract-for-signature`. The contract cell stays open, so the mark stays a proposal. |

## `ontologies/product-team/tools/operations/product-purchasing.yaml`

- `bss-procurement-advisory:18` | pt:event/product-purchasing/budget-and-limit-guidance-request (consumes) | 1 | advice contract, Required rows 1 to 3 | Proposed in one part only: the Required row "The team's planned buying" has a *Proposed* personal-data column (advice contract OQ 4), so the event's `personal_data: false` is proposed. The request, the event id, the consuming operation and the budget line and amount are decided (Required rows 1 and 3; pt4-052; bss3-034). |
- `bss-procurement-advisory:30` | bss:event/purchase-requirements-definition/purchase-requirements-drafts (emits) | 1 | advice contract, Exposed row "*Proposed.* Sourcing options, quote comparison and other sourcing advice"; OQ 5 | Proposed: the advice contract does not carry the drafts in a decided row. |
- `bss-procurement-advisory:37` | bss:event/quote-comparison/quote-comparison (emits) | 1 | advice contract, Exposed row "*Proposed.* Sourcing options, quote comparison and other sourcing advice" | Proposed: the advice contract does not carry the comparison in a decided row. |
- `bss-procurement-advisory:50` | bss:event/sourcing-options-advice/sourcing-options (emits) | 1 | advice contract, Exposed row "*Proposed.* Sourcing options, quote comparison and other sourcing advice" | Proposed: the advice contract does not carry sourcing options in a decided row. |
- `mgmt-shared-operations-b:48` | mgmt:event/shared-vendor-contract-ownership/shared-vendor-contract-held | 1 | procurement-to-purchasing-outside-services-contracts-with-shared-vendors, row "The contract with a vendor every product depends on" (part *Proposed*; receiving capability *Proposed*) | Proposed: what a team receives beyond "held" is open. |

## `ontologies/product-team/tools/operations/profit-share-allocation.yaml`

- `mgmt-team-management-b:39` | bss:event/profit-participation-calculation/profit-participation-issued | - | `bss:catalog/contract/product-economics-profit-participation-to-team-budget-profit-participation`, Exposed row 1 | Decided: accepted contract, the share is a decided row (only "whether it can ever name a member" is *Proposed* there; the event's `personal_data: false` matches the decided part). |

## `ontologies/product-team/tools/operations/purchase-submission-for-payment.yaml`

- `mgmt-finance-investor-relations-b:134` | pt:event/purchase-submission-for-payment/purchase-for-payment (consumed in team-purchase-payment) | 1 | pt purchasing-outside-services-to-payables-purchases-for-payment.md, first table, rows "The purchase for payment" and "That what was ordered was received" | Proposed in part: the event's fact includes "and received it", and the receipt row is *Proposed*; the purchase row's personal-data and timing cells are *Proposed*. That the purchase for payment crosses is decided. |

## `ontologies/product-team/tools/operations/team-vendor-exit-planning.yaml`

- `bss-procurement-advisory:45` | bss:event/renewal-and-exit-advice/renewal-and-exit-advice (emits) | 1 | advice contract, Exposed row "*Proposed.* Vendor advice"; OQ 2 | Proposed: the advice contract marks vendor advice open, and its row names Sourcing & purchasing advice, not Vendor management advice. |
- `bss-procurement-advisory:57` | bss:event/vendor-dependency-advice/vendor-dependency-advice (emits) | 1 | advice contract, Exposed row "*Proposed.* Vendor advice"; OQ 2 | Proposed: the advice contract marks vendor advice open. |

## `ontologies/product-team/tools/operations/team-vendor-management.yaml`

- `bss-procurement-advisory:45` | bss:event/renewal-and-exit-advice/renewal-and-exit-advice (emits) | 1 | advice contract, Exposed row "*Proposed.* Vendor advice"; OQ 2 | Proposed: the advice contract marks vendor advice open, and its row names Sourcing & purchasing advice, not Vendor management advice. |
- `bss-procurement-advisory:63` | bss:event/vendor-performance-review-guidance/vendor-performance-review-guidance (emits) | 1 | advice contract, Exposed row "*Proposed.* Vendor advice"; OQ 2 | Proposed: the advice contract marks vendor advice open. |

## Rows on your team's assembled files (note the ones in your own domain in `notes/`; do not edit the assembled files)

- `pt-go-to-market-b:100` | ontologies/product-team/tools/permissions.yaml, `pt:permission/product-launch-coordination/record-launch-decision` | 3 | contracts/product-launch-coordination.md, P5, G6 (Go-to-Market 10) | The decision is the team's consensus, and it may go without an area. Description: "Record a person's go or no-go judgement on a launch once every area has confirmed readiness." -> "Record the team's consensus that a launch goes, waits, or goes without an area that is not ready; no AI agent may record it." |
- `pt-go-to-market-b:101` | permissions.yaml, `pt:permission/subscription-order-handling/record-subscription-order` | 3 | ops/subscription-order-handling.yaml, record-subscription-order ("It activates nothing"); contract G7 | Description: "Activate a customer's subscription from an agreed order, on the plan and price agreed; cannot set a price or a term." -> "Take an order on a signed contract confirmed in the register, as taken and not active; cannot set a price or a term." |
- `pt-go-to-market-b:102` | permissions.yaml, `pt:permission/opportunity-management/record-opportunity-outcome` | 3 | contracts/opportunity-management.md, G5 (Go-to-Market 2) | Description: "Record that a sales opportunity has ended as won or as lost." -> "Record that a sales opportunity has ended as won or as lost, or is closed on a blocked trade-screening result." |
- `pt-go-to-market-b:103` | permissions.yaml, `pt:permission/subscription-order-handling/record-subscription-end` | 3 | contracts/subscription-order-handling.md, G13 (pt5-063) | Description: "End a customer's subscription at off-boarding or product retirement." -> "End a customer's subscription at off-boarding or product retirement, or record the end central billing has already made." |
- `pt-management-a:70` | pt:permission/member-selection-and-hiring/check-selection-readiness | 3 | `ontologies/product-team/tools/permissions.yaml`, description (line 3707); decision of 5 December 2026 (the need is not agreed by a consensus decision of its own); the operation's own `purpose` | `See whether the team has agreed it needs a new member and whether a vacancy is open, before selection starts.` -> `See whether a vacancy the team agreed by consensus to open is open, before selection starts.` |
- `pt-management-a:71` | pt:permission/member-selection-and-hiring/request-partner-search | 3 | `ontologies/product-team/tools/permissions.yaml`, description (line 3737); the operation's `purpose` | `description: TODO` -> `description: Ask Business Support to find recruiting partners that fit a hiring need; it chooses no partner and buys nothing.` (then `described: true`) |
- `pt-management-a:72` | pt:permission/member-selection-and-hiring/request-partner-engagement-help | 3 | `ontologies/product-team/tools/permissions.yaml`, description (line 3747); the operation's `purpose` | `description: TODO` -> `description: Ask Business Support for help engaging the recruiting partner the team chose by consensus; it signs nothing and commits no spending.` (then `described: true`) |
