---
id: mgmt:domain-model/review/survey-knock-on/bss-team-management
status: draft
owner: Management Team (Governance)
---

# Survey knock-on, pass 1: Business Support Team, Team Management

Decisions: the Team Management rows of `ontologies/business-support/domain-models/decisions-steward-survey.md`. Team Management 1 to 14 and 16 were carried through where they touch this domain's capabilities; 15 is "Same as Coaching & Advice 9" and was skipped; 2 and the "other" rows 17 to 20 belong mainly to other domains (see "Other domains' files"); a search of this domain's files found no usage report, signature-limit check, outside account or licence record to change. All paths below are under `ontologies/business-support/` unless stated. Every changed entry, specification and contract cites the decision in its sources and stays `status: draft`. `validate_catalog.py` and `validate_tools.py` could not be run in this pass (no shell was available); the edits were checked against the validators' rules by reading: every error code an operation or contract table uses is defined in `knowledge-catalog/contracts/errors.md`, no new code is put in backticks, no operation id was changed, one operation was added, and every precondition and guarantee number an operation lists exists in its contract.

## Changed

| Decision | File | What changed |
| --- | --- | --- |
| TM1, TM3 | knowledge-catalog/{capabilities,specifications,contracts}/member-selection.*; tools/operations/member-selection.yaml | Candidates come from application intake with the applicant record from the first application; the team interviews; the member who screened takes part as an ordinary member; only the team hands over. Two scenarios added; guarantees 6 and 7 added; the screened-by-team-member undecided row removed; open questions 2 and 3 closed; check-selection-readiness no longer open. |
| TM3 | knowledge-catalog/{capabilities,specifications,contracts}/hiring-under-corporate-procedures.*; tools/operations/hiring-under-corporate-procedures.yaml | Only the team hands its selected hire over: exception, scenario and guarantee 6 added; hand-over operation lists guarantee 6. |
| TM4, TM9 | knowledge-catalog/{capabilities,specifications,contracts}/team-capacity-planning.*; tools/operations/team-capacity-planning.yaml | The capacity balance is agreed by consensus; the work coordinator drafts and confirms the record's wording; when short of capacity the team decides by consensus between a staffing need and outside help after its budget check. Specification rewritten (6 scenarios); guarantee 5 added; capacity-balance-approver row removed. |
| TM4 | knowledge-catalog/{capabilities,specifications,contracts}/vacancy-definition.*; tools/operations/vacancy-definition.yaml | The role description is agreed by consensus; the membership coordinator confirms the record. approve-role-description no longer open. |
| TM4 | knowledge-catalog/{capabilities,specifications,contracts}/staffing-needs-identification.*; tools/operations/staffing-needs-identification.yaml | The coordinator confirms the wording of a stated need; it is not an approval for the team. Open question 3 closed; approve-staffing-need no longer open. |
| TM4, TM7, TM8, TM10 | knowledge-catalog/{capabilities,specifications,contracts}/team-work-planning.*; tools/operations/team-work-planning.yaml | The plan is agreed by consensus; work is planned, then matched; a divergence is only shown; a spending divergence adjusts the work plan and never the budget. Specification rewritten (6 scenarios); guarantees 6 and 7; new input from Budget-to-actuals tracking; two undecided rows removed; approve-work-plan no longer open. |
| TM4, TM14 | knowledge-catalog/{capabilities,specifications,contracts}/team-process-improvement.*; tools/operations/team-process-improvement.yaml | An improvement action from a service performance review is a proposal until the team adopts it by consensus; a walk shows the process only. Guarantees 6 and 7; two scenarios; the undecided binding row replaced by the existing not-adopted code. |
| TM4, TM14 | knowledge-catalog/{capabilities,specifications,contracts}/cross-team-improvement-sharing.*; tools/operations/cross-team-improvement-sharing.yaml | Showing at a walk needs no consensus; only the process is shown, nothing identifying a member unless that member agrees. Guarantees 5 and 6; two scenarios; two undecided rows removed. |
| TM4 | knowledge-catalog/{capabilities,specifications,contracts}/team-decision-log.*; tools/operations/team-decision-log.yaml | The consensus steward confirms the wording; recording a consensus and its log entry are one act. Guarantee 5 and a scenario added; open questions 2, 3 and 5 closed. |
| TM4 | knowledge-catalog/contracts/consensus-decision-making.md; tools/operations/consensus-decision-making.yaml | The staffing-need input reads "wording confirmed", not "approved". |
| TM5, TM16 | knowledge-catalog/{capabilities,specifications,contracts}/new-member-onboarding.*; tools/operations/new-member-onboarding.yaml | Order: first responsibilities by consensus, then first TMLU by consensus, then recording; coaching on request, by a member not party to the matter. Specification rewritten; guarantee 4. |
| TM5 | knowledge-catalog/{capabilities,specifications,contracts}/responsibility-allocation.*; tools/operations/responsibility-allocation.yaml | First responsibilities, transfers included, are allocated by consensus. Precondition 3, guarantee 6, a consensus error row, a `requires` edge to Consensus decision-making and two scenarios added. |
| TM5, TM6, TM7, TM16 | knowledge-catalog/{capabilities,specifications,contracts}/tmlu-negotiation.*; tools/operations/tmlu-negotiation.yaml | First TMLU agreed by consensus; a transferred member's TMLU not agreed goes to mediation, then Governance, and returns; the transfer stands with the TMLU marked pending; renegotiation only after a held review; facilitation of the team's own TMLUs by a member not party. Preconditions 3 and 4, guarantees 6 to 9; specification rewritten (9 scenarios); two undecided rows removed; new operation record-first-tmlu-pending. |
| TM7, TM16 | knowledge-catalog/{capabilities,specifications,contracts}/tmlu-review.*; tools/operations/tmlu-review.yaml | Any member may raise a commitment missed by its agreed date; the direct discussion is part of the review; a held review comes before renegotiation; progress tracking opens no review. Guarantees 8 and 9; three scenarios; the undefined-commitment row replaced; edge now tmlu-negotiation `requires` tmlu-review. |
| TM8 | knowledge-catalog/{capabilities,specifications,contracts}/work-to-commitment-matching.*; tools/operations/work-to-commitment-matching.yaml | Matching runs on the agreed plan, reads commitment facts only, may be proposed by AI, and stands on the member's acceptance with no approval; evidence of delivered work goes to the TMLU record keeper. Guarantees 1 and 2 rewritten, 6 and 7 added; the not-approved and planning-order rows removed; two scenarios added; open questions 1, 2 and 5 closed; propose-work-match no longer open. |
| TM7, TM8 | knowledge-catalog/{capabilities,specifications,contracts}/progress-tracking.*; tools/operations/progress-tracking.yaml | Tracking only shows deviations and passes none on; evidence goes to the TMLU record keeper. Guarantee 6 and a scenario added; open question 3 narrowed to what counts as a deviation. |
| TM5, TM8 | knowledge-catalog/{capabilities,specifications,contracts}/tmlu-record-keeping.*; tools/operations/tmlu-record-keeping.yaml | A TMLU is agreed by consensus before it is recorded; matching receives commitment facts only; evidence of delivered work is received. Precondition 1, guarantees 8 and 9, two scenarios; the two undecided rows replaced by existing codes; the consensus input now comes from Consensus decisions & escalation. |
| TM9, TM10, TM11, TM12 | knowledge-catalog/{capabilities,specifications,contracts}/operating-budget-management.*; tools/operations/operating-budget-management.yaml | Budget check before a staffing need or outside help; a budget change on a spending divergence by consensus; the agreed budget to the books as a fact the team owns; profit share outside; the team confirms its own orders, claims and card spend and Payables pays. Guarantees 7 to 10, two scenarios, new inputs and outputs; the budget-change operations no longer open. |
| TM10, TM11 | knowledge-catalog/{capabilities,specifications,contracts}/budget-to-actuals-tracking.*; tools/operations/budget-to-actuals-tracking.yaml | All actuals from the books are compared; after a divergence the work plan is adjusted under the usual planning agreement and the budget only by consensus. Guarantee 8, a scenario and an actuals input added; the plan-adjustment undecided row removed; open question 5 closed. |
| TM11 | knowledge-catalog/{capabilities,specifications,contracts}/profit-share-allocation.*; tools/operations/profit-share-allocation.yaml | The profit share stays outside the operating budget: exception, guarantee 8 and scenario added. |
| TM9 | knowledge-catalog/{capabilities,specifications,contracts}/responsibility-cover-planning.*; tools/operations/responsibility-cover-planning.yaml | When no present member can cover, the team makes its budget check, then decides by consensus between a staffing need and outside help. Guarantee 7 and a scenario added; the no-member-able row removed; record-dependency-without-cover no longer open. |

