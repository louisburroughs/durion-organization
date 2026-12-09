---
id: mgmt:domain-model/review/survey-knock-on/mgmt-finance-investor-relations
status: draft
owner: Management Team (Governance)
---

# Steward survey knock-on, pass 1: Finance & Investor Relations

The decisions are those in `ontologies/management/domain-models/decisions-steward-survey.md`, rows "Finance & Investor Relations 1" to "Finance & Investor Relations 15" and "other 16" to "other 20".

- Row 20 is a "Same as" row (Coaching & Advice 9) and was skipped.
- Rows 16, 17 and 19 were applied only where a file in this domain was touched: 17 to the spend report; 19 to the risk-appetite input of cash flow and to the notice line in statutory filing. Otherwise they only confirm what the files already say.
- Row 18 was applied to supplier payment and team purchase payment.

Every changed entry, specification, contract and tool design:

- keeps `status: draft`;
- cites each decision it carries in its sources.

Where a file changed:

- Files are under `ontologies/management/knowledge-catalog/` (capabilities, specifications, contracts, policies) and `ontologies/management/tools/operations/`, each named by the capability's slug.
- No tool design changed mode or provider.

Where a new error code is needed, a contract says "Code to be added (see the knock-on notes for this domain)" in plain text, so that the catalog check does not look for a code `errors.md` does not hold yet.

`validate_catalog.py` and `validate_tools.py` were **not run** in this pass, because no shell was available to the agent. Instead, these were checked by hand:

- precondition and guarantee numbers against the contracts;
- error codes against `errors.md`;
- subdomain and role ids against the graphs.

## Changed

