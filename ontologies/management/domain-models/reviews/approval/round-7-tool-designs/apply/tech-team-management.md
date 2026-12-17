# Round 7 apply worklist: tech-team-management

Your own rows are in `../findings/tech-team-management.md`: apply every one. Below are the rows other reviewers wrote on your tool designs (the other side of an event, another part of your own domain, and the flag review by Data Management & Security). A row reads `findings file:line`, then the row. Apply them as `CHANGES.md` says.

Your files:

- `ontologies/technical/tools/operations/budget-tracking.yaml`
- `ontologies/technical/tools/operations/commitment-matching.yaml`
- `ontologies/technical/tools/operations/conduct-and-conflict-of-interest-application.yaml`
- `ontologies/technical/tools/operations/cross-team-improvement-sharing.yaml`
- `ontologies/technical/tools/operations/emergency-referral-and-response.yaml`
- `ontologies/technical/tools/operations/escalation-to-management.yaml`
- `ontologies/technical/tools/operations/hiring-within-corporate-procedures.yaml`
- `ontologies/technical/tools/operations/member-selection.yaml`
- `ontologies/technical/tools/operations/membership-change-handling.yaml`
- `ontologies/technical/tools/operations/placed-person-admission.yaml`
- `ontologies/technical/tools/operations/profit-share-allocation.yaml`
- `ontologies/technical/tools/operations/progress-tracking.yaml`
- `ontologies/technical/tools/operations/responsibility-allocation.yaml`
- `ontologies/technical/tools/operations/responsibility-cover-planning.yaml`
- `ontologies/technical/tools/operations/team-decision-record-keeping.yaml`
- `ontologies/technical/tools/operations/team-process-improvement.yaml`
- `ontologies/technical/tools/operations/team-risk-reporting.yaml`
- `ontologies/technical/tools/operations/team-work-planning.yaml`
- `ontologies/technical/tools/operations/tmlu-negotiation.yaml`
- `ontologies/technical/tools/operations/tmlu-record-keeping.yaml`
- `ontologies/technical/tools/operations/tmlu-review.yaml`
- `ontologies/technical/tools/operations/work-coordination.yaml`

## `ontologies/technical/tools/operations/escalation-to-management.yaml`

- `mgmt-strategy-governance-a:131` | mgmt:event/escalated-deadlock-resolution/management-decision-returned and board-answer-returned (emits, on bss:catalog/contract/consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated) | 1 | that contract, Required row "The outcome of the escalation" (one cell *Proposed:* Open) | Proposed in part: the row carries the fact and both event ids; one cell of the row is Proposed. |
- `mgmt-strategy-governance-a:132` | mgmt:event/escalated-deadlock-resolution/management-decision-returned and board-answer-returned (emits, on tech:catalog/contract/consensus-decisions-escalation-to-governance-hiring-decisions-escalated) | 1 | that contract, Required row "The outcome of the escalation" (one cell *Proposed:* Open) | Proposed in part: the contract's event table lists both ids; one cell of the fact's row is Proposed. |
- `mgmt-strategy-governance-a:134` | tech:event/escalation-to-management/matter-escalated (consumes) | 1 | tech contract consensus-decisions-escalation-to-governance-escalated-matters, event table, row "Out" (event id *Proposed*) | Proposed: the contract carries the fact in a decided row (Exposed, "The escalated matter") but the event's id is Proposed. |
- `mgmt-strategy-governance-a:135` | tech:event/escalation-to-management/escalation-withdrawn (consumes) | 1 | same tech contract, event table, second row "Out" (event id *Proposed*) | Proposed: the fact is a decided row (Exposed, "The withdrawal"); the event's id is Proposed. |
- `mgmt-team-management-b:34` | bss:event/consensus-facilitation/help-ended | - | same contract, Exposed row 2 | Decided: the fact is a decided row; only the name of Business Support's emitting operation is *Proposed* there, which is Business Support's side. |

## `ontologies/technical/tools/operations/hiring-within-corporate-procedures.yaml`

- `mgmt-team-management-b:66` | mgmt:event/new-hire-intake/hire-approved, hire-declined-on-condition, selected-person-withdrew | - | pre-check; `mgmt:catalog/contract/talent-acquisition-to-mgmt-membership-hiring-hire-outcomes` | Decided (no finding): taken from the pre-check; the contract was not re-read. |

## `ontologies/technical/tools/operations/placed-person-admission.yaml`

- `mgmt-human-resources-b:88` | tech:event/placed-person-admission/placement-declined (consumes) | 1 | technical contracts/membership-hiring-to-talent-acquisition-declined-placement.md, open question 6 ("*Proposed.* The event for the decline: *Proposal* ... tech5-018") | Proposed: the contract marks the event id a Proposal. The fact (the decline with a team-level reason) is decided (L1). |

## `ontologies/technical/tools/operations/profit-share-allocation.yaml`