## Graph changes needed

| Decision | Team graph | Change |
| --- | --- | --- |
| TM3 | business-support | `bss:journey/member-hiring`, selection stage: interviewing by the team is part of Member selection; close the stage's gap. (applied) |
| TM4 | business-support | Mode reasons that say "the team approves" or "approved by" (team capacity planning, team work planning, vacancy definition, team process improvement, budget-to-actuals tracking) to say the team's consensus agrees and a named role confirms the record's wording. (applied) |
| TM4 | business-support | Consensus decision-making and Team decision log: recording a consensus and its log entry are one act (one stage, or a typed edge that says so). (applied) |
| TM5 | business-support | `bss:journey/new-member-onboarding`: Consensus decision-making in stage 3 (allocation) and stage 4 (agreement of the first TMLU). (applied) |
| TM5 | business-support | Typed edge: Responsibility allocation `requires` Consensus decision-making. (applied) |
| TM5, TM6 | technical | `tech:journey/transfer-to-business-support`, stage 6: the Business Support Team's Responsibility allocation by consensus beside the first TMLU (needs agreement from the Technical agents). (applied: stage 5 after the readiness-review stage was removed under TD3) |
| TM6 | business-support | TMLU negotiation `relates_to` Consensus facilitation & escalation support (a first TMLU not agreed, for mediation). (applied) |
| TM7 | business-support | Typed edge: TMLU negotiation `requires` TMLU review (replaces `precedes`). (applied) |
| TM7 | business-support | `bss:journey/unfulfilled-commitment-resolution`, stage 1: TMLU review covers the direct discussion; close the gap. (applied) |
| TM8 | business-support | Work-to-commitment matching mode reason: the member accepts within the agreed plan and matching reads commitment facts only; `relates_to` Responsibilities & TMLUs for evidence of delivered work. (applied) |
| TM9 | business-support | Team capacity planning and Responsibility cover planning `precedes` Operating budget management (budget check) before the team's consensus between a staffing need and outside help; in `bss:journey/capacity-shortfall-response`, `bss:journey/long-absence-cover` and `bss:journey/key-person-cover-planning`. (applied: the two `precedes` edges; the placement in the three journeys is not changed because no stage is named) |
| TM10 | business-support | `bss:journey/operating-budget-cycle`, stage 5: Operating budget management beside Team work planning for a budget change by consensus. (applied) |
| TM11 | business-support | Budget-to-actuals tracking `requires` `mgmt:capability/team-and-consolidated-bookkeeping`; Operating budget management `relates_to` Accounting & financial reporting (agreed budget as a fact the team owns). (applied) |
| TM12 | business-support | A capability in Team budget & profit-share allocation for confirming the team's own orders, claims and card spend against its budget (`bss:journey/operating-budget-cycle`, stage 3 gap), or the description of Operating budget management widened to hold it. (applied: the description of Operating budget management is widened and the stage 3 gap is closed) |
| TM14 | business-support | Consensus decision-making in `bss:journey/service-performance-review`, stage 4, and in the kaizen sharing journey, where an improvement is adopted. (not applied: `bss:journey/service-performance-review` is not a node of this graph and the kaizen journey is not named) |
| TM16 | business-support | `bss:journey/new-member-onboarding`: coaching is on request, not a fixed stage. (applied) |

