# Round 7 apply worklist: pt-product-evolution

Your own rows are in `../findings/pt-product-evolution.md`: apply every one. Below are the rows other reviewers wrote on your tool designs (the other side of an event, another part of your own domain, and the flag review by Data Management & Security). A row reads `findings file:line`, then the row. Apply them as `CHANGES.md` says.

Your files:

- `ontologies/product-team/tools/operations/authorized-venture-handover.yaml`
- `ontologies/product-team/tools/operations/improvement-outcome-review.yaml`
- `ontologies/product-team/tools/operations/innovation-capture.yaml`
- `ontologies/product-team/tools/operations/innovation-sharing.yaml`
- `ontologies/product-team/tools/operations/key-dependency-tracking.yaml`
- `ontologies/product-team/tools/operations/local-innovation-trials.yaml`
- `ontologies/product-team/tools/operations/new-product-idea-referral.yaml`
- `ontologies/product-team/tools/operations/new-venture-proposal.yaml`
- `ontologies/product-team/tools/operations/opportunity-assessment.yaml`
- `ontologies/product-team/tools/operations/product-business-model-outline.yaml`
- `ontologies/product-team/tools/operations/product-continuity-planning.yaml`
- `ontologies/product-team/tools/operations/product-handover.yaml`
- `ontologies/product-team/tools/operations/product-health-assessment.yaml`
- `ontologies/product-team/tools/operations/product-results-reporting.yaml`
- `ontologies/product-team/tools/operations/product-retirement-execution.yaml`
- `ontologies/product-team/tools/operations/proposed-ontology-drafting.yaml`
- `ontologies/product-team/tools/operations/roadmap-item-handoff.yaml`
- `ontologies/product-team/tools/operations/roadmap-prioritization.yaml`
- `ontologies/product-team/tools/operations/scope-change-initiation.yaml`
- `ontologies/product-team/tools/operations/succession-case-preparation.yaml`

## `ontologies/product-team/tools/operations/new-venture-proposal.yaml`

- `mgmt-strategy-governance-b:58` | pt:event/new-venture-proposal/venture-proposal-submitted (consumes) | 1 | `pt:catalog/contract/new-product-ontology-proposals-to-product-portfolio-management-proposals`, Exposed row "The venture proposal" (personal-data cell *Proposed*) | Proposed in part: the fact and its timing are decided; the personal-data answer is Proposed. |

## `ontologies/product-team/tools/operations/product-continuity-planning.yaml`

- `flags-pt-c:14` | pt:operation/product-continuity-planning/record-vendor-failure-notice | 5 | `ontologies/product-team/tools/operations/product-continuity-planning.yaml`, lines 154-156 against lines 113-115 and 220-222; contract `product-continuity-planning.md`, Outputs, row "The agreed continuity plan" (cell *Proposed*, open question 3) | The output is the continuity plan, which the file marks as personal data everywhere else. Output "The plan marked as needing review, with the notice recorded against the vendor dependency": `personal_data: false` -> `personal_data: true`. The contract cell stays open, so the mark stays a proposal. |

## `ontologies/product-team/tools/operations/product-handover.yaml`

- `flags-pt-c:15` | pt:operation/product-handover/hand-over-product | 5 | `ontologies/product-team/tools/operations/product-handover.yaml`, lines 141-143; contract `product-handover.md`, guarantees 11 and 12 (decided) and the error row `pt.not-ready.buyer-privacy-check-not-on-record`; Outputs, row "The product handed over" (cell *Proposed*, open question 7) | Guarantee 12 says customer personal data may pass in a sale once a privacy check is on record, and this operation takes that check as an input. So what it hands over can hold personal data. Output "The product handed over": `personal_data: false` -> `personal_data: true`. What personal data may pass stays open (open question 7). |
- `flags-pt-c:16` | pt:operation/product-handover/hand-over-product | 5 | Same file, lines 125-127 and 94-96 (`propose-product-handover-material`); contract `product-handover.md`, Outputs, row "The handover material" (*Proposed*; cell open, open question 7); Inputs, rows "The cover arranged", "the formed members who have joined", "The agreed key dependency findings" (each "yes") | Open. The handover material is assembled from inputs marked personal data, yet is marked `false` in both operations. No decided cell settles it; no text given. |

## `ontologies/product-team/tools/operations/product-results-reporting.yaml`

- `mgmt-strategy-governance-a:165` | pt:event/product-results-reporting/product-results-reported (other side; home `ontologies/product-team/tools/operations/product-results-reporting.yaml`, pt-product-evolution) | 2 | pt:catalog/contract/product-roadmap-improvement-to-product-portfolio-management-product-results | No Management tool design consumes the event, so our side does not mirror it. Open: which Product portfolio management operation receives it is for the files of list b; no text given. |

## `ontologies/product-team/tools/operations/product-retirement-execution.yaml`