| Decision | File | What changed |
| --- | --- | --- |
| 1, other 17 | policies/spend-reported-back-to-each-team.md | Points 5 to 7 added: one report holds supplier, expense and card spend, goes to the team and to Financial Advisory, and carries only aggregates or the minimum personal data. The supplier-spend open question is removed. |
| 1, other 17 | team-spend-reporting (entry, spec, contract, operations) | One report of supplier, expense and card spend now goes to the team and to Financial Advisory, with minimum personal data. 3 scenarios added, guarantees 7 and 8, and an output to `bss:subdomain/pricing-budgeting-expense-advisory`. The BSS Pricing and budget advisor is now a caller. |
| 1, 2 | capital-allocation (entry, spec, contract, operations) | The allocation is agreed by Management Team consensus and then approved by the board through Board reporting (precondition 4). Envelopes reach teams only through Product portfolio management (guarantee 7). Board error codes added, and `requires` rows to consensus decision-making and board reporting. record-allocation-decision gets a board-member approval and is closed; hand-over-funding-envelopes is closed. |
| 2 | credit-facility-management (entry, spec, contract, operations) | Borrowing is agreed by consensus and then approved by the board; outside counsel supports the documents. Board scenarios added. The cash flow edge becomes `requires`. record-facility gets a board-member approval. |
| 2, 14, 15 | term-sheet-negotiation (entry, spec, contract, operations) | Terms are agreed by consensus and approved by the board, signed by a signatory on Governance's list and supported by outside counsel; the compliance gate clears outward documents; the investor is committed on signing (guarantees 6 to 9). The undecided legal-support and approval-authority rows are removed. propose-term-comparison is closed. |
| 3 | finance-system-configuration (entry, spec, contract, operations) | A change is made only after the allocation is approved and an envelope needs new accounts or forms. Every change is tested and reversible, and whoever configures does not post (guarantees 6 to 8). The edge to capital allocation becomes `requires`. |
| 1, 2 | capabilities/funding-envelope-accounting.md | Open questions 3 and 9 now point to the funding envelope's route through Product portfolio management and its board approval. |
| 4 | payment-run-planning (entry, spec, contract, operations) | Every payment due, tax included, comes through Payables. Scheduling does not release a run, and the approved run passes to Treasury controls administration (guarantees 5 and 6). |
| 4, 15 | treasury-controls-administration (entry, spec, contract, operations) | A run is released under the bank mandate by a role separate from scheduling and paying (precondition 5, guarantee 7). A capital shortfall stays with New investor relations. |
| 4, other 19 | cash-flow-and-treasury-management (entry, spec, contract, operations) | The forecast tracks receipts, facility headroom and shortfalls; a shortfall above the risk appetite is reported at once (guarantees 7 and 8). The risk appetite is cited as already decided. |
| 4, other 18 | supplier-payment (entry, spec, contract, operations) | Payment only in a released run, by a separate role, and only once the purchase's security, privacy and sanctions checks have cleared. The treasurer is removed as a caller of issue-supplier-payment. |
| 1, 4, 8, other 18 | team-purchase-payment (entry, spec, contract, operations) | As for supplier payment. Final invoices at a product's end come from product retirement execution, and supplier spend goes into the spend report (guarantees 6 to 8). The treasurer is removed as a caller. |
| 5, 6 | non-payment-service-stop (entry, spec, contract, operations) | Revenue collection sets the stop or resumption and the product's billing integration (DevOps) applies it and reports back. Added: the "paid, resumption pending" status; an incident after a set time; disputes return here; a subscription stopped past a set period ends and passes to off-boarding. 5 scenarios and guarantees 7 to 9 added; the split-with-payment-terms error removed. In the operations, the confirmation now comes from `pt:subdomain/devops` and the stop goes to it. |
| 5 | billing-operations (entry, contract) | Billing runs in-house on a bought service, and Pricing & subscriptions activates subscriptions; open question 1 is partly settled. |
| 5, 7, 13 | billing-service-configuration (entry, spec, contract, operations) | A new plan's sales tax treatment is set here before go-live; a sales tax correction waits for Tax & statutory filings' decision; billing of a wound-down product ends after refunds. 3 scenarios, preconditions 4 to 6, guarantees 8 and 9, and 2 inputs added. |
| 13 | sales-tax-oversight (entry, spec, contract, operations) | Oversight leaves plan set-up and works in the filing cycle. Tax & statutory filings decides each difference before the books or the configuration are corrected. 2 scenarios and guarantees 8 and 9 added. The difference-follow-up row is replaced; differences now also go to Tax & statutory filings. |
| 7 | refund-and-credit-issuance (entry, spec, contract, operations) | At a wind-down, unused prepayments are refunded by rule under the retirement decision. Discretionary credits are issued as Customer success & accounts decides, or Product portfolio management once the team is gone. Billing ends after the refunds. 3 scenarios, precondition 4, guarantees 6 and 7 rewritten or added; the wind-down undecided error removed. |
| 7 | central-revenue-collection (entry, spec, contract, operations) | An unattributed or late receipt waits in a suspense account (guarantee 5, 1 scenario). The receipt-not-attributable error is removed from the operations. |
| 7, 9 | period-close (entry, spec, contract, operations) | Participation is settled to the end date and late money waits in suspense. A period locks only with every fraud alert cleared or carried forward with a reason (precondition 4, guarantee 8). 2 scenarios and 2 inputs added; the mid-period participation error is removed. |
| 7, 10 | capabilities/profit-participation-rule-setting.md | Open question 4 notes that participation is settled to the end date and that the cost allocation method is an accounting policy here. |
| 10 | contracts/provision-and-liability-accounting.md, contracts/fixed-asset-accounting.md | Each now has a proposed `requires` edge to accounting policy maintenance, and each confirms that an entry requires a policy in force. |
| 10 | accounting-policy-maintenance (entry, spec, contract, operations) | The cost allocation method is set here, with Business Support advising and applying it. A material policy needs Management Team consensus and goes to the outside auditor, and entries require a policy in force. 3 scenarios, precondition 4, guarantees 6 and 7, and inputs and outputs to BSS, Consensus decisions & escalation and the outside auditor added. Two undecided errors removed. |
| 8, 9 | company-card-administration (entry, spec, contract, operations) | Each card records the vendors it pays, and cards are handed over by product retirement execution at a product's end. A fraud hold waits for release by another role. 3 scenarios, precondition 6 and guarantees 6 and 7 added. |
| 9 | financial-fraud-controls (entry, spec, contract, operations) | A control holds but never rejects, and a role other than the requester releases. A period locks only with alerts cleared or carried forward. Findings reach Compliance without names, except a named hand-over when someone in Accounting & financial reporting is implicated. 4 scenarios and guarantees 8 to 10 added; three undecided errors removed. |
| 9 | financial-fraud-investigation (entry, spec, contract, operations) | A suspicion implicating someone in Accounting & financial reporting is handed to Compliance by name for an outside investigator. Findings reach Compliance without names. 2 scenarios and guarantee 8 added; the about-investigator error removed. |
| 4, 9 | employee-expense-reimbursement (entry, spec, contract, operations) | A held claim waits for release by another role, and a reimbursement is paid only in a released run (precondition 5, guarantees 6 and 7, 1 scenario). |
| 11 | tax-return-preparation (entry, contract, operations) | One outside tax firm prepares returns from the records Durion supplies, and a Finance role approves; how it is engaged stays open. |
| 11 | tax-planning (entry, contract, operations) | The adviser is the same outside tax firm. |
| 12, other 19 | statutory-financial-filing (entry, spec, contract, operations) | Covers every statutory filing, tax registration included, to the authority it is due to; payroll returns stay in Payroll & benefits. A filing that needs final figures waits for board-approved statements (precondition 7, guarantees 8 and 9, 3 scenarios). The audit-and-board undecided error is replaced by `mgmt.not-ready.board-decision-not-given`. |
| 12 | financial-statement-preparation (entry, spec, contract, operations) | Board-approved statements go to Tax & statutory filings (guarantee 6, 1 scenario, output added). |
| 14, 15 | offering-filings (entry, spec, contract, operations) | New investor relations submits after outside counsel prepares and the compliance gate clears. Compliance takes over regulator inquiries. Committed on signing; handover after the capital is received; a shortfall stays with New investor relations. Preconditions 5 and 6 and guarantees 7 and 8 added, 3 scenarios added and 1 changed. Three undecided errors removed; issue-offering-filing is closed. |
| 14 | periodic-regulatory-disclosure (entry, spec, contract, operations) | Existing investor relations submits after counsel prepares and the gate clears; Compliance takes over inquiries (guarantee 8, 2 scenarios). Two undecided errors removed. |

