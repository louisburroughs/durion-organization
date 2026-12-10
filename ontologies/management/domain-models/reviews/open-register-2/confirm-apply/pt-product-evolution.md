---
id: mgmt:domain-model/review/open-register-2/confirm-apply/pt-product-evolution
status: draft
owner: Product Team (Durion Product Team)
---

# Confirm-apply notes: pt-product-evolution

Step 2 of [`BRIEF.md`](BRIEF.md), for the Product Evolution domain only (Product roadmap & improvement, Local innovation, New product & ontology proposals, Product succession & continuity). Sources: [`../CONFIRMATIONS.md`](../CONFIRMATIONS.md), [`../LEFT-OPEN.md`](../LEFT-OPEN.md), [`lists-product-team.md`](lists-product-team.md) and the other three lists (none of them names a code, file or event of this domain).

Points that touch this domain: 9 (funding-request decision back: a note only), 15 (`pt.not-ready.proposed-ontology-not-approved`), 16 (four settled and ten doubtful codes owned here) and 23 (six emitted events, and four events emitted to Product roadmap & improvement). Points 1, 2, 3, 5, 10, 13, 14, 19 and 20 touch no file of this domain; points 8 and 21 are not this agent's. No scenario was added (confirmation 13: keep to what a decision states). No check was run in this pass (no shell available to the agent); the main session's checks cover it.

## Changed

| Point | File | Change |
| --- | --- | --- |
| 16 | `ontologies/product-team/knowledge-catalog/contracts/product-continuity-planning.md` | Row `pt.undecided.continuity-plan-agreement` removed. Row `pt.declined.continuity-plan-not-accepted` now covers a disagreement at the periodic review: the earlier agreed plan stays, and where the members still cannot agree the matter takes the team's consensus-failure route in Consensus decisions & escalation. Open question 4 marked settled (Product Evolution 1; Strategy & Governance 6 and 7; Product Team domain map open question 2, tech-066, pt-116, pt2-039). Two source lines added. |
| 16 | `ontologies/product-team/tools/operations/product-continuity-planning.yaml` | `record-continuity-plan-agreed`: `pt.undecided.continuity-plan-agreement` removed from `errors`; the input note and `open_note` say the question is settled (the operation stays `open: true` for contract open question 5). |
| 16 | `ontologies/product-team/knowledge-catalog/capabilities/product-continuity-planning.md` | Open question 4 marked settled, with the same basis. |
| 16 | `ontologies/product-team/knowledge-catalog/specifications/product-continuity-planning.feature` | Header: the "not specified because undecided" item on a failed review replaced by a note that the route is specified with Consensus decisions & escalation. No scenario added. |
| 16 | `ontologies/product-team/knowledge-catalog/contracts/product-retirement-execution.md` | Row `pt.undecided.retirement-step-ownership` removed. Open question 2 marked settled (Product Evolution 13; Business Support Legal 12; Customer Experience 9). The input "That a step has been done where it sits" now says the steps are planned and recorded here and carried out elsewhere. Two source lines added (Legal 12, confirmation 16). |
| 16 | `ontologies/product-team/tools/operations/product-retirement-execution.yaml` | `pt.undecided.retirement-step-ownership` removed from `propose-retirement-plan` and `record-retirement-step`; `when_not_to_use`, the input note, both `open_note`s and the file's fourth open question now state Legal 12. |
| 16 | `ontologies/product-team/knowledge-catalog/capabilities/product-retirement-execution.md` | The "not settled" bullet on which parts are done here was moved to the settled exceptions with its basis; open question 2 marked settled. |
| 16 | `ontologies/product-team/knowledge-catalog/specifications/product-retirement-execution.feature` | Header: the step-ownership item moved from "undecided" to "settled without a new scenario". |
| 9 | `ontologies/product-team/knowledge-catalog/contracts/product-results-reporting.md` | Open question 1 records confirmation 9 (Product portfolio management answers with Capital planning; event and Product Team receiver named). The request is sent from Team budget & P&L, so `pt-finance` names the receiver; this capability is not the receiver unless that naming says so. The row for `pt.undecided.portfolio-decisions-handover-to-budget-not-agreed` stays open (funding envelope and capacity received). Source line added. |
| 9 | `ontologies/product-team/tools/operations/product-results-reporting.yaml` | The first open question records confirmation 9 and says no operation here consumes the decision back. |
| 23 | `ontologies/product-team/tools/operations/roadmap-prioritization.yaml` | `events: []` replaced by three `consumes` entries on `record-prioritization-proposal`: `pt:event/customer-need-synthesis/need-stated` (feedback and needs contract), `pt:event/usage-analysis/usage-insights-reported` (usage insights contract) and `pt:event/r-d-fund-allocation/r-d-fund-committed` (R&D fund contract). Each of those cross-domain contracts names Roadmap prioritization as the receiving side. The first open question rewritten to say so, and why the body of feedback is not consumed. |

