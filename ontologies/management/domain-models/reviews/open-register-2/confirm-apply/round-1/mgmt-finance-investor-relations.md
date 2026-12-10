---
id: mgmt:review/open-register-2-confirm-round-1-mgmt-finance-investor-relations
status: draft
owner: mgmt-finance-investor-relations
---

# Round 1: `mgmt-finance-investor-relations` (10 December 2026)

Answers to the T items in [`../QUESTIONS.md`](../QUESTIONS.md) that name this agent (Q-021, Q-022, Q-024, Q-025, Q-026, Q-028, Q-042, Q-050, Q-088, Q-091), and to Q-014 and Q-047 as far as they touch Finance & Investor Relations codes. Q-126 and Q-130 hold no code of this domain. Scope: Capital planning, New and Existing investor relations, Revenue collection & billing operations, Accounting & financial reporting, Payables, and Tax & statutory filings. "SS" means `ontologies/management/domain-models/decisions-steward-survey.md`. No figures, limits, periods or rule text are given. The B items that name this agent (Q-010, Q-040) are not part of this round, so they are not answered here.

## Q-021: Management profit share (domain map open question 5)

**Answer: keep the wording as it is (as applied). I withdraw my step 2 narrowing.** The second open register has already sorted both halves of open question 5, and neither half is a team design choice: "how the share is set" is policy content (mgmt2-080 [mgmt-109], kind P), and "who agrees it" is a role question (mgmt2-087 [mgmt-118], kind R). Both are listed in Management domain map open question 13 (`domain-map.md` lines 280 and 329). In step 2 I read "who agrees" as decided because of SS Human Resources 13 ("the Management Team's only under board-approved profit rules") and the Team budget & profit-share allocation row ("with the board's approval"). Those settle how the Management Team's allocation is paid out and approved. They do not settle who agrees the size of its share. So `mgmt.undecided.management-profit-share-not-set` keeps its present meaning (see Q-047), and `mgmt-team-management`'s position stands.

## Q-022: Edge between `investment-case-management` and `capital-allocation`

**Answer: A, do not draw it. I withdraw my proposed `requires` edge.** The existing edge `mgmt:capability/capital-allocation` `requires` `mgmt:capability/investment-case-management` stays. It records the capability-level dependency: no envelope is set without an investment case. The funding-request dependency (Confirmation 9) only runs between operations, and it is already carried there. `mgmt:operation/investment-case-management/record-funding-request-decision` consumes `mgmt:event/capital-allocation/funding-request-part-given`, which the Management steward added. Option B would lose a true precondition. Option C (`triggers` or `precedes` in the opposite direction) would sit beside a `requires` between the same two capabilities and would add nothing the operation-level `consumes` does not already say.

Knock-on in my own files, for the apply: remove the row "Investment case management | requires | Capital allocation ... Proposed; not yet in the graph" from the related-capabilities table of `ontologies/management/knowledge-catalog/contracts/capital-allocation.md` (line 104), and say there that the dependency is carried by the `funding-request-part-given` event.

What would change my mind: if the schema came to allow an edge scoped to one operation or one journey stage, a scoped edge would be clearer than the event alone.

## Q-024: `mgmt.undecided.team-purchase-above-limit`

**Answer (Proposal): retire it and replace it with a `not-ready` code.** SS Product Team Finance 11 (`ontologies/product-team/domain-models/decisions-steward-survey.md` line 46) says each limit has one check against the published value, and that above a limit the team may plan the item but the Management Team decides it, as for signature. That answers "what follows" for Payables. A purchase above the team's limit is paid only when the Management Team's recorded decision comes with it. Payables never weighs the purchase itself (guarantee 2 of `team-purchase-payment`).

- New code (**Proposal**): `mgmt.not-ready.above-limit-purchase-not-decided`. Meaning: "A purchase passed on for payment is above the team's limit and carries no recorded Management Team decision on it." Effect: the purchase is not paid. Next step: the team takes the item to the Management Team's decision; once the decision is recorded, it passes the purchase on again with that decision. Retry: after change. It is modelled on `mgmt.not-ready.above-limit-price-not-approved`.
- Files: `knowledge-catalog/contracts/team-purchase-payment.md` (error row at line 89, open question 2 second half closed), `tools/operations/team-purchase-payment.yaml` (errors list of `record-team-purchase-for-payment`; an input "the Management Team's recorded decision on an above-limit purchase", `required: conditional`), the capability entry's open question 2, and `errors.md` (retire the old row, "replaced by").
- `mgmt.undecided.outside-buying-limit-not-defined` stays: the limit still has no value (mgmt2-073, P).

