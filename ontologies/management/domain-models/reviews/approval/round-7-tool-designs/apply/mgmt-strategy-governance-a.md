# Round 7 apply worklist: mgmt-strategy-governance-a

Your own rows are in `../findings/mgmt-strategy-governance-a.md`: apply every one. Below are the rows other reviewers wrote on your tool designs (the other side of an event, another part of your own domain, and the flag review by Data Management & Security). A row reads `findings file:line`, then the row. Apply them as `CHANGES.md` says.

Your files:

- `ontologies/management/tools/operations/above-limit-contract-signature.yaml`
- `ontologies/management/tools/operations/above-limit-price-decision.yaml`
- `ontologies/management/tools/operations/above-limit-purchase-decision.yaml`
- `ontologies/management/tools/operations/board-membership-changes.yaml`
- `ontologies/management/tools/operations/board-reporting.yaml`
- `ontologies/management/tools/operations/brand-usage-rules.yaml`
- `ontologies/management/tools/operations/business-model-development.yaml`
- `ontologies/management/tools/operations/code-of-conduct-stewardship.yaml`
- `ontologies/management/tools/operations/company-benchmarking.yaml`
- `ontologies/management/tools/operations/conflict-of-interest-rule-setting.yaml`
- `ontologies/management/tools/operations/corporate-bonus-rule-setting.yaml`
- `ontologies/management/tools/operations/corporate-brand-stewardship.yaml`
- `ontologies/management/tools/operations/corporate-communications.yaml`
- `ontologies/management/tools/operations/corporate-performance-measurement.yaml`
- `ontologies/management/tools/operations/corporate-records-keeping.yaml`
- `ontologies/management/tools/operations/corporate-restructuring-and-transactions.yaml`
- `ontologies/management/tools/operations/delegated-limit-setting.yaml`
- `ontologies/management/tools/operations/disclosure-policy.yaml`
- `ontologies/management/tools/operations/emergency-communications-coordination.yaml`
- `ontologies/management/tools/operations/escalated-deadlock-resolution.yaml`
- `ontologies/management/tools/operations/executive-decision-list.yaml`
- `ontologies/management/tools/operations/industry-and-analyst-relations.yaml`
- `ontologies/management/tools/operations/internal-capability-assessment.yaml`
- `ontologies/management/tools/operations/internal-corporate-announcements.yaml`

## `ontologies/management/tools/operations/above-limit-contract-signature.yaml`

- `bss-legal:145` | bss:event/signature-routing/contract-above-delegated-limit | 1 | contract between domains (contracts above delegated limits), Exposed, row 1 (*Proposed*) | Proposed: the contract marks "The contract for signature" *Proposed* |
- `bss-legal:168` | bss:event/signature-routing/contract-above-delegated-limit | management/tools/operations/above-limit-contract-signature.yaml | Proposed on both sides: the contract between domains marks the fact *Proposed* (Exposed, row 1) |
- `flags-mgmt-a:10` | mgmt:operation/above-limit-contract-signature/decline-signature | 5 | `ontologies/management/knowledge-catalog/contracts/above-limit-contract-signature.md`, Outputs, "The record of the signature decision" (cell "yes: who signed"; the row is *Proposed*); the same file's `approve-signature` and `read-signature-decision` mark the same fact `true` | Output "The record of the signature decision": `personal_data: false` -> `personal_data: true`. One record, one marking; the row being *Proposed*, the mark stays a proposal with it. |

## `ontologies/management/tools/operations/board-reporting.yaml`

- `flags-mgmt-a:12` | mgmt:operation/board-reporting/read-board-decision | 5 | `ontologies/management/knowledge-catalog/contracts/board-reporting.md`, Inputs, "A matter for the board's approval" (cell "yes for a matter about a person ... held in Governance"); Outputs, "The board's oversight and approvals, brought back" (cell "depends on the matter"); the operation's own note says a matter about a person is personal data | Input "A matter for the board's approval" and output "The board's oversight and approvals, brought back" (to `open`): `personal_data: false` -> `personal_data: true`. A fact that may be about a person is marked, as the other files do ("flagged because a customer may be a person"). |
- `flags-mgmt-a:13` | mgmt:operation/board-reporting/propose-board-pack | 5 | Same contract, Inputs, "A matter for the board's approval"; Outputs, "The board pack" (cell "depends on the matters"). The operation already marks its input "A team's matter the Management Team could not agree" `true`, and that input goes into the pack | Input "A matter for the board's approval" and output "The assembled board pack, for approval": `personal_data: false` -> `personal_data: true`. |
- `flags-mgmt-a:14` | mgmt:operation/board-reporting/approve-board-pack | 5 | Same contract, Outputs, "The board pack" (cell "depends on the matters") | Input "The assembled board pack, for approval": `personal_data: false` -> `personal_data: true`. |
- `flags-mgmt-a:15` | mgmt:operation/board-reporting/issue-board-pack | 5 | Same contract, Outputs, "The board pack" (cell "depends on the matters; none in the capital allocation journey") | Output "The board pack": `personal_data: false` -> `personal_data: true`. |
- `flags-mgmt-a:16` | mgmt:operation/board-reporting/record-board-decision | 5 | Same contract, Outputs, "The board's oversight and approvals, brought back" and "The board's decisions, for the corporate record" (cells "depends on the matter"); `ontologies/management/tools/operations/corporate-records-keeping.yaml`, `propose-record-entry`, marks the same fact `true` as its input; the operation's own note on "What the board decided on the matter" | Input "What the board decided on the matter", output "The board's oversight and approvals, brought back" (to `open` only) and output "The board's decisions, for the corporate record": `personal_data: false` -> `personal_data: true`. The three outputs to Team budget, Capital planning and Procurement stay `false` (contract cell: "no for these"). |
- `mgmt-risk-compliance-b:68` | mgmt:event/risk-appetite-reporting/risk-appetite-reporting | 1 | `enterprise-risk-to-governance-risk-appetite-reporting.md`, Exposed, row "The risk appetite reporting" | Proposed in part: what the report contains and how it is measured, and its availability for the periodic report, are *Proposed*. Decided part: a position above appetite is reported at once, once the Enterprise risk officer has approved the report |

