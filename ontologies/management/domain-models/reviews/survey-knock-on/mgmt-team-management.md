---
id: mgmt:domain-model/review/survey-knock-on/mgmt-team-management
status: draft
owner: Management Team (Governance)
---

# Survey knock-on, Pass 1: Team Management (Management Team)

Domain agent `mgmt-team-management`. Decisions: `ontologies/management/domain-models/decisions-steward-survey.md` (rows "Team Management n"), and the Board decision of 7 December 2026 in the Management domain map's Decisions from review on the Management Team's own deadlocks (entered there as Team Management 2). Rows 18 and 20 are "Same as" rows and were skipped; row 19 is answered by other domains' questions; row 7 concerns Technical Team capabilities and is listed under Other domains' files. All files edited stay `status: draft`.

## Changed

| Decision | File | What changed |
| --- | --- | --- |
| TM 1 | knowledge-catalog/capabilities/team-decision-recording.md | Marked to be folded into Consensus decision-making (one act); open question settled; new open question on retiring the node |
| TM 1 | knowledge-catalog/contracts/team-decision-recording.md | "To be retired" note; open question settled |
| TM 1 | tools/operations/team-decision-recording.yaml | Open question noting the fold |
| TM 1, 2, 13, 14 | knowledge-catalog/capabilities/consensus-decision-making.md | Bindings: decision record is part of the act (TM1); direction only on people, hiring, finance and sales (Board TM2); a matter on the executive decision list is handed to the named executive and the journey ends (TM13); C-level hiring open question settled (TM14) |
| TM 2 (Board) | knowledge-catalog/capabilities/own-deadlock-handling.md | Deadlock outcome by subject: CEO settles strategy and product direction, CTO settles technical matters, people/hiring/finance/sales give direction only, reserved matters need both with no tie-breaker |
| TM 2 (Board) | knowledge-catalog/specifications/own-deadlock-handling.feature | Scenario Outlines by subject; reserved matter needs both executives |
| TM 2 (Board) | knowledge-catalog/contracts/own-deadlock-handling.md | Guarantees 9 to 11; error row for executives disagreeing on a reserved matter (no code defined) |
| TM 2 (Board) | tools/operations/own-deadlock-handling.yaml | record-executive-decision guarantees [4, 6, 8, 9, 10, 11] |
| TM 2, 3, 11 | knowledge-catalog/capabilities/team-work-planning.md | Plan approved by members' consensus; settling answers and direction by subject; cover planned from a notice without complaint content |
| TM 2, 3, 11 | knowledge-catalog/specifications/team-work-planning.feature | Consensus approval; Scenario Outlines for settling answers and for direction; complaint cover-notice scenario |
| TM 2, 3, 11 | knowledge-catalog/contracts/team-work-planning.md | Guarantees 1 to 7 rewritten; code for members' approval removed; hiring-direction code to be widened |
| TM 2, 3, 11 | tools/operations/team-work-planning.yaml | approve-work-plan records the members' consensus (input from Consensus decisions & escalation, no longer open); input from Employment & separation |
| TM 3, 5 | knowledge-catalog/capabilities/commitment-matching.md | Member's confirmation is the only approval, of the match; matching waits for the new allocation; unmatched work goes back to Responsibility allocation |
| TM 3, 5 | knowledge-catalog/specifications/commitment-matching.feature | Rewritten to the above |
| TM 3, 5 | knowledge-catalog/contracts/commitment-matching.md | Precondition 4 removed (number kept); guarantees reworded; three codes no longer used; allocation-missing row |
| TM 3, 5 | tools/operations/commitment-matching.yaml | approve-commitment-match records the member's confirmation; preconditions [1, 2, 3] |
| TM 4 | knowledge-catalog/capabilities/cross-team-improvement-sharing.md | Team's consensus decides what is shown at kaizen; process including reserved authority may be shown; personnel, investor, legal and deal content never |
| TM 4 | knowledge-catalog/specifications/cross-team-improvement-sharing.feature | Scenarios for the above |
| TM 4 | knowledge-catalog/contracts/cross-team-improvement-sharing.md | Precondition 4; guarantees 6, 7; confidential-content row (no code defined); code for what may be shown removed |
| TM 4 | tools/operations/cross-team-improvement-sharing.yaml | Hand-over preconditions [1, 2, 4], guarantees [1, 3, 4, 6, 7] |
| TM 5, 6, 11 | knowledge-catalog/capabilities/responsibility-allocation.md | Allocation decides who takes a responsibility, by consensus; unclosed gaps go to Membership & hiring; cover from Employment & separation's notice |
| TM 5, 6, 11 | knowledge-catalog/specifications/responsibility-allocation.feature | Rewritten; Background removed; new scenarios for the above |
| TM 5, 6, 11 | knowledge-catalog/contracts/responsibility-allocation.md | Input from Employment & separation; output to Membership & hiring; guarantees 6 to 8; three codes no longer used |
| TM 5, 6, 11 | tools/operations/responsibility-allocation.yaml | Input from Employment & separation; output to Membership & hiring; guarantees 1 to 8 |
| TM 5 | knowledge-catalog/capabilities/member-departure-handover.md | Handover lists and carries out; allocation decides; undocumented knowledge to Membership & hiring; access nobody else holds to Workplace technology & support |
| TM 5 | knowledge-catalog/specifications/member-departure-handover.feature | New scenarios for the above and for a member who cannot hand over |
| TM 5 | knowledge-catalog/contracts/member-departure-handover.md | New input and outputs; guarantees 7, 8; two codes no longer used |
| TM 5 | tools/operations/member-departure-handover.yaml | record-handover outputs to Responsibilities & TMLUs, Membership & hiring, Workplace technology & support; guarantees 1 to 8 |
| TM 6 | knowledge-catalog/capabilities/responsibility-coverage-review.md | Finding proposed here, confirmed by the member concerned; only a gap reallocation cannot close goes to Membership & hiring |
| TM 6 | knowledge-catalog/specifications/responsibility-coverage-review.feature | Scenarios for the above |
| TM 6 | knowledge-catalog/contracts/responsibility-coverage-review.md | Guarantees and outputs to the above |
| TM 6 | tools/operations/responsibility-coverage-review.yaml | Approve operation output to Responsibilities & TMLUs |
| TM 8, 9, 11 | knowledge-catalog/capabilities/code-of-conduct-application.md | Concern settled in conversation (coaching if asked; only closure recorded); complaint or unsettled concern to Governance intake; about a Governance person or the whole team to Employment & separation; facilitator replaced |
| TM 8, 9, 11 | knowledge-catalog/specifications/code-of-conduct-application.feature | Scenarios for the above |
| TM 8, 9, 11 | knowledge-catalog/contracts/code-of-conduct-application.md | Guarantees 7 to 10; two codes no longer used; needed-code row |
| TM 8, 9, 11 | tools/operations/code-of-conduct-application.yaml | Referral output to Employment & separation; in-team handling usable (no longer open) |
| TM 9, 10 | knowledge-catalog/capabilities/decision-conflict-handling.md | One shape: anyone raises, member declares and stands aside, judged only if disputed; disputed routes by who holds the stake |
| TM 9, 10 | knowledge-catalog/specifications/decision-conflict-handling.feature | Rewritten to the above |
| TM 9, 10 | knowledge-catalog/contracts/decision-conflict-handling.md | Guarantees 1 to 9; facilitator code no longer used |
| TM 9, 10 | tools/operations/decision-conflict-handling.yaml | record-stake-handling refers disputed stakes to Governance or Employment & separation; preconditions [1] |
| TM 14 | knowledge-catalog/capabilities/member-selection.md | Open question settled: founder roles selected by the board; other C-suite as any member |
| TM 14, 5, 6, 15 | knowledge-catalog/capabilities/membership-needs-assessment.md | Bindings: no approval of the need (TM15); gaps arrive only after reallocation (TM5, 6); C-level open question settled (TM14) |
| TM 14 | knowledge-catalog/capabilities/operating-budget-planning.md | Open question settled: the team checks a C-level hire against its budget and gives the board its view for founder roles |
| TM 14 | knowledge-catalog/capabilities/vacancy-definition.md | Open question settled: board defines the vacancy for founder roles; team for other C-suite roles |
| TM 14 | knowledge-catalog/capabilities/team-hiring-within-procedures.md | C-level role moved from unsettled to settled exceptions; open question settled |
| TM 14 | knowledge-catalog/specifications/team-hiring-within-procedures.feature | Two scenarios: founder role handed over on the board's selection; other C-suite as any member |
| TM 14 | knowledge-catalog/contracts/team-hiring-within-procedures.md | Precondition 1 widened; guarantee 5; C-level error row removed |
| TM 14 | tools/operations/team-hiring-within-procedures.yaml | C-level code removed from both operations; hand-over guarantees [1 to 5] |
| TM 15 | knowledge-catalog/capabilities/common-need-identification.md (slot) | Difference 3 and open question 3 settled: no role approves a drafted need |
| TM 15 | knowledge-catalog/specifications/common-need-identification.feature (slot) | Scenario "No role approves a stated membership need" |
| TM 15 | knowledge-catalog/contracts/common-need-identification.md (slot) | Guarantee 4 |
| TM 17 | knowledge-catalog/capabilities/budget-spend-tracking.md | Product Team journeys to use Team spend reporting instead; open question settled |
| TM 17 | knowledge-catalog/capabilities/team-spending-decisions.md | pt:journey/budget-revision stage 4 to use only capital allocation; open question settled |

