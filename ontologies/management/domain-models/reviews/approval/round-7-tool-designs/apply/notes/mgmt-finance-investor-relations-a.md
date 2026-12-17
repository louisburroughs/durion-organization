# Round 7 apply notes: mgmt-finance-investor-relations-a

Files edited: 15 of 23 (accounting-policy-maintenance, billing-operations, billing-provider-management, billing-service-configuration, calculated-allocation-confirmation, central-revenue-collection, company-card-administration, credit-facility-management, due-diligence-support, employee-expense-reimbursement, finance-system-configuration, financial-fraud-controls, financial-fraud-investigation, financing-counsel-instruction, non-payment-service-stop). No check was run: I have no way to run one here. Each edited passage was read again after writing.

Result: 104 operations, 101 proposed and 3 decided; 22 events (one removed), 9 proposed and 13 decided.

## Where the result differs from the findings

The findings counted 99 proposed operations and 3 proposed events. The one reading changes that.

- **Now proposed, was decided:** `calculated-allocation-confirmation/check-allocation-against-books`. On the re-read A6 asks for, its output (the result of the three tests) is no row of the contract's Outputs table, which holds only the confirmation and the decline; and guarantee 3's "may run by rule" is the proposed mode. The brief asks that outputs be decided rows. This reverses a point the team consented to (findings, point 1 for consent), so it needs the coordinator's eye. To reverse it, delete its row from the marks file; nothing in the YAML changes.
- **Stay proposed and `open: true`, findings proposed `open: false`:** `billing-service-configuration/issue-wind-down-notice` (P-35 needs evidence; state law not checked) and `non-payment-service-stop/record-service-resumption` (P-33 needs evidence). My consent file changed these two rows: a note that names evidence still needed keeps `open: true` (A4).
- **Now decided, was proposed in part:** `financing-counsel-instruction/hand-over-financing-dispute`, under A3 (see (d)).
- **Events now proposed, were decided** (A7: the contract marks the event id *Proposed*, or the row is *Proposed* beyond its personal-data cell): `billing-and-revenue-data-made-available`, `pt:event/subscription-order-handling/billing-data`, `tech:event/billing-service-sourcing/standard-billing-service-sourced`, `counterparty-financial-findings-handed-over`, `counterparty-answer-released`, `fraud-loss-reported-for-claim`.
- **Kept decided, though doubtful:** `mgmt:event/capital-allocation/funding-request-part-given`. Its row in the contract between domains calls the id a "draft name (Confirmation 17)" but is not marked *Proposed*. Under A7 as written it is decided.

## (a) Changes other files need

1. `ontologies/management/tools/operations/investment-case-management.yaml` (Strategy & Governance), consumes entry for `mgmt:event/capital-allocation/funding-envelopes-set`, fact: "The funding envelope for each product and team" -> "The funding envelope for the portfolio: the capital available for ventures and any conditions on its use (C-08)". Source: findings row on the other-side event; B13.
2. `ontologies/business-support/tools/operations/profit-participation-calculation.yaml` (Financial Advisory), consumes entry for `calculated-allocation-declined`, fact: "with the reason: which team's figure or which total does not agree with the books (open register 2, mgmt2-005 and mgmt2-006)" -> "with the reason: which of the three tests failed and the difference found (open register 2, mgmt2-004, mgmt2-005 and mgmt2-006)".
3. `ontologies/management/tools/operations/corporate-restructuring-and-transactions.yaml` (Strategy & Governance): the consumes entry for `counterparty-financial-findings-handed-over` on `propose-corporate-transaction-plan` is Strategy & Governance's own fix (B10). When it is in, the last clause of the first `open_questions` item in `due-diligence-support.yaml` ("and no Strategy operation consumes the two events yet") is true only for `counterparty-answer-released`. I left it: I cannot see whether the fix was applied.
4. Assembled files, by regeneration only: `permissions.yaml` and `access-capabilities.yaml` must pick up `on_behalf_of: required` on `accounting-policy-maintenance/read-accounting-policy`.
5. Hand-written descriptions (B38): the five rows on assembled files in my worklist are all Team Management's bundles (`mgmt:access/own-deadlock-handling`, `management-decision-record-keeping`, `team-decision-recording`, `team-hiring-within-procedures`, `team-risk-reporting`). None is in Finance & Investor Relations. I found no wrong description in my own domain, and did not read them in full.
6. Management domain map, open questions (B32; my consent file): how far the rule "a person confirms any irreversible or outward effect beyond a customer-started first fee" (Shared Operations 15, conflict 15) reaches, for a recurring fee the billing service raises by its own rules and for recording its collection. No text is given in the record; the map's keeper words it.
7. Graph, context map, error vocabulary, glossary: nothing needed from this part.

## (b) Stale text met in accepted contracts and entries (later work, not changed)

