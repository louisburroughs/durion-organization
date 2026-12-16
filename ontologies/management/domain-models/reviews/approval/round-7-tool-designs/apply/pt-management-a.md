# Round 7 apply worklist: pt-management-a

Your own rows are in `../findings/pt-management-a.md`: apply every one. Below are the rows other reviewers wrote on your tool designs (the other side of an event, another part of your own domain, and the flag review by Data Management & Security). A row reads `findings file:line`, then the row. Apply them as `CHANGES.md` says.

Your files:

- `ontologies/product-team/tools/operations/commitment-and-capacity-matching.yaml`
- `ontologies/product-team/tools/operations/conflict-of-interest-handling.yaml`
- `ontologies/product-team/tools/operations/consensus-decision-making.yaml`
- `ontologies/product-team/tools/operations/cross-team-improvement-sharing.yaml`
- `ontologies/product-team/tools/operations/deadlock-escalation.yaml`
- `ontologies/product-team/tools/operations/emergency-referral-and-response.yaml`
- `ontologies/product-team/tools/operations/facilitation-and-mediation-requests.yaml`
- `ontologies/product-team/tools/operations/long-absence-cover.yaml`
- `ontologies/product-team/tools/operations/mandatory-change-planning.yaml`
- `ontologies/product-team/tools/operations/member-departure-handling.yaml`
- `ontologies/product-team/tools/operations/member-exchange.yaml`
- `ontologies/product-team/tools/operations/member-removal-from-team.yaml`
- `ontologies/product-team/tools/operations/member-selection-and-hiring.yaml`

## `ontologies/product-team/tools/operations/deadlock-escalation.yaml`

- `mgmt-strategy-governance-a:131` | mgmt:event/escalated-deadlock-resolution/management-decision-returned and board-answer-returned (emits, on bss:catalog/contract/consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated) | 1 | that contract, Required row "The outcome of the escalation" (one cell *Proposed:* Open) | Proposed in part: the row carries the fact and both event ids; one cell of the row is Proposed. |
- `mgmt-strategy-governance-a:132` | mgmt:event/escalated-deadlock-resolution/management-decision-returned and board-answer-returned (emits, on tech:catalog/contract/consensus-decisions-escalation-to-governance-hiring-decisions-escalated) | 1 | that contract, Required row "The outcome of the escalation" (one cell *Proposed:* Open) | Proposed in part: the contract's event table lists both ids; one cell of the fact's row is Proposed. |

## `ontologies/product-team/tools/operations/facilitation-and-mediation-requests.yaml`

- `mgmt-team-management-b:34` | bss:event/consensus-facilitation/help-ended | - | same contract, Exposed row 2 | Decided: the fact is a decided row; only the name of Business Support's emitting operation is *Proposed* there, which is Business Support's side. |

## `ontologies/product-team/tools/operations/mandatory-change-planning.yaml`

- `mgmt-shared-operations-a:100` | pt:event/mandatory-change-planning/progress-reported (consumes) | 1 | `shared-services-management-to-project-management-mandatory-cross-team-changes-and-their-dates.md`, row "*Proposed.* The team's progress" | Proposed: the contract carries the fact in a *Proposed* row. |
- `mgmt-shared-operations-a:117` | pt:event/mandatory-change-planning/progress-reported (other side; home `ontologies/product-team/tools/operations/mandatory-change-planning.yaml`) | 1 | `shared-services-management-to-project-management-mandatory-cross-team-changes-and-their-dates.md`, row "*Proposed.* The team's progress" | Proposed on both sides: the fact is a *Proposed* row. Our side consumes it (mirrored). |

## `ontologies/product-team/tools/operations/member-selection-and-hiring.yaml`

- `bss-people-enablement:68` | bss:event/recruiting-partner-search/partner-recommendation-approved (emits, own file) | 1 | contract `recruiting-partner-sourcing-to-membership-hiring-fitting-partners`, Exposed "Fitting recruiting partners, with the sourcing advice" (part *Proposed*; "a Proposal id, pt4-041") | Proposed: the row that carries the fact is part Proposed |
- `bss-people-enablement:69` | bss:event/recruiting-partner-search/partner-recommendation-approved (consumes, other side: `ontologies/product-team/tools/operations/member-selection-and-hiring.yaml`) | 1 | same row | Other side: proposed for the same reason. Nothing else on the 18 other-side events misstates this side, and each is mirrored in this side's files |
- `mgmt-human-resources-b:27` | pt:event/member-selection-and-hiring/selected-hire-handed-over (consumes) | 1 | contracts/talent-acquisition-to-membership-hiring-procedures-and-hires.md, row "*Proposed.* The selected hire" | Proposed: the contract row that carries the fact is *Proposed* (which further facts is open). |
- `mgmt-team-management-b:66` | mgmt:event/new-hire-intake/hire-approved, hire-declined-on-condition, selected-person-withdrew | - | pre-check; `mgmt:catalog/contract/talent-acquisition-to-mgmt-membership-hiring-hire-outcomes` | Decided (no finding): taken from the pre-check; the contract was not re-read. |
- `tech-team-management:119` | bss:event/preliminary-candidate-screening/screened-candidates; bss:event/hiring-and-interviewing-training/training-delivered; bss:event/hiring-and-interviewing-training/current-materials (other side) | 1 | ontologies/technical/tools/operations/member-selection.yaml, `open_questions` 2; home files preliminary-candidate-screening.yaml and hiring-and-interviewing-training.yaml | Not mirrored: no Technical tool design consumes these three, because no decision names a Technical receiving operation. The home files do not misstate this side. Fix: open. |

## Rows on your team's assembled files (note the ones in your own domain in `notes/`; do not edit the assembled files)

- `pt-go-to-market-b:100` | ontologies/product-team/tools/permissions.yaml, `pt:permission/product-launch-coordination/record-launch-decision` | 3 | contracts/product-launch-coordination.md, P5, G6 (Go-to-Market 10) | The decision is the team's consensus, and it may go without an area. Description: "Record a person's go or no-go judgement on a launch once every area has confirmed readiness." -> "Record the team's consensus that a launch goes, waits, or goes without an area that is not ready; no AI agent may record it." |
- `pt-go-to-market-b:101` | permissions.yaml, `pt:permission/subscription-order-handling/record-subscription-order` | 3 | ops/subscription-order-handling.yaml, record-subscription-order ("It activates nothing"); contract G7 | Description: "Activate a customer's subscription from an agreed order, on the plan and price agreed; cannot set a price or a term." -> "Take an order on a signed contract confirmed in the register, as taken and not active; cannot set a price or a term." |
- `pt-go-to-market-b:102` | permissions.yaml, `pt:permission/opportunity-management/record-opportunity-outcome` | 3 | contracts/opportunity-management.md, G5 (Go-to-Market 2) | Description: "Record that a sales opportunity has ended as won or as lost." -> "Record that a sales opportunity has ended as won or as lost, or is closed on a blocked trade-screening result." |
- `pt-go-to-market-b:103` | permissions.yaml, `pt:permission/subscription-order-handling/record-subscription-end` | 3 | contracts/subscription-order-handling.md, G13 (pt5-063) | Description: "End a customer's subscription at off-boarding or product retirement." -> "End a customer's subscription at off-boarding or product retirement, or record the end central billing has already made." |
