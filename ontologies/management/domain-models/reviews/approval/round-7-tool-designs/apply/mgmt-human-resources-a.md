# Round 7 apply worklist: mgmt-human-resources-a

Your own rows are in `../findings/mgmt-human-resources-a.md`: apply every one. Below are the rows other reviewers wrote on your tool designs (the other side of an event, another part of your own domain, and the flag review by Data Management & Security). A row reads `findings file:line`, then the row. Apply them as `CHANGES.md` says.

Your files:

- `ontologies/management/tools/operations/advancement-outcome-intake.yaml`
- `ontologies/management/tools/operations/aggregate-people-risk-reporting.yaml`
- `ontologies/management/tools/operations/benefits-administration.yaml`
- `ontologies/management/tools/operations/benefits-programme-design.yaml`
- `ontologies/management/tools/operations/bonus-payout.yaml`
- `ontologies/management/tools/operations/collective-separation-measures.yaml`
- `ontologies/management/tools/operations/complainant-protection-and-support.yaml`
- `ontologies/management/tools/operations/complaint-intake.yaml`
- `ontologies/management/tools/operations/complaint-investigation.yaml`
- `ontologies/management/tools/operations/conditions-of-employment-publication.yaml`
- `ontologies/management/tools/operations/corrective-outcome-decisions.yaml`
- `ontologies/management/tools/operations/employee-hr-enquiries.yaml`
- `ontologies/management/tools/operations/employee-record-keeping.yaml`
- `ontologies/management/tools/operations/employment-agreements.yaml`
- `ontologies/management/tools/operations/employment-eligibility-verification.yaml`
- `ontologies/management/tools/operations/engagement-measurement.yaml`
- `ontologies/management/tools/operations/exit-feedback-collection.yaml`
- `ontologies/management/tools/operations/governance-report-handling.yaml`
- `ontologies/management/tools/operations/hiring-procedures.yaml`
- `ontologies/management/tools/operations/hr-payroll-system-configuration.yaml`

## `ontologies/management/tools/operations/advancement-outcome-intake.yaml`

- `flags-mgmt-a:17` | mgmt:operation/advancement-outcome-intake/record-outcome | 5 | `ontologies/management/knowledge-catalog/contracts/advancement-outcome-intake.md`, Inputs, "The published role the employee holds after the move" (cell "no") and "The team the employee has moved to" (cell "no"; *Proposed* row) | Open. Both facts are about one identified employee and arrive with the move, which is marked. The accepted contract cell says "no", so no text is given: Human Resources and Privacy & data protection to say whether the cell and the two flags change to yes. |
- `tech-talent-development:15` | tech:event/advancement-and-transfer-reporting/advancement-or-transfer-outcome-reported (emits) | 1 | `advancement-transfer-pathways-to-talent-retention-advancement-transfer-outcomes.md`, Carries table, row 1 | Proposed in part: the row's "When it is available" cell is marked *Proposed* (once the report is approved; reporting contract guarantees 1 and 2), and whether it names the role held afterwards is open. That a named outcome crosses is decided (TD 5). The pre-check shows "-". |
- `tech-talent-development:97` | Other side: `advancement-or-transfer-outcome-reported` (advancement-outcome-intake.yaml), `hand-over-made-to-receiving-team` (new-member-onboarding.yaml), `advancement-criteria-reported` (role-and-pay-frameworks.yaml), `person-placed` (technical-team-placement.yaml), `materials-feedback-handed-over` (people-practice-materials-feedback.yaml), `members-available-for-selection` and `member-declined-move` (technical-team-member-selection.yaml) | - | each home file's events block, against this domain's files | No finding: all seven carry this side's event id, contract and fact, and each is mirrored in this domain's tool design. Not mirrored on the other side, for the home agents: the decline on the Management contract, both events on the Business Support contract, the hand-over on the Product Team contract, and `members-available-for-forming-or-rebuilding`. |

## `ontologies/management/tools/operations/bonus-payout.yaml`

- `pt-finance:23` | pt:event/bonus-structure-design/bonus-allocations-agreed | 1 | `pt:catalog/contract/profit-participation-allocation-to-payroll-benefits-bonus-allocations`, Exposed, row "The team and the period the allocations are for" | Proposed in part: "the period they are for" rests on the row's *Proposed* part (the period is open, question 3). The allocations themselves are a decided row. |