## Graph changes needed

None.

## Error codes needed

| Change | Code | Basis |
| --- | --- | --- |
| retire | `pt.undecided.continuity-plan-agreement` | Confirmed (list 1a, row 8), with a corrected basis: pt-111 does not say it. Product Evolution 1 makes the periodic review a team consensus decision, and the consensus-failure route covers every team decision when consensus fails (Management Strategy & Governance 6 and 7; Product Team domain map, open question 2, tech-066, pt-116 and pt2-039). No file of this domain cites the code now. |
| retire | `pt.undecided.retirement-step-ownership` | Confirmed (list 1a, row 13). Product Evolution 13, Business Support Legal 12 and Customer Experience 9 settle it. No file of this domain cites it now. **It is still cited by `pt-customer-experience`'s `customer-off-boarding` contract (line 109) and tool design (line 73), so retire it only after that agent's pass removes those citations.** |
| reword (steward) | `pt.declined.continuity-plan-not-accepted` | "What the caller does next" in `errors.md`: add "where the members still cannot agree, take the matter through the consensus-failure route in Consensus decisions & escalation; the earlier agreed plan stays", matching the contract. |
| "Raised by" (steward) | `pt.undecided.retirement-step-ownership`, `pt.undecided.continuity-plan-agreement` | Drop `pt:catalog/contract/product-retirement-execution` and `pt:catalog/contract/product-continuity-planning` from the "Raised by" column. |

Settled-list codes **rejected** (kept open):

| Code | Why |
| --- | --- |
| `pt.undecided.product-receivers-readiness` (1a, row 3) | Product Evolution 14 and pt-059 already answer what shows readiness and which capability records the confirmation. The contract row was narrowed to the only thing left: which role holds the confirmation. That is a parked role question (pt2-053, R; Management open question 13), and no decision answers it. Keep it until the role is agreed. Suggestion for the steward: reword the code's meaning in `errors.md` to the narrowed condition. |
| `pt.undecided.roadmap-item-content-not-defined` (1a, row 23) | Product Evolution 18 answers the part the meaning names ("whether it states the intended result"), and Product Evolution 3 adds any binding date. The contract row now asks only what else a defined item holds, and no decision answers that (the glossary still says "Roadmap item" is not defined). Keep it. Suggestion for the steward: reword the meaning in `errors.md` to "what a defined roadmap item holds beyond its measurable intended result and any binding date". |

Doubtful-list codes owned here: all kept open, none settled by a decision. They are `pt.undecided.funding-of-unprofitable-product` (policy, bss2-022), `new-product-scope-boundary`, `key-dependency-report-not-agreed`, `product-handover-scope`, `portfolio-decisions-handover-to-budget-not-agreed`, `succession-case-team-agreement`, `innovation-sharing-prior-steps`, `intended-result-form-not-defined` (policy, pt2-056), `local-innovation-trial-decision-undefined` and `domain-model-reading-not-agreed`. Confirmation 9 narrows `portfolio-decisions-handover-to-budget-not-agreed` but does not close it: the funding envelope and the capacity received are still not carried on any row.

Point 15: no code retired here (see Open points).

## Context-map links implied

None new. The two context-map points in the earlier notes (`apply/pt-product-evolution.md`: the Local innovation ⇄ Generalization & validation row wording, and the pt-053 source on the imposed-change row) are the cartographer's and are not repeated here.

## Domain map

None.

## Other domains' files

