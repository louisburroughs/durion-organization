# Step 2 notes: mgmt-finance-investor-relations

Scope: Finance & Investor Relations (Management Team) only. All files are under `ontologies/management/` unless a path says otherwise. Nothing committed. No checks were run (no shell was available): `validate_catalog.py`, `validate_tools.py` and `generate_tools.py` still need running by the main session.

## Changed

Confirmation 9 (a team's request for further funding goes to Product portfolio management, which asks Capital planning for its part):
- `knowledge-catalog/contracts/capital-allocation.md`: new input (the team's funding request, as passed on) and output (Capital planning's part, event `mgmt:event/capital-allocation/funding-request-part-given`, draft name); guarantee 8 extended; error row for a part asked with no envelope set (`mgmt.not-found.funding-envelope-not-set`); the "code to be added" for the consensus step is now `mgmt.not-ready.management-consensus-not-reached`; related-capabilities row "Investment case management requires Capital allocation (proposed)"; open question 6 added.
- `knowledge-catalog/contracts/capital-planning-to-product-portfolio-management-funding-envelopes.md`: exposed row for Capital planning's part; required row for the passed-on request; permitted-interactions row (Capital planning gives its part, does not decide or answer the team); open question 5.
- `tools/operations/capital-allocation.yaml`: new operation `mgmt:operation/capital-allocation/hand-over-funding-request-part` (open, with person), permission `mgmt:permission/capital-allocation/hand-over-funding-request-part`, emitted event above; `record-allocation-decision` adds `mgmt.not-ready.management-consensus-not-reached`.
- `knowledge-catalog/specifications/capital-allocation.feature`, `knowledge-catalog/capabilities/capital-allocation.md`: the further-funding scenario and exception follow Confirmation 9.

Confirmations 5 and 20 (legal hold held by Compliance; fraud findings on an employee go to Employment & separation):
- `knowledge-catalog/contracts/financial-fraud-investigation.md`, `tools/operations/financial-fraud-investigation.yaml`, `knowledge-catalog/capabilities/financial-fraud-investigation.md`, `knowledge-catalog/specifications/financial-fraud-investigation.feature`: the findings on an employee go to Employment & separation, which decides any conduct outcome; the hand-over to Enterprise risk stays open on the main route only; Compliance holds the hold notice and Accounting & financial reporting is told only what to preserve; code `mgmt.undecided.fraud-investigation-employee-joining-hr` removed.

Point 16 (settled codes), in contracts and tool designs:
- `contracts/financial-fraud-controls.md` + tool: `fraud-control-ai-limits-not-set` removed (record-transaction-check now uses `mgmt.not-permitted.release-by-requester`); period-lock placeholder is `mgmt.not-ready.fraud-alerts-not-cleared`.
- `contracts/shareholder-vote-administration.md` + tool + capability entry: those entitled to vote come from Governance's shareholder register (S&G 8); `corporate-transaction-approval` and `share-register-not-located` removed.
- `contracts/due-diligence-support.md` + tool + capability entry: `acquirer-due-diligence` removed (S&G 9).
- `contracts/supplier-invoice-processing.md` + tool, `contracts/team-purchase-payment.md` + tool: `receipt-confirmation-before-payment` replaced by `mgmt.not-ready.receipt-not-confirmed`; team purchase placeholders are `mgmt.not-ready.payment-run-not-released` and `mgmt.not-ready.purchase-checks-not-cleared`; confirmation of receipt arrives with the purchase for payment (Product Team contract `pt:catalog/contract/purchasing-outside-services-to-payables-purchases-for-payment`).
- `contracts/team-spend-reporting.md`, `contracts/payables-to-team-budget-pl-spend-against-budget.md` + tool: `spend-report-readers` replaced by new draft code `mgmt.not-permitted.spend-report-to-other-than-the-team`.
- `contracts/treasury-controls-administration.md` + tool: `cash-movement-authority-not-defined` replaced by `mgmt.undecided.signing-authority-not-defined`.
- `contracts/payment-run-planning.md`: placeholder is `mgmt.not-permitted.payment-due-outside-payables`; `forecast-shortfall-escalation` row replaced (a shortfall above appetite is reported at once).
- `contracts/profit-participation-rule-setting.md` + tool + capability entry, `contracts/accounting-financial-reporting-to-product-economics-profit-participation-profit-participation-rules.md`: year-of-move and product-ending-mid-period cases use `mgmt.not-ready.profit-participation-rules-not-in-force`; placeholder is `mgmt.not-ready.calculated-allocation-not-confirmed`.
- `contracts/refund-and-credit-issuance.md` + tool: wind-down placeholder is `mgmt.not-ready.retirement-decision-not-received`.

Point 23 (events), my own tool designs now consume:
- `tools/operations/team-purchase-payment.yaml`: `pt:event/purchase-submission-for-payment/purchase-for-payment` on `record-team-purchase-for-payment`.
- `tools/operations/refund-and-credit-issuance.yaml`: `pt:event/service-credit-and-refund-decisions/decided-credit-or-refund` on `issue-credit-or-refund`.
- `tools/operations/billing-operations.yaml`: `pt:event/subscription-order-handling/billing-data` on `issue-invoice`.
- `tools/operations/billing-service-configuration.yaml` + `contracts/billing-service-configuration.md`: `tech:event/billing-service-sourcing/standard-billing-service-sourced` on `propose-configuration-change`.

Points 1, 2, 3, 10, 13, 14, 15, 19: nothing in my files. Points 8 and 21: not mine.

## Graph changes needed

- Typed edge (proposed): `mgmt:capability/investment-case-management` `requires` `mgmt:capability/capital-allocation` (Confirmation 9).
- Journey stage gaps to reword or clear, if still present, to match the codes retired below: suspected financial fraud (stages 3 and 4: employee findings go to Employment & separation; hold by Compliance), capital raise (stage 8), supplier invoice to payment (stage 3), credit facility lifecycle (stage 2), cash and payment run cycle (stage 4), finance system change (stage 4), product financial wind-down (stage 5), portfolio capital allocation (stage 5), employee transfer between teams (stage 3), company restructuring or transaction (stage 3).

## Error codes needed

Retire (confirmed steward matches, no longer cited in my contracts or tool designs):
`mgmt.undecided.capital-allocation-approval-not-defined`, `profit-share-apportionment-in-year-of-move`, `acquirer-due-diligence`, `corporate-transaction-approval` (strategy-governance prose still cites it), `receipt-confirmation-before-payment`, `spend-report-readers`, `borrowing-approval-not-defined`, `cash-movement-authority-not-defined`, `configuration-and-posting-segregation`, `forecast-shortfall-escalation`, `payroll-payment-route-not-defined`, `share-register-not-located`, `investor-commitment-not-defined`, `offering-filing-submission-route`, `final-credits-and-refunds-at-wind-down`, `profit-participation-for-a-product-ending-mid-period`, `fraud-control-ai-limits-not-set`, `fraud-controls-at-period-lock`, `transaction-held-by-fraud-control`, `fraud-investigation-employee-joining-hr` (all `mgmt.undecided.*`; check exact ids in `errors.md`).

Rejected matches (keep, narrow the meaning):
- `management-profit-share-not-set`: who agrees is decided; the method and size stay open.
- `team-budget-not-available-for-spend-report`: only for a team not yet registered.
- `fraud-findings-handover-not-agreed`: only the hand-over to Enterprise risk on the main route.

Add: `mgmt.not-permitted.spend-report-to-other-than-the-team` (a spend report asked for by someone other than the team whose budget it is).

Widen meaning: `profit-participation-rules-not-in-force` (year of a move; product ending mid-period); `signing-authority-not-defined` (cash movements).

Add contracts to the "used by" of: `receipt-not-confirmed`, `payment-run-not-released`, `purchase-checks-not-cleared`, `release-by-requester`, `fraud-alerts-not-cleared`, `payment-due-outside-payables`, `management-consensus-not-reached`, `retirement-decision-not-received`, `calculated-allocation-not-confirmed`, `funding-envelope-not-set`.

Doubtful list: I agree all stay open (rows 11, 20, 36, 45, 50, 53, 55, 57, 66, 71, 72, 73, 85, 86, and shared 23, 25, 26, 27, 54, 56).

## Context-map links implied

- Capital planning to Product portfolio management (funding envelopes): widen to include Capital planning's part in a team's funding request; Product portfolio management to Capital planning: a team's funding request passed on (Confirmation 9).
- Governance to Existing investor relations: the shareholder register, for those entitled to vote (S&G 8).
- Accounting & financial reporting to Employment & separation: fraud findings on an employee (Confirmation 20; for the cartographer).
- Compliance to Accounting & financial reporting: what to preserve under a hold, and losses or control failures (Confirmation 5).
- Strategy to New investor relations: support for diligence on a counterparty (S&G 9).

## Domain map

- Management domain map, open question 5 (Management Team's own profit share): narrow to the method and size; who agrees is decided.

## Other domains' files

Consumers of my events (point 23), to add on their side:
- `mgmt-strategy-governance`: `investment-case-management` consumes `funding-envelopes-set` (propose-investment-case) and `funding-request-part-given` (record-funding-request-decision); `investor-feedback-intake/record-investor-feedback` consumes investor feedback.
- `mgmt-risk-compliance`: `enterprise-risk-register/record-risk-report` consumes the financial exposure report; `lawsuit-and-claim-intake/propose-claim-record` consumes the chargeback handed on; `government-inquiry-response` consumes the tax assessment's facts and records (request-facts-and-records) and the need for a legal hold (request-legal-hold).
- `bss-financial-advisory`: `profit-participation-calculation` consumes profit-participation rules in force; `product-p-l-reporting`, `cost-allocation` and `cost-driver-analysis` consume team books and actuals.
- Already consumed by Product Team files: spend report (budget-tracking-and-variance), service stopped and resumed (stopped-service-customer-handling).
- `mgmt-human-resources`: whether Employment & separation investigates on the main route as well as receiving findings.
- `mgmt-strategy-governance`: prose still cites `corporate-transaction-approval`.

## Open points

- What the person is told when a transaction is held by a fraud control (code retired; the content is not settled).
- Which Accounting & financial reporting capability receives "what to preserve" from Compliance.
- What support content New investor relations gives for diligence on a counterparty.
- Delaware stockholder-vote requirements: evidence still needed, for the matter's lead (Delaware; no source cited).
- S&G 8 (the corporate secretary certifies votes) not applied in my files; the role is not agreed.
- Whether a granted funding request changes an envelope between planning rounds.
- New permission and operation in `capital-allocation.yaml`: run `generate_tools.py`.
- No checks run.

## Proposals for The Board

None (points 8 and 21 are not mine).