## `ontologies/management/tools/operations/engagement-measurement.yaml`

- `flags-mgmt-b:12` | mgmt:operation/engagement-measurement/record-engagement-signals (output "Engagement signals") and mgmt:operation/engagement-measurement/hand-over-engagement-signals (input "Engagement signals") | 5 | `ontologies/management/knowledge-catalog/contracts/engagement-measurement.md`, Outputs, row "Engagement signals" (Personal data: "no"); `ontologies/management/tools/operations/engagement-measurement.yaml`, lines 95-97, 117 and 130-132; `ontologies/business-support/knowledge-catalog/policies/privacy-requirements-published-once-for-every-team.md`, point 10 | Open. The tool design marks the fact `personal_data: true`; the accepted contract's cell says "no". The operation's `open_note` gives the reason: the level of aggregation is not set (entry, open question 4), so a small group could show one person. Privacy point 10 (no group under 5 is reported) covers the summaries passed on, not the record held. No decision says which mark is right, so no text is given. Until one does, the cautious mark (`true`) costs nothing and this domain would keep it; the contract cell and the tool design should then be brought into line by the home agent. |

## Rows on your team's assembled files (note the ones in your own domain in `notes/`; do not edit the assembled files)

- `mgmt-team-management-b:46` | `mgmt:access/own-deadlock-handling` (access-capabilities.yaml, description) | 3 | access-capabilities.yaml, the bundle's permissions (hand-over-matter-to-board, record-board-answer, request-steps-already-taken); contract own-deadlock-handling, Outputs row "The referral" ("The matter and the steps already taken, never coaching content") | "Handing a matter the Management Team still cannot agree on to the board of directors, with each member's position and whose matter it is, and recording the board's answer." -> "Handing a matter the Management Team still cannot agree on to the board of directors, saying whose matter it is, and recording the board's answer; and asking Business Support for the steps already taken before a referral to the CEO or the CTO." ("each member's position" is in no term of the contract; the third permission was not described.) |
- `mgmt-team-management-b:60` | `mgmt:access/management-decision-record-keeping` (access-capabilities.yaml, description) | 3 | its permissions (read-team-decision, dispose-decision-record); contract, guarantee 1 (the consensus outcome is the entry; no separate recording act; conflict 8, A) | "Drafting the record of each decision the team reaches by consensus, having the members confirm it, reading it, and disposing of it under the retention schedule and any legal hold." -> "Reading the Management Team's decision record, and disposing of it under the retention schedule and any legal hold." |
- `mgmt-team-management-b:61` | `mgmt:access/team-decision-recording` (access-capabilities.yaml, label and description) | 3 | its permissions (record-received-decision, record-decision-correction, propose-decision-reopening); contract, guarantees 1 and 3 | Label "Recording the Management Team's own decisions" -> "Keeping the entries of the Management Team's decision record". Description "Recording a decision the Management Team reached, recording a correction to it, and proposing that a recorded decision be reopened." -> "Entering a binding decision received from outside the team, shown as received, correcting an entry that was wrongly recorded, and reopening a recorded decision once the team has agreed by consensus to reopen it." |
- `mgmt-team-management-b:70` | `mgmt:access/team-hiring-within-procedures` (access-capabilities.yaml, label and description `TODO`) | 3 | its permissions (request-partner-search, request-partner-engagement-help); contract, guarantee 6 | Label "TODO" -> "Asking for outside help with the Management Team's own hiring". Description "TODO" -> "Asking Business Support's Recruiting partner sourcing to find recruiting partners for a hiring need of the Management Team, or to help engage a partner the team has chosen; never with candidate data." Then `described: true`. |
- `mgmt-team-management-b:81` | `mgmt:access/team-risk-reporting` (access-capabilities.yaml, description) | 3 | its permissions (the sixth is record-risk-insight) | "...handing it over to Enterprise risk and reading it afterwards." -> "...handing it over to Enterprise risk, reading it afterwards, and taking in the risk insight Enterprise risk shares back." |
