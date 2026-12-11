---
id: mgmt:review/open-register-3-apply/tech-talent-development
status: draft
owner: Technical Team
---

# Third open register, apply step 1: tech-talent-development

Talent Development (Technical Team): Onboarding & capability assessment, Mentoring & skill growth, Advancement & transfer pathways. Sources: `FINAL-SET.md` sections 2 to 8, `BOARD-ANSWERS.md`, `REVISIT.md`. Items that touch this domain: tech3-014, tech3-029, tech3-030, tech3-037, tech3-038, tech3-041 (agreement only), tech3-044, tech3-045, tech3-049, A9, P-72, P-73, P-74, P-80, P-81, P-82, R-48, R-54, E-05 (tech3-080, tech3-082), E-01.

**Escalation (E-0 to E-3).** No file in this domain sends a matter to Governance or The Board. Every mention of escalation already says it follows only a failed consensus, through Consensus decisions & escalation (Team Management). Nothing to change here.

## Changed

All files are `status: draft`. Paths are under `ontologies/technical/`.

| File | Change | Source |
| --- | --- | --- |
| `knowledge-catalog/contracts/member-transfer-handover.md` | Input: in an exchange, the fact comes from `pt:capability/member-exchange`. Output: in an exchange, the receiver is the joining team's Membership & hiring; for a move to the Management Team, **where such a move is agreed**, the receiver is `mgmt:subdomain/membership-hiring` (role not named). The error row for `member-does-not-agree-to-hand-over` is narrowed and cites C-29. New Related capabilities row: `pt:capability/member-exchange` `precedes` this capability; the "Not reported" note is removed. Open questions 3 and 5 updated (A9 left for The Board). | tech3-029, tech3-037, tech3-044, A9 |
| `knowledge-catalog/capabilities/member-transfer-handover.md` | Exceptions and open questions 3 and 5 updated the same way. | tech3-029, tech3-037, tech3-044, A9 |
| `knowledge-catalog/specifications/member-transfer-handover.feature` | Header: sources and the "not covered" list. No scenario changed. | same |
| `tools/operations/member-transfer-handover.yaml` | Input notes name `pt:capability/member-exchange`. New output on `hand-over-skills-and-development-needs`: "The hand-over to the receiving team" to `mgmt:subdomain/membership-hiring`, only where such a move is agreed. The open_note and open_questions are updated. | tech3-037, tech3-044, A9 |
| `knowledge-catalog/contracts/transfer-candidate-availability.md` | Roles: the Chief technology officer asks and reads (accountable), and the Portfolio steward contributes. Guarantee 6: a finding lapses after 12 months. New error row raising `tech.undecided.availability-for-cover-or-redeployment-not-defined` (cover, `mgmt:journey/product-cover-arrangement`; redeployment, `mgmt:journey/collective-separation`). New Related capabilities row: `parallel_with` `mgmt:capability/product-team-rebuilding`. Links to the new cross-domain contract. Open questions 1 and 8 updated. | R-54, P-80, tech3-038, tech3-030, tech3-014 |
| `knowledge-catalog/capabilities/transfer-candidate-availability.md` | Exceptions: R-54 roles; cover and redeployment raise the new code; 12-month lapse and "unselected for long". Open questions 1, 2, 5 and 7 updated. | R-54, P-80, tech3-038, tech3-030, tech3-014 |
| `knowledge-catalog/specifications/transfer-candidate-availability.feature` | Lapse scenario uses 12 months. The Product portfolio management scenario names the CTO. **New scenario:** "The view is not given for cover or redeployment while that use is undecided". | P-80, R-54, tech3-038 |
| `tools/operations/transfer-candidate-availability.yaml` | `list-available-members`: new callers `mgmt:role/chief-technology-officer` and `mgmt:role/portfolio-steward`, and new error `tech.undecided.availability-for-cover-or-redeployment-not-defined`. **New emitted event** `tech:event/transfer-candidate-availability/members-available-for-forming-or-rebuilding` (counterpart `mgmt:subdomain/product-portfolio-management`; operation `list-available-members`). Notes updated. | R-54, tech3-038, tech3-014 |
| **New** `knowledge-catalog/contracts/advancement-transfer-pathways-to-product-portfolio-management-members-available-for-forming-or-rebuilding.md` | Cross-domain contract for the row Advancement & transfer pathways to Product portfolio management, already drawn on both maps. It carries the event above, with the CTO and Portfolio steward as the Management roles. | tech3-014, C-29, R-54 |
| `knowledge-catalog/contracts/advancement-transfer-pathways-to-membership-hiring-members-available-for-selection.md` | Open question 2 closed, pointing to the new contract. | tech3-014 |
| `knowledge-catalog/policies/transfer-needs-selection-by-the-receiving-team.md` | Statement: point 1 adds Product portfolio management's selection, and a new point 3 covers forming or rebuilding a team (with the member's agreement, never replacing a running team's selection). A move to the Management Team (A9) and an exchange stay under "Not settled". Sources and Governs updated. | tech3-049 |
| `knowledge-catalog/contracts/readiness-review.md`, `capabilities/readiness-review.md`, `specifications/readiness-review.feature`, `tools/operations/readiness-review.yaml` | Lapse period of 12 months (guarantee 6 and the scenario). The `readiness-review-conduct-not-defined` row is narrowed to "who may ask for a review and when are not recorded", with Talent Development 3 as basis. | P-80, tech3-045 |
| `knowledge-catalog/contracts/advancement-and-transfer-reporting.md`, `capabilities/advancement-and-transfer-reporting.md`, `specifications/advancement-and-transfer-reporting.feature`, `tools/operations/advancement-and-transfer-reporting.yaml` | The "long time unselected" period is 12 months. Removed every citation of `tech.undecided.long-unselected-not-defined` (contract error row; `errors` lists of `list-outcomes-to-report` and `propose-outcome-report`). The input "What counts as a long time unselected" is now from `tech:team`, conditional. | P-80 |
| `knowledge-catalog/contracts/advancement-transfer-pathways-to-talent-retention-advancement-transfer-outcomes.md` | Removed the `long-unselected-not-defined` error row. Glossary note and open question 3 updated. | P-80 |
| `knowledge-catalog/contracts/mentor-capacity-monitoring.md`, `capabilities/mentor-capacity-monitoring.md`, `specifications/mentor-capacity-monitoring.feature`, `tools/operations/mentor-capacity-monitoring.yaml` | Measure set: a mentor within 4 weeks for every developing member; no mentor guides more than 3; a shortfall persists when missed at two quarterly checks in a row. The `mentor-sufficiency-not-defined` row is limited to "who counts as an experienced mentor or a person in development". **New Scenario Outline:** "The measure of enough experienced mentors is applied". The persistence scenario is reworded to quarterly checks. | P-81 |
| `knowledge-catalog/contracts/external-training-and-certification.md`, `capabilities/external-training-and-certification.md`, `specifications/external-training-and-certification.feature`, `tools/operations/external-training-and-certification.yaml` | No separate limit: the agreed training budget line is the limit, and above it the team decides by consensus. Removed every citation of `tech.undecided.training-purchase-limit-not-set`. `approve-training-arrangement` now raises `tech.not-ready.training-outside-agreed-budget-line` (already defined). | P-82 |
| `knowledge-catalog/contracts/learning-effectiveness-review.md`, `capabilities/learning-effectiveness-review.md`, `specifications/learning-effectiveness-review.feature`, `tools/operations/learning-effectiveness-review.yaml` | **New guarantee 9:** raw member feedback is read only by the Talent pathway steward and Capability assessor roles, kept apart from progress records, summarised without names after the review, and deleted within 12 months. **New scenario:** "Raw member feedback is read only by two roles and deleted within 12 months". Stage 2 roles of `talent-practice-review` noted (R-48). `record-member-feedback` guarantees now [5, 7, 9]. | P-72, R-48 |
| `knowledge-catalog/capabilities/graduate-intake.md`, `specifications/graduate-intake.feature` | No waiting period before a further ask that states what changed; a new readiness finding or assessment counts as a change. A decline record is kept 2 years from the decline, or until 1 year after employment ends if later. **New scenario:** "A further ask that states a change needs no waiting period". | P-73, P-74 |