- `flags-pt-c:17` | pt:operation/product-retirement-execution/propose-retirement-plan | 5 | `ontologies/product-team/tools/operations/product-retirement-execution.yaml`, lines 42-44; contract `customer-contract-register.md`, Outputs, row "The register entry" ("yes, as the contract"); contract `product-retirement-execution.md`, Inputs, row "The customer contracts to be ended" (cell *Proposed*, open) | The fact comes from the customer contract register, whose accepted contract marks a register entry as personal data. Input "The customer contracts to be ended": `personal_data: false` -> `personal_data: true`. |
- `flags-pt-c:18` | pt:operation/product-retirement-execution/issue-customer-retirement-notice | 5 | Same file, lines 93-95; same two contract rows | Same fact, same fix. Input "The customer contracts to be ended": `personal_data: false` -> `personal_data: true`. |
- `mgmt-strategy-governance-b:93` | mgmt:event/product-succession-and-retirement/retirement-completion-confirmed (emits) | 1 | `pt:catalog/contract/product-succession-continuity-to-product-portfolio-management-retirement-completion`, Required row 1 (decided) and Responsibilities row "Product portfolio management" (*Proposed:* "or say which step it does not accept as done") | Proposed in part: the confirmation, its id and its consumer are decided (R-43; pt4-030, pt5-028); the second half of the fact, "or which step it does not accept as done", is Proposed. |

## `ontologies/product-team/tools/operations/proposed-ontology-drafting.yaml`

- `pt-product-ontology-b:90` | pt:event/proposed-ontology-drafting/proposed-ontology-approved (consumed in strategic-domain-modeling) | 1 | contract pt new-product-ontology-proposals-to-domain-modeling-context-mapping-proposed-ontology, Exposed "The proposed ontology" ("*Proposed:* Open: what it contains") | Proposed: the row that carries the fact is *Proposed* in part: what the proposed ontology contains is open. |

## `ontologies/product-team/tools/operations/roadmap-item-handoff.yaml`

- `pt-management-b:76` | pt:event/roadmap-item-handoff/roadmap-items-handed-off | 1 | `pt:catalog/contract/product-roadmap-improvement-to-project-management-roadmap-items`, Exposed row 1 (personal data cell *Proposed*) | Proposed in one part: the fact is a decided row (confirmation 23); `personal_data: false` rests on a *Proposed* cell. |

## `ontologies/product-team/tools/operations/roadmap-prioritization.yaml`

- `pt-customer-experience-a:58` | pt:event/customer-need-synthesis/need-stated | 1 | contracts/customer-feedback-discovery-to-product-roadmap-improvement-feedback-needs.md, Exposed, row "Stated needs" ("When it is available" cell: "*Proposed:* Open ... whether a person confirms each first rests on the candidate mode") | Proposed in part: when a stated need is available is *Proposed* and rests on the mode. Decided part: consolidated feedback crosses only as stated needs, on this contract (open register 2, Q-140). Mirrored: roadmap-prioritization.yaml consumes it. |
- `pt-go-to-market-b:81` | pt:event/usage-analysis/usage-insights-reported | 1 | contracts/business-analytics-to-product-roadmap-improvement-usage-insights.md, Exposed row "Usage insights" | The row's PD cell is *Proposed* (whether an insight may name a customer or a person is open) (only this) |

## Rows on your team's assembled files (note the ones in your own domain in `notes/`; do not edit the assembled files)

- `pt-go-to-market-b:100` | ontologies/product-team/tools/permissions.yaml, `pt:permission/product-launch-coordination/record-launch-decision` | 3 | contracts/product-launch-coordination.md, P5, G6 (Go-to-Market 10) | The decision is the team's consensus, and it may go without an area. Description: "Record a person's go or no-go judgement on a launch once every area has confirmed readiness." -> "Record the team's consensus that a launch goes, waits, or goes without an area that is not ready; no AI agent may record it." |
- `pt-go-to-market-b:101` | permissions.yaml, `pt:permission/subscription-order-handling/record-subscription-order` | 3 | ops/subscription-order-handling.yaml, record-subscription-order ("It activates nothing"); contract G7 | Description: "Activate a customer's subscription from an agreed order, on the plan and price agreed; cannot set a price or a term." -> "Take an order on a signed contract confirmed in the register, as taken and not active; cannot set a price or a term." |
- `pt-go-to-market-b:102` | permissions.yaml, `pt:permission/opportunity-management/record-opportunity-outcome` | 3 | contracts/opportunity-management.md, G5 (Go-to-Market 2) | Description: "Record that a sales opportunity has ended as won or as lost." -> "Record that a sales opportunity has ended as won or as lost, or is closed on a blocked trade-screening result." |
- `pt-go-to-market-b:103` | permissions.yaml, `pt:permission/subscription-order-handling/record-subscription-end` | 3 | contracts/subscription-order-handling.md, G13 (pt5-063) | Description: "End a customer's subscription at off-boarding or product retirement." -> "End a customer's subscription at off-boarding or product retirement, or record the end central billing has already made." |
- `pt-management-a:70` | pt:permission/member-selection-and-hiring/check-selection-readiness | 3 | `ontologies/product-team/tools/permissions.yaml`, description (line 3707); decision of 5 December 2026 (the need is not agreed by a consensus decision of its own); the operation's own `purpose` | `See whether the team has agreed it needs a new member and whether a vacancy is open, before selection starts.` -> `See whether a vacancy the team agreed by consensus to open is open, before selection starts.` |
- `pt-management-a:71` | pt:permission/member-selection-and-hiring/request-partner-search | 3 | `ontologies/product-team/tools/permissions.yaml`, description (line 3737); the operation's `purpose` | `description: TODO` -> `description: Ask Business Support to find recruiting partners that fit a hiring need; it chooses no partner and buys nothing.` (then `described: true`) |
- `pt-management-a:72` | pt:permission/member-selection-and-hiring/request-partner-engagement-help | 3 | `ontologies/product-team/tools/permissions.yaml`, description (line 3747); the operation's `purpose` | `description: TODO` -> `description: Ask Business Support for help engaging the recruiting partner the team chose by consensus; it signs nothing and commits no spending.` (then `described: true`) |
