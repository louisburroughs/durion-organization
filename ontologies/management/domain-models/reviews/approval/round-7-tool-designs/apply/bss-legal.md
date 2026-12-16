# Round 7 apply worklist: bss-legal

Your own rows are in `../findings/bss-legal.md`: apply every one. Below are the rows other reviewers wrote on your tool designs (the other side of an event, another part of your own domain, and the flag review by Data Management & Security). A row reads `findings file:line`, then the row. Apply them as `CHANGES.md` says.

Your files:

- `ontologies/business-support/tools/operations/compliant-path-design.yaml`
- `ontologies/business-support/tools/operations/contract-drafting.yaml`
- `ontologies/business-support/tools/operations/contract-ending-and-transfer-support.yaml`
- `ontologies/business-support/tools/operations/contract-negotiation-support.yaml`
- `ontologies/business-support/tools/operations/contract-obligation-advice.yaml`
- `ontologies/business-support/tools/operations/contract-template-maintenance.yaml`
- `ontologies/business-support/tools/operations/delegated-contract-signing.yaml`
- `ontologies/business-support/tools/operations/dispute-case-support.yaml`
- `ontologies/business-support/tools/operations/ip-assignment-preparation.yaml`
- `ontologies/business-support/tools/operations/ip-recording.yaml`
- `ontologies/business-support/tools/operations/ip-registration-preparation.yaml`
- `ontologies/business-support/tools/operations/legal-awareness-training.yaml`
- `ontologies/business-support/tools/operations/legal-constraint-explanation.yaml`
- `ontologies/business-support/tools/operations/legal-hold-requests.yaml`
- `ontologies/business-support/tools/operations/legal-obligation-tracking.yaml`
- `ontologies/business-support/tools/operations/licence-clearance-recording.yaml`
- `ontologies/business-support/tools/operations/off-boarding-process-development.yaml`
- `ontologies/business-support/tools/operations/open-source-licence-advice.yaml`
- `ontologies/business-support/tools/operations/outside-counsel-engagement.yaml`
- `ontologies/business-support/tools/operations/signature-routing.yaml`
- `ontologies/business-support/tools/operations/trade-compliance-advice.yaml`

## `ontologies/business-support/tools/operations/contract-drafting.yaml`

- `bss-procurement-advisory:31` | bss:event/purchase-requirements-definition/vendor-contract-facts (emits) | 1 | contracts/sourcing-purchasing-to-contract-support-vendor-contracts.md, Exposed row 1 (personal-data and timing columns *Proposed*), OQ 2 | Proposed: when the facts pass, and whether directly or only through the team, is open. |
- `mgmt-shared-operations-b:51` | bss:event/contract-drafting/shared-vendor-contract-draft (consumes) | 3 | operations file, events and open_questions item 4 | The event names `record-shared-vendor-contract` as its operation, but open_questions says the draft "is not an operation here" and that operation has no input "The approved draft contract". Open: no text given. |
- `pt-go-to-market-b:35` | pt:event/opportunity-management/contract-request-and-deal-facts | 1 | ontologies/business-support/knowledge-catalog/contracts/contract-support-to-sales-customer-contracts-contract-drafts-for-deals.md, Required row "The contract request and the deal facts" | The row's PD cell reads "Open, as above"; whether the deal facts are personal data is open. The cell carries no *Proposed* mark in the Business Support file: a point for `bss-legal`, not changed here |
- `tech-experimentation-innovation:100` | tech:event/research-partnership-coordination/research-agreement-requested | 1 | `knowledge-catalog/contracts/technology-research-experiments-to-contract-support-research-agreement.md`, line under Exposed: "*Proposed.* Event: ... (*Proposed* id; no source names it)" | Proposed: the event id is *Proposed*, and part of the Exposed row (what each side would bring, data, publication) is *Proposed*. The same holds for the consuming entry in `ontologies/business-support/tools/operations/contract-drafting.yaml` (other side), which says so itself |

## `ontologies/business-support/tools/operations/contract-obligation-advice.yaml`

- `tech-experimentation-innovation:79` | tech:event/practical-experimentation/unclear-licence-terms-referred | 1 | `knowledge-catalog/contracts/technology-research-experiments-to-contract-support-unclear-licence-terms.md`, line under Exposed: "*Proposed.* Event: ... (*Proposed* id; no source names it)" | Proposed: the event id is *Proposed*. Decided part: the fact, the row and the receiver (Exposed row; Q-118; C-10; R-52; tech4-046; bss5-042). The same holds for the consuming entry in `ontologies/business-support/tools/operations/contract-obligation-advice.yaml` (other side) |

## `ontologies/business-support/tools/operations/delegated-contract-signing.yaml`