## Graph changes needed

Technical graph (`ontologies/technical/knowledge-graph/graph.yaml`) unless named otherwise:

1. Edge `pt:capability/member-exchange` `precedes` `tech:capability/member-transfer-handover`, with `props.basis` "C-29; open-register-3 tech3-029". The edge crosses teams. Place it where the steward puts cross-team typed edges; the source capability is the Product Team's.
2. Edge `tech:capability/transfer-candidate-availability` `parallel_with` `mgmt:capability/product-team-rebuilding`, with `props.basis` "C-29; open-register-3 tech3-030" and a note that it is not `requires`, because a team can also be rebuilt from new hires.
3. Role answer R-54: `mgmt:role/chief-technology-officer` `relates_to` `tech:capability/transfer-candidate-availability`, with `props.role` "asks for and reads the view of members available when forming or rebuilding a team; accountable on the Product portfolio management side (R-54)". Also `mgmt:role/portfolio-steward` `relates_to` the same capability, with `props.role` "contributes to asking for and reading the view (R-54)". Both roles exist in the Management graph. The capability's own `owned_by` is unchanged.
4. Role answer R-48: stage 2 ("Collection of member feedback") of `tech:journey/talent-practice-review`. Roles become `tech:role/talent-pathway-steward` (accountable) and `tech:role/capability-assessor` (contributing); remove `bss:role/people-practice-trainer`. R-48 does not mention `mgmt:role/reward-and-retention-specialist`, which is on the stage now. Keep it unless the steward reads R-48 as a full replacement (Open points 3).
5. New `Document` node for the contract `tech:contract/advancement-transfer-pathways-to-product-portfolio-management-members-available-for-forming-or-rebuilding`. Draw `documented_by` from `tech:subdomain/advancement-transfer-pathways`, matching how the other cross-domain contracts are represented.
6. Journey gaps the settled policy content answers, for the steward to remove or narrow:
   - The gap on the limit for paid training at stage 3 of `tech:journey/external-training-and-certification` (P-82).
   - The gap on the "long time" period at stage 1 of `tech:journey/unselected-ready-member` (P-80).
   - Any gap on the mentor measure in `tech:journey/mentor-capacity` (P-81). I did not check the exact gap texts.
