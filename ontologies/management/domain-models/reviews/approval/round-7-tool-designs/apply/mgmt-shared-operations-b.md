# Round 7 apply worklist: mgmt-shared-operations-b

Your own rows are in `../findings/mgmt-shared-operations-b.md`: apply every one. Below are the rows other reviewers wrote on your tool designs (the other side of an event, another part of your own domain, and the flag review by Data Management & Security). A row reads `findings file:line`, then the row. Apply them as `CHANGES.md` says.

Your files:

- `ontologies/management/tools/operations/service-agreement-management.yaml`
- `ontologies/management/tools/operations/service-performance-review.yaml`
- `ontologies/management/tools/operations/service-standards-alignment.yaml`
- `ontologies/management/tools/operations/shared-vendor-contract-ownership.yaml`
- `ontologies/management/tools/operations/sourcing-strategy-and-spend-overview.yaml`
- `ontologies/management/tools/operations/standards-exception-and-non-conformance-handling.yaml`
- `ontologies/management/tools/operations/standards-publication-and-versioning.yaml`
- `ontologies/management/tools/operations/supplier-risk-and-exit-planning.yaml`
- `ontologies/management/tools/operations/technical-standards-approval.yaml`
- `ontologies/management/tools/operations/vendor-sourcing-and-selection.yaml`
- `ontologies/management/tools/operations/workplace-asset-register.yaml`
- `ontologies/management/tools/operations/workplace-service-management.yaml`
- `ontologies/management/tools/operations/workplace-technology-planning.yaml`
- `ontologies/management/tools/operations/workplace-user-support.yaml`

## `ontologies/management/tools/operations/shared-vendor-contract-ownership.yaml`

