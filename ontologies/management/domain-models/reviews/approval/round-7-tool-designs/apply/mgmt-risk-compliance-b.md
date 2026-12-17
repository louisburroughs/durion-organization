# Round 7 apply worklist: mgmt-risk-compliance-b

Your own rows are in `../findings/mgmt-risk-compliance-b.md`: apply every one. Below are the rows other reviewers wrote on your tool designs (the other side of an event, another part of your own domain, and the flag review by Data Management & Security). A row reads `findings file:line`, then the row. Apply them as `CHANGES.md` says.

Your files:

- `ontologies/management/tools/operations/lawsuit-and-claim-intake.yaml`
- `ontologies/management/tools/operations/obligations-register-publication.yaml`
- `ontologies/management/tools/operations/outbound-disclosure-compliance-check.yaml`
- `ontologies/management/tools/operations/outside-counsel-instruction.yaml`
- `ontologies/management/tools/operations/regulator-relationship-management.yaml`
- `ontologies/management/tools/operations/regulatory-filings-and-inspections.yaml`
- `ontologies/management/tools/operations/revenue-concentration-monitoring.yaml`
- `ontologies/management/tools/operations/risk-appetite-reporting.yaml`
- `ontologies/management/tools/operations/risk-assessment-and-treatment.yaml`
- `ontologies/management/tools/operations/risk-insight-sharing.yaml`
- `ontologies/management/tools/operations/sanctions-and-export-screening.yaml`
- `ontologies/management/tools/operations/supplier-claim-pursuit.yaml`
- `ontologies/management/tools/operations/trade-compliance-programme.yaml`

## `ontologies/management/tools/operations/lawsuit-and-claim-intake.yaml`

- `mgmt-shared-operations-b:47` | mgmt:event/shared-vendor-contract-ownership/contract-facts-handed-over | 1 | procurement-to-disputes-claims-contract-facts-for-a-vendor-claim, row "Contract facts for a vendor claim" (personal-data cell part *Proposed*) | Proposed in part: the fact is decided (C-19); its personal-data flag for a shared vendor is *Proposed*. |

## `ontologies/management/tools/operations/obligations-register-publication.yaml`

- `bss-legal:170` | mgmt:event/obligations-register-publication/register-version-published | management/tools/operations/obligations-register-publication.yaml | Proposed on both sides: the Management contract marks the fact *Proposed* (Exposed, row 2) |
- `bss-legal:173` | bss:event/legal-obligation-tracking/new-or-changed-obligation | management/tools/operations/obligations-register-publication.yaml | Decided, and consumed there; this side's open question saying it has no consumer is corrected above |
- `bss-marketing-analytics-enablement:75` | mgmt:event/obligations-register-publication/register-version-published (consumed by marketing-compliance-guidance) | 1 | `ontologies/management/knowledge-catalog/contracts/compliance-to-regulatory-compliance-advisory-legal-obligations.md`, Exposed row "*Proposed.* That a new version has been published"; the paragraph after Permitted interactions (Marketing methods & training is a reader, "not parties to this link") | Proposed: the contract carries the fact in a *Proposed* row, and which contract the event cites is not confirmed (third open register, mgmt3-054, option A or B) |

## `ontologies/management/tools/operations/risk-insight-sharing.yaml`

- `mgmt-team-management-a:72` | Other side: mgmt:event/risk-insight-sharing/risk-insight-issued (risk-insight-sharing.yaml, `mgmt-risk-compliance`) | 2 | `mgmt:catalog/contract/enterprise-risk-to-project-management-team-risk-report`; no Team Management operations file names that contract | Not mirrored: no tool design of Project management consumes the event. Which operation receives the risk insight: open. The event does not misstate this side. |

## Rows on your team's assembled files (note the ones in your own domain in `notes/`; do not edit the assembled files)

- `mgmt-team-management-b:46` | `mgmt:access/own-deadlock-handling` (access-capabilities.yaml, description) | 3 | access-capabilities.yaml, the bundle's permissions (hand-over-matter-to-board, record-board-answer, request-steps-already-taken); contract own-deadlock-handling, Outputs row "The referral" ("The matter and the steps already taken, never coaching content") | "Handing a matter the Management Team still cannot agree on to the board of directors, with each member's position and whose matter it is, and recording the board's answer." -> "Handing a matter the Management Team still cannot agree on to the board of directors, saying whose matter it is, and recording the board's answer; and asking Business Support for the steps already taken before a referral to the CEO or the CTO." ("each member's position" is in no term of the contract; the third permission was not described.) |
- `mgmt-team-management-b:60` | `mgmt:access/management-decision-record-keeping` (access-capabilities.yaml, description) | 3 | its permissions (read-team-decision, dispose-decision-record); contract, guarantee 1 (the consensus outcome is the entry; no separate recording act; conflict 8, A) | "Drafting the record of each decision the team reaches by consensus, having the members confirm it, reading it, and disposing of it under the retention schedule and any legal hold." -> "Reading the Management Team's decision record, and disposing of it under the retention schedule and any legal hold." |
- `mgmt-team-management-b:61` | `mgmt:access/team-decision-recording` (access-capabilities.yaml, label and description) | 3 | its permissions (record-received-decision, record-decision-correction, propose-decision-reopening); contract, guarantees 1 and 3 | Label "Recording the Management Team's own decisions" -> "Keeping the entries of the Management Team's decision record". Description "Recording a decision the Management Team reached, recording a correction to it, and proposing that a recorded decision be reopened." -> "Entering a binding decision received from outside the team, shown as received, correcting an entry that was wrongly recorded, and reopening a recorded decision once the team has agreed by consensus to reopen it." |
- `mgmt-team-management-b:70` | `mgmt:access/team-hiring-within-procedures` (access-capabilities.yaml, label and description `TODO`) | 3 | its permissions (request-partner-search, request-partner-engagement-help); contract, guarantee 6 | Label "TODO" -> "Asking for outside help with the Management Team's own hiring". Description "TODO" -> "Asking Business Support's Recruiting partner sourcing to find recruiting partners for a hiring need of the Management Team, or to help engage a partner the team has chosen; never with candidate data." Then `described: true`. |
- `mgmt-team-management-b:81` | `mgmt:access/team-risk-reporting` (access-capabilities.yaml, description) | 3 | its permissions (the sixth is record-risk-insight) | "...handing it over to Enterprise risk and reading it afterwards." -> "...handing it over to Enterprise risk, reading it afterwards, and taking in the risk insight Enterprise risk shares back." |