7. No new role node is needed: R-48 and R-54 name existing roles.

## Error codes needed

Technical `errors.md`, for the steward:

| Action | Code | Meaning / note |
| --- | --- | --- |
| **Add** | `tech.undecided.availability-for-cover-or-redeployment-not-defined` | The view of members available is asked for cover of a product or for redeployment in a collective separation. C-29 covers only forming and rebuilding, and nothing says whether or to whom members are shown for these uses; nothing is shown. Raised by `tech:catalog/contract/transfer-candidate-availability` (`list-available-members`), also cited by the new cross-domain contract. Caller: stop and raise the open question. Basis: tech3-038 (third open register, 10 December 2026). |
| **Narrow** | `tech.undecided.member-does-not-agree-to-hand-over` | "The member does not agree with what is to be handed over, or has declined the move; what follows is not decided." Add C-29 to the basis (tech3-044). |
| **Narrow** | `tech.undecided.readiness-review-conduct-not-defined` | "Who may ask for a review and when are not recorded." Move "Talent Development 3" to the basis (tech3-045). |
| **Narrow** | `tech.undecided.mentor-sufficiency-not-defined` | Narrow to "Who counts as an experienced mentor, or as a person in development, cannot be told; the measure itself is set (P-81)". Still cited by `mentor-capacity-monitoring` (contract and both operations). |
| **Retire** | `tech.undecided.long-unselected-not-defined` | Replacement: none; the period is set (P-80, third open register, 10 December 2026). Removed from every file of this domain. The steward should grep for any remaining citation in competency questions and review notes (Technical `competency-questions.md` cites it). |
| **Retire** | `tech.undecided.training-purchase-limit-not-set` | Replacement: `tech.not-ready.training-outside-agreed-budget-line` (P-82: no separate limit; the budget line is the limit). Removed from every file of this domain. Grep the competency questions as above. |
| Agree (owned by `tech-team-management`) | `tech.not-ready.transfer-selection-not-received` | Reword to "no agreed move received" (tech3-041). Talent Development agrees, as recorded in round 3. It overlaps `tech.not-ready.member-not-selected-by-receiving-team` (this domain); a later merge is possible, not done here. |

## Context-map links implied

| From (team, subdomain) | To (team, subdomain) | Label | Source |
| --- | --- | --- | --- |
| Technical, Advancement & transfer pathways | Management, Membership & hiring | Hand-over of a Technical Team member moving to the Management Team, **where such a move is agreed** (skills and remaining development needs, with the member taking part) | tech3-037. **Conditional on A9:** draw it only if The Board says such a move may happen; otherwise no row. |
| Technical, Advancement & transfer pathways | Management, Product portfolio management | Already drawn (C-29, Q-126). No new row; the contract now exists (tech3-014). | tech3-014 |

No row is implied by `pt:capability/member-exchange` `precedes` `member-transfer-handover`. The hand-over to a Product Team's Membership & hiring still has no row. That was open before this register (contract open question 2) and the register does not settle it.

## Other domains' files