## `ontologies/management/tools/operations/escalated-deadlock-resolution.yaml`

- `pt-management-a:81` | pt:event/deadlock-escalation/issue-escalated (other side: `ontologies/management/tools/operations/escalated-deadlock-resolution.yaml`) | 2 | `ontologies/product-team/knowledge-catalog/contracts/consensus-decisions-escalation-to-governance-escalations.md`, Exposed, row "The escalated issue" (P-35's six items, The Board, 11 December 2026) | The Management file's fact understates what my side sends. `That a Product Team has an issue it cannot resolve by consensus, what the issue is and which steps have been taken` -> `That a Product Team has an issue it cannot resolve by consensus, set out in P-35's six items`. Needs agreement from `mgmt-strategy-governance`. |
- `tech-team-management:38` | tech:event/escalation-to-management/matter-escalated | 1 | contracts/consensus-decisions-escalation-to-governance-escalated-matters.md, events row "Out" (*Proposed*) | Proposed: the event id is *Proposed* in the contract. The operation hand-over-escalation is decided. |
- `tech-team-management:39` | tech:event/escalation-to-management/escalation-withdrawn | 1 | same contract, events row "Out" (*Proposed*, candidate wording) | Proposed: the event id is candidate wording. The operation withdraw-escalation is decided (tech5-038). |

## Rows on your team's assembled files (note the ones in your own domain in `notes/`; do not edit the assembled files)

- `mgmt-team-management-b:46` | `mgmt:access/own-deadlock-handling` (access-capabilities.yaml, description) | 3 | access-capabilities.yaml, the bundle's permissions (hand-over-matter-to-board, record-board-answer, request-steps-already-taken); contract own-deadlock-handling, Outputs row "The referral" ("The matter and the steps already taken, never coaching content") | "Handing a matter the Management Team still cannot agree on to the board of directors, with each member's position and whose matter it is, and recording the board's answer." -> "Handing a matter the Management Team still cannot agree on to the board of directors, saying whose matter it is, and recording the board's answer; and asking Business Support for the steps already taken before a referral to the CEO or the CTO." ("each member's position" is in no term of the contract; the third permission was not described.) |
- `mgmt-team-management-b:60` | `mgmt:access/management-decision-record-keeping` (access-capabilities.yaml, description) | 3 | its permissions (read-team-decision, dispose-decision-record); contract, guarantee 1 (the consensus outcome is the entry; no separate recording act; conflict 8, A) | "Drafting the record of each decision the team reaches by consensus, having the members confirm it, reading it, and disposing of it under the retention schedule and any legal hold." -> "Reading the Management Team's decision record, and disposing of it under the retention schedule and any legal hold." |
- `mgmt-team-management-b:61` | `mgmt:access/team-decision-recording` (access-capabilities.yaml, label and description) | 3 | its permissions (record-received-decision, record-decision-correction, propose-decision-reopening); contract, guarantees 1 and 3 | Label "Recording the Management Team's own decisions" -> "Keeping the entries of the Management Team's decision record". Description "Recording a decision the Management Team reached, recording a correction to it, and proposing that a recorded decision be reopened." -> "Entering a binding decision received from outside the team, shown as received, correcting an entry that was wrongly recorded, and reopening a recorded decision once the team has agreed by consensus to reopen it." |
- `mgmt-team-management-b:70` | `mgmt:access/team-hiring-within-procedures` (access-capabilities.yaml, label and description `TODO`) | 3 | its permissions (request-partner-search, request-partner-engagement-help); contract, guarantee 6 | Label "TODO" -> "Asking for outside help with the Management Team's own hiring". Description "TODO" -> "Asking Business Support's Recruiting partner sourcing to find recruiting partners for a hiring need of the Management Team, or to help engage a partner the team has chosen; never with candidate data." Then `described: true`. |
- `mgmt-team-management-b:81` | `mgmt:access/team-risk-reporting` (access-capabilities.yaml, description) | 3 | its permissions (the sixth is record-risk-insight) | "...handing it over to Enterprise risk and reading it afterwards." -> "...handing it over to Enterprise risk, reading it afterwards, and taking in the risk insight Enterprise risk shares back." |
