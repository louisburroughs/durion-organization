# Round 7 apply worklist: tech-talent-development

Your own rows are in `../findings/tech-talent-development.md`: apply every one. Below are the rows other reviewers wrote on your tool designs (the other side of an event, another part of your own domain, and the flag review by Data Management & Security). A row reads `findings file:line`, then the row. Apply them as `CHANGES.md` says.

Your files:

- `ontologies/technical/tools/operations/advancement-and-transfer-reporting.yaml`
- `ontologies/technical/tools/operations/advancement-criteria-definition.yaml`
- `ontologies/technical/tools/operations/capability-assessment.yaml`
- `ontologies/technical/tools/operations/development-planning.yaml`
- `ontologies/technical/tools/operations/experiment-based-learning.yaml`
- `ontologies/technical/tools/operations/external-training-and-certification.yaml`
- `ontologies/technical/tools/operations/graduate-intake.yaml`
- `ontologies/technical/tools/operations/learning-effectiveness-review.yaml`
- `ontologies/technical/tools/operations/member-transfer-handover.yaml`
- `ontologies/technical/tools/operations/mentor-capacity-monitoring.yaml`
- `ontologies/technical/tools/operations/mentor-matching.yaml`
- `ontologies/technical/tools/operations/new-hire-onboarding.yaml`
- `ontologies/technical/tools/operations/readiness-review.yaml`
- `ontologies/technical/tools/operations/technical-skills-framework.yaml`
- `ontologies/technical/tools/operations/transfer-candidate-availability.yaml`

## `ontologies/technical/tools/operations/graduate-intake.yaml`

- `flags-tech-b:10` | tech:operation/graduate-intake/hand-over-to-onboarding | 5 | `ontologies/technical/knowledge-catalog/contracts/graduate-intake.md`, Outputs, row "Feedback on graduates" (Personal data: "Open"; *Proposed:* what may be shared about a named graduate, entry open question 5); `ontologies/technical/tools/operations/graduate-intake.yaml`, output "Feedback on graduates" | The operation marks the fact `personal_data: false`, while the contract leaves the cell open and feedback on a named graduate would be personal data. Open: no decision says what the feedback holds, so no text is given; the flag should not read as settled "false". |

## `ontologies/technical/tools/operations/member-transfer-handover.yaml`

- `bss-team-management-a:85` | tech:event/member-transfer-handover/hand-over-made-to-receiving-team; tech:event/member-transfer-handover/member-declined-move (other side) | 2 | `advancement-transfer-pathways-to-bss-membership-hiring-member-hand-over.md` (lines naming both events); no Business Support operations file has a consumes entry for either | Not mirrored on our side: `new-member-onboarding` and `member-selection` have no consumes entry. Which operation takes each in is open (a member's arrival by transfer is an input of `new-member-onboarding/check-new-member-arrival`; no operation here takes in a declined move). Nothing in the home file misstates our side. |
- `mgmt-team-management-a:76` | Other side: tech:event/member-transfer-handover/member-declined-move (member-transfer-handover.yaml, `tech-talent-development`) | 2 | `tech:catalog/contract/advancement-transfer-pathways-to-mgmt-membership-hiring-member-hand-over`; new-member-onboarding.yaml (consumes only hand-over-made-to-receiving-team) | Not mirrored: no Team Management tool design consumes the member's decline. Which operation receives it: open. The event does not misstate this side. |

## `ontologies/technical/tools/operations/transfer-candidate-availability.yaml`

- `mgmt-strategy-governance-a:164` | tech:event/transfer-candidate-availability/members-available-for-forming-or-rebuilding (other side; home `ontologies/technical/tools/operations/transfer-candidate-availability.yaml`, tech-talent-development) | 2 | tech:catalog/contract/advancement-transfer-pathways-to-product-portfolio-management-members-available-for-forming-or-rebuilding | No Management tool design consumes the event, so our side does not mirror it. Open: which Product portfolio management operation receives it is for the files of list b; no text given. |

## Rows on your team's assembled files (note the ones in your own domain in `notes/`; do not edit the assembled files)

- `tech-knowledge-engineering-a:22` | permissions.yaml, tech:permission/adr-and-ddr-practice/propose-decision-record-practice (description) | 3 | contract guarantee 6; operation purpose | "Draft a new or revised practice for recording ADRs and DDRs, for the Specification practice coach to approve; a draft is offered to no team." -> "Draft a new or revised practice for recording DDRs, linked to ADR practice, for the Specification practice coach to approve; a draft is offered to no team." |
- `tech-knowledge-engineering-a:23` | permissions.yaml, tech:permission/adr-and-ddr-practice/read-decision-record-practice (description) | 3 | contract guarantee 6 | "Read the approved practice for recording architecture and domain decisions, to record a product's decisions." -> "Read the approved DDR practice and its link to ADR practice, to record a product's domain decisions." |
- `tech-knowledge-engineering-a:102` | permissions.yaml, tech:permission/ontology-practice-assessment/list-assessment-inputs (description) | 3 | same contract, guarantee 5 (Knowledge Engineering 9) | "takes nothing from a Product Team." -> "takes nothing from a Product Team that has not chosen to share its results." |