## Graph changes needed

| Decision | Team graph | Change |
| --- | --- | --- |
| TM 1 | Management | Fold `mgmt:capability/team-decision-recording` into `mgmt:capability/consensus-decision-making` (retire it): journeys people-strategy-and-workforce-planning st5, role-and-pay-framework-publication st5, mgmt-consensus-decision st4, mgmt-own-deadlock st5, escalated-deadlock-resolution st7, mgmt-work-planning-cycle st1 to use consensus-decision-making; rewire its edges (not applied: retiring a capability that has an entry, specification, contract and tool design reaches files outside the graph, and "rewire its edges" names no exact edges) |
| TM 2 | Management | `mgmt:capability/team-work-planning` `requires` `mgmt:capability/consensus-decision-making` (plan approved by consensus); own-deadlock journey's description to state the outcome by subject (applied in part: requires edge added; not applied: the own-deadlock journey description, as no wording is given and which matters fall under which subject is still open) |
| TM 3, 5 | Management | `mgmt:capability/commitment-matching` `requires` `mgmt:capability/responsibility-allocation` (applied) |
| TM 5 | Management | Reword `mgmt:capability/member-departure-handover` description (lists and carries out; no "reallocating"); `responsibility-allocation` `precedes` `member-departure-handover` (applied) |
| TM 5, 6 | Management | `responsibility-coverage-review` `precedes` `responsibility-allocation`; `responsibility-allocation` `precedes` `membership-needs-assessment`; consider adding Responsibility allocation to `mgmt:journey/mgmt-member-hiring` stage 1 as a recorded difference (applied in part: both precedes edges added; not applied: "consider adding" Responsibility allocation to the hiring journey names no exact change) |
| TM 4 | Management | `mgmt:capability/cross-team-improvement-sharing` `requires` `consensus-decision-making`; a consensus stage before stage 4 of `mgmt:journey/mgmt-process-improvement` (applied) |
| TM 8 | Management | `mgmt:journey/mgmt-code-of-conduct-in-team` stage 2 to end in-team when the concern is settled in conversation (applied in part: the stage 2 gap on what the team may handle itself is closed; the journey outcome already says the concern is handled within the team; no stage change is named exactly) |
| TM 10 | Management | Reword the mode reason of `mgmt:capability/decision-conflict-handling` (judged only if disputed) (applied) |
| TM 13 | Management | Consensus journey hands a matter on the executive decision list to the named executive and ends (applied) |
| TM 14 | Management | `mgmt:journey/mgmt-member-hiring`: founder-role case (board states need, defines vacancy, selects) as a recorded deviation (not applied: a deviation needs an exact kind, stage key and capability from the shape; the row names none) |
| TM 15 | Management | Mode reasons of the need-identification fillers no longer to imply an approval of the need (applied: the need-identification filler `mgmt:capability/membership-needs-assessment` already states no approval) |
| TM 17 | Product Team | `pt:journey/budget-revision` stage 4 uses only `mgmt:capability/capital-allocation`; `pt:journey/product-purchase-to-payment` stage 7 and `pt:journey/budget-tracking-and-variance` stage 1 use `mgmt:capability/team-spend-reporting` instead of Team spending decisions and Budget spend tracking (applied: already so in the graph (stage 4 of budget-revision uses only capital-allocation; stage 7 and stage 1 use team-spend-reporting); the stage 4 gap text is unchanged) |

