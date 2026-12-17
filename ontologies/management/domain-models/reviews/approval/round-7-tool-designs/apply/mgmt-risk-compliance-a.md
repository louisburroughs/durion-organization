# Round 7 apply worklist: mgmt-risk-compliance-a

Your own rows are in `../findings/mgmt-risk-compliance-a.md`: apply every one. Below are the rows other reviewers wrote on your tool designs (the other side of an event, another part of your own domain, and the flag review by Data Management & Security). A row reads `findings file:line`, then the row. Apply them as `CHANGES.md` says.

Your files:

- `ontologies/management/tools/operations/continuity-plan-exercising.yaml`
- `ontologies/management/tools/operations/control-remediation-follow-up.yaml`
- `ontologies/management/tools/operations/control-testing.yaml`
- `ontologies/management/tools/operations/controller-fraud-outside-investigation.yaml`
- `ontologies/management/tools/operations/corporate-continuity-planning.yaml`
- `ontologies/management/tools/operations/defence-direction.yaml`
- `ontologies/management/tools/operations/dispute-settlement-and-resolution.yaml`
- `ontologies/management/tools/operations/emergency-declaration-and-coordination.yaml`
- `ontologies/management/tools/operations/enterprise-risk-register.yaml`
- `ontologies/management/tools/operations/escalated-chargeback-takeover.yaml`
- `ontologies/management/tools/operations/fraud-prevention-strategy.yaml`
- `ontologies/management/tools/operations/government-inquiry-response.yaml`
- `ontologies/management/tools/operations/health-and-safety-obligation-tracking.yaml`
- `ontologies/management/tools/operations/insurance-programme-management.yaml`

## `ontologies/management/tools/operations/control-testing.yaml`

- `flags-mgmt-a:11` | mgmt:operation/control-testing/propose-control-test-result | 5 | `ontologies/management/knowledge-catalog/contracts/control-testing.md`, Inputs, "Evidence of the control's working" (cell "no": named control-test evidence stays inside Human Resources and only what identifies no person reaches Compliance; steward survey Risk & Compliance 7) | Input "Evidence of the control's working": `personal_data: true` -> `personal_data: false`; note "Flagged until it is decided what evidence may hold." -> "Not personal data: only what identifies no person reaches Compliance (steward survey Risk & Compliance 7)." |

## `ontologies/management/tools/operations/emergency-declaration-and-coordination.yaml`

- `bss-data-management-security-b:52` | bss:event/security-incident-escalation/emergency-referral | 1 | `ontologies/management/knowledge-catalog/contracts/enterprise-risk-to-security-operations-incident-response-emergency-declaration-and-coordination.md`, Required row "The emergency referral" (Personal data: *Proposed:* Open) | The fact is a decided row; only `personal_data: true` rests on a proposed cell. Proposed for that part alone. |
- `bss-team-management-a:36` | bss:event/escalation-to-management-team/emergency-referred | 1 | `consensus-decisions-escalation-to-enterprise-risk-emergency-referral.md`, Exposed row "The emergency referral" (*Proposed:* Event ..., a Proposal) | The event id is marked *Proposed* in the contract between domains. |
- `pt-management-a:62` | pt:event/emergency-referral-and-response/emergency-referred | 1 | `ontologies/management/knowledge-catalog/contracts/enterprise-risk-to-pt-consensus-decisions-escalation-emergency-declaration-and-coordination.md`, Required, row "The emergency referral" (personal data *Proposed*: Open) | Proposed: whether the referral carries personal data is open (the event is flagged true until decided). |
- `tech-team-management:34` | tech:event/emergency-referral-and-response/emergency-referral | 1 | mgmt contracts/enterprise-risk-to-tech-consensus-decisions-escalation-emergency-declaration-and-coordination.md, row "The emergency referral" (personal data *Proposed:* Open) | Proposed: the event is flagged as personal data "until decided", and that column is *Proposed*. |
- `tech-team-management:120` | tech:event/emergency-referral-and-response/emergency-referral (other side, emergency-declaration-and-coordination.yaml) | 2 | contracts/emergency-referral-and-response.md, open question 1 (what kind of matter the Technical Team can refer is open) | The home file's fact says "An emergency referral from the Technical Team, for an incident in its own tooling". No decision limits the referral to an incident in the team's own tooling. Fix: "An emergency referral from the Technical Team, for an incident in its own tooling" -> "An emergency referral from the Technical Team" (for `mgmt-risk-compliance`). |

## `ontologies/management/tools/operations/enterprise-risk-register.yaml`