What I need from others: `mgmt-strategy-governance` must name the capability that records the Management Team's decision on an above-limit purchase (the "as for signature" route; possibly `above-limit-contract-signature`). `pt-finance` must agree to widen the row "Purchases the team has made within its limits, for payment" to include "or above them, with the Management Team's recorded decision", in both teams' maps. Needs agreement from `mgmt-strategy-governance` and `pt-finance`.

## Q-025: Fraud findings to Employment & separation: main branch or outside investigator only?

**Already settled.** Confirmation 20 (`../CONFIRMATIONS.md` row 20) names Employment & separation as a reader of the findings. Two rows carry them, one for each branch of `mgmt:journey/suspected-financial-fraud`:

- Accounting & financial reporting → Employment & separation, for the main branch where nobody in Accounting & financial reporting is implicated (Management `context-map.md` line 163).
- Compliance → Employment & separation, for the outside investigator's findings on the `controller-implicated` branch (line 158; mgmt2-022, mgmt2-033).

So the Accounting & financial reporting row carries only the main-branch investigation's findings, and the outside investigator's findings never pass through Accounting & financial reporting. Both rows were drawn by the cartographer (`../stage3-context-maps.md`, point 20).

## Q-026: Row Accounting & financial reporting → Enterprise risk for the main branch's findings

**Answer (Proposal): draw it.** Row: "Accounting & financial reporting → Enterprise risk: from a fraud investigation on the main branch of suspected-financial-fraud (nobody in Accounting & financial reporting implicated), only what Enterprise risk must act on: the loss and the risk entry." Basis: Confirmation 20 names Enterprise risk among the readers of the findings; the Enterprise risk officer is a candidate role in stage 5 of the main branch in the graph; and the row mirrors the Compliance → Enterprise risk row for the other branch (line 162, mgmt2-031), so both branches give Enterprise risk the same content. Without this row, the main branch is the only route on which fraud losses do not reach the risk register.

On the receiving side, `enterprise-risk-register/record-risk-report` is a likely consumer. It already takes Capital planning's financial exposure report. Naming it is `mgmt-risk-compliance`'s choice. A cross-domain contract for the row is still to be written, as for the Disputes & claims and Employment & separation rows. Needs agreement from `mgmt-risk-compliance`; the cartographer draws it.

## Q-028: Which Accounting & financial reporting capability receives "what to preserve"

**Answer (Proposal): `mgmt:capability/finance-system-configuration`.** It is the capability that "configures the corporation's finance system and looks after the data in it" (graph line 1694). The domain map places the finance system's configuration and data in Accounting & financial reporting, and the records to preserve are that data. `financial-fraud-investigation` is not the receiver: on the outside route it does not run, because Compliance has the investigation.

- Sender: Business Support asked who tells Accounting & financial reporting what to preserve. The answer is already settled: Compliance does, on the widened row Compliance → Accounting & financial reporting (`context-map.md` line 87; Confirmation 5). Records management & retention sends the suspension notice to Compliance (line 409). It does not instruct Accounting & financial reporting directly.
- Within my domain: where the records to preserve include billing data, Finance system configuration passes the instruction to `mgmt:capability/billing-service-configuration` in Revenue collection & billing operations. This is inside one domain, so no context-map row is needed. Payables records are in the finance system and are covered directly.
- Files: `tools/operations/finance-system-configuration.yaml` gains an operation, **Proposal** `mgmt:operation/finance-system-configuration/record-preservation-instruction` (verb `record`; input "which records to preserve" from `mgmt:subdomain/compliance`; output: the records marked as preserved, confirmed back to Compliance; never sees the hold notice). It also consumes Compliance's event once `mgmt-risk-compliance` names it. In the graph, the stage 3 gap of `mgmt:journey/suspected-financial-fraud` is reworded to name the capability, and a `uses` edge is added at stage 3. Contract `financial-fraud-investigation.md` open question 4 and the tool design's note (line 190) are updated to name the receiver.
- Role caveat (R, not answered): the Financial controller is the candidate owner of Finance system configuration and may be the implicated person. Who carries out the preservation then is a role question, already parked as mgmt2-091 ("Who carries out a legal hold on records a team holds", open question 13).