## Error codes needed

| Decision | Team | Code | Meaning |
| --- | --- | --- | --- |
| TM 2 | Management | (new, name to be set) | The CEO and the CTO disagree on a reserved matter; neither settles it alone (not applied: the row gives no code name, and a name is not invented) |
| TM 4 | Management | (new, name to be set) | Confidential content (personnel, investor, legal, deal) would be shown in a shared improvement (not applied: the row gives no code name, and a name is not invented) |
| TM 8, 9 | Management | (new, name to be set) | A complaint or concern about a Governance person or the whole team was sent to Governance intake (not permitted; goes to Employment & separation) (not applied: the row gives no code name, and a name is not invented) |
| TM 2 | Management | `mgmt.not-ready.hiring-direction-awaits-team-consensus` (widen) | Direction on people, hiring, finance or sales awaits the team's consensus (applied) |
| TM 3, 5 | Management | `mgmt.not-ready.allocation-of-responsibilities-missing` (widen) | Matching waits for the new allocation (applied) |
| TM 9, 10 | Management | `mgmt.undecided.personal-stake-disputed` (reword) | A disputed stake is referred by who holds it (applied) |
| TM 2 | Management | `mgmt.undecided.deadlock-decider-not-set`, `mgmt.undecided.executive-outcome-carrying-out` (reword) | Narrowed to what the Board decision leaves open (not applied: the row gives no wording for the narrowed meaning ("narrowed to what the Board decision leaves open")) |
| TM 1, 3, 4, 5, 8, 9, 10, 11, 14 | Management | No longer used (to remove from errors.md and competency-questions.md): `mgmt.undecided.handover-and-allocation-division`, `member-unable-to-hand-over`, `no-member-accepts-responsibility`, `responsibilities-during-open-complaint`, `mgmt.not-ready.commitment-match-not-approved`, `mgmt.declined.commitment-match-not-approved`, `mgmt.undecided.commitment-match-approver`, `unmatched-work-follow-up`, `team-work-plan-approval-by-members`, `what-management-team-may-show`, `conduct-concern-handled-within-team`, `conduct-concern-about-facilitator-or-whole-team`, `personal-stake-of-consensus-facilitator`, `mgmt.undecided.own-hire-c-level-role` | Settled by the decisions (not applied: still used outside errors.md, so kept: undecided.handover-and-allocation-division, undecided.own-hire-c-level-role, undecided.member-unable-to-hand-over, undecided.no-member-accepts-responsibility, undecided.responsibilities-during-open-complaint, undecided.unmatched-work-follow-up, undecided.team-work-plan-approval-by-members, undecided.what-management-team-may-show, undecided.conduct-concern-handled-within-team, undecided.conduct-concern-about-facilitator-or-whole-team; the others in the row are retired or not defined) |

