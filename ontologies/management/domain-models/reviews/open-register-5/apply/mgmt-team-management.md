---
id: mgmt:review/open-register-5-apply/mgmt-team-management
status: draft
owner: mgmt:subdomain/governance
---

# Apply, step 1: mgmt-team-management

Team Management domain (Management Team). Sources: `BOARD-ANSWERS.md` (P-07, R-01, C-01), `FINAL-SET.md`, `ROUND-2-OUTCOME.md` (section 5), `ROUND-3-OUTCOME.md`, `README.md` (W rows). No checks were run (the main session runs them). Paths below are under `ontologies/management/` unless stated.

## Changed

**Own-deadlock handling** (mgmt5-021, mgmt5-022, mgmt5-038, bss5-021, C-01, mgmt5-079, mgmt5-086)
- `knowledge-catalog/contracts/own-deadlock-handling.md`: sources add the fifth register. Input "That the team has not reached consensus" cites C-01. "The steps already taken" says the request is sent by `request-steps-already-taken`. New output row "The request for the steps already taken" (event `mgmt:event/own-deadlock-handling/steps-already-taken-requested`, to Consensus facilitation & escalation support). Guarantee 7: a team's escalated matter the Management Team cannot agree on goes straight to the board of directors, with no CEO or CTO step (E-0, E-1, K-07, mgmt5-022); the stall notice is Governance's `send-stall-notice`. Guarantee 17 adds the mgmt5-021 option B text. Error row `mgmt.undecided.no-consensus-after-direction`: "what the caller does next" on a hiring decision is now "Keeps working towards consensus, or withdraws the need; no vacancy is opened and nobody is handed over meanwhile". Open question 4 is partly settled (request operation), 6 (hiring part) and 9 (C27) are closed. The "promises nothing" line drops the hiring case. Two-boards sweep: every process step now says "the board of directors" or "the board"; input fact "The Board's answer" is renamed "The board's answer", and the output "The board's answer, given on the Management Team's referral" (matching Governance's `escalated-deadlock-resolution.yaml`).
- `knowledge-catalog/capabilities/own-deadlock-handling.md`: sources; summary line: no weight test (mgmt5-079); the "still no consensus" rule says the board of directors; new bullets for mgmt5-021 (B) and mgmt5-038; the hiring case removed from "Not settled"; open question 5 updated; two-boards wording in open question 8.
- `knowledge-catalog/specifications/own-deadlock-handling.feature`: header updated; two scenarios reworded for the board of directors; new scenario "A hiring decision still without consensus after the board's direction stays with the team" (mgmt5-021).
- `tools/operations/own-deadlock-handling.yaml`: new operation `mgmt:operation/own-deadlock-handling/request-steps-already-taken` (human-only, caller `mgmt:role/management-consensus-facilitator`, guarantees 5 and 8). New `emits` entry `mgmt:event/own-deadlock-handling/steps-already-taken-requested` under `bss:catalog/contract/consensus-facilitation-escalation-support-to-mgmt-consensus-decisions-escalation-deadlock-coaching`. Open notes of `record-executive-decision`, `hand-over-matter-to-board` and `record-board-answer` updated (mgmt5-021, mgmt5-022). Two-boards wording, including the fact "The board's answer" in `record-board-answer`.

**Team spending decisions** (mgmt5-005 and X13, mgmt5-037, P-07/mgmt5-047)
- `knowledge-catalog/capabilities/team-spending-decisions.md`: the Procurement sentence is replaced by the X13 wording ("Team purchase payment (Payables): payment of the team's own purchases made within its limits"), with mgmt5-005 option A. Ends-when and rules text aligned. Open question 1: the 0.5% is dropped; the figure is "a dollar figure set when the first operating budget is approved"; the new code is cited. Open question 5 is settled, with the Payables row still to be drawn.
- `knowledge-catalog/contracts/team-spending-decisions.md`: the output "What the team has decided to purchase" now goes to Payables (`mgmt:capability/team-purchase-payment`). Guarantee 2 is rewritten to mgmt5-005 option A. Guarantee 8 item (3) now uses the P-07 dollar figure. Error row: `mgmt.not-permitted.item-not-on-short-list` replaces "Open: no code is defined". Rules enforced and open questions 1 and 4 are updated. Two-boards wording in the consensus error row.
- `knowledge-catalog/specifications/team-spending-decisions.feature`: header; first scenario says "paid through Team purchase payment"; second says "nothing is passed on to be paid".
- `tools/operations/team-spending-decisions.yaml`: the short-list note uses the P-07 figure; `record-spending-decision` sends its output to `mgmt:subdomain/payables` and raises `mgmt.not-permitted.item-not-on-short-list`; purpose, open note and open questions updated.

**Team risk reporting** (mgmt5-035, mgmt5-036, mgmt5-086)
- `tools/operations/team-risk-reporting.yaml`: new operation `mgmt:operation/team-risk-reporting/record-risk-insight` (caller `mgmt:role/management-work-coordinator`, AI with a person, approval stated in words, guarantee 7). No `consumes` entry yet: no contract carries the Management row (mgmt5-081). The key-person input note is widened (mgmt5-036). Two-boards wording.
- `knowledge-catalog/contracts/team-risk-reporting.md`: the "Kind of fact" of "The residual key-person dependency and continuity input" is widened to the mgmt5-036 wording. New input "Insight from Enterprise risk…" and output "The risk insight, as received". Open question 5 is settled for the operation name. Two-boards wording.
- `knowledge-catalog/capabilities/team-risk-reporting.md`: the key-person bullet and open question 7 are updated. Two-boards wording.

**Responsibility coverage review** (mgmt5-036)
- `knowledge-catalog/contracts/responsibility-coverage-review.md` and `tools/operations/responsibility-coverage-review.yaml` (`approve-coverage-findings`): new output "Role facts at role level only, for the team risk report…" to Project management.

**Team hiring within procedures** (bss5-055, X11; this agent names the request)
- `knowledge-catalog/contracts/team-hiring-within-procedures.md`: new output row (the request to Recruiting partner sourcing) and guarantee 6 (advice only; Procurement's supplier risk result counts; the purchase follows mgmt5-005).
- `tools/operations/team-hiring-within-procedures.yaml`: two new operations, `request-partner-search` and `request-partner-engagement-help`. **Proposal** (candidate wording, by analogy with the Product Team's ids from bss5-054). There are no events yet; the candidate ids `mgmt:event/team-hiring-within-procedures/partner-search-requested` and `…/partner-engagement-help-requested` are in the open notes.

**Events that waited for a contract** (mgmt5-085)
- `tools/operations/member-selection.yaml`: the two `emits` entries are written (`mgmt:event/member-selection/screening-requested`, `…/training-requested`) under Business Support's two `…-to-mgmt-membership-hiring-…` contracts. Open notes and open questions are updated.
- `tools/operations/new-member-onboarding.yaml` and `knowledge-catalog/contracts/new-member-onboarding.md`: `consumes` `tech:event/member-transfer-handover/hand-over-made-to-receiving-team` under `tech:catalog/contract/advancement-transfer-pathways-to-mgmt-membership-hiring-member-hand-over` (tech5-045). C51 is settled.
- `tools/operations/budget-spend-tracking.yaml` and `knowledge-catalog/contracts/budget-spend-tracking.md` (bss5-024): the operation proposed by analogy is confirmed. New input "The team's usage report for the period" and `consumes` `bss:event/team-usage-reporting/usage-report` on `record-spend-against-budget`.

**Two-boards sweep, other files** (mgmt5-086): `knowledge-catalog/capabilities/member-selection.md` (open question 6, which also takes mgmt5-021), `capabilities/corporate-capital-spending-planning.md`, `contracts/corporate-capital-spending-planning.md`, `contracts/profit-share-allocation.md`, `tools/operations/profit-share-allocation.yaml`. Decision citations such as "(The Board, P-28, …)" are kept.

**Weight sweep** (mgmt5-079): `capabilities/team-process-improvement.md` and `capabilities/own-deadlock-handling.md` now say there is no weight test. The other hits in this domain's files were already aligned.

## Graph changes needed (exact ids)

- Edge `mgmt:capability/team-spending-decisions` `relates_to` `mgmt:subdomain/procurement` (props.role "buying, for the corporation, of what the team decides to purchase"): change it to `relates_to` `mgmt:subdomain/payables` with role "payment of the team's own purchases made within its limits" (X13). Or point it at `mgmt:capability/team-purchase-payment` if the steward prefers a capability target; X13 names "Team purchase payment (Payables)". Then regenerate `domain-models/capability-map.md` (generated; not edited here).
- No new role node is needed. R-01 names `mgmt:role/management-membership-steward`, which exists.

## Error codes needed (retire, add with meaning, widen)

- **Add** `mgmt.not-permitted.item-not-on-short-list`: "An item is treated as needing no collective decision, but it is not on the short list (P-07)." Raised by `contracts/team-spending-decisions.md` and `record-spending-decision` (mgmt5-037, candidate wording).
- **Widen** `mgmt.undecided.no-consensus-after-direction`: on a hiring decision the caller "keeps working towards consensus, or withdraws the need; no vacancy is opened and nobody is handed over meanwhile" (mgmt5-021).
- Retire: none.

## Context-map links implied (both subdomains, both teams, label)

- Team budget & profit-share allocation (Management Team) to Payables (Management Team, Finance & Investor Relations): "the Management Team's own team purchases, made within its limits, for payment through Team purchase payment" (mgmt5-005, X13). Intra-team, between domains. The row to Procurement stays for corporate capital spending only.
- Recruiting partner sourcing (Business Support Team) ⇄ Membership & hiring (Management Team): two-way, as the Product Team row after bss5-054; requests go out from `mgmt:capability/team-hiring-within-procedures`; advice only (bss5-055, X11). Draw in both maps.
- Advancement & transfer pathways (Technical Team) ⇄ Membership & hiring (Management Team): K-26 widened to two-way (tech5-045). Draw in both maps.
- The deadlock-coaching row (Business Support Team, Consensus facilitation & escalation support ⇄ Management Team, Consensus decisions & escalation) now also carries the request for the steps already taken (mgmt5-038). The row exists, so only its label may need widening.

## Other domains' files (exact file and change)

- `ontologies/business-support/knowledge-catalog/contracts/consensus-facilitation-escalation-support-to-mgmt-consensus-decisions-escalation-deadlock-coaching.md` and `ontologies/business-support/tools/operations/<file with issue-steps-already-taken>.yaml` (`bss-coaching-advice`): add the Required row "The request for the steps already taken", event `mgmt:event/own-deadlock-handling/steps-already-taken-requested`, and the `consumes` entry on `issue-steps-already-taken` (mgmt5-038, bss5-021). Also add the Exposed row and the second `emits` entry for `steps-already-taken` (bss4-042).
- `knowledge-catalog/capabilities/corporate-purchasing.md` and its contract (`mgmt-shared-operations`): open question 5 closes "here, in Team spending decisions" (mgmt5-005). The "confirmation of need and budget" input from Team budget no longer applies to the team's own purchases.
- `knowledge-catalog/capabilities/team-purchase-payment.md`, its contract and `tools/operations/team-purchase-payment.yaml` (`mgmt-finance-investor-relations`): the Management Team's own team purchase now arrives from `mgmt:capability/team-spending-decisions`. The graph description ("purchases Product Teams have made") should cover every team (mgmt5-005).
- `knowledge-catalog/capabilities/common-consensus-decision-making.md` and `contracts/common-consensus-decision-making.md` (slot; owner as the steward finds it): open question 12, a Management hiring decision still without consensus after the board's direction, is settled by mgmt5-021 option B.
- `knowledge-catalog/glossary.md` (steward; `mgmt-strategy-governance` for wording): "Deadlock (of the Management Team)" per bss5-060. C-01 (The Board, 11 December 2026) now defines it: "A matter before the Management Team for its own collective decision on which the team has not reached consensus after direct discussion…". So option A's "… is not defined." clause is overtaken. The route sentence, word for word from `round-1/mgmt-team-management.md`, says "then the board"; that is the board of directors. Cite it to `own-deadlock-handling` guarantees 16 and 17 and to E-1.
- `knowledge-catalog/contracts/risk-insight-sharing.md` and `tools/operations/risk-insight-sharing.yaml` (`mgmt-risk-compliance`): name `mgmt:operation/team-risk-reporting/record-risk-insight` as the Management consumer, and write the contract for the Management row (mgmt5-081). Then this domain adds the `consumes` entry.
- `domain-models/domain-map.md` (Governance document; steward): close or reword open questions that this apply answers: own-deadlock hiring case (mgmt5-021), C27 (mgmt5-022), the stall notice (mgmt5-006 is Governance's). Apply the X10 wording to the "Consensus decisions & escalation" row (steward).

## W rows done and not done

- mgmt5-086 (two-boards sweep): done in this domain's catalog entries, specifications, contracts and tool designs. No hit in this domain's graph nodes or edges.
- mgmt5-079 (weight sweep): done in this domain's files. `executive-decision-list.md` and `common-consensus-decision-making.md` are not this domain's.
- mgmt5-085: done for `member-selection.yaml`, `new-member-onboarding.yaml` (C51) and `own-deadlock-handling.yaml` (new emits). `profit-share-allocation.yaml` already consumes the profit-participation event. Its bonus row to Payroll & benefits still has no contract, so it is not done.
- mgmt5-081: this domain's side is done (operation named). The contracts are `mgmt-risk-compliance`'s.
- bss5-024: done for the Management side (`budget-spend-tracking`).
- mgmt5-022: done (contract open question 9 closed; guarantee 7 aligned).
- mgmt5-083: not done. The domain map is a Governance document; this is listed for the steward.
- bss5-021: done on the Management side (the request comes from the Consensus facilitator). The Business Support input is `bss-coaching-advice`'s.

## Open points

- **R-01 / mgmt5-058:** The Board named `mgmt:role/management-membership-steward` to give the Management Team's member count. The context-map row exists (Management context map, "Membership & hiring … Member count …"). But no Management capability or operation gives the count, and no source names one, so nothing was added. Which capability in Membership & hiring carries it is open.
- **P-07:** until the first operating budget is approved there is no dollar figure, so item (3) of the short list puts no item on the list. The figure is "set at the first operating budget".
- **Own-deadlock handling, guarantee 12** (a CEO or CTO who is party to an escalated matter steps aside) has no use now: under E-0, E-1 and mgmt5-022 there is no CEO or CTO step on a team's escalated matter. It was left as written; whether to retire it is a point to confirm.
- **mgmt5-036:** the key-person input is still flagged "may point to one member" for personal data. Role facts are role-level only.
- **bss5-055:** the two request operations and their candidate event ids are this agent's Proposal. The cross-domain contract for the row is Business Support's to write.
- **tech5-045:** `tech:event/member-transfer-handover/member-declined-move` has no Management consumer yet. No source names the receiving operation.
- **mgmt5-006:** the stall notice and its events are Governance's (`escalated-deadlock-resolution`). Nothing changed here.

## Stage 2

Rows addressed to `mgmt-team-management` in `apply/`, checked against this domain's files on 11 December 2026.

**Applied (already in place from step 1; checked, no further edit):**
- `bss-coaching-advice.md` (mgmt5-038): `mgmt:operation/own-deadlock-handling/request-steps-already-taken` and the emitted `mgmt:event/own-deadlock-handling/steps-already-taken-requested` are in `tools/operations/own-deadlock-handling.yaml` and `knowledge-catalog/contracts/own-deadlock-handling.md`; Business Support's deadlock-coaching contract cites the same id. (applied)
- `bss-service-management.md` (bss5-024): `budget-spend-tracking.yaml` consumes `bss:event/team-usage-reporting/usage-report` under `bss:catalog/contract/service-usage-demand-reporting-to-mgmt-team-budget-usage-reports` on `record-spend-against-budget`; the contract file exists. Operation confirmed by the owner. (applied)
- `mgmt-shared-operations.md` (mgmt5-005, X13): `team-spending-decisions` entry, contract and tool design carry the X13 wording and send the output to `mgmt:subdomain/payables` (Team purchase payment). (applied)
- `tech-talent-development.md` (tech5-045): `new-member-onboarding.yaml` `read-onboarding-context` consumes `tech:event/member-transfer-handover/hand-over-made-to-receiving-team` under `tech:catalog/contract/advancement-transfer-pathways-to-mgmt-membership-hiring-member-hand-over`; its `open_note` is updated. (applied)

**Not applied:**
- `bss-people-enablement.md` (bss5-055): "name the request operation and event". (not applied: no source names them; the two operations `request-partner-search` and `request-partner-engagement-help` and the candidate event ids stay this agent's step-1 Proposal, pending Business Support's cross-domain contract.)
- `bss-service-management.md` (bss4-056, R-01): member-count output to `bss:subdomain/service-usage-demand-reporting`, caller `mgmt:role/management-membership-steward`. (not applied: no source names the operation or the capability that carries it.)
- `tech-talent-development.md`: a Management consumer for `tech:event/member-transfer-handover/member-declined-move`. (not applied: no source names the receiving operation.)
- `mgmt-risk-compliance.md` (mgmt5-081): whether the Management Team's own team-report row (Project management to Enterprise risk) gets a cross-domain contract. (not applied: no decision; `record-risk-insight` keeps no `consumes` entry until a contract exists.)

**Checks:** `validate_tools.py` reports 2 errors, neither in this domain's files (`bss quote-comparison`; `mgmt break-glass-access-custody` verb `reassign`, owned by `mgmt-shared-operations`). `validate_catalog.py` exits 0.

**Still needed from a steward or other agent:**
- A decision on mgmt5-081 (contract or not for the Management Team's internal team-report row), with `mgmt-risk-compliance`.
- Business Support's recruiting-partner contract for bss5-055 (`bss-people-enablement`); then this domain names the events.
- A source naming the member-count operation (R-01) and the `member-declined-move` consumer.
- Step-1 points still open: guarantee 12 of `own-deadlock-handling` (retire or keep); P-07 figure set at the first operating budget.

## L-29 (The Board, 11 December 2026)

The Board's answer: "Hiring-decision implies a vacancy exists. The decision to create a vacancy is blocked by a "no decision". The decision to chose a candidate is also blocked by a "no-decision", but they are different decisions."

So mgmt5-021 joined two decisions. Each is now stated separately: (1) without consensus on opening a vacancy, no vacancy is opened; (2) a hiring decision is the choice of a candidate for a vacancy that already exists, and without consensus on it no candidate is selected or handed over. The rest of mgmt5-021 is kept: the matter stays with the team, the team may withdraw the need, and there is no further step. "Direction" and "input" were not changed.

**Changed (this domain's files):**
- `knowledge-catalog/contracts/own-deadlock-handling.md`: guarantee 17; the `mgmt.undecided.no-consensus-after-direction` row of the error table (both columns); open question 6.
- `knowledge-catalog/capabilities/own-deadlock-handling.md`: the mgmt5-021 exception; open question 5.
- `knowledge-catalog/capabilities/member-selection.md`: open question 6 (the hiring decision is the choice of a candidate; opening the vacancy is a separate decision).
- `tools/operations/own-deadlock-handling.yaml`: the two `open_note` texts that state mgmt5-021.

**Also changed (at the coordinator's request):**
- `knowledge-catalog/specifications/own-deadlock-handling.feature`: the mgmt5-021 scenario is split in two, "Opening a vacancy still without consensus after the board's direction stays with the team" (no vacancy is opened until the team agrees) and "A hiring decision still without consensus after the board's direction stays with the team" (given a vacancy is open; no candidate is selected or handed over until the team agrees). Both keep "no further step" and "the team may withdraw the need". The header comment cites L-29.
- `knowledge-catalog/contracts/common-consensus-decision-making.md` open question 12 and `capabilities/common-consensus-decision-making.md` open question 13 (slot files): the mgmt5-021 sentence now states the two decisions separately and cites L-29.

**errors.md, as reworded by the steward, compared with this wording** (`mgmt.undecided.no-consensus-after-direction`; not edited here):
1. Meaning calls both decisions a hiring decision: "A hiring decision (opening a vacancy, or choosing a candidate: two separate decisions ...)". The Board's L-29 says a hiring decision implies a vacancy exists, so it is only the choice of a candidate. Suggested: "A decision to open a vacancy or a hiring decision (the choice of a candidate for a vacancy that already exists; two separate decisions, each blocked by its own lack of consensus) came back ...".
2. Meaning says "no candidate is selected". This wording says "no candidate is selected or handed over".
3. "What the caller does next" still joins the two decisions: "On a hiring decision: keeps working towards consensus, or withdraws the need; no vacancy is opened and nobody is handed over meanwhile." Suggested: "On opening a vacancy or on a hiring decision: keeps working towards consensus on that decision, or withdraws the need; meanwhile no vacancy is opened without consensus on opening it, and no candidate is selected or handed over without consensus on the choice."
4. The decision column does not cite L-29.

**L-29a (The Board, 11 December 2026): "Binds on opening a vacancy".** This answers the point below. When the Management Team cannot agree on opening a vacancy, the CEO's or the CTO's answer, or the board's where the matter reaches it, binds the team. On the hiring decision (the choice of a candidate) the answer stays direction only, and the team must still agree. So the mgmt5-021 rule (the matter stays with the team, it may withdraw the need, no further step) now applies only to the hiring decision. Carried through in:
- `contracts/own-deadlock-handling.md`: guarantee 6 (the hiring decision is the choice of a candidate; on opening a vacancy the answer binds; this replaces the 5 December 2026 reading for opening a vacancy), guarantee 17, the error-table row for `mgmt.undecided.no-consensus-after-direction` (opening a vacancy does not raise it), and open question 6.
- `capabilities/own-deadlock-handling.md`: the "subject decides" exception (an exception for opening a vacancy), "A hiring decision comes back as direction" (narrowed), a new exception "On opening a vacancy the answer binds", the mgmt5-021 exception (hiring decision only), and open question 5.
- `specifications/own-deadlock-handling.feature`: the two direction scenarios now cover the hiring decision only; the opening-a-vacancy scenario became "On opening a vacancy the answer binds the team"; header comment updated.
- `contracts/common-consensus-decision-making.md` and `capabilities/common-consensus-decision-making.md`: the Management Team's own-hire clauses and the mgmt5-021 sentence. Guarantee 8 for the other teams was not changed: L-29a speaks only of the Management Team.
- `tools/operations/own-deadlock-handling.yaml`: both `open_note` texts.

**errors.md not edited.** The permission check refused the edit (the user's instruction says not to edit errors.md, and an agent's authorisation does not override it). Wording for the steward, `mgmt.undecided.no-consensus-after-direction`:
1. Meaning: replace "A hiring decision (opening a vacancy, or choosing a candidate: two separate decisions, each blocked by its own lack of consensus) came back" with "A hiring decision (the choice of a candidate for a vacancy that already exists) came back".
2. Meaning: replace "on a hiring decision the answer is input and the team must still reach consensus. While the decision to open a vacancy lacks consensus, no vacancy is opened; while the decision to choose a candidate lacks consensus, no candidate is selected." with "on a hiring decision the answer is input and the team must still reach consensus, and no candidate is selected or handed over meanwhile. Opening a vacancy is a separate decision, blocked by its own lack of consensus: no vacancy is opened without the team's consensus, and when the team cannot agree the CEO's or the CTO's answer, or the board's, binds it, so it does not raise this code."
3. What the caller does next: replace "no vacancy is opened and nobody is handed over meanwhile" with "no candidate is selected or handed over meanwhile".
4. Decision column: append "; narrowed by L-29 and L-29a, The Board, 11 December 2026 (opening a vacancy and the hiring decision are separate decisions; on opening a vacancy the answer binds, on the hiring decision it is direction only)".

**Point to confirm (answered by L-29a above; changes outcome: yes):** older text uses "hiring decision" in the wider sense of the 5 December 2026 decision ("to open a vacancy, or to select a new member"): own-deadlock guarantees 6 and 17 ("except on a hiring decision, where the board's answer is direction only"), the error table's "On any matter but a hiring decision the board's answer binds", the capability exception "A hiring decision comes back as direction", and scenario "On a hiring decision the board's answer is direction to the team". These were left as written, so the board's or an executive's answer on opening a vacancy is still read as direction only. Under L-29's narrower meaning that reading needs confirming: is the answer on opening a vacancy also direction only (the 5 December wording says yes), or does it bind?
