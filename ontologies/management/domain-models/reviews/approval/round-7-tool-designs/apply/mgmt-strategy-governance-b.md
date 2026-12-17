# Round 7 apply worklist: mgmt-strategy-governance-b

Your own rows are in `../findings/mgmt-strategy-governance-b.md`: apply every one. Below are the rows other reviewers wrote on your tool designs (the other side of an event, another part of your own domain, and the flag review by Data Management & Security). A row reads `findings file:line`, then the row. Apply them as `CHANGES.md` says.

Your files:

- `ontologies/management/tools/operations/investment-case-management.yaml`
- `ontologies/management/tools/operations/investor-feedback-intake.yaml`
- `ontologies/management/tools/operations/ip-ownership-and-assignment-approval.yaml`
- `ontologies/management/tools/operations/management-member-complaint-intake.yaml`
- `ontologies/management/tools/operations/market-intelligence-gathering.yaml`
- `ontologies/management/tools/operations/media-relations.yaml`
- `ontologies/management/tools/operations/new-venture-authorization.yaml`
- `ontologies/management/tools/operations/operating-procedure-documentation.yaml`
- `ontologies/management/tools/operations/organization-ontology-stewardship.yaml`
- `ontologies/management/tools/operations/outside-auditor-arrangement.yaml`
- `ontologies/management/tools/operations/product-cover-arrangement.yaml`
- `ontologies/management/tools/operations/product-sale-and-spin-off.yaml`
- `ontologies/management/tools/operations/product-succession-and-retirement.yaml`
- `ontologies/management/tools/operations/product-team-rebuilding.yaml`
- `ontologies/management/tools/operations/reserved-authority-definition.yaml`
- `ontologies/management/tools/operations/risk-appetite-setting.yaml`
- `ontologies/management/tools/operations/signing-authority-register.yaml`
- `ontologies/management/tools/operations/strategic-partnership-planning.yaml`
- `ontologies/management/tools/operations/strategic-theme-setting.yaml`
- `ontologies/management/tools/operations/team-failure-determination.yaml`
- `ontologies/management/tools/operations/tmlu-procedure-stewardship.yaml`
- `ontologies/management/tools/operations/venture-establishment.yaml`
- `ontologies/management/tools/operations/vision-and-mission-stewardship.yaml`

## `ontologies/management/tools/operations/investment-case-management.yaml`

- `mgmt-finance-investor-relations-a:134` | mgmt:event/capital-allocation/funding-envelopes-set, as consumed in `ontologies/management/tools/operations/investment-case-management.yaml` (other side; home agent mgmt-strategy-governance) | 2 | list, other-side row; `mgmt:catalog/contract/capital-planning-to-product-portfolio-management-funding-envelopes`, Exposed row 1; ops capital-allocation.yaml, events | Misstates this side: Capital planning sends the one portfolio envelope, not an envelope per product and team (C-08). "The funding envelope for each product and team" -> "The funding envelope for the portfolio: the capital available for ventures and any conditions on its use (C-08)" |

## `ontologies/management/tools/operations/investor-feedback-intake.yaml`