## Context-map links implied

| Decision | From (team, subdomain) | To | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| TM 5 | Management, Responsibilities & TMLUs | Management, Workplace technology & support | Access a departing member holds that nobody else holds | Customer/supplier (applied, already present) |
| TM 11 | Management, Employment & separation | Management, Responsibilities & TMLUs; Project management | Notice that responsibilities need cover for a time (no complaint content) | Published notice (applied, already present) |
| TM 8, 9 | Management, Consensus decisions & escalation | Management, Governance | Complaint, unsettled conduct concern or disputed stake referred to intake | Customer/supplier (applied, already present) |
| TM 8, 9 | Management, Consensus decisions & escalation | Management, Employment & separation | Complaint or concern about a Governance person or the whole team, to complaint intake | Customer/supplier (applied, already present) |
| TM 14 | Board of directors & advisors (external, through an anti-corruption layer) | Management, Membership & hiring; Team budget & profit-share allocation | Founder-role need, vacancy and selection; the team's budget view back to the board | Anti-corruption layer (applied: management, already present) |
| TM 13 | Management, Consensus decisions & escalation | Management, Governance (executive decision list) | A matter on the list handed to the named executive | Conformist to a published list (applied, already present) |
| TM 6 | Management, Responsibilities & TMLUs | Management, Membership & hiring | A gap reallocation could not close | Shared model inside the domain (no cross-domain row needed; list for confirmation) (not applied: inside one domain, shared model; the row says no cross-domain row is needed) |