- `flags-bss-a:10` | bss:operation/delegated-contract-signing/read-signing-record | 5 | `ontologies/business-support/knowledge-catalog/contracts/delegated-contract-signing.md`, Outputs, row "The record of the signing": Personal data "yes: who signed" (a decided row; bss2-027). `ontologies/business-support/tools/operations/delegated-contract-signing.yaml`, the operation's input "The record of the signing" | The input is the same record the operation returns, which is marked personal data. Input fact "The record of the signing": `personal_data: false` -> `personal_data: true` |

## `ontologies/business-support/tools/operations/ip-assignment-preparation.yaml`

- `mgmt-strategy-governance-b:35` | bss:event/ip-assignment-preparation/prepared-ip-assignment-for-approval (consumes) | 1 | `bss:catalog/contract/intellectual-property-support-to-product-portfolio-management-ip-assignments-for-approval`, events table row 1 (*Proposed*) | Proposed: the contract between domains marks the event row Proposed. |

## `ontologies/business-support/tools/operations/ip-recording.yaml`

- `flags-bss-b:13` | bss:operation/ip-recording/record-ip-asset | 5 | `ontologies/business-support/knowledge-catalog/contracts/ip-recording.md`, Inputs, "The asset's origin": "Open: yes if it names a person who created the asset (entry, open question 6)" | Input "The asset's origin": `personal_data: false` -> `personal_data: true`. The output "The IP record entry" has a bare "Open" cell: open, no text |
- `flags-bss-b:14` | bss:operation/ip-recording/check-ip-asset-origin | 5 | Same contract row as above | Input "The asset's origin": `personal_data: false` -> `personal_data: true` |

## `ontologies/business-support/tools/operations/ip-registration-preparation.yaml`

- `flags-bss-b:15` | bss:operation/ip-registration-preparation/hand-over-ip-registration-instruction | 5 | `ontologies/business-support/knowledge-catalog/contracts/ip-registration-preparation.md`, Inputs, "The IP record entry for the asset": "Open: yes if the origin names a person" | Input "The IP record entry for the asset": `personal_data: false` -> `personal_data: true` |
- `mgmt-strategy-governance-b:36` | bss:event/ip-registration-preparation/prepared-ip-registration-for-approval (consumes) | 1 | same bss contract, events table row 2 (*Proposed*) | Proposed: the contract between domains marks the event row Proposed. |

## `ontologies/business-support/tools/operations/legal-awareness-training.yaml`

- `bss-marketing-analytics-enablement:75` | mgmt:event/obligations-register-publication/register-version-published (consumed by marketing-compliance-guidance) | 1 | `ontologies/management/knowledge-catalog/contracts/compliance-to-regulatory-compliance-advisory-legal-obligations.md`, Exposed row "*Proposed.* That a new version has been published"; the paragraph after Permitted interactions (Marketing methods & training is a reader, "not parties to this link") | Proposed: the contract carries the fact in a *Proposed* row, and which contract the event cites is not confirmed (third open register, mgmt3-054, option A or B) |
- `mgmt-risk-compliance-b:67` | mgmt:event/obligations-register-publication/register-version-published | 1 | `compliance-to-regulatory-compliance-advisory-legal-obligations.md`, Exposed, row "*Proposed.* That a new version has been published" | Proposed: the row that carries the fact is *Proposed* (the form of the notice is open, open question 2) |

## `ontologies/business-support/tools/operations/legal-hold-requests.yaml`

- `flags-bss-b:12` | bss:operation/legal-hold-requests/request-hold-lifting | 5 | `ontologies/business-support/knowledge-catalog/contracts/legal-hold-requests.md`, Outputs, "The record of requests made": "Open: yes where a request names people"; the same fact is `personal_data: true` in `approve-hold-request` and `list-hold-requests` of the same file | Output "The record of requests made": `personal_data: false` -> `personal_data: true` |

## `ontologies/business-support/tools/operations/off-boarding-process-development.yaml`

- `flags-bss-b:16` | bss:operation/off-boarding-process-development/record-off-boarding-feedback | 5 | `ontologies/business-support/knowledge-catalog/contracts/off-boarding-process-development.md`, Inputs, "Feedback from teams that carried the process out": "Open: yes where the feedback names a customer or a person"; the two other "Open: yes where" inputs of the same contract are `true` in `propose-off-boarding-process` | Input "Feedback from teams that carried the process out": `personal_data: false` -> `personal_data: true` |

## `ontologies/business-support/tools/operations/signature-routing.yaml`