## Graph changes needed

| Decision | Team graph | Change |
| --- | --- | --- |
| 1, 2 | Management | capital-allocation `requires` consensus-decision-making and board-reporting; portfolio-capital-allocation journey stage 5 gains the consensus and board steps. (applied) |
| 2 | Management | credit-facility-management `requires` consensus-decision-making and board-reporting; credit-facility-lifecycle stage 2 gains them. (applied) |
| 2, 14 | Management | term-sheet-negotiation `requires` board-reporting and outbound-disclosure-compliance-check; capital-raise stage 5 uses outside counsel in place of `bss:role/contract-counsel`. (not applied: the requires edges are already in the graph; no outside-counsel role id exists to replace `bss:role/contract-counsel` in capital-raise stage 5) |
| 3 | Management | finance-system-configuration `requires` capital-allocation (replaces `precedes`). (applied) |
| 4 | Management | cash-flow-and-treasury-management `requires` credit-facility-management (replaces `parallel_with`); treasury-controls-administration `requires` payment-run-planning; supplier-payment and team-purchase-payment `requires` treasury-controls-administration; supplier-invoice-to-payment stage 4 separates the release role from scheduling and paying; remove `mgmt:role/treasurer` as payer on the payment capabilities. (not applied: the requires edges are in the graph and no edge makes the treasurer payer; the separate release role has no role id to put in stage 4) |
| 1, 8 | Management | team-purchase-payment `requires` `pt:capability/product-retirement-execution` (final invoices); team-spend-reporting `requires` team-purchase-payment (replaces `precedes`); company-card-administration `requires` `pt:capability/product-retirement-execution`. (applied) |
| 1 | Management | new-venture-to-running-team stage 4 adds `mgmt:role/financial-controller`. (applied) |
| 5, 6 | Management | non-payment-service-stop `triggers` `pt:capability/customer-off-boarding` and `requires` `pt:capability/billing-integration-operation`; provider stays in-house. (applied) |
| 7 | Management | billing-service-configuration `requires` refund-and-credit-issuance (replaces `parallel_with`); refund-and-credit-issuance `requires` product-succession-and-retirement (for refunds by rule). (applied) |
| 9 | Management | period-close `requires` financial-fraud-controls (replaces `parallel_with`); company-card-administration and employee-expense-reimbursement `requires` financial-fraud-controls for a release. (applied) |
| 10 | Management | provision-and-liability-accounting and fixed-asset-accounting `requires` accounting-policy-maintenance (replace `parallel_with`); accounting-policy-maintenance `requires` consensus-decision-making for a material policy. (applied) |
| 12 | Management | statutory-financial-filing `requires` financial-statement-preparation. (applied) |
| 13 | Management | product-billing-setup stage 5: sales-tax-oversight leaves the stage, and billing-service-configuration sets the plan's sales tax treatment; remove its `parallel_with` billing-provider-management and the `precedes` from finance-system-configuration. (applied) |
| 14 | Management | capital-raise stage 6 drops regulatory-filings-and-inspections unless another notice falls due; offering-filings `requires` outbound-disclosure-compliance-check (replaces `parallel_with` with regulatory filings). (applied) |
| 15 | Management | capital-raise: stage 8 (handover) after stage 7 (receipt); offering-filings `requires` treasury-controls-administration for the handover. (applied) |

