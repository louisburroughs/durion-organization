---
id: mgmt:domain-model/review/open-register-2/confirm-apply/tech-talent-development
status: draft
owner: Management Team (Governance)
---

# Carrying through The Board's confirmations of 10 December 2026: `tech-talent-development`

Step 2 of [`BRIEF.md`](BRIEF.md), for the Talent Development domain only (capabilities `part_of` Onboarding & capability assessment, Mentoring & skill growth or Advancement & transfer pathways, and the cross-domain contracts sent from them). Read with [`../CONFIRMATIONS.md`](../CONFIRMATIONS.md), [`../LEFT-OPEN.md`](../LEFT-OPEN.md) and [`lists-technical.md`](lists-technical.md) (the other three lists name no Talent Development code or event). No graph, `errors.md`, glossary, domain map, context map or generated file was edited.

Points 1, 2, 3, 5, 9, 10, 14, 19 and 20 change no Talent Development file (checked by search: no Talent Development file cites the budget-check invariant, an original-TMLU custody code, the Management TMLU code, the fraud files or the funding request). Point 13 (B) concerns Business Support's own additions; the Talent Development scenario "Feedback on Business Support's materials is handed over aggregated" in `learning-effectiveness-review.feature` restates the conditions in the text of bss2-042 (aggregated, no member names, no assessment, development-plan or coaching content), so it was kept. Point 15 names no Talent Development code.

## Changed

| Point | File | What changed |
|---|---|---|
| 16 (`sandbox-access-for-a-person`) | `ontologies/technical/knowledge-catalog/contracts/experiment-based-learning.md` | Error row now reads "Identity & access management has not granted it" with the reused code `tech.not-ready.lab-access-not-granted`; the access is requested through Sandbox provisioning and granted in Identity & access management (Talent Development other 14). Open question 8 added as closed. Sources: Talent Development other 14, CONFIRMATIONS (16). |
| 16 | `ontologies/technical/knowledge-catalog/capabilities/experiment-based-learning.md` | The exception moved from "Not settled" to "Settled by a recorded decision" (Talent Development other 14). Sources added. |
| 16 | `ontologies/technical/knowledge-catalog/specifications/experiment-based-learning.feature` | Header comment: sandbox access moved from "Not covered, because undecided" to "Decided". No scenario added, because this capability grants no access. |
| 16 | `ontologies/technical/tools/operations/experiment-based-learning.yaml` | `record-learning-experiment` errors: `tech.undecided.sandbox-access-for-a-person` replaced by `tech.not-ready.lab-access-not-granted`. `tech.not-ready.researcher-has-not-agreed-to-host` added. The contract already raised it, but the operation did not list it. `open_note` updated. |
| 23 | `ontologies/technical/tools/operations/advancement-and-transfer-reporting.yaml` | Open questions: the note that Management names no consumed event for `advancement-criteria-reported` is corrected, because `role-and-pay-frameworks.yaml` now consumes it. The "ids to be aligned" note is replaced by the named missing consumer of `advancement-or-transfer-outcome-reported`. |
| 23 | `ontologies/technical/tools/operations/transfer-candidate-availability.yaml` | Open questions: the stale "the Product Team's capability has no contract yet" is removed. The missing consumer of `members-available-for-selection` is named. |

## Point 16: the steward's matches for codes owned by this agent

