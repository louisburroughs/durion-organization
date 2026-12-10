---
agent: mgmt-strategy-governance
domain: mgmt:domain/strategy-governance
step: APPLY-3 Step 1
date: 2026-12-10
status: draft
---

# Apply 3: Strategy & Governance

The main change is the new escalation path (E-0 to E-3, The Board, 10 December 2026; `REVISIT.md` section 3). Governance's escalation capability now says three things. When a team cannot agree, the Management Team decides. That decision binds the team, except on a hiring decision, where it is direction and C-32 is kept. A team never sends a matter to The Board: The Board weighs in only when the Management Team cannot agree, and that referral is recorded on the Management side.

The Board's policy (P), role (R) and team (mgmt3-, pt3-, tech3-, bss3-) answers for my capabilities are also applied. Every policy value is `status: draft`, with no figure beyond the one in the decision. No graph, context-map table, errors.md or generated file was edited. No check was run, because this agent has no shell. Running `validate_catalog.py` and `validate_tools.py` will fail on the two new codes below until the steward adds them in Step 2.

## Changed

All paths are under `/home/user/durion-organization/ontologies/management/`.

**Escalated deadlock resolution** (E-0 to E-3, R-20, P-17, P-40)
- `knowledge-catalog/capabilities/escalated-deadlock-resolution.md`, `contracts/escalated-deadlock-resolution.md`, `specifications/escalated-deadlock-resolution.feature`, `tools/operations/escalated-deadlock-resolution.yaml`, `policies/escalated-deadlocks-resolved-in-governance.md`:
  - The Management Team's decision binds the team, except on hiring.
  - A team never refers a matter to The Board.
  - If the Management Team cannot agree, the matter takes its own-deadlock route and The Board weighs in. The referral is recorded on the Management side. The Board's answer goes back through `hand-over-outcome`, binding except on hiring.
  - Each team's Consensus facilitator sends the matter and records it (E-3).
  - R-20: the CEO is accountable, and the outcome is the Management Team's.
  - P-17: Business Support checks only that facilitation took place. There is no "stuck" test.
  - P-40: a person with a stake gives facts when asked, then leaves the discussion. The record is one line.
  - Contract: new input and outputs, including "The referral of a team's matter to The Board". Guarantees 1, 4, 8, 11, 13, 14 and 15 rewritten. `mgmt.declined.escalation-outcome-not-the-teams-decision` narrowed to hiring. New code `mgmt.not-permitted.board-referral-from-team`. Open questions 7 and 8 added.
  - Spec: five scenarios replaced or added.
  - Policy: points 5 to 7 added.

**Board reporting** (`board-reporting` entry, contract, spec, tool design)
- Q-087's team-to-Board half is replaced by "a team's matter the Management Team could not agree".
- New error row `mgmt.not-permitted.board-referral-from-team`.
- Removed the consumes entry for `pt:event/deadlock-escalation/unresolved-matter-handed-over`, which E-0 supersedes.
- The reserved set adds:
  - P-39: spending outside the budget, over 5% of the annual operating budget, or over 12 months.
  - P-42 and R-23.
  - R-33: the board sets a successor's base pay against the South Carolina benchmark, and the Corporate secretary records it.

**Above-limit price decision** (entry, contract, tool design)
- R-31: the CEO decides, and the Corporate secretary records the answer and returns it (added as a caller).
- P-31 draft values: a discount of up to 20%; a credit or refund of up to one month's fees; The Board sets the upper dollar cap.
- P-63 and P-64.
- pt3-025 and mgmt3-047:
  - The request comes from `pt:operation/service-credit-and-refund-decisions/request-above-limit-credit-or-refund`.
  - The answer is `mgmt:event/above-limit-price-decision/price-exception-decided`. It is described but **not** added as an `emits` entry, because no cross-domain contract exists for it yet.

**Above-limit purchase decision** (entry, contract, tool design)
- R-31: `approver_role: mgmt:role/chief-executive-officer`, with the Corporate secretary as caller; `open: false` on approve and decline.
- P-31: a purchase above the limit is up to 10% of the team's approved yearly budget.
- P-05, P-07 and pt3-031 (wider row wording).
- mgmt3-062: the evidence of exceptions is a count and a reason (new contract guarantee 6).

**Delegated limit setting** (entry, contract)
- The draft values from P-31, P-62, P-63, P-64, P-05 and P-07 are recorded as draft.
- The mgmt3-062 evidence is added.

**Conflict-of-interest rule setting** (entry, contract, spec, policy `code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md`)
- P-27: a person's TMLU counts as a stake.
- P-40: a person with a stake gives facts when asked, then leaves.
- Two new scenarios.

**Corporate bonus rule setting** (entry, contract)
- P-58 (seven rules), P-59, P-47 and P-26 (yearly review).