## Error codes needed

| Decision | Team | Code | Meaning |
| --- | --- | --- | --- |
| 1, 2 | Management | mgmt.not-ready.management-consensus-not-reached | An allocation, borrowing, raise terms or material accounting policy is to proceed and the Management Team has not agreed it by consensus. (applied) |
| 3 | Management | mgmt.not-ready.finance-system-change-not-tested | A finance system change is to take effect and has not been tested. (applied) |
| 3 | Management | mgmt.not-permitted.configurer-posting-entries | Whoever configured the finance system is to post entries. (applied) |
| 4 | Management | mgmt.not-permitted.payment-due-outside-payables | A payment due arrives from somewhere other than Payables. (applied) |
| 4 | Management | mgmt.not-permitted.release-by-scheduler-or-payer | A run is to be released by the role that scheduled it or pays it. (applied) |
| 4 | Management | mgmt.not-ready.payment-run-not-released | A payment is to be made from a run that Treasury controls administration has not released. (applied) |
| other 18 | Management | mgmt.not-ready.purchase-checks-not-cleared | A purchase is to be paid before its security, privacy and sanctions checks have cleared. (applied) |
| 6 | Management | mgmt.undecided.stopped-subscription-period-not-set | The set period after which a stopped subscription ends is needed (narrows `mgmt.undecided.stopped-subscription-end-not-defined`). (applied) |
| 7 | Management | mgmt.not-ready.retirement-decision-not-received | A wind-down refund by rule is to be issued and the retirement decision has not been received. (not applied: still used outside errors.md, so kept: not-ready.retirement-decision-not-received) |
| 7 | Management | mgmt.undecided.receipt-held-in-suspense | A receipt cannot be attributed, or is late for an ended product; it waits in the suspense account (replaces `mgmt.undecided.receipt-not-attributable-to-a-team`). (applied) |
| 9 | Management | mgmt.not-permitted.release-by-requester | A held payment, claim or card spend is to be released by its requester, or rejected by a control. (applied) |
| 9 | Management | mgmt.not-ready.fraud-hold-not-released | A held payment, claim or card spend is to be paid or settled before its release. (applied) |
| 9 | Management | mgmt.not-ready.fraud-alerts-not-cleared | A period is to lock while an alert is neither cleared nor carried forward with a reason. (applied) |
| 9 | Management | mgmt.not-permitted.investigation-implicating-accounting | A suspicion implicating someone in Accounting & financial reporting is to be investigated there. (applied) |
| 10 | Management | mgmt.not-ready.material-policy-not-agreed | A material accounting policy is to be set without Management Team consensus (today `mgmt.not-ready.accounting-policy-not-set` stands in). (applied) |
| 12 | Management | mgmt.not-permitted.payroll-return-outside-payroll | A payroll return is brought to statutory financial filing. (applied) |
| 13 | Management | mgmt.not-ready.sales-tax-difference-not-decided | A sales tax correction is asked for before Tax & statutory filings has decided the difference. (applied) |
| 13 | Management | mgmt.not-ready.plan-sales-tax-treatment-not-set | A new plan is to go live without its sales tax treatment. (applied) |
| 14 | Management | mgmt.not-permitted.regulator-inquiry-answered-outside-compliance | A regulator inquiry about an offering filing or a periodic disclosure is to be answered from Finance & Investor Relations. (applied) |
| 3, 4, 7, 9, 13, 14 | Management | (operations, not codes) | New operations and permissions, through `scripts/generate_tools.py`: finance-system change test and reverse; treasury release; record-subscription-end; release-held-transaction; record-difference-decision (sales tax); pass-regulator-inquiry-to-compliance. (not applied: these are operations and permissions, not error codes; they belong to the tool design and generate_tools.py) |
| 2 to 15 | Management | (retire) | No longer raised in this domain's files, to be retired once other files are updated: `mgmt.undecided.borrowing-approval-not-defined`, `mgmt.undecided.legal-support-for-financing-documents`, `mgmt.undecided.term-sheet-approval-authority`, `mgmt.undecided.finance-system-change-testing`, `mgmt.undecided.configuration-and-posting-segregation`, `mgmt.undecided.service-stop-split-with-payment-terms`, `mgmt.undecided.receipt-not-attributable-to-a-team`, `mgmt.undecided.sales-tax-difference-follow-up`, `mgmt.undecided.final-credits-and-refunds-at-wind-down`, `mgmt.undecided.profit-participation-for-a-product-ending-mid-period`, `mgmt.undecided.accounting-policy-agreement-beyond-controller`, `mgmt.undecided.cost-allocation-method-owner`, `mgmt.undecided.transaction-held-by-fraud-control`, `mgmt.undecided.fraud-controls-at-period-lock`, `mgmt.undecided.fraud-alert-about-controls-operator`, `mgmt.undecided.fraud-investigation-about-investigator`, `mgmt.undecided.offering-filing-submission-route`, `mgmt.undecided.regulator-response-to-offering-filing`, `mgmt.undecided.investor-commitment-not-defined`, `mgmt.undecided.periodic-disclosure-submission-route`, `mgmt.undecided.regulator-response-to-periodic-disclosure`. Some are still cited in `competency-questions.md` and in other domains' files (see below). (not applied: still used outside errors.md, so kept: undecided.borrowing-approval-not-defined, undecided.legal-support-for-financing-documents, undecided.term-sheet-approval-authority, undecided.finance-system-change-testing, undecided.configuration-and-posting-segregation, undecided.receipt-not-attributable-to-a-team, undecided.sales-tax-difference-follow-up, undecided.final-credits-and-refunds-at-wind-down, undecided.profit-participation-for-a-product-ending-mid-period, undecided.transaction-held-by-fraud-control, undecided.fraud-controls-at-period-lock, undecided.fraud-alert-about-controls-operator, undecided.offering-filing-submission-route, undecided.regulator-response-to-offering-filing, undecided.investor-commitment-not-defined, undecided.regulator-response-to-periodic-disclosure; the others in the row are retired or not defined) |