## Domain map

| Decision | Team | Open question closed, or text that now states an old position |
| --- | --- | --- |
| TM 2 (Board) | Management | Open question 6 (how the Management Team's own deadlocks are decided) partly closed: by subject; which matters fall under which subject is still open (applied) |
| TM 1 | Management | Team Management row and any text naming team decision recording as a separate act (not applied: no domain-map text names recording a team decision as a separate act) |
| TM 5, 8, 9, 11 | Management | Context map text "Four of the five Team Management subdomains have no recorded links" no longer holds once the links above are added (not applied: the text is in the context map, not the domain map) |

## Other domains' files

| Decision | Agent | File | What it needs |
| --- | --- | --- | --- |
| TM 1 | `pt-management` | ontologies/product-team/knowledge-catalog (team decision record) | Fold the decision record into the consensus act (not applied: conflicts with the Product Team decision Management 7, under which the Team decision record also holds received binding decisions that are no consensus act, and with pt-finance's and pt-go-to-market's rows that keep it as a capability; `pt-management` does not agree for the Product Team) |
| TM 1, 15 | `bss-team-management` | ontologies/business-support/knowledge-catalog (team decision log; staffing-needs-identification specification) | Fold the decision log; remove the approval of the drafted need |
| TM 7, 10 | `tech-team-management`, `tech-talent-development` | ontologies/technical/knowledge-catalog (mentor-capacity-monitoring, responsibility-cover-planning, conduct and conflict-of-interest application) | Carry TM 7; one conflict-of-interest shape (TM 10) |
| TM 9, 12, 13, 14 | `mgmt-strategy-governance` | Executive decision list, consensus-unless policy, conflict-of-interest rule, board's founder-role hiring | Board approves list changes; one executive per entry except the joint below-C-level complaint outcome; intake of disputed stakes; founder-role hiring |
| TM 8, 9, 11 | `mgmt-human-resources` | Employment & separation complaint intake; cover notice | Take Governance-person and whole-team complaints; send the cover notice without complaint content (applied) |
| TM 5 | `mgmt-shared-operations` | Workplace technology & support | Receive access a departing member holds that nobody else holds |
| TM 17 | `pt-finance`, `mgmt-finance-investor-relations` | Team spend reporting; capital allocation; Product Team journeys | Product Team stages to use Team spend reporting and capital allocation |
| TM 16 | Owner of the hiring consolidation | Slot tool designs | One tool design per slot; duplicates merged |

## Open points

| Decision | Why it could not be carried through |
| --- | --- |
| TM 2 (Board) | Which matters fall under which subject is not set; where outcome work is planned in another domain is not answered; a reserved-matter disagreement has no outcome and no error code |
| TM 6 | Who confirms a finding that names no member, and which role proposes it, are open |
| TM 9 | A C-level member who works in Governance fits two routes (board, Employment & separation); left open in the specification |
| TM 10 | What standing aside covers is rule content owned by Governance |
| TM 12 | Owned by `mgmt-strategy-governance`; nothing in this domain's files beyond the reference in TM 13 |
| TM 16 | No slot has a tool design yet, so there is nothing to merge in this pass |
| TM 7 | Concerns Technical Team capabilities only |
| TM 18, 20 | "Same as" rows, skipped |
| TM 19 | Answered by other domains' questions |
| All | `validate_catalog.py` and `validate_tools.py` could not be run in this pass (no shell available to the agent); to be run by the main session |

## Pass 2: rows from other domains

| From | Decision | File | What changed, or why not |
| --- | --- | --- | --- |
| bss-coaching-advice | CA 8 | (none) | Not applied: no Team Management catalog or tool file cites `tmlu-commitment-mediation` |
| bss-coaching-advice | CA 10 | tools/operations/team-process-improvement.yaml; knowledge-catalog/contracts/team-process-improvement.md | `bss:role/improvement-walk-host` removed as a caller of `list-process-changes` (now closed); contract open question 4 settled |
| bss-coaching-advice | CA 9, 10 | knowledge-catalog/capabilities, specifications, contracts and tools/operations cross-team-improvement-sharing | Offer states "in use"; walk optional and started by the offer; precondition 2 narrowed to taking back; guarantees 8, 9; two scenarios; `requires` written as `triggers` in Related capabilities (graph edge is the steward's); hand-over preconditions [1, 4], walk input conditional, `no-kaizen-gemba-walk-organized` dropped from the hand-over |
| bss-coaching-advice | CA 13 | (none) | Not applied: `mgmt:capability/member-tmlu-record-keeping` is not yet in the graph and no decision sets its mode, provider or owning role, which an entry and tool design need; Legal other 20 and FA 19 make it conditional on ratification of the members' TMLUs |
| bss-financial-advisory | FA 11 | profit-share-allocation (entry, specification, contract, tool design) | Input: effect of a profit-rule change before the effective date, on a modelled figure stating the date; guarantee 10; scenario. The pricing limit does not apply to the Management Team's own allocation |
| bss-financial-advisory | FA 19 | (none) | Not applied: as CA 13 |
| bss-team-management | TM13 | (none) | Not applied: as CA 13 |
| mgmt-human-resources | HR 2 | member-resignation-intake (entry, specification, contract, tool design) | Retirement follows the resignation route; a C-suite resignation starts in the team, and for the CEO and CTO founder roles Governance also takes it to the board; guarantees 7, 8; three scenarios; `mgmt.undecided.retirement-intake` no longer used and `mgmt.undecided.resignation-recipient-not-named` narrowed to the role-holder case (errors.md is Stage B's). How a founder-role resignation reaches Governance stays open |
| mgmt-human-resources | HR 10 | (none) | Not applied: Team Management has no transfer, exchange or rebuild capability |
| mgmt-human-resources | HR 13 | profit-share-allocation (entry, specification, contract, tool design) | One route to Bonus payout with the recorded decision; nothing while consensus fails; Management's bonuses only under board-approved profit rules; guarantees 7, 8; open question 3 partly settled (no context-map row yet) |
| tech-team-management | TM2 | profit-share-allocation (contract, specification, entry) | Allocation by the team's consensus; deadlock by the Management Team's own route, direction only on this finance matter (Management TM 2, Board); guarantee 9; the earlier "Open" in the consensus error row closed. The payout journey stage is the steward's |
| mgmt-risk-compliance | R&C 2 | capabilities/consensus-decision-making.md (binding entry) | Binding row: referral to Enterprise risk through this subdomain by consensus; an incident-role holder may refer without waiting. The slot's contract is not Team Management's to change |
| mgmt-shared-operations | SO5 | capabilities/consensus-decision-making.md (binding entry) | Binding row: exit from a vendor every product depends on is decided by consensus after Enterprise risk checks the continuity plan |
| mgmt-shared-operations | SO9 | corporate-capital-spending-planning (entry, specification, contract, tool design) | The recorded capital decision goes to Procurement and is what Corporate purchasing waits for; guarantee 8; scenario; Related capabilities now `corporate-purchasing` `requires` this capability (graph edge is the steward's). Confirmed id for the SO9 graph row: `mgmt:capability/corporate-capital-spending-planning` |
| mgmt-strategy-governance | SG6, SG7 | own-deadlock-handling (entry, specification, contract, tool design); capabilities/decision-conflict-handling.md | The Management Team resolves an escalated deadlock by its own consensus; when that fails this route applies, the escalating team is told it stalled, and a CEO or CTO who is party steps aside; precondition 1 and guarantee 7 widened, guarantee 12, two scenarios; open questions 5 (contract) and 7 (entry) settled. Validators not run (no shell) |