- `bss-procurement-advisory:51` | mgmt:event/shared-vendor-contract-ownership/shared-vendor-listed (consumes) | 1 | sourcing-options-advice.yaml, open_questions item 4 ("No cross-domain contract is written for the row from Procurement to Sourcing & purchasing advice"); management contracts/shared-vendor-contract-ownership.md, Outputs row "The list of shared vendors" | Proposed: the event cites a capability contract, not a contract between domains; none is written for this row. The fact itself is decided in both capability contracts (P-16; mgmt5-028; this contract's Inputs row "Procurement's published list of shared vendors" and G8). |
- `pt-finance:74` | mgmt:event/shared-vendor-contract-ownership/shared-vendor-contract-held (consumed) | 1 | `mgmt:catalog/contract/procurement-to-purchasing-outside-services-contracts-with-shared-vendors`, Exposed, row "The contract with a vendor every product depends on"; "Receiving capability: *Proposed:* Open" | Proposed in part: "and what it covers" rests on the row's *Proposed* part (what of the contract a team receives, open question 1), and the receiving capability is open. That a signed contract is held is decided. |
- `pt-finance:75` | pt:tools/operations/product-purchasing; pt:tools/operations/outside-service-contracting (other side: mgmt:event/shared-vendor-contract-ownership/shared-vendor-listed) | 2 | same contract, Exposed, row "The list of shared vendors" (decided; P-16, mgmt5-028) and the line "The Product Team's consuming operation is not named"; operations file inputs "The list of shared vendors, published by Procurement" | Not mirrored: neither file consumes `mgmt:event/shared-vendor-contract-ownership/shared-vendor-listed`, though `request-contract` and `propose-order` read the list. Proposal: add a consumes entry for it, under this contract, counterpart `mgmt:subdomain/procurement`, on `pt:operation/outside-service-contracting/request-contract` and `pt:operation/product-purchasing/propose-order`. In `request-order-under-shared-contract`, input note: "Consumed as mgmt:event/shared-vendor-contract-ownership/shared-vendor-contract-held" stays for the contract; the list is the other event. Needs agreement from `mgmt-shared-operations`. |

## `ontologies/management/tools/operations/standards-exception-and-non-conformance-handling.yaml`

- `tech-architecture-standards-a:112` | tech:event/standards-exception-advice/exception-advice-given (in `ontologies/management/tools/operations/standards-exception-and-non-conformance-handling.yaml`) | 2 | `tech:catalog/contract/technical-standards-to-standards-retirement-proposals-and-exception-advice`, Exposed row "The exception advice"; emitting file `standards-exception-advice.yaml` | fact: "The Technical Team's advice" -> "The exception advice". For `mgmt-shared-operations`. |

## `ontologies/management/tools/operations/standards-publication-and-versioning.yaml`

- `flags-mgmt-d:11` | mgmt:operation/standards-publication-and-versioning/list-standards-in-force | 6 | `ontologies/business-support/knowledge-catalog/policies/runtime-access-to-a-published-ontology.md`, rule 8 (The Board, 14 December 2026): an operation with no person behind it acts for a named accountable person and uses that person's grants; the only exceptions are system processes listed under rule 9. `ontologies/management/tools/operations/standards-publication-and-versioning.yaml`, callers of the operation | `ai_agent: unattended` stands with `on_behalf_of: not_applicable`, and no rule 9 exception is recorded. `on_behalf_of: not_applicable` -> `on_behalf_of: required` |

## `ontologies/management/tools/operations/workplace-asset-register.yaml`

- `mgmt-human-resources-b:39` | mgmt:event/workplace-asset-register/overdue-device-decision-requested (consumes) | 1 | contracts/workplace-technology-support-to-employment-separation-device-not-returned.md, line under "The renewed request ..." ("Event (*Proposal*, fifth open register, stage 2 ...)") | Proposed: the contract marks the event id a Proposal. The fact itself (the renewed request, P-05 and P-11) is a decided row. |

## Rows on your team's assembled files (note the ones in your own domain in `notes/`; do not edit the assembled files)

- `mgmt-team-management-b:46` | `mgmt:access/own-deadlock-handling` (access-capabilities.yaml, description) | 3 | access-capabilities.yaml, the bundle's permissions (hand-over-matter-to-board, record-board-answer, request-steps-already-taken); contract own-deadlock-handling, Outputs row "The referral" ("The matter and the steps already taken, never coaching content") | "Handing a matter the Management Team still cannot agree on to the board of directors, with each member's position and whose matter it is, and recording the board's answer." -> "Handing a matter the Management Team still cannot agree on to the board of directors, saying whose matter it is, and recording the board's answer; and asking Business Support for the steps already taken before a referral to the CEO or the CTO." ("each member's position" is in no term of the contract; the third permission was not described.) |
- `mgmt-team-management-b:60` | `mgmt:access/management-decision-record-keeping` (access-capabilities.yaml, description) | 3 | its permissions (read-team-decision, dispose-decision-record); contract, guarantee 1 (the consensus outcome is the entry; no separate recording act; conflict 8, A) | "Drafting the record of each decision the team reaches by consensus, having the members confirm it, reading it, and disposing of it under the retention schedule and any legal hold." -> "Reading the Management Team's decision record, and disposing of it under the retention schedule and any legal hold." |
- `mgmt-team-management-b:61` | `mgmt:access/team-decision-recording` (access-capabilities.yaml, label and description) | 3 | its permissions (record-received-decision, record-decision-correction, propose-decision-reopening); contract, guarantees 1 and 3 | Label "Recording the Management Team's own decisions" -> "Keeping the entries of the Management Team's decision record". Description "Recording a decision the Management Team reached, recording a correction to it, and proposing that a recorded decision be reopened." -> "Entering a binding decision received from outside the team, shown as received, correcting an entry that was wrongly recorded, and reopening a recorded decision once the team has agreed by consensus to reopen it." |
- `mgmt-team-management-b:70` | `mgmt:access/team-hiring-within-procedures` (access-capabilities.yaml, label and description `TODO`) | 3 | its permissions (request-partner-search, request-partner-engagement-help); contract, guarantee 6 | Label "TODO" -> "Asking for outside help with the Management Team's own hiring". Description "TODO" -> "Asking Business Support's Recruiting partner sourcing to find recruiting partners for a hiring need of the Management Team, or to help engage a partner the team has chosen; never with candidate data." Then `described: true`. |
- `mgmt-team-management-b:81` | `mgmt:access/team-risk-reporting` (access-capabilities.yaml, description) | 3 | its permissions (the sixth is record-risk-insight) | "...handing it over to Enterprise risk and reading it afterwards." -> "...handing it over to Enterprise risk, reading it afterwards, and taking in the risk insight Enterprise risk shares back." |