## Context-map links implied

| Decision | From | To | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| 1 | Payables (Mgmt) | Pricing, budgeting & expense advisory (BSS) | The team's spend report (supplier, expense and card spend) | Published language (applied: business-support) (applied: management, already present) |
| 1 | Payables (Mgmt) | Product Teams, Technical Team, BSS (team budget) | Existing rows "Expense and company-card spend" widen to include supplier spend | Published language (applied: technical) (applied: product-team) (applied: business-support) (applied: management, already present) |
| 2 | Capital planning; New investor relations (Mgmt) | Governance (Mgmt) | Allocation, borrowing and raise terms for board approval, after consensus | Customer/supplier (applied, already present) |
| 2, 14 | New investor relations (Mgmt) | External legal counsel | Financing documents and offering filings prepared by counsel | ACL (applied: management, already present) |
| 5 | Revenue collection & billing operations (Mgmt) | DevOps (PT) | The stop or resumption to apply, with the integration's report back | Customer/supplier (two-way) (applied: management, already present) |
| 6 | Revenue collection & billing operations (Mgmt) | Customer success & accounts (PT) | End of a subscription stopped past the set period, for off-boarding | Published language (applied: product-team) (applied: management, already present) |
| 6 | Customer support (PT) | Revenue collection & billing operations (Mgmt) | A customer's dispute of a stop | Customer/supplier (applied: product-team) (applied: management, already present) |
| 7 | Product portfolio management (Mgmt) | Revenue collection & billing operations; Accounting & financial reporting (Mgmt) | Retirement decision with end date; discretionary credits once the team is gone | Published language (applied, already present) |
| 8 | Product succession & continuity (PT) | Payables (Mgmt) | Final invoices of ended vendors, and the cards that pay them | Customer/supplier (applied: product-team) (applied: management, already present) |
| 9 | Accounting & financial reporting (Mgmt) | Compliance (Mgmt) | Fraud findings without names; named hand-over when Accounting is implicated | Published language (applied, already present) |
| 10 | Product economics & profit participation (BSS) | Accounting & financial reporting (Mgmt) | Advice on the cost allocation method in, the method as set out | Customer/supplier (two-way) (applied: business-support) (applied: management, already present) |
| 10 | Accounting & financial reporting (Mgmt) | External auditors | Material accounting policies | ACL (applied: management, already present) |
| 11 | Tax & statutory filings (Mgmt) | Outside tax firm | Records supplied; returns and planning advice back | ACL (applied: management, already present) |
| 12 | Financial statement preparation, Accounting & financial reporting (Mgmt) | Tax & statutory filings (Mgmt) | Board-approved statements (inside the domain; no row needed, listed for completeness) | Shared model (not applied: inside one domain; the row says no row is needed) |
| 14 | New investor relations; Existing investor relations (Mgmt) | Compliance (Mgmt) | Material for the compliance gate and the result back; regulator inquiries handed over | Customer/supplier (applied, already present) |
| other 18 | Procurement (Mgmt) | Payables (Mgmt) | Check clearance on each purchase | Published language (applied: management, already present) |