**TMLU procedure stewardship** (contract, tool design; and `contracts/governance-to-responsibilities-tmlus-tmlu-procedures.md`)
- mgmt3-049: new code `mgmt.declined.copy-not-accepted-as-original-tmlu`.
- R-41: the Corporate secretary covers.
- P-44.
- A version identifier is added to the approved procedure, and open question 2 of the cross-domain contract is settled (mgmt3-060).
- Fixed a malformed table row (two rows merged with "||").

**Product cover arrangement** (entry, contract, tool design)
- mgmt3-045: `mgmt.undecided.emergency-access-request-and-authorisation` is replaced by `mgmt.not-ready.emergency-access-not-authorised`.
- R-32 noted.

**Business model development** (entry, tool design)
- mgmt3-048: the retired `mgmt.undecided.business-model-change-authority` is removed. Operations are now `open: false`. The revision is approved through Consensus decisions & escalation.

**Product succession and retirement** (contract, tool design)
- Consumes `pt:event/product-retirement-execution/retirement-steps-done`, through contract `pt:catalog/contract/product-succession-continuity-to-product-portfolio-management-retirement-completion`.
- R-43, pt3-038 and R-36.

**Product Team rebuilding and venture establishment** (contracts)
- R-54: the CTO asks for the view and reads it; the Portfolio steward contributes.
- tech3-049 and tech3-014.
- tech3-030: new related row, Transfer candidate availability `parallel_with` this capability.

**Team failure determination** and **new venture authorization** (entries)
- P-56: Product portfolio management sets an envelope, a time box and milestones. A review is never automatic. The figures are decided later.
- P-01: each product gets its own funding envelope, set by the Management Team at the investment decision and released in phases.
- R-10: the Portfolio steward reads a product's P&L view only for a portfolio decision on that product.

**Reserved authority definition** (entry)
- P-50: one generic constitution kept by Governance, with an annex per team type.

**IP ownership and assignment approval** (entry)
- P-65: a new idea is recorded as IP before any outside disclosure, not before sharing inside Durion. P-65 is marked as needing evidence.

## Graph changes needed

Management graph (`ontologies/management/knowledge-graph/graph.yaml`):
1. `mgmt:capability/above-limit-purchase-decision` `owned_by` `mgmt:role/chief-executive-officer`; `mgmt:role/corporate-secretary` `relates_to` it (R-31). Same for `mgmt:capability/above-limit-price-decision`, if not already there.
2. Edge `mgmt:capability/board-reporting` `precedes` `mgmt:capability/escalated-deadlock-resolution`: reword `props.condition` to "only for The Board's answer on a team's matter the Management Team could not reach consensus on (E-0, E-3)" (mgmt3-026).
3. New edge `mgmt:capability/team-purchase-payment` `requires` `mgmt:capability/above-limit-purchase-decision`, condition "when the purchase is above the team's limit" (mgmt3-029).
4. Optional new edge `mgmt:capability/above-limit-purchase-decision` `precedes` `mgmt:capability/delegated-limit-setting`, condition "evidence of exceptions, at the limit's review" (mgmt3-062).
5. New edge `tech:capability/transfer-candidate-availability` `parallel_with` `mgmt:capability/product-team-rebuilding` (tech3-030; the edge belongs in the Technical graph if cross-team edges sit with their source).
6. Journey `mgmt:journey/escalated-deadlock-resolution`:
   - Stage 3: replace `pt:role/team-governance-liaison` and `bss:role/bss-consensus-steward` with each team's Consensus facilitator: `pt:role/consensus-facilitator`, `tech:role/consensus-facilitator`, and for Business Support's own matters either `bss:role/consensus-facilitator` or `bss:role/bss-consensus-steward` (to confirm; see Open points). Remove the stage-3 gap ("escalation procedure ... not yet defined"), which E-0 to E-3 and P-17 settle.
   - Stages 6 and 7: replace `pt:role/team-governance-liaison` the same way.
   - Description and outcome: binding except on hiring; The Board only when the Management Team cannot agree.
7. Journeys whose gap says "Incubation criteria for new products are open" (Product Team graph, venture decision stage) and the stage-3 gap of `mgmt:journey/failing-team-response`: narrow each to "figures not set" (P-56).
8. The business-model-development journey's gap on who may change the model is settled by mgmt3-048; remove it.
9. No new roles are needed.

## Error codes needed

Add to `ontologies/management/knowledge-catalog/contracts/errors.md`:
- `mgmt.not-permitted.board-referral-from-team`: a team, not the Management Team, tries to refer a matter to The Board (E-0). Cited by the escalated-deadlock-resolution and board-reporting contracts and tool designs.
- `mgmt.declined.copy-not-accepted-as-original-tmlu`: a copy is offered as the original TMLU for a termination case (mgmt3-049). Cited by the tmlu-procedure-stewardship contract and tool design.

Narrow:
- `mgmt.declined.escalation-outcome-not-the-teams-decision`: now applies only to a hiring decision, where the outcome is direction (C-32 kept, E-2).
- `mgmt.undecided.personal-stake-in-decision`: review it. P-27 and P-40 settle the ordinary case. What may remain is the case where every member has a stake.

