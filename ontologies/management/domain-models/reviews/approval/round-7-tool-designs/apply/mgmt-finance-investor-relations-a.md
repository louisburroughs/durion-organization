# Round 7 apply worklist: mgmt-finance-investor-relations-a

Your own rows are in `../findings/mgmt-finance-investor-relations-a.md`: apply every one. Below are the rows other reviewers wrote on your tool designs (the other side of an event, another part of your own domain, and the flag review by Data Management & Security). A row reads `findings file:line`, then the row. Apply them as `CHANGES.md` says.

Your files:

- `ontologies/management/tools/operations/accounting-policy-maintenance.yaml`
- `ontologies/management/tools/operations/billing-operations.yaml`
- `ontologies/management/tools/operations/billing-provider-management.yaml`
- `ontologies/management/tools/operations/billing-service-configuration.yaml`
- `ontologies/management/tools/operations/calculated-allocation-confirmation.yaml`
- `ontologies/management/tools/operations/capital-allocation.yaml`
- `ontologies/management/tools/operations/cash-flow-and-treasury-management.yaml`
- `ontologies/management/tools/operations/central-revenue-collection.yaml`
- `ontologies/management/tools/operations/company-card-administration.yaml`
- `ontologies/management/tools/operations/credit-facility-management.yaml`
- `ontologies/management/tools/operations/due-diligence-support.yaml`
- `ontologies/management/tools/operations/employee-expense-reimbursement.yaml`
- `ontologies/management/tools/operations/finance-system-configuration.yaml`
- `ontologies/management/tools/operations/financial-fraud-controls.yaml`
- `ontologies/management/tools/operations/financial-fraud-investigation.yaml`
- `ontologies/management/tools/operations/financial-statement-preparation.yaml`
- `ontologies/management/tools/operations/financing-counsel-instruction.yaml`
- `ontologies/management/tools/operations/fixed-asset-accounting.yaml`
- `ontologies/management/tools/operations/funding-envelope-accounting.yaml`
- `ontologies/management/tools/operations/investor-feedback-handling.yaml`
- `ontologies/management/tools/operations/investor-pitching.yaml`
- `ontologies/management/tools/operations/investor-reporting.yaml`
- `ontologies/management/tools/operations/non-payment-service-stop.yaml`

## `ontologies/management/tools/operations/billing-operations.yaml`

- `flags-mgmt-a:18` | mgmt:operation/billing-operations/issue-invoice | 6 | `ontologies/management/domain-models/decisions-steward-survey.md`, Conflict 15 and Shared Operations 15; `contracts/billing-operations.md`, guarantee 7 | Open. `ai_agent: unattended` with no approval covers every fee that falls due. The decisions allow no person present only for a first fee the customer starts within the approved offering; beyond it a person confirms each outward effect when an AI agent works alone. The file's `open_note` states the rule but the value does not carry it. Whether the rule reaches a recurring fee the billing service raises by its own rules (mode deterministic) is not recorded, so no text is given. |
- `flags-mgmt-a:19` | mgmt:operation/billing-operations/record-payment-collection | 6 | Same sources | Open, for the same reason: `ai_agent: unattended` with no approval covers collecting every invoiced fee, a payment being the decision's own example of an outward effect. |
- `pt-go-to-market-a:27` | mgmt:event/billing-operations/billing-and-revenue-data-made-available (consumed in analytics-data-preparation) | 1 | contract mgmt revenue-collection-billing-operations-to-business-analytics-billing-and-revenue-data: "*Proposed:* Event: ... (draft name ...)" and "*Proposed:* Receiving capabilities" | Proposed: the contract marks the event id and the receiving capabilities *Proposed*. |
- `pt-go-to-market-a:88` | mgmt:event/billing-operations/billing-and-revenue-data-made-available (other side; home file management billing-operations.yaml) | 1 | contract mgmt revenue-collection-billing-operations-to-business-analytics-billing-and-revenue-data, "*Proposed:* Event" and "*Proposed:* Receiving capabilities" | Does not misstate Go-to-Market. Seen from the receiving side the event is proposed (see the same event above); analytics-data-preparation consumes it and commercial-results-reporting does not. |
- `pt-go-to-market-b:77` | pt:event/subscription-order-handling/billing-data | 1 | contracts/pricing-subscriptions-to-revenue-collection-billing-operations-billing-data.md, Exposed row "Billing data" | The row's PD cell is *Proposed*; what billing data holds is not defined (its OQ2) |

## `ontologies/management/tools/operations/billing-service-configuration.yaml`

- `tech-architecture-standards-a:49` | tech:event/billing-service-sourcing/standard-billing-service-sourced | 1 | `tech:catalog/contract/component-sourcing-build-or-buy-to-revenue-collection-billing-operations-standard-billing-service`, Exposed row 1 (parts *Proposed*: what else is handed back; the selection in Shared vendor selection; whether it waits for the signed contract; OQ 2) | Proposed in part: which service it is, is decided; what else is handed back and when are proposed, and the emitting operation is proposed. |

## `ontologies/management/tools/operations/due-diligence-support.yaml`

