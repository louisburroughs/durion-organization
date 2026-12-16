# Round 7 apply worklist: pt-management-b

Your own rows are in `../findings/pt-management-b.md`: apply every one. Below are the rows other reviewers wrote on your tool designs (the other side of an event, another part of your own domain, and the flag review by Data Management & Security). A row reads `findings file:line`, then the row. Apply them as `CHANGES.md` says.

Your files:

- `ontologies/product-team/tools/operations/new-member-onboarding.yaml`
- `ontologies/product-team/tools/operations/progress-tracking.yaml`
- `ontologies/product-team/tools/operations/responsibility-allocation.yaml`
- `ontologies/product-team/tools/operations/team-decision-record.yaml`
- `ontologies/product-team/tools/operations/team-process-improvement.yaml`
- `ontologies/product-team/tools/operations/team-rebuild-cooperation.yaml`
- `ontologies/product-team/tools/operations/team-risk-reporting.yaml`
- `ontologies/product-team/tools/operations/technical-team-member-selection.yaml`
- `ontologies/product-team/tools/operations/tmlu-negotiation.yaml`
- `ontologies/product-team/tools/operations/tmlu-record-keeping.yaml`
- `ontologies/product-team/tools/operations/tmlu-review.yaml`
- `ontologies/product-team/tools/operations/trade-off-reporting.yaml`
- `ontologies/product-team/tools/operations/work-planning.yaml`

## `ontologies/product-team/tools/operations/technical-team-member-selection.yaml`

- `bss-team-management-a:85` | tech:event/member-transfer-handover/hand-over-made-to-receiving-team; tech:event/member-transfer-handover/member-declined-move (other side) | 2 | `advancement-transfer-pathways-to-bss-membership-hiring-member-hand-over.md` (lines naming both events); no Business Support operations file has a consumes entry for either | Not mirrored on our side: `new-member-onboarding` and `member-selection` have no consumes entry. Which operation takes each in is open (a member's arrival by transfer is an input of `new-member-onboarding/check-new-member-arrival`; no operation here takes in a declined move). Nothing in the home file misstates our side. |

## `ontologies/product-team/tools/operations/tmlu-negotiation.yaml`

- `bss-coaching-advice:66` | bss:event/tmlu-commitment-negotiation-support/facilitation-ended (emits) | 1 | `knowledge-catalog/contracts/tmlu-facilitation-to-responsibilities-tmlus-tmlu-negotiation-reviews.md`, Exposed, row "*Proposed.* That the facilitation has ended" | Proposed: the contract between domains carries the fact only in a *Proposed* row |
- `flags-pt-d:10` | pt:operation/tmlu-negotiation/request-facilitation | 5 | `ontologies/product-team/knowledge-catalog/contracts/tmlu-negotiation.md`, Inputs, row "The team's request for facilitation" (decided row): "no content of a TMLU; that a named member's negotiation is open is personal data, held in the team" | Input fact "That the team asks Business Support to facilitate a negotiation": `personal_data: false` -> `personal_data: true`. The same operation already marks its output "That the team asks for facilitation of a TMLU negotiation" true. |

## `ontologies/product-team/tools/operations/tmlu-review.yaml`

- `flags-pt-d:11` | pt:operation/tmlu-review/request-review-facilitation | 5 | `ontologies/product-team/knowledge-catalog/contracts/tmlu-review.md`, Inputs, row "The team's request for facilitation" (decided row): "no content of a TMLU; that a named member's review is open is personal data" | Input fact "That the team asks Business Support to facilitate a review" (`ontologies/product-team/tools/operations/tmlu-review.yaml`, line 162): `personal_data: false` -> `personal_data: true`. The same operation already marks its output "That the team asks for facilitation of a TMLU review" true. |

## Rows on your team's assembled files (note the ones in your own domain in `notes/`; do not edit the assembled files)

- `pt-go-to-market-b:100` | ontologies/product-team/tools/permissions.yaml, `pt:permission/product-launch-coordination/record-launch-decision` | 3 | contracts/product-launch-coordination.md, P5, G6 (Go-to-Market 10) | The decision is the team's consensus, and it may go without an area. Description: "Record a person's go or no-go judgement on a launch once every area has confirmed readiness." -> "Record the team's consensus that a launch goes, waits, or goes without an area that is not ready; no AI agent may record it." |
- `pt-go-to-market-b:101` | permissions.yaml, `pt:permission/subscription-order-handling/record-subscription-order` | 3 | ops/subscription-order-handling.yaml, record-subscription-order ("It activates nothing"); contract G7 | Description: "Activate a customer's subscription from an agreed order, on the plan and price agreed; cannot set a price or a term." -> "Take an order on a signed contract confirmed in the register, as taken and not active; cannot set a price or a term." |
- `pt-go-to-market-b:102` | permissions.yaml, `pt:permission/opportunity-management/record-opportunity-outcome` | 3 | contracts/opportunity-management.md, G5 (Go-to-Market 2) | Description: "Record that a sales opportunity has ended as won or as lost." -> "Record that a sales opportunity has ended as won or as lost, or is closed on a blocked trade-screening result." |
- `pt-go-to-market-b:103` | permissions.yaml, `pt:permission/subscription-order-handling/record-subscription-end` | 3 | contracts/subscription-order-handling.md, G13 (pt5-063) | Description: "End a customer's subscription at off-boarding or product retirement." -> "End a customer's subscription at off-boarding or product retirement, or record the end central billing has already made." |
- `pt-management-a:70` | pt:permission/member-selection-and-hiring/check-selection-readiness | 3 | `ontologies/product-team/tools/permissions.yaml`, description (line 3707); decision of 5 December 2026 (the need is not agreed by a consensus decision of its own); the operation's own `purpose` | `See whether the team has agreed it needs a new member and whether a vacancy is open, before selection starts.` -> `See whether a vacancy the team agreed by consensus to open is open, before selection starts.` |
- `pt-management-a:71` | pt:permission/member-selection-and-hiring/request-partner-search | 3 | `ontologies/product-team/tools/permissions.yaml`, description (line 3737); the operation's `purpose` | `description: TODO` -> `description: Ask Business Support to find recruiting partners that fit a hiring need; it chooses no partner and buys nothing.` (then `described: true`) |
- `pt-management-a:72` | pt:permission/member-selection-and-hiring/request-partner-engagement-help | 3 | `ontologies/product-team/tools/permissions.yaml`, description (line 3747); the operation's `purpose` | `description: TODO` -> `description: Ask Business Support for help engaging the recruiting partner the team chose by consensus; it signs nothing and commits no spending.` (then `described: true`) |