Retire, once no other file cites them:
- `mgmt.undecided.emergency-access-request-and-authorisation`: no longer cited by my files (mgmt3-045).
- `mgmt.undecided.business-model-change-authority`, `mgmt.undecided.vision-and-mission-decision-authority`, `mgmt.undecided.partnership-decision-authority` (mgmt3-048).
- `mgmt.undecided.served-papers-handover-not-agreed` (mgmt3-043): only after `mgmt-risk-compliance` removes its citation from lawsuit-and-claim-intake.

## Context-map links implied

Each row belongs in both teams' context maps.
- Product Team Customer success & accounts ↔ Management Governance: "Above-limit credit or refund: the team's request; Governance's recorded exception or decline back" (pt3-025, mgmt3-047). It needs a cross-domain contract before `price-exception-decided` can be an `emits` entry.
- Product Team ↔ Governance, above-limit purchase and price rows: use the wider wording of pt3-031 / A11.
- Escalation rows, per E-0 to E-3 (Product, Technical and Business Support Teams):
  - Each team's Consensus decisions & escalation (or its Team management equivalent) → Business Support Consensus facilitation & escalation support → Management Governance. Two-way: the matter goes up, and the Management Team's decision comes back.
  - Remove or reword any row from a team to The Board.
  - The Board appears only on the Management side: Governance → The Board ("a team's matter the Management Team could not agree"), and back.
- Governance → Risk & Compliance Disputes & claims: served papers handed over (mgmt3-043).

## Other domains' files

- `mgmt-team-management`:
  - `contracts/own-deadlock-handling.md`: the error `no-consensus-after-direction` ("takes it to the board") and its guarantees should also take a team's matter the Management Team cannot agree (E-0).
  - P-42 belongs in Team budget & profit-share allocation.
- `tech-team-management`: `ontologies/technical/tools/operations/escalation-to-management.yaml`. Remove `record-board-referral` and `record-board-answer`, or replace them with receiving the Management Team's decision. Its events carry hiring decisions only and need to cover every matter (E-1).
- Business Support (`bss-team-management`): its board-referral operation (bss3-043) is superseded by E-0. Its escalation events also need to cover more than hiring.
- `pt-management`:
  - `ontologies/product-team/tools/operations/deadlock-escalation.yaml`: `hand-over-unresolved-matter` and the event `unresolved-matter-handed-over` to The Board are superseded.
  - The contract `consensus-decisions-escalation-to-governance-escalations` should say the Management Team decides and the decision binds, except on hiring.
- `pt-customer-experience`: in `ontologies/product-team/tools/operations/service-credit-and-refund-decisions.yaml`, the note "Governance must also add the emits entry" waits on the cross-domain contract above.
- `mgmt-risk-compliance`: lawsuit-and-claim-intake still cites `mgmt.undecided.served-papers-handover-not-agreed`.
- `mgmt-human-resources`: R-21 (who decides corrective outcomes short of termination) sits in Employment & separation. Only the complaint about a Management Team member, which Governance receives, touches my side. Nothing was changed here.

## Collisions with points to confirm

1. **E-2 against Strategy & Governance 6 and mgmt-085 (reserved matters, point 6).** E-2 makes the Management Team's decision binding. I wrote it as binding.
2. **tech3-027 (a new board-referral stage in the Technical journey) and bss3-043 (Business Support's board referral)** are both superseded by E-0 and E-3.
3. **Escalation of a TMLU** (guarantee 11 of escalated-deadlock-resolution) is now decided and binding. Business Support Team Management 6 called it "a new perspective". I followed E-2.
4. **Guarantees 9 (Q-030, risk-treatment direction) and 10 (Service Management 6, a perspective)** were kept as they are. Do they now bind under E-2?
5. **P-31 "The Board sets an upper dollar cap" against Strategy & Governance 1**, under which the limits are not in the board's reserved set.
6. **P-27 "facts and views" against P-40 "facts when asked"**. I applied P-40 for the meeting itself.
7. **R-03 against Governance's signing-authority list (point 5).**
8. **R-36** (the Portfolio steward confirms receivers are ready) is the board's own choice. It is recorded as given.

## Open points

1. Which Management capability records the referral of a team's matter to The Board: escalated-deadlock-resolution or own-deadlock-handling (`mgmt-team-management`). No operation was added for it.
2. Whether the CEO and CTO step of the Management Team's own route comes before The Board for a team's matter.
3. What happens to a hiring decision a team still cannot agree after the Management Team's direction (C-32 kept; this is still open).
4. How long a matter may stall before the team is told.
5. For Business Support's own matters, which role is its Consensus facilitator (`bss:role/consensus-facilitator` or `bss:role/bss-consensus-steward`).
6. The figures for P-56 and P-01, the upper dollar cap in P-31, and the evidence P-65 still needs.
7. Not done: retesting competency questions (mgmt3-021) and permission descriptions (mgmt3-023). No checks were run.