## Error codes needed

| Decision | Team | Code | Meaning |
| --- | --- | --- | --- |
| TM14 | business-support | new: own walk shows more than the process | A walk is asked to show coaching content, or something identifying a member who has not agreed; nothing is shown. |
| TM6 | business-support | new: own first TMLU pending | A transferred member's first TMLU is not agreed and is marked pending; the transfer stands. |
| TM9 | business-support | new: own budget check not made | A decision between a staffing need and outside help is asked for before the team's own budget check; no decision is taken. |
| TM8 | business-support | `bss.not-ready.own-matching-member-not-confirmed` | Reword: the member has not accepted the work within the agreed plan. |
| TM8 | business-support | `bss.not-ready.own-planned-work-not-set-out` | Reword: the work is not set out in the plan the team agreed (a draft is not enough). |
| TM3 | business-support | `bss.undecided.own-candidates-screened-by-team-member` | Retire: no longer used. |
| TM4 | business-support | `bss.undecided.capacity-balance-approver` | Retire: no longer used. |
| TM4 | business-support | `bss.undecided.own-work-plan-approval-by-team` | Retire: no longer used. |
| TM8 | business-support | `bss.undecided.own-planning-and-matching-order` | Retire: no longer used. |
| TM8 | business-support | `bss.not-ready.own-matching-not-approved` | Retire: no longer used. |
| TM8 | business-support | `bss.undecided.own-tmlu-commitments-for-matching` | Retire: no longer used. |
| TM4, TM14 | business-support | `bss.undecided.own-review-improvement-action-binding` | Retire: no longer used. |
| TM4 | business-support | `bss.undecided.own-improvement-showing-consent` | Retire: no longer used. |
| TM14 | business-support | `bss.undecided.own-improvement-showable-content` | Retire: no longer used. |
| TM5 | business-support | `bss.undecided.first-responsibilities-of-transferred-member` | Retire: no longer used. |
| TM5 | business-support | `bss.undecided.own-tmlu-agreement-before-recording` | Retire: no longer used. |
| TM7 | business-support | `bss.undecided.own-unfulfilled-commitment-not-defined` | Retire: no longer used. |
| TM9 | business-support | `bss.undecided.own-cover-no-member-able` | Retire: no longer used. |
| TM10 | business-support | `bss.undecided.own-plan-adjustment-after-divergence` | Retire: no longer used. |
| TM16 | business-support | `bss.undecided.tmlu-facilitation-of-own-team` | Retire once Coaching & Advice confirms it no longer uses it; removed from Team Management files. |