## Domain map

| Decision | Team | Open question closed, or text that now states an old position |
| --- | --- | --- |
| 5 | Management | Revenue collection & billing operations row: "Stopping and resuming service ... is mostly automated and done here" now reads alongside the product's billing integration applying it and reporting back. (applied) |
| 11 | Management | Tax & statutory filings row: the use of one outside tax firm is now decided. (applied) |
| 12 | Management | Tax & statutory filings row: statutory filings include tax registration; payroll returns stay in Payroll & benefits. (applied) |
| 10 | Management | Accounting & financial reporting row: the cost allocation method is an accounting policy here, beside the profit participation rules. (applied) |

## Other domains' files

| Decision | Agent | File | What it needs |
| --- | --- | --- | --- |
| 5 | pt-go-to-market | product-team payment-terms-and-service-suspension (entry, contract, operations) | Drop "service suspension"; retire `pt.undecided.payment-terms-split-with-central-billing`. Pricing & subscriptions activates subscriptions. |
| 5 | pt-product-development | product-team billing-integration-operation | Applies the stop or resumption automatically and reports back. |
| 6 | pt-customer-experience | product-team stopped-service-customer-handling, customer-off-boarding | Answer "paid, resumption pending" from the status; send disputes of a stop to Revenue collection; off-board a subscription ended after the set period. |
| 7 | pt-customer-experience | product-team service-credit-and-refund-decisions | Discretionary credits at a wind-down stay here until the team is gone. |
| 8 | pt-product-evolution, pt-finance | product-team product-retirement-execution, team-vendor-exit-planning | Retirement execution ends vendors and hands final invoices and cards to Payables. (applied: pt-product-evolution, product-retirement-execution) |
| 1, 10 | bss-financial-advisory | business-support budget-planning-advice, cost allocation and profit participation calculation | Take the spend report; apply the cost allocation method set in Accounting. |
| 2, 3 | mgmt-strategy-governance | board-reporting (contract, operations) | Accept allocation, borrowing and raise terms for board approval; `mgmt.undecided.capital-allocation-approval-not-defined` is no longer needed. |
| 7 | mgmt-strategy-governance | product-succession-and-retirement | Pass the retirement decision with its end date to Revenue collection and Accounting. |
| 4, 9, 14 | mgmt-risk-compliance | risk-appetite-reporting, outbound-disclosure-compliance-check, government-inquiry-response, fraud strategy | Take the immediate shortfall report (retire `mgmt.undecided.forecast-shortfall-escalation` where settled); gate every outward raise document; take over regulator inquiries on filings; receive anonymised findings and the named hand-over for an outside investigator. |
| other 18 | mgmt-shared-operations | corporate-purchasing | Carry check clearance to Payables. |
| 1, 4, 8 | (generated) | management tools permissions.yaml, access-capabilities.yaml | Regenerate after the caller changes (BSS advisor added to team-spend-reporting; treasurer removed from issue-supplier-payment). |
| all | (steward) | management competency-questions.md | Answers that cite the retired undecided codes listed above need retesting. |

