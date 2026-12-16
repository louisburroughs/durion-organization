# Round 7 apply worklist: bss-coaching-advice

Your own rows are in `../findings/bss-coaching-advice.md`: apply every one. Below are the rows other reviewers wrote on your tool designs (the other side of an event, another part of your own domain, and the flag review by Data Management & Security). A row reads `findings file:line`, then the row. Apply them as `CHANGES.md` says.

Your files:

- `ontologies/business-support/tools/operations/anonymised-pattern-sharing.yaml`
- `ontologies/business-support/tools/operations/complaint-route-signposting.yaml`
- `ontologies/business-support/tools/operations/consensus-facilitation.yaml`
- `ontologies/business-support/tools/operations/disagreement-mediation.yaml`
- `ontologies/business-support/tools/operations/escalation-process-history.yaml`
- `ontologies/business-support/tools/operations/escalation-readiness-guidance.yaml`
- `ontologies/business-support/tools/operations/external-coach-engagement.yaml`
- `ontologies/business-support/tools/operations/individual-management-coaching.yaml`
- `ontologies/business-support/tools/operations/kaizen-and-gemba-walk-organization.yaml`
- `ontologies/business-support/tools/operations/mediation-suitability-screening.yaml`
- `ontologies/business-support/tools/operations/quarterly-tmlu-review-facilitation.yaml`
- `ontologies/business-support/tools/operations/team-coaching.yaml`
- `ontologies/business-support/tools/operations/tmlu-commitment-negotiation-support.yaml`
- `ontologies/business-support/tools/operations/tmlu-needs-identification.yaml`
- `ontologies/business-support/tools/operations/tmlu-procedure-guidance.yaml`
- `ontologies/business-support/tools/operations/unresolved-issue-handover.yaml`

## `ontologies/business-support/tools/operations/consensus-facilitation.yaml`

- `mgmt-team-management-b:34` | bss:event/consensus-facilitation/help-ended | - | same contract, Exposed row 2 | Decided: the fact is a decided row; only the name of Business Support's emitting operation is *Proposed* there, which is Business Support's side. |

## `ontologies/business-support/tools/operations/escalation-process-history.yaml`

- `mgmt-team-management-b:33` | mgmt:event/own-deadlock-handling/steps-already-taken-requested; bss:event/escalation-process-history/steps-already-taken | - | Business Support cross-domain contract, Required row 3 and Exposed row 3 | Decided (no finding): accepted contract, decided rows. |

## `ontologies/business-support/tools/operations/tmlu-commitment-negotiation-support.yaml`

- `pt-management-b:52` | bss:event/tmlu-commitment-negotiation-support/facilitation-ended | 1 | `bss:catalog/contract/tmlu-facilitation-to-responsibilities-tmlus-tmlu-negotiation-reviews`, Exposed row 3 (*Proposed*) | Proposed: the row that carries the fact is marked *Proposed*. |

## Rows on your team's assembled files (note the ones in your own domain in `notes/`; do not edit the assembled files)

- `bss-legal:157` | business-support/tools/permissions.yaml, bss:permission/legal-obligation-tracking/propose-obligation-view-change | 3 | description; contract legal-obligation-tracking, OQ 1 (Legal 14: no view) | "draft a change to the view of Durion's legal obligations and put it before the Regulatory advisor; nothing changes by it." -> "state an assessed change in the law for Compliance and put it before the Regulatory advisor; nothing changes by it." |
- `bss-legal:158` | business-support/tools/permissions.yaml, bss:permission/legal-obligation-tracking/approve-obligation-view-change | 3 | description; Legal 14; second open register, confirmation 16 (contract guarantee 9: Privacy & data protection reads the register) | "approve a change to the view of Durion's legal obligations, so that it stands and is passed to Compliance, Privacy & data protection and Contract support; never an AI agent." -> "approve an assessed change in the law, so that it is passed to Compliance and, for a template's regulatory terms, to Contract support; never an AI agent." |
- `bss-legal:159` | business-support/tools/access-capabilities.yaml, bss:access/legal-obligation-tracking | 3 | description; same sources | "recording its assessment, bringing the view up to date and approving each change so that Compliance, privacy and contract work receive it." -> "recording its assessment and approving each assessed change so that it is passed to Compliance and, for a template's regulatory terms, to Contract support." |
- `bss-legal:160` | business-support/tools/access-capabilities.yaml, bss:access/contract-obligations-contribution | 3 | description; legal-obligation-tracking.yaml, open_questions row 1 (the operation that read a view was removed, Legal 14) | "helping draft the change to the view and reading the approved view when revising templates." -> "and helping state the assessed change for Compliance." |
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