| File | Change | Owner |
| --- | --- | --- |
| `ontologies/management/tools/operations/` (the Product portfolio management capability that forms or rebuilds a team: `venture-establishment` and/or `product-team-rebuilding`) | Add a `consumes` of `tech:event/transfer-candidate-availability/members-available-for-forming-or-rebuilding`, contract `tech:catalog/contract/advancement-transfer-pathways-to-product-portfolio-management-members-available-for-forming-or-rebuilding`, in the operation the CTO uses to ask for and read the view. Until then the tool check warns. I cannot name the exact operation file. | `mgmt-strategy-governance` |
| `ontologies/management/knowledge-catalog/contracts/product-team-rebuilding.md` (if it exists, its Related capabilities) | Mirror row: Transfer candidate availability `parallel_with` Product Team rebuilding (tech3-030). | `mgmt-strategy-governance` |
| `ontologies/product-team/knowledge-catalog/contracts/member-exchange.md` (Related capabilities) | Mirror row: `member-exchange` `precedes` `tech:capability/member-transfer-handover` (tech3-029). | `pt-management` |
| `ontologies/technical/tools/operations/placed-person-admission.yaml`, `knowledge-catalog/contracts/placed-person-admission.md`, `knowledge-catalog/contracts/membership-hiring-to-talent-acquisition-declined-placement.md` | Write P-73 (no waiting period; a further ask states what changed, and a new readiness finding or assessment counts as a change) and P-74 (decline record kept 2 years from the decline, or until 1 year after employment ends if later) into the decline record's guarantees. I wrote them only in graduate intake, which describes the decline. | `tech-team-management` |
| `ontologies/technical/tools/operations/membership-change-handling.yaml` | tech3-041 rewording (see Error codes). | `tech-team-management` |

## Collisions with points to confirm

1. **P-80 against tech-064.** A ready member "unselected for long" must have a finding that has not lapsed and must have been unselected "for the whole of the set period" (tech-064). P-80 sets both the lapse and that period to 12 months. Read literally, a member becomes "unselected for long" only at the moment the finding lapses, so the count is almost always empty. I applied P-80 as given and recorded the tension in the reporting contract (open question 2) and entry. To confirm: do the two 12-month periods run from different starts (the finding against the listing), or should one be shorter?
2. **A9.** Applied tech3-037 with "where such a move is agreed". If The Board says a Technical member may not move into the Management Team, remove the `mgmt:subdomain/membership-hiring` output in `member-transfer-handover.yaml`, the receiver cells in the contract, and the conditional context-map row above.
3. **R-54 (The Board's own choice).** The CTO is accountable for asking for and reading the view on the Product portfolio management side. The Management graph already gives the CTO "Selection of first members with technical skills", so I found no collision. Noted only because it was not the recommended option.
4. **P-73 wording.** A "new readiness finding" is a Technical Team member's finding. A person declined at placement is not yet a member, so that part of P-73 may never apply to a declined placement. Applied as given.

## Open points

1. Exact Management operation that consumes the new event (Other domains' files, row 1): not named in any source.
2. The receiving Management role for a move to the Management Team (tech3-037 says naming it is R): not answered in this register.
3. R-48: whether `mgmt:role/reward-and-retention-specialist` stays on stage 2 of `tech:journey/talent-practice-review`. R-48 names only the two Technical roles and the removal of Business Support's trainer.
4. P-72: whether the 12 months run from collection or from the review, and whether a legal hold stops the deletion. P-72 does not say. No operation yet writes the unnamed summary or disposes of raw feedback, and none is designed here.
5. P-74: whether a legal hold overrides disposal of a decline record. Not stated.
6. P-81: when the 4 weeks start, and who counts as an experienced mentor or a person in development (the narrowed code).
7. P-72 and P-74 are marked "needs evidence". E-05's proposed research note, "Sharing employee and graduate information (California, Canada federal)", covers tech3-080 and tech3-082. It is added only after its licence check, and state law waits on E-01 (parked: the states and provinces are not known). Every personal-data statement in this domain stays federal-only and says so.
8. The personal-data flags on this domain's operations, including the new event and the new `mgmt:subdomain/membership-hiring` output, are not yet reviewed by Data Management & Security (tech3-020).
9. Competency questions in Technical `competency-questions.md` that cite the two retired codes need retesting (tech3-018). Not done here.
10. No checks were run: this agent has no shell. The steward should run `validate_catalog.py`, `validate_tools.py`, `generate_tools.py` and `generate_catalog_index.py` after step 2. `validate_tools.py` will fail on `tech.undecided.availability-for-cover-or-redeployment-not-defined` until the code is added to `errors.md`, and will warn on the new event until the Management side consumes it.