## Open points

| Decision | Why it could not be carried through |
| --- | --- |
| 4 | Whether the bank mandate needs dual authorization is not stated; the release role is separated, its count is not. |
| 4 | Which Payables capability supplies "payments due" for tax and penalties (source #565) is not named. |
| 6 | The set period before a stopped subscription ends, and the set time before a pending resumption becomes an incident, are policy content; parked. |
| 7 | How a refund "by rule" is computed for part of a period, and how long a receipt waits in suspense, are not stated. |
| 2 | What follows a board refusal of an allocation, borrowing or terms is not stated. |
| 2, 14 | How outside counsel is engaged for financing documents and offering filings: Risk & Compliance 14 routes counsel through Disputes & claims for disputes and inquiries only. |
| 10 | What makes an accounting policy "material" is not stated. |
| 11 | How the outside tax firm is engaged (Procurement holds outside contracts per Shared Operations 7; the tax hand-over is Shared Operations 16). |
| 12 | Which statutory filings need final figures, and how the board's approval of the statements reaches Financial statement preparation, are not recorded. |
| 15 | Whether the stage 7 capital receipt also uses cash flow and treasury management, and what follows a shortfall that is never made good. |
| other 18 | How check clearance reaches Payables for a team's own purchase (not through Procurement) is not recorded. |
| other 16 | One authoritative record: no file in this domain kept a second copy that needed removing. |

## Pass 2: rows from other domains

Files are under `ontologies/management/knowledge-catalog/` (capabilities, specifications, contracts) and `ontologies/management/tools/operations/`, named by slug. The rows are not marked "(applied)" in the other agents' notes files, because this run edits only this domain's files and this file. `validate_catalog.py` and `validate_tools.py` were not run (no shell).

| From | Decision | File | What changed, or why not |
| --- | --- | --- | --- |
| bss-coaching-advice | CA 15 | contracts/non-payment-service-stop | Applied: Coaching & Advice 15 added to the sources. The text already carries it through Finance & Investor Relations 5 and 6 (a bought service; the stop is set here and applied by the product's billing integration). Subscriptions are activated in Pricing & subscriptions (contract open question 1). |
| bss-financial-advisory | FA 7 | team-spend-reporting (contract, tool design) | Not applied: it conflicts with the recorded decision Finance & Investor Relations 1 and other 17 (the spend report goes to the team and to Financial Advisory), which pass 1 carried. Listed in the open points. |
| bss-financial-advisory | FA 9 | contracts/accounting-financial-reporting-to-product-economics-profit-participation-profit-participation-rules | Already present: its sources, the "Required" table, the permitted interactions, the error row (code still to be added) and open question 4 carry confirmation against the books and the dispute route. The confirming capability `mgmt:capability/calculated-allocation-confirmation` has no graph node yet, so it has no entry, specification or contract. |
| bss-financial-advisory | FA 10 | profit-participation-rule-setting; funding-envelope-accounting | Not applied: no exact change. The decision says no profit participation figure is given until there is profit, but not what counts as profit, so `mgmt.undecided.profit-definitions-not-set` and the open questions stand. |
| bss-financial-advisory | FA 1 | contracts/cash-flow-and-treasury-management | Not applied: no cash-flow file states the cost allocation of stage 2 of the yearly pay adjustment; it sits in the journey's stages (graph). |
| bss-team-management | TM11, TM12 | team-and-consolidated-bookkeeping; team-purchase-payment; employee-expense-reimbursement; company-card-administration; team-spend-reporting | Already present: the agreed budget as a fact the team owns (guarantee 8), all actuals (guarantee 9), and Payables paying what the Business Support Team confirms. |
| bss-team-management | TM17 to TM20 | "their own files" | Not applied: names no file or exact change. |
| mgmt-human-resources | HR 7 | statutory-financial-filing (entry, specification, contract) | Applied: only payroll tax registration is done in Payroll & benefits and every other tax registration stays here. Source added in all three files, 1 scenario, a sentence added to guarantee 8 and to the entry's open question 5. |
| mgmt-human-resources | HR 14 | payment-run-planning; treasury-controls-administration; profit-participation-rule-setting | Already present: payroll funding approved in Capital planning, released in Treasury controls administration, paid by Payables; the time-split rule for a year with a move. |
| mgmt-risk-compliance | RC 10 | tax-assessment-handling | Already present: a routine question on a filed return stays in Tax & statutory filings (guarantee 8, scenario). |
| mgmt-risk-compliance | RC 15 | financial-fraud-investigation | Already present: the straight row to Disputes & claims for a fraud loss, and the named hand-over when Accounting & financial reporting is implicated (Finance & Investor Relations 9). |
| mgmt-risk-compliance | RC 4 (Finance other 4) | payment-run-planning | Already present: a settlement, judgment, tax or penalty is a payment due through Payables (Risk & Compliance other 16). |
| mgmt-shared-operations | SO8 | billing-provider-management; supplier-payment; team-purchase-payment | Already present: billing provider performance matters pass to Procurement; payment records go to the spend overview. |
| mgmt-shared-operations | SO9 | contracts/procurement-to-payables-purchases-for-payment | Applied: source added, a note in "Required", the error row now says the requester confirms receipt and the open question narrowed. Supplier payment already carried it (precondition 6, guarantee 8). The contract's owner is Procurement, so Shared Operations may also touch it. |
| mgmt-shared-operations | SO12 | finance-system-configuration | Not applied: the capability covers only the configuration change for funding envelopes, not the system's life (sourcing, access, disposal), and the row names no exact change. |
| mgmt-shared-operations | SO15 | unattended AI operations | Not applied: names no operation. It may conflict with Go-to-Market 4 (a self-service first fee by card runs with no person present) for card collection; listed in the open points. |
| mgmt-team-management | TM 17 | Team spend reporting; capital allocation | Not applied: the change is to Product Team journey stages in the graph; no file here states the old position. |
| pt-finance | Finance 8, 10 | team-and-consolidated-bookkeeping | Already present: the agreed budget is received, and actuals return with credits and refunds as a cost. |
| pt-finance | Finance 9 | capital-allocation (specification, contract) | Applied: 1 scenario, guarantee 8 and a source: a team's separate request for further funding is decided by Product portfolio management together with Capital planning. |
| pt-go-to-market | Go-to-Market 4, 5 | billing-service-configuration (entry, specification, contract, tool design); billing-operations (contract, tool design) | Applied: prices and plans are handed over and configured without re-checking the price (guarantee 6 reworded, 1 scenario, two undecided errors no longer raised, open questions 1 and 2 settled). Invoicing and collection callers are unattended for a self-service first fee. |
| pt-go-to-market | Go-to-Market 16, 17 | payment-dispute-handling (entry, specification, contract, tool design) | Applied: chargeback evidence is asked of Sales & customer contracts, drawn from the contract register (1 scenario, guarantee 7, input and output rows, operation targets); a handed-back chargeback is recorded through Lawsuit and claim intake on the hand-back alone (scenario, guarantee 2, open question 1 settled). |
| tech-talent-development | other 16 | team-and-consolidated-bookkeeping | Already present: each team's agreed budget is written to the books. |

Counts: 20 rows; 5 applied now (CA 15, HR 7, SO9, Finance 9, Go-to-Market 4, 5, 16, 17); 8 already present; 7 not applied.

Further open points from this section:

| Decision | Why it could not be carried through |
| --- | --- |
| FA 7 against Finance & Investor Relations 1 and other 17 | Two recorded decisions disagree on whether Financial Advisory receives the spend report; needs the steward. |
| SO15 against Go-to-Market 4 | Whether a card charge for a self-service first fee counts as an outward effect a person must confirm. |
| Go-to-Market 16 | No context-map row carries the evidence request between Sales & customer contracts and Revenue collection & billing operations, and the evidence-supply step has no capability id yet. |
| Go-to-Market 17 | The journeys and the graph still name Escalated chargeback takeover as the receiver; Risk & Compliance's to align. |
