# Round 7 apply worklist: mgmt-human-resources-b

Your own rows are in `../findings/mgmt-human-resources-b.md`: apply every one. Below are the rows other reviewers wrote on your tool designs (the other side of an event, another part of your own domain, and the flag review by Data Management & Security). A row reads `findings file:line`, then the row. Apply them as `CHANGES.md` says.

Your files:

- `ontologies/management/tools/operations/leave-administration.yaml`
- `ontologies/management/tools/operations/new-hire-intake.yaml`
- `ontologies/management/tools/operations/offboarding.yaml`
- `ontologies/management/tools/operations/offer-of-employment.yaml`
- `ontologies/management/tools/operations/outplacement-support.yaml`
- `ontologies/management/tools/operations/pay-and-reward-decisions.yaml`
- `ontologies/management/tools/operations/payroll-processing.yaml`
- `ontologies/management/tools/operations/payroll-tax-withholding.yaml`
- `ontologies/management/tools/operations/people-strategy.yaml`
- `ontologies/management/tools/operations/pre-employment-background-check.yaml`
- `ontologies/management/tools/operations/retention-risk-review.yaml`
- `ontologies/management/tools/operations/role-and-pay-frameworks.yaml`
- `ontologies/management/tools/operations/role-competency-definition.yaml`
- `ontologies/management/tools/operations/technical-team-placement.yaml`
- `ontologies/management/tools/operations/termination-decision.yaml`
- `ontologies/management/tools/operations/termination-execution.yaml`
- `ontologies/management/tools/operations/time-recording.yaml`
- `ontologies/management/tools/operations/well-being-programmes.yaml`
- `ontologies/management/tools/operations/workforce-planning.yaml`
- `ontologies/management/tools/operations/workplace-health-and-safety.yaml`

## `ontologies/management/tools/operations/new-hire-intake.yaml`

- `mgmt-team-management-b:66` | mgmt:event/new-hire-intake/hire-approved, hire-declined-on-condition, selected-person-withdrew | - | pre-check; `mgmt:catalog/contract/talent-acquisition-to-mgmt-membership-hiring-hire-outcomes` | Decided (no finding): taken from the pre-check; the contract was not re-read. |
- `pt-management-a:64` | pt:event/member-selection-and-hiring/selected-hire-handed-over | 1 | `ontologies/management/knowledge-catalog/contracts/talent-acquisition-to-membership-hiring-procedures-and-hires.md`, Required, row "The selected hire" (*Proposed*) | Proposed: the row is *Proposed* (which further facts are handed over is open). |

## `ontologies/management/tools/operations/offboarding.yaml`

- `tech-team-management:48` | tech:event/membership-change-handling/team-members-resignation | 1 | contracts/membership-hiring-to-employment-separation-team-members-resignation.md, row "The member's resignation" (part *Proposed*: what else it holds) | Proposed: the contract names no event id, and what the resignation holds is open. |

## `ontologies/management/tools/operations/payroll-processing.yaml`

- `flags-mgmt-c:11` | mgmt:operation/payroll-processing/record-employee-on-payroll | 5 | `ontologies/management/knowledge-catalog/contracts/member-tmlu-record-keeping.md`, Inputs, "That the person is a member of the Management Team" (personal data: yes); `payroll-processing.md`, Inputs, "The team the employee is a member of" (no), guarantee 3 | Input "The team the employee is a member of": `personal_data: false` -> `personal_data: true`. It states which team a named employee belongs to, the kind of fact the accepted TMLU contracts mark "yes". The operation's own contract cell says "no" and needs the same change. Needs agreement from the home domain's agent (`mgmt-human-resources`). |

## `ontologies/management/tools/operations/technical-team-placement.yaml`

- `tech-team-management:53` | tech:event/placed-person-admission/placement-declined | 1 | contracts/membership-hiring-to-talent-acquisition-declined-placement.md, Proposals item 6 (*Proposed*) | Proposed: the event id is a Proposal in the contract. |

## Rows on your team's assembled files (note the ones in your own domain in `notes/`; do not edit the assembled files)

- `mgmt-team-management-b:46` | `mgmt:access/own-deadlock-handling` (access-capabilities.yaml, description) | 3 | access-capabilities.yaml, the bundle's permissions (hand-over-matter-to-board, record-board-answer, request-steps-already-taken); contract own-deadlock-handling, Outputs row "The referral" ("The matter and the steps already taken, never coaching content") | "Handing a matter the Management Team still cannot agree on to the board of directors, with each member's position and whose matter it is, and recording the board's answer." -> "Handing a matter the Management Team still cannot agree on to the board of directors, saying whose matter it is, and recording the board's answer; and asking Business Support for the steps already taken before a referral to the CEO or the CTO." ("each member's position" is in no term of the contract; the third permission was not described.) |
- `mgmt-team-management-b:60` | `mgmt:access/management-decision-record-keeping` (access-capabilities.yaml, description) | 3 | its permissions (read-team-decision, dispose-decision-record); contract, guarantee 1 (the consensus outcome is the entry; no separate recording act; conflict 8, A) | "Drafting the record of each decision the team reaches by consensus, having the members confirm it, reading it, and disposing of it under the retention schedule and any legal hold." -> "Reading the Management Team's decision record, and disposing of it under the retention schedule and any legal hold." |
- `mgmt-team-management-b:61` | `mgmt:access/team-decision-recording` (access-capabilities.yaml, label and description) | 3 | its permissions (record-received-decision, record-decision-correction, propose-decision-reopening); contract, guarantees 1 and 3 | Label "Recording the Management Team's own decisions" -> "Keeping the entries of the Management Team's decision record". Description "Recording a decision the Management Team reached, recording a correction to it, and proposing that a recorded decision be reopened." -> "Entering a binding decision received from outside the team, shown as received, correcting an entry that was wrongly recorded, and reopening a recorded decision once the team has agreed by consensus to reopen it." |
- `mgmt-team-management-b:70` | `mgmt:access/team-hiring-within-procedures` (access-capabilities.yaml, label and description `TODO`) | 3 | its permissions (request-partner-search, request-partner-engagement-help); contract, guarantee 6 | Label "TODO" -> "Asking for outside help with the Management Team's own hiring". Description "TODO" -> "Asking Business Support's Recruiting partner sourcing to find recruiting partners for a hiring need of the Management Team, or to help engage a partner the team has chosen; never with candidate data." Then `described: true`. |
- `mgmt-team-management-b:81` | `mgmt:access/team-risk-reporting` (access-capabilities.yaml, description) | 3 | its permissions (the sixth is record-risk-insight) | "...handing it over to Enterprise risk and reading it afterwards." -> "...handing it over to Enterprise risk, reading it afterwards, and taking in the risk insight Enterprise risk shares back." |
