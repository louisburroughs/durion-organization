---
id: mgmt:domain-model/review/survey-knock-on/tech-team-management
status: draft
owner: Management Team (Governance)
---

# Survey knock-on, pass 1: Technical Team, Team Management

Decisions: the Team Management rows of `ontologies/technical/domain-models/decisions-steward-survey.md` (Team Management 1 to 14 are this domain's; 15 to 20 belong to other domains and were not carried through here). All paths below are under `ontologies/technical/` unless stated. `validate_catalog.py` and `validate_tools.py` could not be run in this pass (no shell was available); the edits were checked against the validators' rules by reading them: no new error code is put in backticks, no operation id was changed, and every precondition and guarantee number an operation lists exists in its contract.

## Changed

| Decision | File | What changed |
| --- | --- | --- |
| TM4, TM5 | knowledge-catalog/capabilities/commitment-matching.md | The member's agreement is the approval; matching runs after every replanning, including after a member leaves; placement matches first responsibilities only; unmatched work goes to Team work planning, then the team, then Staffing needs planning. Open questions 1, 3 and 4 closed. |
| TM4, TM5 | knowledge-catalog/specifications/commitment-matching.feature | Scenarios rewritten and added: agreement, disagreement goes to the team, replanning, a member leaves, placement, unmatched work. |
| TM4, TM5 | knowledge-catalog/contracts/commitment-matching.md | Guarantees 1, 3 and 4 rewritten, 7 and 8 added; a disagreement output; error rows for a match before the first TMLU, an unapproved match and undefined unmatched work removed; open questions updated. |
| TM4, TM5 | tools/operations/commitment-matching.yaml | approve-commitment-match no longer open; undecided errors removed; propose-commitment-match guarantees 3 to 8; first-responsibilities input conditional. |
| TM4 | knowledge-catalog/capabilities/responsibility-cover-planning.md | The covering member's agreement is the approval; a disagreement goes to the team; a cover gap is recorded once and passed on once. |
| TM4 | knowledge-catalog/specifications/responsibility-cover-planning.feature | Scenarios for agreement, disagreement and a single cover-gap hand-over. |
| TM4 | knowledge-catalog/contracts/responsibility-cover-planning.md | Guarantee 3 rewritten; the cover-not-approved error row removed. |
| TM4 | tools/operations/responsibility-cover-planning.yaml | approve-cover-arrangement no longer open; cover-not-approved removed from record-cover-gap. |
| TM7 | knowledge-catalog/capabilities/conduct-and-conflict-of-interest-application.md | Standing aside in a selection until Governance's conflict-of-interest rule exists; too few remaining takes the failed-hiring route. |
| TM7 | knowledge-catalog/specifications/conduct-and-conflict-of-interest-application.feature | Two scenarios added (standing aside; too few remaining). |
| TM7 | knowledge-catalog/contracts/conduct-and-conflict-of-interest-application.md | Guarantee 7 added; error rows narrowed to matters other than a selection. |
| TM7 | tools/operations/conduct-and-conflict-of-interest-application.yaml | record-standing-aside: guarantee 7, open note updated. |
| TM7 | knowledge-catalog/capabilities/member-selection.md | Open question 4 updated. |
| TM12 | knowledge-catalog/capabilities/progress-tracking.md | Evidence of delivered work only on request after a raised shortfall; evidence found wrong reopens the TMLU review and the member is told. |
| TM12 | knowledge-catalog/specifications/progress-tracking.feature | Scenarios for evidence on request and evidence found wrong. |
| TM12 | knowledge-catalog/contracts/progress-tracking.md | Guarantees 6 and 7 added. |
| TM12 | tools/operations/progress-tracking.yaml | check-delivered-work guarantees 4 to 6. |
| TM6, TM9, TM10, TM12 | knowledge-catalog/capabilities/tmlu-review.md | Open questions 6, 9 and 10 updated. |
| TM6, TM9, TM10, TM12 | knowledge-catalog/specifications/tmlu-review.feature | Three scenarios added. |
| TM6, TM9, TM10, TM12 | knowledge-catalog/contracts/tmlu-review.md | Inputs (including evidence found wrong); guarantees 7 and 8; edge to Development planning now `requires`; open questions 6, 7 and 9 updated. |
| TM1, TM9, TM10 | knowledge-catalog/capabilities/tmlu-record-keeping.md | Exceptions and open questions updated. |
| TM1, TM9, TM10 | knowledge-catalog/specifications/tmlu-record-keeping.feature | Four scenarios added or changed. |
| TM1, TM9, TM10 | knowledge-catalog/contracts/tmlu-record-keeping.md | Agreement of those affected; precondition 1; guarantee 3 (custody passes only when a termination case opens, the team keeps a copy); guarantee 8 (first TMLUs before procedures); error rows and open questions 4 and 6 updated. |
| TM1, TM9, TM10 | tools/operations/tmlu-record-keeping.yaml | record-agreed-tmlu inputs; guarantee 8. |
| TM1, TM9, TM10 | knowledge-catalog/capabilities/tmlu-negotiation.md | Exceptions; open questions 3 and 4 updated. |
| TM1, TM9, TM10 | knowledge-catalog/specifications/tmlu-negotiation.feature | Two scenarios added. |
| TM1, TM9, TM10 | knowledge-catalog/contracts/tmlu-negotiation.md | Inputs, output, guarantee 2, guarantee 6; open questions 3 to 6. |
| TM1, TM9, TM10 | tools/operations/tmlu-negotiation.yaml | record-negotiation-concluded: guarantee 6; output to Responsibilities & TMLUs. |
| TM1 | knowledge-catalog/capabilities/responsibility-allocation.md | Open question 3 closed. |
| TM1 | knowledge-catalog/specifications/responsibility-allocation.feature | Scenario for agreement of those affected without whole-team consensus. |
| TM1 | knowledge-catalog/contracts/responsibility-allocation.md | Guarantee 1 and open question 3. |
| TM1 | tools/operations/responsibility-allocation.yaml | Notes. |
| TM1, TM5, TM6, TM14 | knowledge-catalog/capabilities/team-work-planning.md | Exceptions; open questions 1, 3 and 4. |
| TM1, TM5, TM6, TM14 | knowledge-catalog/specifications/team-work-planning.feature | Six scenarios added. |
| TM1, TM5, TM6, TM14 | knowledge-catalog/contracts/team-work-planning.md | Inputs, outputs; precondition 3 (the cycle's plan needs consensus) and 4 (replanning requires reallocation); guarantees 8 to 10; two error rows with no code; a fixed date that cannot be met goes to Shared services management; edge to Responsibility allocation now `requires`; open questions 1 to 3. |
| TM1, TM5, TM6, TM14 | tools/operations/team-work-planning.yaml | check-fixed-dates no longer open; record-work-plan inputs, output, preconditions 1 to 4, guarantees 1 to 10; open questions. |
| TM14 | knowledge-catalog/capabilities/team-risk-reporting.md | Open question 6 closed. |
| TM14 | knowledge-catalog/specifications/team-risk-reporting.feature | One scenario added. |
| TM14 | knowledge-catalog/contracts/team-risk-reporting.md | Input row, guarantee 7, error row, open question 5. |
| TM13 | knowledge-catalog/capabilities/cross-team-improvement-sharing.md | Exception added; open question 3 closed. |
| TM13 | knowledge-catalog/specifications/cross-team-improvement-sharing.feature | One scenario added, one changed. |
| TM13 | knowledge-catalog/contracts/cross-team-improvement-sharing.md | Guarantees 6 and 7; edge now `triggers` Team process improvement; open question 3 closed. |
| TM13 | tools/operations/cross-team-improvement-sharing.yaml | Guarantees and notes. |
| TM6, TM13 | knowledge-catalog/capabilities/team-process-improvement.md | Text updated. |
| TM6, TM13 | knowledge-catalog/specifications/team-process-improvement.feature | One scenario added. |
| TM6, TM13 | knowledge-catalog/contracts/team-process-improvement.md | Guarantees 6 and 7. |
| TM6 | knowledge-catalog/capabilities/membership-change-handling.md | Text updated. |
| TM6 | knowledge-catalog/specifications/membership-change-handling.feature | One scenario added, one changed. |
| TM6 | knowledge-catalog/contracts/membership-change-handling.md | Hand-over input; precondition 4; error row with no code; edge to Member transfer handover now `requires`. |
| TM6 | tools/operations/membership-change-handling.yaml | record-membership-change: hand-over input; preconditions 1, 3 and 4. |
| TM2, TM3 | knowledge-catalog/capabilities/profit-share-allocation.md | Open question 3 closed. |
| TM2, TM3 | knowledge-catalog/specifications/profit-share-allocation.feature | Escalation scenario added. |
| TM2, TM3 | knowledge-catalog/contracts/profit-share-allocation.md | Failed consensus goes to facilitation then Governance; escalation-procedure row removed; `requires` Consensus decision-making; open question 2 closed. |
| TM2, TM3 | tools/operations/profit-share-allocation.yaml | escalation-procedure-not-defined removed from record-agreed-allocation. |
| TM3 | knowledge-catalog/capabilities/escalation-to-management.md | Every matter takes the hiring route; exceptions and open questions 1, 4 and 5. |
| TM3 | knowledge-catalog/specifications/escalation-to-management.feature | Three scenarios added. |
| TM3 | knowledge-catalog/contracts/escalation-to-management.md | Facilitation first for every matter, outcome returns to the team; overspend input; preconditions and guarantees 3, 4 and 7; the row for other matters' outcomes removed; open questions 1, 4 and 5. |
| TM3 | tools/operations/escalation-to-management.yaml | hand-over-escalation and record-escalation-outcome; escalation-outcome-for-other-matters removed. |
| TM2, TM3 | knowledge-catalog/capabilities/budget-tracking.md | Open question 6 closed: a spend is checked, not confirmed; an overspend goes to facilitation, then Governance. |
| TM2, TM3 | knowledge-catalog/specifications/budget-tracking.feature | Two scenarios added. |
| TM2, TM3 | knowledge-catalog/contracts/budget-tracking.md | Two outputs; guarantees 7 and 8. |
| TM2, TM3 | tools/operations/budget-tracking.yaml | read-budget-position guarantee 7; propose-plan-adjustment guarantee 8; usage text. |

## Graph changes needed

| Decision | Team graph | Change |
| --- | --- | --- |
| TM6 | technical | `tech:capability/membership-change-handling` `requires` `tech:capability/member-transfer-handover`, replacing `precedes`. (applied: the existing edge was `parallel_with`, not `precedes`; it is replaced by `requires`) |
| TM6 | technical | `tech:capability/team-work-planning` `requires` `tech:capability/responsibility-allocation` (for a replanning), replacing `precedes`. (applied: the existing `precedes` ran the other way and is replaced) |
| TM12 | technical | `tech:capability/development-planning` `requires` `tech:capability/tmlu-review`, replacing `precedes`. (applied) |
| TM2, TM3 | technical | `tech:capability/profit-share-allocation` `requires` `tech:capability/consensus-decision-making`. (applied) |
| TM2 | management | `mgmt:journey/profit-share-bonus-payout`, stage 2, to use each team's Consensus decision-making. (applied: Management graph) |
| TM14 | management | `mgmt:journey/service-performance-review`, stage 4, adds `tech:capability/team-work-planning`. (applied: Management graph) |
| TM6 | technical | `tech:journey/membership-adjustment-after-transfer`, stage 5, adds `tech:capability/mentor-capacity-monitoring`. (applied) |
| TM13 | technical | `tech:capability/cross-team-improvement-sharing` `triggers` `tech:capability/team-process-improvement`, replacing `precedes` Consensus decision-making. (applied: the existing `requires` to Team process improvement is changed to `triggers`) |
| TM2 | technical | `tech:journey/external-training-and-certification`, stage 4 "Confirmation of budget and payment", renamed to a budget check. (applied: stage 4 now named "Budget check") |
| TM1 | technical | `tech:journey/first-tmlu-agreement`: the "Team agreement of the TMLU" stage becomes the agreement of those affected. (applied: stage 3 now named "Agreement of those affected") |
| TM5 | technical | `tech:capability/commitment-matching` follows `tech:capability/team-work-planning` on every replanning (`precedes` or `triggers`). (not applied: the row leaves the edge type open ("`precedes` or `triggers`"); no edge between the two capabilities exists yet) (not applied: the row leaves the edge type open ("`precedes` or `triggers`"); no edge between the two capabilities exists yet) |
| TM14 | technical | `tech:capability/team-work-planning` `triggers` `tech:capability/team-risk-reporting` when a fixed date cannot be met. (applied) |
| TM3 | technical | `tech:journey/unresolved-issue-escalation`: outcome "The Management Team has resolved the issue" to read that the matter returns to the team. (applied) |
| TM3 | technical | `tech:capability/budget-tracking` `triggers` `tech:capability/escalation-to-management` for an overspend the team cannot cover. (applied) |

## Error codes needed

| Decision | Team | Code | Meaning |
| --- | --- | --- | --- |
| TM6 | Technical | tech.not-ready.transfer-handover-not-made | A membership change is recorded before the transfer hand-over from Talent Development is made. (applied) |
| TM1 | Technical | tech.not-ready.work-plan-not-agreed-by-team | The cycle's work plan is recorded without the team's consensus. (applied) |
| TM6 | Technical | tech.not-ready.responsibilities-not-reallocated | A replanning is made before the responsibilities are reallocated. (applied) |
| TM7 | Technical | tech.declined.too-few-members-to-select | Too few members remain to select once those with a personal stake stand aside. (applied) |
| TM4, TM5 | Technical | tech.undecided.commitment-match-before-first-tmlu | No longer used by this domain's files; candidate for removal. (not applied: tech.undecided.commitment-match-before-first-tmlu is still used in competency-questions.md, commitment-matching.md) |
| TM4 | Technical | tech.not-ready.commitment-match-not-approved | No longer used; candidate for removal. (not applied: tech.not-ready.commitment-match-not-approved is still used in commitment-matching.md) |
| TM5 | Technical | tech.undecided.unmatched-work-not-defined | No longer used; candidate for removal. (not applied: tech.undecided.unmatched-work-not-defined is still used in competency-questions.md, commitment-matching.md) |
| TM4 | Technical | tech.not-ready.cover-not-approved | No longer used; candidate for removal. (not applied: tech.not-ready.cover-not-approved is still used in responsibility-cover-planning.md) |
| TM3 | Technical | tech.undecided.escalation-outcome-for-other-matters | No longer used; candidate for removal. (not applied: tech.undecided.escalation-outcome-for-other-matters is still used in competency-questions.md) |
| TM3 | Technical | tech.undecided.escalation-procedure-not-defined | No longer used by Profit-share allocation; still used by Escalation to Management. (applied) |

## Context-map links implied

| Decision | From | To | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| TM9 | Business Support, Consensus facilitation & escalation support | Technical, Responsibilities & TMLUs | TMLU facilitation when negotiation or review stalls | Service (customer–supplier) (applied: technical) (applied: business-support) |
| TM10 | Management, Governance | Technical, Responsibilities & TMLUs | TMLU procedures and their changes | Published constraint (applied: technical) (applied: management, already present) |
| TM10 | Technical, Responsibilities & TMLUs | Management, Governance | The original TMLU when a termination case opens (the team keeps a copy) | Agreed message (applied: technical) (applied: management, already present) |
| TM14 | Technical, Project management | Management, Shared services management | A method or tooling for a mandatory change cannot be ready by the fixed date | Agreed message (applied: technical) (applied: management, already present) |
| TM3 | Business Support, Consensus facilitation & escalation support | Technical, Consensus decisions & escalation | Consensus facilitation for every matter (the existing row covers hiring only) | Service, two-way (applied: technical) (applied: business-support) |
| TM3 | Technical, Consensus decisions & escalation | Management, Governance | Any matter escalated after facilitation, and the outcome back to the team (the existing row covers hiring only, out only) | Agreed message, two-way (applied: technical) (applied: management, already present) |

## Domain map

| Decision | Team | Open question closed, or text that now states an old position |
| --- | --- | --- |
| TM3 | Technical | Decisions from review, "Where does a hiring decision go when the team cannot reach consensus on it?" covers hiring only; the route now applies to every matter (text is narrower than the decision, not wrong). (applied: the hiring-route decision row and the Consensus decisions & escalation row now cover every matter the team cannot settle by consensus) |
| TM1 to TM14 | Technical | No open question in the domain map is closed by these decisions. (applied: nothing to change in the domain map) |

## Other domains' files

| Decision | Agent | File | What it needs |
| --- | --- | --- | --- |
| TM7 | mgmt-strategy-governance | ontologies/management/knowledge-catalog/specifications/common-consensus-decision-making.feature, common-member-selection.feature | A personal-stake (standing aside) scenario. |
| TM9 | bss-coaching-advice | ontologies/business-support/domain-models/context-map.md; kaizen journey stage 1 | The TMLU facilitation row and stage. |
| TM11 | bss-coaching-advice | Business Support TMLU procedure guidance files | Guidance mode as decided (Team Management 11 belongs to Business Support). |
| TM6, TM12 | tech-talent-development | development-planning, member-transfer-handover, mentor-capacity-monitoring contracts | Mirror the `requires` edges and the stage 5 addition. |
| TM14 | mgmt-shared-operations | Shared services management contract and context map | The row for a mandatory change that cannot be ready in time. |
| TM10 | mgmt-strategy-governance | Governance TMLU procedure and custody files | Procedures and their changes published; custody of the original only when a termination case opens. |
| TM4 | pt-management, bss-team-management | Their commitment-matching and cover-planning files | The same design: the member's agreement is the approval. (not applied for `pt-management`: a Technical Team decision does not settle the Product Team's design, and the Product Team decision Finance 7, as pt-finance carries it, keeps the accountable role's approval for matching; left in commitment-and-capacity-matching open question 4) |
| TM2 | mgmt-team-management, bss-team-management, pt-finance | Payout journey stage 2 and their profit-share files | Allocation by each team's consensus; escalation by the common route. (applied: mgmt-team-management, profit-share files; the journey stage is the steward's) |

## Open points

| Decision | Why it could not be carried through |
| --- | --- |
| TM4 | The wording "Responsibilities & TMLUs (match) or Project management" leaves open which subdomain records a match and a cover arrangement; the files say "the team's own record". |
| TM1 | Whether a replanning within the cycle needs whole-team consensus is not stated; kept open in Team work planning. |
| TM8 | Confirms the existing position; nothing to change. |
| TM11 | Belongs to Business Support; not carried through here. |
| TM3 | What happens if the team still cannot agree after an escalation returns a matter is not decided. |
| TM1 to TM14 | Role questions stay parked in the Management domain map's open question 7; approver roles in the tool designs remain the candidate recording roles. |
| TM1 to TM14 | New error codes are not in `errors.md` (out of scope for pass 1), so their rows say "No code is defined". |

## Pass 2: rows from other domains

Paths under `ontologies/technical/`. `validate_catalog.py` and `validate_tools.py` could not be run (no shell in this run); edits were checked by reading: no new code in backticks, no operation id changed, every guarantee number an operation lists exists in its contract. Rows already carried by the earlier, interrupted run were checked and left alone.

| From | Decision | File | What changed, or why not |
| --- | --- | --- | --- |
| bss-coaching-advice | CA 5 | responsibility-allocation (entry, contract, specification, tool design) | Already there: needs identification precedes allocation (input, edge, scenario, operation note). Nothing added. |
| bss-coaching-advice | CA 12 (legal hold) | tmlu-record-keeping (entry, contract, specification, tool design) | Added: a legal hold needs no TMLU steward approval (guarantee 6, scenario, entry, record-legal-hold note, source). |
| bss-coaching-advice | CA 12 (consensus before recording) | tmlu-record-keeping | Not applied: conflicts with Team Management 1 (decided for the Technical Team: the agreement of those affected, whole-team consensus only for a dispute). |
| bss-coaching-advice | CA 10 | cross-team-improvement-sharing (entry, contract, specification, tool design) | Added: only an offered change that is "in use" reaches a walk (input, guarantee 8, scenario, entry, hand-over note and guarantee). "Walk optional" and `triggers` were already there (Team Management 13). |
| bss-coaching-advice | CA 8 | catalog and tool files citing `tmlu-commitment-mediation` | Not applied: no Technical catalog or tool file cites it (only the graph and a review note do). |
| bss-financial-advisory | FA 11 | operating-budget-planning, profit-share-allocation | Already there (entries and contract input). Nothing added. |
| mgmt-human-resources | HR 8, 9 | new-hire-onboarding, member-selection, hiring-within-corporate-procedures, advancement-and-transfer-reporting, responsibility-allocation, tmlu-negotiation, commitment-matching | Already there (no further selection for a placed person; self-selected hire skips placement; `tech.undecided.placement-or-own-selection` no longer used in the contracts). |
| mgmt-human-resources | HR 10 | membership-change-handling | Already there (reported to Advancement outcome intake, with consent). |
| mgmt-human-resources | HR 13 | profit-share-allocation | Already there (one route to Bonus payout; nothing while consensus fails). |
| mgmt-human-resources | HR 15 | staffing-needs-planning | Already there (the plan informs and binds no one). |
| tech-talent-development | TD4, TD6, TD7, TD8, TD9 | tmlu-record-keeping, escalation-to-management, member-selection, budget-tracking, tmlu-negotiation, responsibility-allocation | Already there (closing on transfer; escalation only after failed consensus; admission by consensus; training cost check; plan and mentor match into the first TMLU). |
| tech-talent-development | other 12 | tmlu-review (entry, contract, tool design); tmlu-negotiation tool design | Added: only the member, the affected colleagues and whoever holds the TMLU record read a TMLU or a review (guarantee 4, open question 8, notes); allocation first (negotiation note). Other files already had it. |
| tech-talent-development | other 16 | operating-budget-planning | Already there (agreed budget written to the Management Team's books). |
| tech-talent-development | TD7 (admission capability) | member-selection | Already there; the capability that records admission is still not named in the graph (see open points). |
| tech-experimentation-innovation | E&I 12 | team-work-planning, consensus-decision-making, escalation-to-management | Already there (reserved share; previous agenda stands; route widened beyond hiring). |
| mgmt-risk-compliance | Risk & Compliance 5 | team-risk-reporting (entry, contract, specification, tool design) | Added: one approved report per cycle, "no risk" when there is none, residual key-person dependency and continuity input, no member named (guarantee 8, scenario, entry, open questions 3 and 4, source). The context-map row is the cartographer's. Not applied to technical-risk-reporting (Architecture & Standards). |
| mgmt-team-management | Team Management 7 (cover gap half) | responsibility-cover-planning (entry, contract, specification, tool design) | Added: a cover gap is raised in one act, nobody confirms it first, no separate approval before it reaches Membership & hiring. The tool design keeps its approval block because the capability's mode (AI-led, human-approved) requires one before effect; the block now says the recording is the act. |
| mgmt-team-management | Team Management 10 (one conflict-of-interest shape) | conduct-and-conflict-of-interest-application (entry, contract, specification, tool design) | Added: anyone may raise a stake, the member declares it and stands aside, handling judged and recorded only if disputed (guarantee 8, two scenarios, entry, error row, record-interest-declaration). `tech.undecided.interest-identified-not-declared` is no longer used here. |
| mgmt-team-management | Team Management 7 (conflict-of-interest standing aside) | conduct-and-conflict-of-interest-application, member-selection | Already there from pass 1 (standing aside in a selection, failed-hiring route). |
| bss-coaching-advice, mgmt-team-management, pt-management, others | rows from this domain's own notes (CA TM9, TM11; Mgmt TM2; pt-management TM4) | n/a | No action: they are other domains' applications of this file's rows. |

Open points from pass 2: the code `tech.undecided.interest-identified-not-declared` is now unused in this domain's files (candidate for removal in `errors.md`); `tech.not-found.no-team-risk-to-report` is no longer raised for a cycle's report (its `errors.md` text still says whether a report is given is open); the capability that records admission to membership is still unnamed (Talent Development 7); whether the team agrees its risk report by consensus first stays open (Risk & Compliance 5 says only "the team's own rules"). (not applied: tech.undecided.interest-identified-not-declared is still used in conduct-and-conflict-of-interest-application.md; the row names no exact new wording for the errors.md text (contract and tool design still raise it))