- `contracts/finance-system-configuration.md`, Error behaviour, last row: "(*new*, proposed in the fourth open register apply notes)" beside `mgmt.not-permitted.preservation-where-accounting-may-be-implicated`, which the pre-check shows as accepted.
- `contracts/finance-system-configuration.md`, Inputs row "What to preserve": names "the row Compliance to Accounting & financial reporting (Q-028)", but the contract between domains for that row is retired (C-06) and none replaces it for the case where Accounting is not implicated.
- `contracts/financial-fraud-investigation.md`, Error behaviour, first line: "All codes are draft." The codes `hand-over-findings` cites are accepted.
- `contracts/revenue-collection-billing-operations-to-business-analytics-billing-and-revenue-data.md`: "the receiving operation's `consumes` entry is not yet designed on the Product Team side", while analytics-data-preparation consumes the event (worklist row `pt-go-to-market-a:88`).
- `contracts/calculated-allocation-confirmation.md`, Outputs: no row for the result of the comparison with the books, which `check-allocation-against-books` gives the Financial controller.
- `contracts/capital-planning-to-product-portfolio-management-funding-envelopes.md`, row "Capital planning's part in the answer": the event id is called a draft name but carries no *Proposed* mark, unlike the draft-named ids in the other contracts.

## (c) Rows not applied, and why

- Findings, `billing-service-configuration/issue-wind-down-notice`: `open: true` -> `open: false` not applied (consent change, above). The two stale sentences were removed and "(E-02 parked)" replaced as the row gives.
- Findings, `non-payment-service-stop/record-service-resumption`: `open: true` -> `open: false` not applied (same reason). The stale sentence was removed.
- Findings, the row on `funding-envelope-accounting/record-funding-envelope`, `capital-allocation/hand-over-funding-request-part` and `read-funding-envelopes` (inputs that speak of an envelope per product and team): "open", no text; B13 stays open. Nothing changed.
- `flags-mgmt-a:18` and `:19` (`issue-invoice`, `record-payment-collection`): "open" (B32). No value changed. One sentence was added to each `open_note`: "How far the rule of Shared Operations 15 and conflict 15 reaches beyond that first fee is open."
- `mgmt-strategy-governance-a:163`: the fix is on Strategy & Governance's file; the released answer is "open". Nothing changed here.
- `pt-go-to-market-a:27` and `:88`, `pt-go-to-market-b:77`, `tech-architecture-standards-a:49`, `mgmt-strategy-governance-b:26`: kind 1; carried into the marks file, no YAML change.
- The five rows on assembled files: not mine to apply (see (a) 5).
- A3 was applied only where it changes the outcome (two operations, in (d)). Many other operations have an `open_note` that names a point not their own (who else may read, a missing context-map row) but are proposed anyway on a *Proposed* term or a draft code. I left their `open: true` and notes as they are, to change only the lines a row needs. If the script needs `open: false` on those too, that is a further pass.
- Stale wording no row covers, left as it is: `credit-facility-management/record-facility` `open_note` ("the link from Governance has no cross-domain contract", while signing authority now has one); `central-revenue-collection/record-suspense-money-return` `open_note` ("E-02 parked, E-03 keeps the hosts listed"); `central-revenue-collection/record-collected-revenue`, `company-card-administration/record-card-spend-settlement` and `employee-expense-reimbursement/issue-expense-reimbursement` ("the code ... is to be added (knock-on notes)").

## (d) `open: true` set to `false`

- `finance-system-configuration/record-preservation-instruction` (A4 and A3). The note names only settled points: the Financial controller approves and carries out the preservation where the Compliance officer has recorded that Accounting is not implicated (The Board, R-27, confirmed as K-11; R-01; C-06). The stale sentence on the error code was removed. The one point left, that no accepted contract between domains carries the instruction in the not-implicated case, is not the operation's own and was moved to the file's `open_questions`.
- `financial-fraud-investigation/hand-over-findings` (A4). The note names only settled points: Risk & Compliance 15, Confirmation 20, Q-026, Finance & Investor Relations 9, mgmt3-017, mgmt4-006.
- `financing-counsel-instruction/hand-over-financing-dispute` (A3). The hand-over is settled by conflict 26 as restated by open register item mgmt-056 (contract guarantee 6). The missing context-map row to Disputes & claims is not the operation's own point and was moved to the file's `open_questions`.

## Other edits, by rule

- **A9:** `accounting-policy-maintenance/read-accounting-policy` had `ai_agent: unattended` with `on_behalf_of: not_applicable`; set to `required`. I found no exception recorded under rule 9 of the runtime-access policy. It is the only such operation in the 23 files.
- **B2:** the consumes entry for `records-to-preserve-named` was removed from `finance-system-configuration.yaml` (`events: []`).
- **B35:** the "not reviewed" clause was replaced with the agreed sentence in the `open_questions` of `billing-provider-management`, `central-revenue-collection`, `company-card-administration` and `employee-expense-reimbursement`; in each I kept the first clause, which says where the flags are set, because the line did not only say the flags were unreviewed. The second form ("No decision settles this flag; the round 7 review left it a proposal.") was used in the `open_note` of `billing-operations/hand-over-billing-and-revenue-data` and `due-diligence-support/hand-over-counterparty-financial-findings`.
- **B15:** none of the realization notes in these 23 files says "instructed through Legal"; the four Finance notes are in part b.
- **Kind 3 rows applied as written:** `billing-operations` (third `open_questions` item; the permission sentence), `calculated-allocation-confirmation` and `financing-counsel-instruction` (the permissions item removed), `due-diligence-support` (second `open_questions` item removed), `central-revenue-collection` (two sentences removed), `credit-facility-management` (third `open_questions` item), `finance-system-configuration` (`approve-configuration-change` note; third `open_questions` item), `financial-fraud-controls` (one `open_note`, two `open_questions` items), `non-payment-service-stop` (input note, three `open_note`s, third `open_questions` item).
