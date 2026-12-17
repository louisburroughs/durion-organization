# Round 7 apply worklist: mgmt-shared-operations-a

Your own rows are in `../findings/mgmt-shared-operations-a.md`: apply every one. Below are the rows other reviewers wrote on your tool designs (the other side of an event, another part of your own domain, and the flag review by Data Management & Security). A row reads `findings file:line`, then the row. Apply them as `CHANGES.md` says.

Your files:

- `ontologies/management/tools/operations/ai-agent-standards-approval.yaml`
- `ontologies/management/tools/operations/backup-and-recovery-requirements-approval.yaml`
- `ontologies/management/tools/operations/break-glass-access-custody.yaml`
- `ontologies/management/tools/operations/certification-and-external-audits.yaml`
- `ontologies/management/tools/operations/company-software-administration.yaml`
- `ontologies/management/tools/operations/corporate-purchasing.yaml`
- `ontologies/management/tools/operations/corporate-vendor-management.yaml`
- `ontologies/management/tools/operations/device-provisioning-and-lifecycle.yaml`
- `ontologies/management/tools/operations/equipment-disposal.yaml`
- `ontologies/management/tools/operations/joiner-and-leaver-setup.yaml`
- `ontologies/management/tools/operations/mandatory-cross-team-change-coordination.yaml`
- `ontologies/management/tools/operations/product-ontology-guideline-approval.yaml`
- `ontologies/management/tools/operations/regulatory-requirements-translation.yaml`
- `ontologies/management/tools/operations/renewal-and-licence-tracking.yaml`

## `ontologies/management/tools/operations/ai-agent-standards-approval.yaml`

- `tech-architecture-standards-a:31` | tech:event/ai-agent-standards-proposal/ai-agent-requirements-proposed | 1 | Cross-domain contract, Exposed row "Proposed AI agent requirements" (part *Proposed*: what they hold, OQ 2) | Proposed in part: the fact and when it is available are decided; what the requirements hold is proposed, and the emitting operation is proposed. |

## `ontologies/management/tools/operations/backup-and-recovery-requirements-approval.yaml`

- `tech-architecture-standards-a:43` | tech:event/backup-and-recovery-requirements-proposal/backup-and-recovery-requirements-proposed | 1 | Cross-domain contract, Exposed row "Proposed backup and recovery requirements" (part *Proposed*: what they hold, OQ 2) | Proposed in part: the fact and when it is available are decided; what the requirements hold is proposed, and the emitting operation is proposed. |

## `ontologies/management/tools/operations/break-glass-access-custody.yaml`

- `tech-team-management:75` | tech:event/responsibility-cover-planning/emergency-access-requested | 1 | same mgmt contract, "*Proposed:* Event (*Proposal*, tech-team-management; mgmt5-071)" | Proposed: the event id is a Proposal in the contract. |

## `ontologies/management/tools/operations/corporate-purchasing.yaml`

- `mgmt-finance-investor-relations-b:132` | mgmt:event/corporate-purchasing/purchase-passed-for-payment (consumed in supplier-invoice-processing) | 1 | procurement-to-payables-purchases-for-payment.md, first table, row "The purchase for payment" | Proposed in part: the row carries "*Proposed:* Open: what else it must carry". That the purchase for payment crosses, with the clearance of the checks, is decided (Finance & Investor Relations 18). |

## `ontologies/management/tools/operations/mandatory-cross-team-change-coordination.yaml`

- `pt-management-a:63` | pt:event/mandatory-change-planning/progress-reported | 1 | `ontologies/management/knowledge-catalog/contracts/shared-services-management-to-project-management-mandatory-cross-team-changes-and-their-dates.md`, Required, row "The team's progress" (*Proposed*) | Proposed: the row is *Proposed* (what progress consists of and when it is reported are open). |

## Rows on your team's assembled files (note the ones in your own domain in `notes/`; do not edit the assembled files)

- `mgmt-team-management-b:46` | `mgmt:access/own-deadlock-handling` (access-capabilities.yaml, description) | 3 | access-capabilities.yaml, the bundle's permissions (hand-over-matter-to-board, record-board-answer, request-steps-already-taken); contract own-deadlock-handling, Outputs row "The referral" ("The matter and the steps already taken, never coaching content") | "Handing a matter the Management Team still cannot agree on to the board of directors, with each member's position and whose matter it is, and recording the board's answer." -> "Handing a matter the Management Team still cannot agree on to the board of directors, saying whose matter it is, and recording the board's answer; and asking Business Support for the steps already taken before a referral to the CEO or the CTO." ("each member's position" is in no term of the contract; the third permission was not described.) |
- `mgmt-team-management-b:60` | `mgmt:access/management-decision-record-keeping` (access-capabilities.yaml, description) | 3 | its permissions (read-team-decision, dispose-decision-record); contract, guarantee 1 (the consensus outcome is the entry; no separate recording act; conflict 8, A) | "Drafting the record of each decision the team reaches by consensus, having the members confirm it, reading it, and disposing of it under the retention schedule and any legal hold." -> "Reading the Management Team's decision record, and disposing of it under the retention schedule and any legal hold." |
- `mgmt-team-management-b:61` | `mgmt:access/team-decision-recording` (access-capabilities.yaml, label and description) | 3 | its permissions (record-received-decision, record-decision-correction, propose-decision-reopening); contract, guarantees 1 and 3 | Label "Recording the Management Team's own decisions" -> "Keeping the entries of the Management Team's decision record". Description "Recording a decision the Management Team reached, recording a correction to it, and proposing that a recorded decision be reopened." -> "Entering a binding decision received from outside the team, shown as received, correcting an entry that was wrongly recorded, and reopening a recorded decision once the team has agreed by consensus to reopen it." |
- `mgmt-team-management-b:70` | `mgmt:access/team-hiring-within-procedures` (access-capabilities.yaml, label and description `TODO`) | 3 | its permissions (request-partner-search, request-partner-engagement-help); contract, guarantee 6 | Label "TODO" -> "Asking for outside help with the Management Team's own hiring". Description "TODO" -> "Asking Business Support's Recruiting partner sourcing to find recruiting partners for a hiring need of the Management Team, or to help engage a partner the team has chosen; never with candidate data." Then `described: true`. |
- `mgmt-team-management-b:81` | `mgmt:access/team-risk-reporting` (access-capabilities.yaml, description) | 3 | its permissions (the sixth is record-risk-insight) | "...handing it over to Enterprise risk and reading it afterwards." -> "...handing it over to Enterprise risk, reading it afterwards, and taking in the risk insight Enterprise risk shares back." |