## Context-map links implied

| Decision | From | To | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| TM1 | Candidate screening support (People Enablement) | Membership & hiring (Team Management) | Applicants and applicant record from the first application; screened shortlist only on request | Customer-supplier, inside Business Support (applied) |
| TM3 | Membership & hiring (Team Management) | Talent acquisition (Management Team) | The team's selected hire, handed over by the team only | Customer-supplier (if not already a row) (applied: business-support) (applied: management, already present) |
| TM6 | Responsibilities & TMLUs (Team Management) | Consensus facilitation & escalation support (Coaching & Advice) | A first TMLU not agreed, for mediation by a member outside the debate | Customer-supplier, inside Business Support (applied) |
| TM6 | Consensus decisions & escalation (Team Management) | Governance (Management Team) | A first TMLU still not agreed after mediation; the outcome returns to the team | Escalation, published route (applied: business-support) (applied: management, already present) |
| TM6 | Responsibilities & TMLUs (Team Management) | Technical Team (transfer pathway) | Transfer reported with the first TMLU marked pending | Published fact (applied: technical) (applied: business-support) |
| TM16 | TMLU facilitation (Coaching & Advice) | Responsibilities & TMLUs (Team Management) | Facilitation of the team's own TMLUs by a member not party | Customer-supplier, inside Business Support (applied) |
| TM7, TM16 | Responsibilities & TMLUs (Team Management) | Conflict coaching & advice (Coaching & Advice) | An unmet commitment of the team's own member, for coaching by a member not party | Customer-supplier, inside Business Support (applied) |
| TM16 | Team & individual coaching (Coaching & Advice) | Membership & hiring (Team Management) | Coaching for a new member, on request | Customer-supplier, inside Business Support (applied) |
| TM14 | Project management (Team Management) | Team & individual coaching (Coaching & Advice) | A process improvement to show at a walk, process only | Customer-supplier, inside Business Support (applied) |
| TM11 | Team budget & profit-share allocation (Team Management) | Accounting & financial reporting (Management Team) | The agreed operating budget, as a fact the team owns | Published language (applied: business-support) (applied: management) |
| TM11 | Accounting & financial reporting (Management Team) | Team budget & profit-share allocation (Team Management) | All the team's actuals from the books (payroll cost, supplier, expense, card spend) | Published language (applied: business-support) (applied: management, already present) |
| TM12 | Team budget & profit-share allocation (Team Management) | Payables (Management Team) | Orders, claims and card spend the team has confirmed against its budget, for payment | Customer-supplier (applied: business-support) (applied: management, already present) |