| Point | Agent | File | Change |
| --- | --- | --- | --- |
| 16 | `pt-customer-experience` | `ontologies/product-team/knowledge-catalog/contracts/customer-off-boarding.md` (line 109) and `tools/operations/customer-off-boarding.yaml` (line 73) | Remove `pt.undecided.retirement-step-ownership`: Legal 12 and Customer Experience 9 settle which steps are carried out in Customer success & accounts. This agent confirms the match for its side; the code is jointly owned (list 1a, row 13). |
| 23 | `tech-experimentation-innovation` | `ontologies/technical/tools/operations/product-team-innovation-intake.yaml` | Consume `pt:event/innovation-sharing/innovation-shared` under `pt:catalog/contract/local-innovation-to-technology-research-experiments-innovations-discovered-locally` (counterpart `pt:subdomain/local-innovation`), on the operation that takes in a Product Team's shared innovation. |
| 23 | `mgmt-strategy-governance` | `ontologies/management/tools/operations/new-venture-authorization.yaml` | Consume `pt:event/new-venture-proposal/venture-proposal-submitted` under `pt:catalog/contract/new-product-ontology-proposals-to-product-portfolio-management-proposals` (counterpart `pt:subdomain/new-product-ontology-proposals`). |
| 23 | `mgmt-strategy-governance` | `ontologies/management/tools/operations/investment-case-management.yaml` and/or `team-failure-determination.yaml` (both in Product portfolio management; both read product results) | Consume `pt:event/product-results-reporting/product-results-reported` under `pt:catalog/contract/product-roadmap-improvement-to-product-portfolio-management-product-results` (counterpart `pt:subdomain/product-roadmap-improvement`). Which of the two consumes it, or both, is the owning agent's choice. |
| 23 | `pt-management` | `ontologies/product-team/tools/operations/work-planning.yaml` | Consume `pt:event/roadmap-item-handoff/roadmap-items-handed-off` under `pt:catalog/contract/product-roadmap-improvement-to-project-management-roadmap-items` (counterpart `pt:subdomain/product-roadmap-improvement`) on the operation that drafts a work plan from roadmap items. Its open question "The row 'roadmap items' has no cross-domain contract yet" is stale: that contract exists. |
| 23 | `pt-product-ontology` | `tools/operations/strategic-domain-modeling.yaml`, `tools/operations/scope-change-modeling.yaml` | Already done in this pass by that agent (both files now consume `proposed-ontology-approved` and `scope-change-handed-over`); nothing further from this side. |
| 23 | `pt-customer-experience` | `ontologies/product-team/tools/operations/feedback-collection-and-consolidation.yaml` | No consumer is added for `pt:event/feedback-collection-and-consolidation/feedback-consolidated` (see Open points). If the answer is that the body of feedback crosses only through stated needs, the emitting side drops or redirects the event; if it crosses on its own, this domain adds a `consumes` on `roadmap-prioritization` or `improvement-outcome-review`. |

## Open points

| Point | Item |
| --- | --- |
| 15 | **`pt.not-ready.proposed-ontology-not-approved` is not retired, and its citations stay.** It is cited by `contracts/proposed-ontology-drafting.md` (error row, line 72), `contracts/new-product-ontology-proposals-to-domain-modeling-context-mapping-proposed-ontology.md` (error row, line 64) and `tools/operations/proposed-ontology-drafting.yaml` (line 191). No decision or notes row names a replacement (pt2-009 asks only that the citations stop, with no wording), so per the brief nothing was removed. For The Board, with this agent's reading: the register row pt2-009 named it `pt.undecided.…`, but the code is `pt.not-ready.…` and guards a live condition (guarantee 2: nothing is the proposed ontology until the Venture proposer approves it). Product Evolution 2 moved the drafting to Strategic domain modeling and did not remove that condition. Options: **A** keep the code and take it off the point 15 list, since it is not a settled `undecided` code (recommended); **B** replace it with the existing `pt.declined.ontology-outline-not-approved`, which covers only an outline that was reviewed and declined, not one still awaiting review, so the "not yet approved" case would have no code; **C** remove the rows and leave guarantee 2 without an error code. |
| 16 | `pt.undecided.retirement-step-ownership` can be retired only once `pt-customer-experience` removes its two citations (Other domains' files). |
| 16 | Business Support Legal 12 also says that data kept under a legal hold or the retention schedule counts as complete, and that Product portfolio management confirms completion. Neither is yet carried into `product-retirement-execution`'s precondition 4, its open question 5, the input "The Retirement coordinator's confirmation" or `record-retirement-complete` (which still has the Retirement coordinator confirm). It is a recorded decision, but it is not part of confirmation 16's code match, and carrying it changes a precondition and an operation's caller. Listed for the steward: apply it in a later pass, or confirm that this pass should have applied it. |
| 23 | `pt:event/feedback-collection-and-consolidation/feedback-consolidated` (counterpart Product roadmap & improvement) has no consumer. Whether consolidated feedback crosses on its own or only through stated needs is open (feedback and needs cross-domain contract, question 4). The emitter flags it as personal data, while Roadmap prioritization's input is flagged as not personal data. This domain did not choose a consumer. |
| 23 | After this pass, the six warnings for this domain's emitted events depend on the other side: two are cleared by `pt-product-ontology`'s pass; four wait on `tech-experimentation-innovation`, `mgmt-strategy-governance` (two) and `pt-management`. Three of the four warnings on events emitted to Product roadmap & improvement are cleared here; `feedback-consolidated` stays. |
| earlier | Still open from the earlier notes, unchanged: tech2-044 (which Local innovation operation gives the origin team's answer to a meaning query; who answers is a parked role question); pt2-053 (R) and pt2-056 (P). |

## Proposals for The Board

None. Points 8 and 21 are not this agent's (they go to `pt-finance`, `pt-product-development` and `mgmt-shared-operations`). The point 15 options above are a reading of the record for The Board to choose from, not an invented design.