- `bss-team-management-b:41` | bss:event/team-risk-reporting/team-risk-report-approved | 1 | `ontologies/management/knowledge-catalog/contracts/enterprise-risk-to-bss-project-management-team-risk-report.md`, Required row "The team risk report" ("*Proposed:* the event id is Business Support's to name"), Proposals, open question 1 ("pending a decision") | Proposed: the fact is a decided row, but the event id is marked *Proposed* there. Both sides' tool designs already use the same id. |
- `mgmt-finance-investor-relations-a:44` | mgmt:event/cash-flow-and-treasury-management/financial-exposure-reported | 1 | `mgmt:catalog/contract/capital-planning-to-enterprise-risk-financial-exposure`, Exposed rows "A funding gap" and "A commitment" | Proposed: what each contains, and when it is reported other than a shortfall above the risk appetite, are marked *Proposed* (that contract's open question 1; `mgmt.undecided.financial-exposure-content-not-defined`). |
- `mgmt-finance-investor-relations-a:90` | mgmt:event/financial-fraud-investigation/fraud-loss-and-risk-entry-reported | 1 | `mgmt:catalog/contract/accounting-financial-reporting-to-enterprise-risk-fraud-loss-and-risk-entry`, Exposed rows "The loss" and "The risk entry" | Proposed in part: what the risk entry holds, and the area of the loss, are marked *Proposed*. Decided: only the loss and the risk entry cross (Q-026). |
- `pt-product-development-b:49` | pt:event/production-ai-agent-oversight/ai-agent-risk-reported | 1 | sre-to-enterprise-risk-risk-from-own-ai-agents.md, Exposed, row "The report of the agent's risk" | Proposed in part: the row's content and timing are *Proposed* (open question 1). That the report goes once the Site reliability engineer approves is decided. |
- `tech-architecture-standards-a:111` | tech:event/technical-risk-reporting/technical-risk-reported (in `ontologies/management/tools/operations/enterprise-risk-register.yaml`) | 2 | `tech:catalog/contract/architecture-decision-practice-adrs-to-enterprise-risk-technical-risk`, Exposed row 1; emitting file `technical-risk-reporting.yaml` | fact: "The Technical Team's technical risk, reported" -> "The technical risk, reported" (the contract's and the emitting side's name). For `mgmt-risk-compliance`. |
- `tech-team-management:90` | tech:event/team-risk-reporting/team-risk-report-approved | 1 | mgmt contracts/enterprise-risk-to-tech-project-management-team-risk-report.md, "(*Proposed:* event id: see Proposals)" | Proposed: the event id is a Proposal in the contract. |

## `ontologies/management/tools/operations/government-inquiry-response.yaml`

- `mgmt-finance-investor-relations-b:133` | mgmt:event/tax-assessment-handling/need-for-a-legal-hold | 1 | tax-statutory-filings-to-compliance-the-need-for-a-legal-hold.md, first table, row "The need for a legal hold" | Proposed in part: the row carries "*Proposed:* Open: what the need must state" and its personal-data cell is *Proposed*. That the need goes to Compliance once the Financial controller has approved it is decided. |

## `ontologies/management/tools/operations/insurance-programme-management.yaml`

- `mgmt-finance-investor-relations-a:90` | mgmt:event/financial-fraud-investigation/fraud-loss-and-risk-entry-reported | 1 | `mgmt:catalog/contract/accounting-financial-reporting-to-enterprise-risk-fraud-loss-and-risk-entry`, Exposed rows "The loss" and "The risk entry" | Proposed in part: what the risk entry holds, and the area of the loss, are marked *Proposed*. Decided: only the loss and the risk entry cross (Q-026). |

## Rows on your team's assembled files (note the ones in your own domain in `notes/`; do not edit the assembled files)

- `mgmt-team-management-b:46` | `mgmt:access/own-deadlock-handling` (access-capabilities.yaml, description) | 3 | access-capabilities.yaml, the bundle's permissions (hand-over-matter-to-board, record-board-answer, request-steps-already-taken); contract own-deadlock-handling, Outputs row "The referral" ("The matter and the steps already taken, never coaching content") | "Handing a matter the Management Team still cannot agree on to the board of directors, with each member's position and whose matter it is, and recording the board's answer." -> "Handing a matter the Management Team still cannot agree on to the board of directors, saying whose matter it is, and recording the board's answer; and asking Business Support for the steps already taken before a referral to the CEO or the CTO." ("each member's position" is in no term of the contract; the third permission was not described.) |
- `mgmt-team-management-b:60` | `mgmt:access/management-decision-record-keeping` (access-capabilities.yaml, description) | 3 | its permissions (read-team-decision, dispose-decision-record); contract, guarantee 1 (the consensus outcome is the entry; no separate recording act; conflict 8, A) | "Drafting the record of each decision the team reaches by consensus, having the members confirm it, reading it, and disposing of it under the retention schedule and any legal hold." -> "Reading the Management Team's decision record, and disposing of it under the retention schedule and any legal hold." |
- `mgmt-team-management-b:61` | `mgmt:access/team-decision-recording` (access-capabilities.yaml, label and description) | 3 | its permissions (record-received-decision, record-decision-correction, propose-decision-reopening); contract, guarantees 1 and 3 | Label "Recording the Management Team's own decisions" -> "Keeping the entries of the Management Team's decision record". Description "Recording a decision the Management Team reached, recording a correction to it, and proposing that a recorded decision be reopened." -> "Entering a binding decision received from outside the team, shown as received, correcting an entry that was wrongly recorded, and reopening a recorded decision once the team has agreed by consensus to reopen it." |
- `mgmt-team-management-b:70` | `mgmt:access/team-hiring-within-procedures` (access-capabilities.yaml, label and description `TODO`) | 3 | its permissions (request-partner-search, request-partner-engagement-help); contract, guarantee 6 | Label "TODO" -> "Asking for outside help with the Management Team's own hiring". Description "TODO" -> "Asking Business Support's Recruiting partner sourcing to find recruiting partners for a hiring need of the Management Team, or to help engage a partner the team has chosen; never with candidate data." Then `described: true`. |
- `mgmt-team-management-b:81` | `mgmt:access/team-risk-reporting` (access-capabilities.yaml, description) | 3 | its permissions (the sixth is record-risk-insight) | "...handing it over to Enterprise risk and reading it afterwards." -> "...handing it over to Enterprise risk, reading it afterwards, and taking in the risk insight Enterprise risk shares back." |