| Code (`tech.undecided.` omitted) | Steward's list | Answer | Reason |
|---|---|---|---|
| `mentor-shortfall-report-not-defined` | settled | **Confirmed** | Talent Development 6 names both the capability that states persistence (Mentor capacity monitoring) and the carrier (Advancement and transfer reporting). Only record files cite it. |
| `development-plan-agreement-not-defined` | settled | **Confirmed** | Talent Development 8 (amended): the mentor is matched first, and the member and the mentor agree each plan and revision. No Capability assessor approval is named. Only record files cite it. |
| `advancement-decision-not-defined` | settled | **Confirmed** | Talent Development 1: the Technical Team decides each member's advancement by consensus. It is still cited by `tmlu-review` (Team Management's file; see Other domains' files). |
| `outcome-report-individual-or-aggregate` | settled | **Confirmed** | Talent Development 5: members are named only when employment changes, and counts are given otherwise. Only record files cite it. |
| `certification-record-holder-not-defined` | settled | **Confirmed** | Talent Development 5: course records stay in the Technical Team's own record. `external-training-and-certification.md` already marks it closed (open question 4) and raises it nowhere. |
| `sandbox-access-for-a-person` (owner named as `tech-experimentation-innovation`; the only citing files are this domain's) | settled | **Confirmed for the Talent Development files** | Talent Development other 14 places the grant in Identity & access management and the request in Sandbox provisioning. The decision speaks of a newly placed person, but the code's question (Sandbox provisioning or Access provisioning) is the same for a member joining an experiment. The citing files are changed. The retirement still needs `tech-experimentation-innovation` to confirm for `sandbox-provisioning` (the errors.md raised-by entry). |
| `move-notice-to-management-not-defined` | doubtful | **Confirmed as settled** (rejecting the doubt) | Talent Development 5 says the transfer outcome reaches the Management Team in Advancement and transfer reporting. Talent Development 4 says the TMLU closes before that report. `member-transfer-handover.md` (this domain) already says at open question 1 that the hand-over gives no notice and no longer raises the code. No file cites it outside the record files. |
| `mentor-sufficiency-not-defined` | doubtful | Kept open | The team sets the measure (Talent Development 6) but has set none. This is policy content. |
| `availability-outside-receiving-teams` | doubtful | Kept open | No decision names the route or the context-map row for forming, rebuilding, cover or redeployment. |
| `hand-over-outside-receiving-teams` | doubtful | Kept open | A member exchange, a rebuild and a move to the Management Team are not named by any decision. |
| `long-unselected-not-defined` | doubtful | Kept open | The term is defined (tech-064). The period is P row tech-089 and is not set. |
| `readiness-review-conduct-not-defined` | doubtful | Kept open | Talent Development 3 settles who judges and the lapse, but not who may ask for a review or when. |

Codes listed under another owner that rest on this domain's decisions: this agent concurs with the steward's matches for `development-plan-and-first-tmlu-relation` (Talent Development 9), `escalation-without-failed-consensus` (Talent Development 6) and `tmlu-record-on-transfer` (Talent Development 4). Confirming them is `tech-team-management`'s.

## Graph changes needed

None.

## Error codes needed

| Point | Team | Code | Change |
|---|---|---|---|
| 16 | Technical | `tech.undecided.mentor-shortfall-report-not-defined` | retire (Talent Development 6); flag the competency questions that cite it for retest |
| 16 | Technical | `tech.undecided.development-plan-agreement-not-defined` | retire (Talent Development 8); flag citing competency questions |
| 16 | Technical | `tech.undecided.outcome-report-individual-or-aggregate` | retire (Talent Development 5); flag citing competency questions |
| 16 | Technical | `tech.undecided.certification-record-holder-not-defined` | retire (Talent Development 5) |
| 16 | Technical | `tech.undecided.move-notice-to-management-not-defined` | retire (Talent Development 4 and 5); raised by no contract now |
| 16 | Technical | `tech.undecided.advancement-decision-not-defined` | retire (Talent Development 1) once `tmlu-review` stops citing it (Other domains' files) |
| 16 | Technical | `tech.undecided.sandbox-access-for-a-person` | retire (Talent Development other 14) once `tech-experimentation-innovation` confirms; no Talent Development file raises it now |
| 16 | Technical | `tech.not-ready.lab-access-not-granted` (raised by) | add `tech:catalog/contract/experiment-based-learning` |
| 16 | Technical | `tech.not-ready.researcher-has-not-agreed-to-host` (raised by) | add `tech:catalog/contract/experiment-based-learning` if it is not already listed |

## Context-map links implied

None new. The two rows proposed in the earlier apply (bss2-042 to People-practice training & materials, tech2-056 to Talent acquisition) are still for `context-map-cartographer`, if they have not been drawn yet.

## Domain map

None.

## Other domains' files

| Point | Agent | File | What it needs |
|---|---|---|---|
| 16 | `tech-team-management` | `ontologies/technical/knowledge-catalog/contracts/tmlu-review.md` (lines 82 and 89); `ontologies/technical/tools/operations/tmlu-review.yaml` (line 117) | Stop citing `tech.undecided.advancement-decision-not-defined`. Talent Development 1 decides that the Technical Team decides an advancement by consensus, after Advancement criteria definition, so a review asked on an advancement follows the team's consensus decision (Consensus decisions & escalation) and not an open question. This agent names no replacement code: which existing Team Management code (if any) applies is that agent's choice. |
| 16 | `tech-experimentation-innovation` | `errors.md` row `tech.undecided.sandbox-access-for-a-person` (raised by `sandbox-provisioning`) | Confirm the match (Talent Development other 14). The Talent Development citations are already gone. |
| 23 | `mgmt-human-resources` | `ontologies/management/tools/operations/advancement-outcome-intake.yaml` | Add a `consumes` event `tech:event/advancement-and-transfer-reporting/advancement-or-transfer-outcome-reported` (`personal_data: true`, `cross_domain_contract: tech:catalog/contract/advancement-transfer-pathways-to-talent-retention-advancement-transfer-outcomes`, counterpart `tech:subdomain/advancement-transfer-pathways`). It goes on the operation that receives the report. The file has no `events:` section yet. |
| 23 | `pt-management` | `ontologies/product-team/tools/operations/technical-team-member-selection.yaml` | Add a `consumes` event `tech:event/transfer-candidate-availability/members-available-for-selection` (`personal_data: true`, `cross_domain_contract: tech:catalog/contract/advancement-transfer-pathways-to-membership-hiring-members-available-for-selection`, counterpart `tech:subdomain/advancement-transfer-pathways`) on `list-members-available`. Its open question at line 142 ("its event id is the Technical Team's to define") can then close. |

## Open points

| Point | What is open |
|---|---|
| 16 | The retirement of `sandbox-access-for-a-person` waits on `tech-experimentation-innovation`. The retirement of `advancement-decision-not-defined` waits on `tech-team-management` changing `tmlu-review`. |
| 16 | Kept open (doubtful, not settled): `mentor-sufficiency-not-defined`, `availability-outside-receiving-teams`, `hand-over-outside-receiving-teams`, `long-unselected-not-defined`, `readiness-review-conduct-not-defined`. |
| 23 | The Business Support Team is also a receiving team for members available for selection, but its context map does not mirror the row and no cross-domain contract exists for that side (`transfer-candidate-availability` contract, open question 3). No event was written. That needs a context-map row first (`context-map-cartographer`, needs agreement from `bss-team-management`). |
| 13 | The aggregated-feedback scenario in this domain's `learning-effectiveness-review.feature` was kept, as noted above. If The Board reads point 13 as covering it as well, it is to be removed. |

## Proposals for The Board

None. Points 8 and 21 are not this agent's.