- `mgmt-team-management-b:39` | bss:event/profit-participation-calculation/profit-participation-issued | - | `bss:catalog/contract/product-economics-profit-participation-to-team-budget-profit-participation`, Exposed row 1 | Decided: accepted contract, the share is a decided row (only "whether it can ever name a member" is *Proposed* there; the event's `personal_data: false` matches the decided part). |

## `ontologies/technical/tools/operations/responsibility-cover-planning.yaml`

- `flags-tech-c:12` | tech:operation/responsibility-cover-planning/list-single-holder-dependencies | 6 | `ontologies/technical/knowledge-catalog/contracts/tmlu-record-keeping.md`, errors row "The content of a member's TMLU is asked for by an AI agent for gap and dependency analysis" (`tech.not-permitted.tmlu-content-stays-in-the-team`; fix: ask for a fact about the record only) and open question 3 (closed; C-04). `ontologies/technical/knowledge-catalog/contracts/responsibility-cover-planning.md`, Inputs row "The team's responsibilities and their holders" (from the team's own allocation and TMLU records) | `ai_agent: unattended` with the first input's note "From the team's own allocation and TMLU records." An unattended agent doing dependency analysis may read the allocation and facts about a TMLU record, never a TMLU's content. Open: the note should limit the agent to the allocation; the contract's own cell names TMLU records as the source, so the wording is for the home agent (`tech-team-management`). No text given. Needs agreement from `tech-team-management`. |
- `mgmt-shared-operations-a:26` | tech:event/responsibility-cover-planning/emergency-access-requested (consumes) | 1 | `workplace-technology-support-to-tech-responsibilities-tmlus-emergency-access.md`, Required, "*Proposed:* Event (Proposal, tech-team-management; mgmt5-071)" | Proposed: the contract carries this event id only as a *Proposed* part. The request itself is decided (mgmt3-041). |
- `mgmt-shared-operations-a:116` | tech:event/responsibility-cover-planning/emergency-access-requested (other side; home `ontologies/technical/tools/operations/responsibility-cover-planning.yaml`) | 1 | `workplace-technology-support-to-tech-responsibilities-tmlus-emergency-access.md`, Required, "*Proposed:* Event" | Proposed on both sides: the contract carries the event id only as a *Proposed* part. Our side consumes it (mirrored). |

## `ontologies/technical/tools/operations/team-risk-reporting.yaml`

- `flags-tech-c:13` | tech:operation/team-risk-reporting/list-team-risks | 6 | `ontologies/technical/knowledge-catalog/contracts/team-risk-reporting.md`, Inputs row "The work plan and members' commitments" (yes: a commitment is one member's; held in the team's own TMLU records). `ontologies/technical/knowledge-catalog/contracts/tmlu-record-keeping.md`, open question 3 (closed; C-04) | `ai_agent: unattended` reads "The work plan and members' commitments". A member's commitments are the content of the member's TMLU, which no AI agent reads. Open: whether the agent reads only how planned work is matched to commitments (the matches), not the commitments; the contract row does not say. No text given. Needs agreement from `tech-team-management`. |
- `flags-tech-c:14` | tech:operation/team-risk-reporting/propose-team-risk-report | 6 | Same as the row above | Same input, same `ai_agent: unattended`; same open point. No text given. |

## `ontologies/technical/tools/operations/tmlu-record-keeping.yaml`

- `mgmt-strategy-governance-b:146` | tech:event/tmlu-record-keeping/tmlu-original-handed-over (consumes) | 1 | `tech:catalog/contract/responsibilities-tmlus-to-governance-original-tmlu`, events table row "Out" (*Proposed*) | Proposed: the Technical Team's contract marks the event and its sending operation Proposed (C-05). |

## `ontologies/technical/tools/operations/tmlu-review.yaml`

- `flags-tech-c:11` | tech:operation/tmlu-review/check-commitment-evidence | 6 | `ontologies/technical/knowledge-catalog/contracts/tmlu-review.md`, Inputs row "The member's current TMLU" and the *Proposed* row "Evidence of what was agreed, gathered" (facts about the record, never the content); guarantee 4; errors row `tech.not-permitted.tmlu-content-stays-in-the-team`; open question 8 (closed). `ontologies/technical/knowledge-catalog/contracts/tmlu-record-keeping.md`, open question 3 (closed; The Board, C-04, 10 December 2026: AI agents are not allowed readers of a TMLU's content) | `ai_agent: with_person` stands beside a `required: always` input that is the content of the member's TMLU ("What the member and the team last agreed as the member's commitments"). The operation's own note and error code say an agent gets no content, so the two parts of the operation disagree. Open: either the value becomes `none`, or it stays `with_person` and the note says the agent's call takes facts about the record and the evidence of delivered work only. No text given. |

## Rows on your team's assembled files (note the ones in your own domain in `notes/`; do not edit the assembled files)

- `tech-knowledge-engineering-a:22` | permissions.yaml, tech:permission/adr-and-ddr-practice/propose-decision-record-practice (description) | 3 | contract guarantee 6; operation purpose | "Draft a new or revised practice for recording ADRs and DDRs, for the Specification practice coach to approve; a draft is offered to no team." -> "Draft a new or revised practice for recording DDRs, linked to ADR practice, for the Specification practice coach to approve; a draft is offered to no team." |
- `tech-knowledge-engineering-a:23` | permissions.yaml, tech:permission/adr-and-ddr-practice/read-decision-record-practice (description) | 3 | contract guarantee 6 | "Read the approved practice for recording architecture and domain decisions, to record a product's decisions." -> "Read the approved DDR practice and its link to ADR practice, to record a product's domain decisions." |
- `tech-knowledge-engineering-a:102` | permissions.yaml, tech:permission/ontology-practice-assessment/list-assessment-inputs (description) | 3 | same contract, guarantee 5 (Knowledge Engineering 9) | "takes nothing from a Product Team." -> "takes nothing from a Product Team that has not chosen to share its results." |