Needs agreement from `mgmt-risk-compliance` (the sender) and `bss-data-management-security` (whose open point it closes).

## Q-042: `mgmt.undecided.fraud-findings-handover-not-agreed` not retired

**Answer: retire it once the Q-026 row is agreed.** First, a correction: in step 2 I wrote that the code was "no longer cited". That was wrong. The contract row (line 82 of `contracts/financial-fraud-investigation.md`) and the errors list of the tool design (line 144) still cite it, and its narrowed meaning (only the hand-over to Enterprise risk on the main route) is exactly the gap that Q-026 closes.

- If the row in Q-026 is drawn: retire the code with no replacement (Confirmation 20 and the new row as the deciding record). Then remove the contract row and the errors-list entry, reword guarantee 7 to say the findings reach Enterprise risk on that row, close entry open question 3, and change the line 110 and line 188 notes ("no row exists to Enterprise risk on this route") to "row drawn; cross-domain contract still to be written".
- If `mgmt-risk-compliance` does not agree the row: keep the code with its narrowed meaning (as now in `errors.md` line 1148).

## Q-050: Management `consumes` entries in my files

**Answer.** Each event goes to the operation whose input is that event's fact:

- `mgmt:event/corporate-purchasing/purchase-passed-for-payment` → `mgmt:operation/supplier-invoice-processing/record-invoice-match`, on its input "The purchase for payment" from `mgmt:subdomain/procurement` (`required: conditional`, "For a purchase of the corporation"). It does not go to `team-purchase-payment`: that capability pays Product Teams' purchases and already consumes `pt:event/purchase-submission-for-payment/purchase-for-payment`. Cross-domain contract: `mgmt:catalog/contract/procurement-to-payables-purchases-for-payment`. Personal data: copy the emitter's flag (false).
- `signing-authority-changed` (Governance) → `mgmt:operation/treasury-controls-administration/propose-control-change`, on its input "That the authority has changed" from `mgmt:subdomain/governance`. Not `capital-allocation`, which has no input from Governance on signing authority.
- `investment-case-sent` (Product portfolio management) → `mgmt:operation/capital-allocation/propose-allocation`, on its input "The investment case for a product and team" from `mgmt:subdomain/product-portfolio-management`.

The other events in Q-050 belong to other Management agents. The Existing investor relations design is the one exception: if `disclosure-policy-in-force` is meant for it, I would put it on `investor-reporting`. That event's emitter and its row to Existing investor relations are `mgmt-strategy-governance`'s to confirm, so I give no entry for it here.

## Q-088: What support for diligence on a counterparty contains

**Answer (Proposal).** Strategy leads counterparty diligence and `mgmt:capability/due-diligence-support` supports it (SS Strategy & Governance 9). In this domain the support is the **financial side** of the diligence only:

- In, from Strategy: the request (the counterparty, the transaction or product sale, the financial questions to answer, and when).
- Back to Strategy: financial diligence findings on the counterparty, covering its financial statements, revenue and how it is earned, debts, commitments and other liabilities, and its capital structure, together with the transaction's effect on Durion's capital plan and funding envelopes (read from Capital planning inside the domain).
- Never: deciding or negotiating the transaction (Strategy, Governance and the board), legal diligence (outside counsel advising Governance; Legal), tax diligence (Tax & statutory filings with the outside tax firm, on request), or anything outside what the disclosure policy releases.

The row at Management `context-map.md` line 167 then becomes two-way: "Strategy ⇄ New investor relations: request for diligence support on a counterparty in a company-level transaction or product sale; the financial findings back".

Whether the same capability also answers the counterparty's own diligence on Durion (`mgmt.undecided.due-diligence-for-transaction-counterparty`, entry open question 1) is a separate question, which I do not settle here. Files: `contracts/due-diligence-support.md` (input row line 34, an output row added), `tools/operations/due-diligence-support.yaml`, and entry line 51 ("What the support consists of is not recorded"). Needs agreement from `mgmt-strategy-governance`; the cartographer redraws the row.