## Domain map

| Decision | Team | Open question closed, or text that now states an old position |
| --- | --- | --- |
| TM6 | business-support | Team Management, "Consensus decisions & escalation": "Unresolved issues go to the Management Team" omits mediation by a Coaching & Advice member first and the return of the matter to the team. (applied) |
| TM12 | business-support | Scope decisions, "Procurement": names Product Teams placing their own orders; the Business Support Team now does the same for its own purchases, and the Management Team does not buy for it. (applied) |
| TM14 | business-support | Decisions from review, "Who measures and improves the company's own processes": "Who organizes the walks is an open question" is already answered by a later row; what a walk may show is now decided. (applied) |

## Other domains' files

| Decision | Agent | File | What it needs |
| --- | --- | --- | --- |
| TM1 | `bss-people-enablement` | ontologies/business-support/knowledge-catalog/*/application-intake.*, preliminary-candidate-screening.* | Intake and applicant record from the first application for every open role of the Business Support Team; screening only on request. (applied) |
| TM2 | `bss-people-enablement` | ontologies/business-support/knowledge-catalog/*/screening-criteria-definition.*, preliminary-candidate-screening.* | Criteria checked against published hiring practices and US federal equal-employment rules before screening, by the screening role. (applied) |
| TM2 | `bss-legal` | Regulatory & compliance advisory files | Asked only when the screening role is unsure. |
| TM3 | `mgmt-human-resources` | ontologies/management/knowledge-catalog/*/talent-acquisition files | Receives a Business Support hire only from the team. (applied) |
| TM6 | `bss-coaching-advice` | Consensus facilitation & escalation support files | Mediation of a first TMLU not agreed, by a member outside the debate. |
| TM6 | `mgmt-strategy-governance` | Governance escalation files | A first TMLU escalated after mediation: a new perspective, returned to the team. |
| TM6 | `tech-talent-development` | ontologies/technical/ transfer-to-business-support files | Transfer reported with the first TMLU marked pending. |
| TM8 | `bss-data-management-security` | Privacy & data protection files | Agreement that an AI agent proposing matches reads commitment facts only. |
| TM11, TM12 | `mgmt-finance-investor-relations` | Bookkeeping, Accounting & financial reporting, Payables, Team spend reporting | Receive the agreed budget as a fact the team owns; supply all actuals; pay what the Business Support Team confirms. |
| TM12 | `mgmt-shared-operations` | Corporate procurement files | The Business Support Team's own purchases are not corporate buying. |
| TM13 | `mgmt-team-management` | ontologies/management/ Responsibilities & TMLUs | A TMLU record-keeping capability if Management Team members have TMLUs. (not applied: no graph node yet and no mode, provider or owning role decided; see the CA 13 row in bss-coaching-advice) |
| TM14, TM16 | `bss-coaching-advice` | Team & individual coaching, TMLU facilitation, tmlu-commitment-negotiation-support | Walks show the process only; coaching of the own team on request by a member not party; stop using `bss.undecided.tmlu-facilitation-of-own-team`. |
| TM17 to TM20 | `bss-service-management`, `bss-people-enablement`, `bss-legal`, `mgmt-strategy-governance`, `mgmt-human-resources`, `mgmt-shared-operations`, `mgmt-finance-investor-relations` | Their own files | Usage reports, screening and venture records, one authoritative register or check per fact, outside accounts and non-payment stops; nothing in Team Management files. (mgmt-human-resources: not applied: names no Human Resources file or exact change) |

## Open points

| Decision | Why it could not be carried through |
| --- | --- |
| TM4 | Vacancy definition: whether agreeing the role description is the same consensus as the one to open the vacancy (the only consensus before selection, decided 5 December 2026) or a second one is not said. |
| TM6 | The decision covers a transferred member; a new hire's first TMLU that is not agreed is not decided. |
| TM7 | Whether a renegotiation after a held review needs the team's consensus is not decided. |
| TM8 | Which commitment facts beyond capacity and availability matching may read is not listed; no record-keeping operation yet supplies them or receives evidence of delivered work; Data Management & Security's agreement is not recorded. |
| TM9 | No operation makes the budget check outside a hire, and no error code exists for a decision taken before it. |
| TM11 | No context-map row carries the agreed budget to the books or the actuals beyond expense and card spend back, so no operation or event was written; whether payroll cost reaches the team aggregated is not recorded. |
| TM12 | No capability holds the team's confirmation of its own orders, claims and card spend, so only a contract guarantee was written. |
| TM14 | How a member's agreement to be identified at a walk is asked for and recorded is not decided. |
| TM7, all | Shared files not edited in this pass: the glossary term "Unfulfilled TMLU commitment" (missed by its agreed date, raised by any member), `domain-models/competency-questions.md` answers that cite retired codes, `errors.md`, the graphs and the context maps. |
| all | `permissions.yaml` must be reassembled for the new operation `bss:operation/tmlu-negotiation/record-first-tmlu-pending`; the validators were not run (no shell available). |

## Pass 2: rows from other domains

Rows addressed to `bss-team-management` in the other agents' "Other domains' files" sections. Paths are under `ontologies/business-support/`. The ` (applied)` marks were not written into the other agents' notes files (this run edits only Team Management's own files and this notes file), so the main session should copy the outcomes below into those rows. "Already there" means a file already carried the change from pass 1 or from the interrupted earlier run; nothing was duplicated. The validators were not run (no shell).

| From | Decision | File | What changed, or why not |
| --- | --- | --- | --- |
| `bss-coaching-advice` | CA 12 | knowledge-catalog/{capabilities,contracts,specifications}/tmlu-record-keeping.*; tools/operations/tmlu-record-keeping.yaml | Already there: a legal hold needs no approval in the team (entry, contract guarantee 6, scenario, tool note); `bss.not-ready.own-tmlu-legal-hold-not-approved` is used by no operation. (applied) |
| `bss-coaching-advice` | CA 6 | knowledge-catalog/contracts/escalation-to-management-team.md, consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated.md; tools/operations/escalation-to-management-team.yaml | Already there: no file outside `errors.md` uses `bss.undecided.consensus-facilitation-of-own-team`. The code itself is the error-code steward's to retire. (applied) |
| `bss-coaching-advice` | CA 9, 10 | knowledge-catalog/*/cross-team-improvement-sharing.*, team-process-improvement.*; tools/operations of both | Already there: the offer says the change is in use, a walk is optional and starts on the offer, and the contract's edge to walk organization is `triggers` (was `requires`). The graph edge itself is the steward's. (applied) |
| `bss-coaching-advice` | CA 5 | knowledge-catalog/*/responsibility-allocation.*; tools/operations/responsibility-allocation.yaml | Already there: needs identification precedes allocation (entry, guarantee 7, edge row, scenario). The graph edge and the stage 3 and 4 reorder of `bss:journey/new-member-onboarding` are the steward's. (applied) |
| `bss-data-management-security` | DMS 8 | knowledge-catalog/*/member-departure-handover.*; tools/operations/member-departure-handover.yaml | Already there: the handover precedes access revocation (guarantee 9, scenario); the team reallocates by consensus and keeps its responsibilities and membership (guarantee 10). Graph edges listed in that note for the steward. (applied) |
| `bss-financial-advisory` | FA 11 | knowledge-catalog/*/profit-share-allocation.*; tools/operations/profit-share-allocation.yaml | Already there for a profit-rule change (input, guarantee 11, scenario). The pricing-limit half is not applied: the decision names a team pricing limit, no Business Support file or recorded rule links such a limit to the team's operating budget or profit share, and applying it would invent that link. Operating budget management left unchanged. (applied in part; pricing-limit half not applied: no recorded effect on a team without a priced product) |
| `bss-people-enablement` | People Enablement 9 | knowledge-catalog/{capabilities,contracts}/operating-budget-management.md | Already there: guarantee 11 (a role that owns a service buys within the agreed budget and the Management Team's limits without a consensus per purchase) and the source. (applied) |
| `bss-service-management` | Service Management 1 | knowledge-catalog/{capabilities,contracts}/operating-budget-management.*; tools/operations/operating-budget-management.yaml | Already there: guarantee 12 (outside help bought from the team's own budget after its budget check) and the source; links to Team Management 9. (applied) |
| `mgmt-human-resources` | HR 15 | knowledge-catalog/*/staffing-needs-identification.* | Already there: the people strategy and workforce plan inform the need and bind nothing (guarantee 6, scenario, open question 4 closed, sources). (applied) |
| `mgmt-human-resources` | HR 10 | Member transfer, exchange and rebuild capabilities | Not applied: no Business Support capability is a transfer, exchange or rebuild capability. The transfer into the team is reported by the Technical Team's advancement-and-transfer-reporting, and `tmlu-negotiation` already cites it. |
| `mgmt-human-resources` | HR 13 | knowledge-catalog/*/profit-share-allocation.*; tools/operations/profit-share-allocation.yaml | Already there: one route to Bonus payout with the team's recorded decision, nothing passed on or paid while consensus fails (guarantee 9, scenario, sources). (applied) |
| `mgmt-team-management` | TM 1, 15 | knowledge-catalog/*/team-decision-log.*, staffing-needs-identification.* | Already there: recording a consensus and its log entry are one act (team-decision-log guarantee 5, scenario); no role approves a drafted need, the coordinator confirms its wording (staffing-needs-identification specification and contract). (applied) |
| `tech-team-management` | TM4 | knowledge-catalog/*/work-to-commitment-matching.*, responsibility-cover-planning.*; tools/operations of both | Already there from pass 1 (TM4, TM8): matching stands on the member's acceptance with no approval; cover planning does not approve a cover for the member. (applied) |
| `tech-team-management` | TM2 | knowledge-catalog/*/profit-share-allocation.*; tools/operations/profit-share-allocation.yaml | Already there: allocation by the team's consensus; when consensus fails, facilitation, then escalation to Governance, outcome returns to the team (scenario, guarantees 9 to 11). The payout journey stage is the steward's. (applied) |
| `pt-management` | Management 1 to 4 | knowledge-catalog/contracts/hiring-under-corporate-procedures.md, vacancy-definition.md; tools/operations/hiring-under-corporate-procedures.yaml, vacancy-definition.yaml | Withdrew the mirror code `bss.undecided.own-hire-outside-corporate-procedures` from both contracts' error tables and from three operations' error lists (check-hire-readiness, hand-over-selected-hire, request-vacancy-opening); a condition that fails at intake already shows as `mgmt.declined.published-condition-not-met` in the hiring contract. Open question 4 of the hiring contract rewritten as settled; the open note of check-hire-readiness reworded; source "Product Team, Management 2" added to both contracts. The code stays defined in `errors.md` until the error-code steward retires it. (applied) |
