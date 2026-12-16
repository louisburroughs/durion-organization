# Round 7 apply worklist: bss-team-management-a

Your own rows are in `../findings/bss-team-management-a.md`: apply every one. Below are the rows other reviewers wrote on your tool designs (the other side of an event, another part of your own domain, and the flag review by Data Management & Security). A row reads `findings file:line`, then the row. Apply them as `CHANGES.md` says.

Your files:

- `ontologies/business-support/tools/operations/budget-to-actuals-tracking.yaml`
- `ontologies/business-support/tools/operations/consensus-decision-making.yaml`
- `ontologies/business-support/tools/operations/cross-team-improvement-sharing.yaml`
- `ontologies/business-support/tools/operations/escalation-to-management-team.yaml`
- `ontologies/business-support/tools/operations/hiring-under-corporate-procedures.yaml`
- `ontologies/business-support/tools/operations/member-departure-handover.yaml`
- `ontologies/business-support/tools/operations/member-selection.yaml`
- `ontologies/business-support/tools/operations/new-member-onboarding.yaml`
- `ontologies/business-support/tools/operations/operating-budget-management.yaml`
- `ontologies/business-support/tools/operations/profit-share-allocation.yaml`
- `ontologies/business-support/tools/operations/progress-tracking.yaml`
- `ontologies/business-support/tools/operations/resignation-receipt.yaml`
- `ontologies/business-support/tools/operations/responsibility-allocation.yaml`

## `ontologies/business-support/tools/operations/budget-to-actuals-tracking.yaml`

- `flags-bss-a:11` | bss:operation/budget-to-actuals-tracking/record-spend-divergence | 5 | `ontologies/business-support/knowledge-catalog/contracts/budget-to-actuals-tracking.md`, Outputs, row "The comparison": Personal data "*Proposed:* Open; flagged yes until decided (entry, open question 8)". `ontologies/business-support/tools/operations/budget-to-actuals-tracking.yaml`, the operation's input "How the team's reported spend stands against its operating budget for the period the report covers" | The same fact is marked personal data where `record-budget-comparison` and `read-budget-comparison` return it, and not marked here. Input fact: `personal_data: false` -> `personal_data: true`, until entry open question 8 is decided. The contract cell is itself *Proposed*, so this flag stays a proposal with it; the fix only makes the file agree with itself and with the cell |

## `ontologies/business-support/tools/operations/consensus-decision-making.yaml`

- `mgmt-team-management-b:34` | bss:event/consensus-facilitation/help-ended | - | same contract, Exposed row 2 | Decided: the fact is a decided row; only the name of Business Support's emitting operation is *Proposed* there, which is Business Support's side. |

## `ontologies/business-support/tools/operations/escalation-to-management-team.yaml`

- `mgmt-strategy-governance-a:131` | mgmt:event/escalated-deadlock-resolution/management-decision-returned and board-answer-returned (emits, on bss:catalog/contract/consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated) | 1 | that contract, Required row "The outcome of the escalation" (one cell *Proposed:* Open) | Proposed in part: the row carries the fact and both event ids; one cell of the row is Proposed. |
- `mgmt-strategy-governance-a:132` | mgmt:event/escalated-deadlock-resolution/management-decision-returned and board-answer-returned (emits, on tech:catalog/contract/consensus-decisions-escalation-to-governance-hiring-decisions-escalated) | 1 | that contract, Required row "The outcome of the escalation" (one cell *Proposed:* Open) | Proposed in part: the contract's event table lists both ids; one cell of the fact's row is Proposed. |
- `mgmt-strategy-governance-a:133` | bss:event/escalation-to-management-team/own-hiring-decision-escalated (consumes) | 1 | bss contract consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated, Exposed row "The escalated hiring decision" (what else it holds and the personal-data cell *Proposed*) | Proposed in part: the fact and the event id are in the row; what else it holds is open (that contract's open question 2). |

## `ontologies/business-support/tools/operations/hiring-under-corporate-procedures.yaml`

- `mgmt-team-management-b:66` | mgmt:event/new-hire-intake/hire-approved, hire-declined-on-condition, selected-person-withdrew | - | pre-check; `mgmt:catalog/contract/talent-acquisition-to-mgmt-membership-hiring-hire-outcomes` | Decided (no finding): taken from the pre-check; the contract was not re-read. |

## `ontologies/business-support/tools/operations/member-selection.yaml`

- `tech-team-management:119` | bss:event/preliminary-candidate-screening/screened-candidates; bss:event/hiring-and-interviewing-training/training-delivered; bss:event/hiring-and-interviewing-training/current-materials (other side) | 1 | ontologies/technical/tools/operations/member-selection.yaml, `open_questions` 2; home files preliminary-candidate-screening.yaml and hiring-and-interviewing-training.yaml | Not mirrored: no Technical tool design consumes these three, because no decision names a Technical receiving operation. The home files do not misstate this side. Fix: open. |

## `ontologies/business-support/tools/operations/profit-share-allocation.yaml`

- `bss-financial-advisory:70` | `bss:event/profit-participation-calculation/profit-participation-issued` (other side; home `ontologies/technical/tools/operations/profit-share-allocation.yaml`, consumes) | 2 | contract `product-economics-profit-participation-to-team-budget-profit-share-allocation-profit-participation`, Exposed row 1 (P-12; P-23 A) | The fact misstates what Financial Advisory sends. Old: "(for the Technical Team: its share of total company profits for the period, one per period)" -> New: "(for the Technical Team: its share of company-wide distributable profit for the financial year, once a year; P-12)". Needs agreement from `tech-team-management`. |
- `mgmt-team-management-b:39` | bss:event/profit-participation-calculation/profit-participation-issued | - | `bss:catalog/contract/product-economics-profit-participation-to-team-budget-profit-participation`, Exposed row 1 | Decided: accepted contract, the share is a decided row (only "whether it can ever name a member" is *Proposed* there; the event's `personal_data: false` matches the decided part). |

## `ontologies/business-support/tools/operations/responsibility-allocation.yaml`

- `flags-bss-c:10` | bss:operation/responsibility-allocation/request-emergency-access, input "The registered critical account the team depends on" | 5 | `ontologies/business-support/knowledge-catalog/contracts/responsibility-allocation.md`, Inputs, row "A critical account whose holder is unavailable": personal data "yes (who holds the account)". The operation splits this one row into two facts and marks only the second. `ontologies/business-support/tools/operations/responsibility-allocation.yaml`, line 179 | `personal_data: false` -> `personal_data: true`. A registered critical account has a known holder, so naming the account with the fact that its holder is away points to a member. If the home agent holds that the account alone names nobody, the fix is open and the note should say so |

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