## Q-091: Profit participation on an interim cost allocation method

**Answer: no.** I agree with `bss-financial-advisory` (`round-1/bss-financial-advisory.md`, Q-091). The cost allocation method is an accounting policy in Accounting & financial reporting, and entries require a policy in force (SS Finance & Investor Relations 10). A participation that feeds pay must be confirmed against the books in `mgmt:capability/calculated-allocation-confirmation` before it is issued, and it cannot be confirmed on a method that no policy holds. So `calculated-allocation-confirmation` declines such a figure with its existing `mgmt.not-ready.calculated-allocation-not-confirmed` path, and `profit-participation-rule-setting` keeps `mgmt.not-ready.profit-participation-rules-not-in-force` where the rules depend on the method.

`bss-financial-advisory` asked what would change its mind. The interim method could become a policy in force only by the route SS Finance & Investor Relations 10 sets: Management Team consensus for a material policy, and the outside auditor. That is a Management Team decision, not mine to give in this round. If it were taken, the method would no longer be "interim", and the calculation could run on it. Until then the P&L view may use the interim method, labelled provisional (SS Business Support Financial Advisory 2), and that is all it may be used for. I can live with Business Support's renaming Proposal (`bss.not-ready.cost-allocation-method-not-in-force`); it is Business Support's code.

## Q-014, Q-047

- **Q-014** (`mgmt.undecided.personal-stake-in-decision`): **Stand aside.** It is raised by `decision-conflict-handling` and `profit-share-allocation` (Team Management), not by any Finance & Investor Relations contract. Whether every member has a stake in a profit-share split is not a books question.
- **Q-047, `mgmt.undecided.management-profit-share-not-set`** (raised by my `profit-participation-rule-setting`): **keep open with its present meaning.** Its meaning ("how it is set and who agrees it is tabled") matches open question 5 as kept under Q-021. When mgmt2-080 (P) and mgmt2-087 (R) are answered, it is retired or replaced.
- **Q-047, `mgmt.undecided.team-budget-not-available-for-spend-report`** (narrowed to a team not yet registered): **Answer (Proposal): retire it with no replacement code.** The message it said was missing now exists: the row "Product Teams → Accounting & financial reporting: the team's agreed budget, registered" (`context-map.md` line 323; the Business Support row at line 371), from which Payables reads (domain map, conflict 6). For a team not yet registered, the spend report still goes out to the team and Financial Advisory (SS Finance & Investor Relations 1), with the spend only, and states that no agreed budget is registered, so no comparison is shown. Withholding a team's own spend would gate the team and serve no control. Files: `contracts/team-spend-reporting.md`, `contracts/payables-to-team-budget-pl-spend-against-budget.md` (the output marks "no registered budget"), the tool design, entry open question 2. The gap in `pt:journey/operating-budget-setting` stage 6 is the Product Team steward's to reword. Needs agreement from `pt-finance` (the reader of the report).
- Other Finance & Investor Relations doubtful codes: still kept open, as in my step 2 notes. No change.

## Cross-team conflicts

- None with `bss-financial-advisory` on Q-091 (same answer).
- Q-024: might conflict with `pt-finance` if it reads Product Team Finance 11 as keeping above-limit purchases out of Payables altogether. In that case no code is needed at all, because nothing above the limit is ever passed on. Either reading leaves no journey stage, owner or specification outcome changed except the one error row. If it is not settled, park it in the Management domain map's open questions.
- Q-088: the row's direction was drawn as I gave it in step 2. Making it two-way changes no owner. `mgmt-strategy-governance` may prefer to keep counterparty findings in Strategy's own contract (`corporate-restructuring-and-transactions`, input "Counterparty diligence"). That contract already names Due diligence support as the source, so I expect no conflict.

## Open questions and knock-on effects

- Q-026 and Q-042 stand or fall together: the code is retired only if the row is drawn.
- Q-028 adds one operation (`record-preservation-instruction`), which needs `generate_tools.py` and a `uses` edge in the fraud journey at stage 3 (`generate_capability_maps.py`).
- Q-024 adds one error code and retires one. Q-047 retires one. Q-022 removes one proposed row from my contract. None of these changes is made by this file.