- `mgmt-finance-investor-relations-a:115` | mgmt:event/investor-feedback-handling/investor-feedback | 1 | `mgmt:catalog/contract/existing-investor-relations-to-strategy-investor-feedback`, Exposed row "Investor feedback" | Proposed in part: that the feedback is confirmed by the role holder, whether it names an investor, and its personal-data flag are marked *Proposed* (that contract's open question 1). Decided: investor feedback goes to Strategy on this row. |

## `ontologies/management/tools/operations/ip-ownership-and-assignment-approval.yaml`

- `bss-legal:71` | bss:event/ip-assignment-preparation/prepared-ip-assignment-for-approval | 1 | contract between domains (IP assignments for approval), Events, row 1 (*Proposed*); Exposed, row 1 (decided) | Proposed: the fact is a decided row, but the contract marks this event id *Proposed* |
- `bss-legal:89` | bss:event/ip-registration-preparation/prepared-ip-registration-for-approval | 1 | contract between domains (IP assignments for approval), Events, row 2 (*Proposed*); Exposed, row 2 (decided) | Proposed: the fact is a decided row, but the contract marks this event id *Proposed* |
- `bss-legal:169` | bss:event/ip-assignment-preparation/prepared-ip-assignment-for-approval; bss:event/ip-registration-preparation/prepared-ip-registration-for-approval | management/tools/operations/ip-ownership-and-assignment-approval.yaml | Proposed on both sides: the contract between domains marks both event ids *Proposed* (Events, rows 1 and 2). The two decision events back are decided |

## `ontologies/management/tools/operations/management-member-complaint-intake.yaml`

- `mgmt-human-resources-a:55` | mgmt:event/management-member-complaint-intake/complaint-about-a-management-team-member (consumed in complaint-investigation) | 2 | ops complaint-investigation.yaml, `events` entry 2, `operation`; operations check-investigator-independence and record-investigation-opened (input "The complaint passed on for investigation") | The event names `record-findings` as the consuming operation, but the complaint is taken in before the investigation opens (the input note of check-investigator-independence says it "comes from Governance on the context-map row"). Which operation should consume it: open. |

## `ontologies/management/tools/operations/product-succession-and-retirement.yaml`

- `pt-product-evolution:106` | mgmt:event/product-succession-and-retirement/retirement-completion-confirmed (consumes) | 1 | `pt:catalog/contract/product-succession-continuity-to-product-portfolio-management-retirement-completion`, Permitted interactions, row "Product portfolio management (Management Team)"; open question 2 | Proposed in part: "or which step it does not accept as done" is *Proposed*. The confirmation and the event id are decided (Required row; pt4-030, pt5-028). |

## `ontologies/management/tools/operations/tmlu-procedure-stewardship.yaml`

- `bss-coaching-advice:84` | mgmt:event/tmlu-procedure-stewardship/tmlu-procedures-in-force (emits; home `ontologies/management/tools/operations/tmlu-procedure-stewardship.yaml`) | 2 | `ontologies/management/knowledge-catalog/contracts/governance-to-tmlu-facilitation-tmlu-procedures.md`, Exposed row 1 (decided); `tools/operations/tmlu-negotiation.yaml`, record-negotiation-opened input note (Q-051 option B: the one event is sent to TMLU facilitation) | The event does not misstate Coaching & Advice's side, but no Coaching & Advice tool design mirrors it: none of the four TMLU facilitation files has a `consumes` entry. Fix: open. A `consumes` entry is needed (most plainly in tmlu-procedure-guidance, whose check-procedures-received reads whether the procedures were received), but no source names the consuming operation. For the team's consent |
- `tech-team-management:106` | tech:event/tmlu-record-keeping/tmlu-original-handed-over | 1 | same contract, events row "*Proposed.* Out" | Proposed: the event id is *Proposed* in the contract. |

## `ontologies/management/tools/operations/vision-and-mission-stewardship.yaml`

- `flags-mgmt-d:13` | mgmt:operation/vision-and-mission-stewardship/read-vision-and-mission | 6 | Same policy, rule 8. `ontologies/management/tools/operations/vision-and-mission-stewardship.yaml`, callers of the operation | Same. `on_behalf_of: not_applicable` -> `on_behalf_of: required` |

## Rows on your team's assembled files (note the ones in your own domain in `notes/`; do not edit the assembled files)

- `mgmt-team-management-b:46` | `mgmt:access/own-deadlock-handling` (access-capabilities.yaml, description) | 3 | access-capabilities.yaml, the bundle's permissions (hand-over-matter-to-board, record-board-answer, request-steps-already-taken); contract own-deadlock-handling, Outputs row "The referral" ("The matter and the steps already taken, never coaching content") | "Handing a matter the Management Team still cannot agree on to the board of directors, with each member's position and whose matter it is, and recording the board's answer." -> "Handing a matter the Management Team still cannot agree on to the board of directors, saying whose matter it is, and recording the board's answer; and asking Business Support for the steps already taken before a referral to the CEO or the CTO." ("each member's position" is in no term of the contract; the third permission was not described.) |
- `mgmt-team-management-b:60` | `mgmt:access/management-decision-record-keeping` (access-capabilities.yaml, description) | 3 | its permissions (read-team-decision, dispose-decision-record); contract, guarantee 1 (the consensus outcome is the entry; no separate recording act; conflict 8, A) | "Drafting the record of each decision the team reaches by consensus, having the members confirm it, reading it, and disposing of it under the retention schedule and any legal hold." -> "Reading the Management Team's decision record, and disposing of it under the retention schedule and any legal hold." |
- `mgmt-team-management-b:61` | `mgmt:access/team-decision-recording` (access-capabilities.yaml, label and description) | 3 | its permissions (record-received-decision, record-decision-correction, propose-decision-reopening); contract, guarantees 1 and 3 | Label "Recording the Management Team's own decisions" -> "Keeping the entries of the Management Team's decision record". Description "Recording a decision the Management Team reached, recording a correction to it, and proposing that a recorded decision be reopened." -> "Entering a binding decision received from outside the team, shown as received, correcting an entry that was wrongly recorded, and reopening a recorded decision once the team has agreed by consensus to reopen it." |
- `mgmt-team-management-b:70` | `mgmt:access/team-hiring-within-procedures` (access-capabilities.yaml, label and description `TODO`) | 3 | its permissions (request-partner-search, request-partner-engagement-help); contract, guarantee 6 | Label "TODO" -> "Asking for outside help with the Management Team's own hiring". Description "TODO" -> "Asking Business Support's Recruiting partner sourcing to find recruiting partners for a hiring need of the Management Team, or to help engage a partner the team has chosen; never with candidate data." Then `described: true`. |
- `mgmt-team-management-b:81` | `mgmt:access/team-risk-reporting` (access-capabilities.yaml, description) | 3 | its permissions (the sixth is record-risk-insight) | "...handing it over to Enterprise risk and reading it afterwards." -> "...handing it over to Enterprise risk, reading it afterwards, and taking in the risk insight Enterprise risk shares back." |