- `mgmt-strategy-governance-a:163` | mgmt:event/due-diligence-support/counterparty-financial-findings-handed-over and counterparty-answer-released (other side; home `ontologies/management/tools/operations/due-diligence-support.yaml`, mgmt-finance-investor-relations) | 2 | mgmt:catalog/contract/new-investor-relations-to-strategy-due-diligence-findings-and-answers; `ontologies/management/tools/operations/corporate-restructuring-and-transactions.yaml`, input "Counterparty diligence" of propose-corporate-transaction-plan | No Strategy & Governance tool design consumes either event, so our side does not mirror them. For the findings: add a consumed event in corporate-restructuring-and-transactions, operation propose-corporate-transaction-plan (Strategy & Governance 9: diligence is led from Strategy using Due diligence support). For the released answer: open, no text (no source names the operation that receives it). |

## `ontologies/management/tools/operations/finance-system-configuration.yaml`

- `mgmt-risk-compliance-a:111` | mgmt:event/controller-fraud-outside-investigation/records-to-preserve-named, as consumed in `ontologies/management/tools/operations/finance-system-configuration.yaml` (other side; home agent mgmt-finance-investor-relations) | 2 | `ontologies/management/knowledge-catalog/contracts/compliance-to-accounting-financial-reporting-records-to-preserve.md`, `status: retired`; controller-fraud contract, Outputs row "What to preserve" and G15 (fourth open register, R-01 and C-06) | Misstates this side: the event is emitted only to Records management & retention, on `compliance-to-records-management-retention-records-to-preserve`; the contract the consumes entry cites is retired. Fix: remove the consumes entry from finance-system-configuration.yaml (lines 332 to 336 and its fields). |

## `ontologies/management/tools/operations/investor-feedback-handling.yaml`

- `mgmt-strategy-governance-b:26` | mgmt:event/investor-feedback-handling/investor-feedback (consumes) | 1 | `mgmt:catalog/contract/existing-investor-relations-to-strategy-investor-feedback`, Exposed row "Investor feedback" (confirmation, attribution and the personal-data cell *Proposed*) | Proposed in part: the fact and the link are decided; whether it names an investor and the personal-data answer are Proposed. |

## Rows on your team's assembled files (note the ones in your own domain in `notes/`; do not edit the assembled files)

- `mgmt-team-management-b:46` | `mgmt:access/own-deadlock-handling` (access-capabilities.yaml, description) | 3 | access-capabilities.yaml, the bundle's permissions (hand-over-matter-to-board, record-board-answer, request-steps-already-taken); contract own-deadlock-handling, Outputs row "The referral" ("The matter and the steps already taken, never coaching content") | "Handing a matter the Management Team still cannot agree on to the board of directors, with each member's position and whose matter it is, and recording the board's answer." -> "Handing a matter the Management Team still cannot agree on to the board of directors, saying whose matter it is, and recording the board's answer; and asking Business Support for the steps already taken before a referral to the CEO or the CTO." ("each member's position" is in no term of the contract; the third permission was not described.) |
- `mgmt-team-management-b:60` | `mgmt:access/management-decision-record-keeping` (access-capabilities.yaml, description) | 3 | its permissions (read-team-decision, dispose-decision-record); contract, guarantee 1 (the consensus outcome is the entry; no separate recording act; conflict 8, A) | "Drafting the record of each decision the team reaches by consensus, having the members confirm it, reading it, and disposing of it under the retention schedule and any legal hold." -> "Reading the Management Team's decision record, and disposing of it under the retention schedule and any legal hold." |
- `mgmt-team-management-b:61` | `mgmt:access/team-decision-recording` (access-capabilities.yaml, label and description) | 3 | its permissions (record-received-decision, record-decision-correction, propose-decision-reopening); contract, guarantees 1 and 3 | Label "Recording the Management Team's own decisions" -> "Keeping the entries of the Management Team's decision record". Description "Recording a decision the Management Team reached, recording a correction to it, and proposing that a recorded decision be reopened." -> "Entering a binding decision received from outside the team, shown as received, correcting an entry that was wrongly recorded, and reopening a recorded decision once the team has agreed by consensus to reopen it." |
- `mgmt-team-management-b:70` | `mgmt:access/team-hiring-within-procedures` (access-capabilities.yaml, label and description `TODO`) | 3 | its permissions (request-partner-search, request-partner-engagement-help); contract, guarantee 6 | Label "TODO" -> "Asking for outside help with the Management Team's own hiring". Description "TODO" -> "Asking Business Support's Recruiting partner sourcing to find recruiting partners for a hiring need of the Management Team, or to help engage a partner the team has chosen; never with candidate data." Then `described: true`. |
- `mgmt-team-management-b:81` | `mgmt:access/team-risk-reporting` (access-capabilities.yaml, description) | 3 | its permissions (the sixth is record-risk-insight) | "...handing it over to Enterprise risk and reading it afterwards." -> "...handing it over to Enterprise risk, reading it afterwards, and taking in the risk insight Enterprise risk shares back." |