- `mgmt-strategy-governance-a:22` | bss:event/signature-routing/contract-above-delegated-limit (consumes) | 1 | bss contract contract-support-to-governance-contracts-above-delegated-limits, Exposed row "The contract for signature" (*Proposed*) | Proposed: the contract between domains carries the fact in a Proposed row. |

## Rows on your team's assembled files (note the ones in your own domain in `notes/`; do not edit the assembled files)

- `bss-marketing-analytics-enablement:102` | `ontologies/business-support/tools/access-capabilities.yaml`, `bss:access/analytics-training-content-contributor`, `description` | 3 | contracts/analytics-training-delivery.md, Inputs row "Method content for the training" and Outputs row "Proposed training release" (Marketing & Analytics Enablement 7: the steward approves the method content, the trainer approves delivery) | "Put forward the method and reporting-standard content of analytics training for the trainer's approval." -> "Put forward and approve the method and reporting-standard content of analytics training, before the trainer approves its delivery." |
- `bss-marketing-analytics-enablement:103` | same file, `bss:access/marketing-training-content-contributor`, `description` | 3 | contracts/marketing-training-delivery.md, same rows | "Put forward the method content of marketing training for the trainer's approval." -> "Put forward and approve the method content of marketing training, before the trainer approves its delivery." |
- `bss-service-management:27` | bss:permission/service-catalog-publication/read-service-catalog (permissions.yaml description) | 3 | contracts/service-catalog-publication.md, guarantee 9 (Shared Operations 10) | "which Business Support services exist and how to ask for each" -> "which Business Support and Technical Team services are listed and how to ask for each" |
- `bss-service-management:44` | bss:access/satisfaction-result-reading (access-capabilities.yaml description and roles) | 3 | contracts/service-satisfaction-measurement.md, guarantee 4 (People Enablement 6); tool design open_questions item 4; callers of read-satisfaction-result | Out of date: the result no longer goes to People-practice training & materials. "Reading the reported satisfaction result for a service, to review the catalog and service levels or the people-practice materials. The People-practice trainer's reading rests on the journey map only; no context-map row carries the result to People Enablement." -> "Reading the reported satisfaction result for a service, to review the catalog and service levels." The bundle also lists `bss:role/people-practice-trainer`, which is not a caller of the operation: open (the file is assembled; how the role is removed is for the apply). |
- `bss-service-management:48` | bss:permission/service-usage-recording/record-service-usage (permissions.yaml description) | 3 | contracts/service-usage-recording.md, guarantees 7 and 9 | "Lets the holder record a team's recorded service request as service usage, by rule;" -> "Lets the holder record a team's recorded service request, a delivered screening or a count of deal requests as service usage, by rule;" |
- `bss-service-management:53` | bss:permission/team-usage-reporting/read-usage-report (permissions.yaml description) | 3 | contracts/team-usage-reporting.md, guarantee 2 (Team Management other 17) | "a team reads its own, and the Service demand analyst reads the reports it has issued." -> "a team reads its own or another team's, and the Service demand analyst reads the reports issued." |
- `bss-team-management-a:25` | bss:permission/consensus-decision-making/record-consensus-outcome (permissions.yaml description) | 3 | contract, guarantee 9 (E-2, E-3) | "Record that the Business Support Team reached consensus on a matter, or that it stays undecided; touches ..." -> "Record that the Business Support Team reached consensus on a matter, that it stays undecided, or that the Management Team decided a matter the team escalated, kept apart from the team's own decision; touches ..." |
- `bss-team-management-a:42` | bss:permission/escalation-to-management-team/record-escalation-outcome (permissions.yaml description) | 3 | contract, guarantees 10 and 11 | "record what the Management Team returned on an escalated issue so the team can take it up" -> "record what came back on an escalated issue (the Management Team's decision, the board's answer given on the Management Team's referral, or a notice that the matter has stalled) so the team can take it up". |
- `bss-team-management-a:46` | bss:permission/hiring-under-corporate-procedures/check-hire-readiness (permissions.yaml description) | 3 | decision of 5 December 2026 (Management domain map, Decisions from review: no budget confirmation); operation `when_not_to_use` ("It checks no budget") | "who the team selected, the open vacancy and its published role, and whether the budget for the hire is confirmed. Shows who the selected person is." -> "who the team selected, and the open vacancy and its published role. Shows who the selected person is." |
- `bss-team-management-a:83` | bss:permission/responsibility-allocation/record-emergency-access-use (permissions.yaml description) | 3 | permissions.yaml (`description: TODO`); operation `purpose` and `when_not_to_use` | "TODO" -> "Lets the holder record, with the team's own records, that emergency access the team asked for was used and the account handed to an authorised holder; it authorises nothing and carries no credentials." Mark `described: true`. |
