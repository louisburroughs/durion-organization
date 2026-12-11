---
id: mgmt:review/open-register-5-apply/mgmt-finance-investor-relations
status: draft
owner: Management Team
---

# Fifth open register apply, step 1: mgmt-finance-investor-relations

Scope: Finance & Investor Relations only (Capital planning, New and Existing investor relations, Revenue collection & billing operations, Accounting & financial reporting, Payables, Tax & statutory filings). Paths are under `ontologies/management/`. All entries written as `draft`. No figure added that the answers do not give.

## Changed

| Item | File | Change |
| --- | --- | --- |
| mgmt5-001, mgmt5-004, pt5-040 | `tools/operations/funding-envelope-accounting.yaml` | `record-funding-envelope` takes a conditional input "The venture envelope set at authorization (amount, time box, milestones)" from `mgmt:subdomain/product-portfolio-management` (event `mgmt:event/new-venture-authorization/venture-envelope-set`; Product Team ventures only; pt5-040 wording); open note and an open question say the `consumes` entry waits for the row's contract. |
| mgmt5-001, mgmt5-004, pt5-040 | `knowledge-catalog/contracts/funding-envelope-accounting.md` | New input row; open question 7 answered in part (row widened, event, separate funding record, only ventures have envelopes). |
| mgmt5-004, pt5-040 | `knowledge-catalog/capabilities/funding-envelope-accounting.md` | Open question 1: the other three teams have no envelope; venture envelope is a separate funding record owned by Product portfolio management. |
| mgmt5-002, mgmt5-003, mgmt5-004 | `knowledge-catalog/contracts/capital-allocation.md` (guarantee 9, open question 3), `knowledge-catalog/capabilities/capital-allocation.md` (exceptions, open question 4), `knowledge-catalog/specifications/capital-allocation.feature` (scenario lines), `tools/operations/capital-allocation.yaml` (open note) | Capital planning widens the portfolio envelope or returns the case with the room left, records which, never resizes a venture envelope; P-39 line goes to the board first. Only ventures have envelopes. |
| R-02 (mgmt5-059) | `knowledge-catalog/capabilities/treasury-controls-administration.md` (Roles; open question 2), `tools/operations/treasury-controls-administration.yaml` (release open note) | Financial controller accountable and owner of the release access; Treasurer contributes. |
| R-03 (mgmt5-060), P-08 (mgmt5-048), P-12 (mgmt5-052) | `tools/operations/billing-service-configuration.yaml` | `issue-wind-down-notice`: `approval.approver_role: mgmt:role/billing-operations-specialist` with what is approved (end date matches Product portfolio management's decision, at least 60 days after sending); output note gives P-08's fixed list and channels; open note updated (retry yes, after waiting). |
| same | `knowledge-catalog/contracts/billing-service-configuration.md` (guarantee 11; error row) | Notice content, channels, approver; "what the caller does next" states P-12's retry. |
| same | `knowledge-catalog/specifications/billing-service-configuration.feature` | Two new scenarios: wind-down notice content and approval; refused end date succeeds unchanged after 60 days. |
| P-08, pt5-063, X14 | `tools/operations/non-payment-service-stop.yaml` | Stop notice and reminder output notes give P-08's fixed lists, in-app and email; reminder no longer stops on `mgmt.undecided.non-payment-notice-not-defined` (code removed from its `errors`); open question 1 reworded per X14 with both full ids (`mgmt:operation/non-payment-service-stop/record-subscription-end`, `pt:operation/subscription-order-handling/record-subscription-end`); `record-subscription-end` open note names row 112 widened. |
| same | `knowledge-catalog/contracts/non-payment-service-stop.md` | Output rows (notice content; end reaches the Product Team on row 112, widened); error row narrowed to the resumption notice; open question 4 answered in part. |
| P-08 | `knowledge-catalog/specifications/non-payment-service-stop.feature` | New scenario: stop notice and 30/60-day reminders content and channels. |
| P-13 (mgmt5-053) | `knowledge-catalog/contracts/central-revenue-collection.md` (error row) | Retry after change: succeeds once the applicable state is decided; waits on E-03. |
| P-03, P-04, P-09, P-29, P-33, X6, bss5-051 | `knowledge-catalog/policies/profit-participation-rules-set-by-management-applied-by-business-support.md` | Point 6 (P-33, P-04), point 8 (P-03; "the board of directors sets it each year"), new point 9 (chargebacks and services revenue, P-09), new point 10 (direct costs only, P-29; X6; bss5-051); open questions updated; sources and footnote 6. |
| same | `knowledge-catalog/capabilities/profit-participation-rule-setting.md` | Open question 4 adds the fifth-register answers; source line. |
| X6, P-29 | `knowledge-catalog/capabilities/accounting-policy-maintenance.md` (open question 5), `knowledge-catalog/contracts/accounting-policy-maintenance.md` (guarantee 6) | Who drafts the options; method chosen is direct costs only. |
| bss5-051 | `knowledge-catalog/contracts/accounting-financial-reporting-to-product-economics-profit-participation-team-books-and-actuals.md` | New Exposed row "The corporate costs for the shares' base" (totals only); open question 4 notes the row widening to "team and corporate books & actuals". |
| mgmt5-012 (X8) | `tools/operations/finance-system-configuration.yaml` (`record-preservation-instruction`, judgement input note) | Option A wording: row carries the hold request with the recorded judgement; where Accounting may be implicated nothing travels on it. |
| mgmt5-005, X13 | `knowledge-catalog/contracts/team-purchase-payment.md` | The Management Team's own team purchase is recorded in `team-spending-decisions` and paid here; not recorded by `corporate-purchasing`. |
| mgmt5-027 | `knowledge-catalog/contracts/supplier-payment.md` (output "Payment records") | States the condition; notes that no source says a payment record carries the kind of service. |
| P-18 | `knowledge-catalog/contracts/refund-and-credit-issuance.md` (input row on the limit) | A credit across several products is split by product, each part tested against that product's monthly fee; dollar cap on the whole. |
| mgmt5-068 | `domain-models/competency-questions.md` (`mgmt-raise-02`) | Retest line: R-02 changes the owner of Treasury controls administration. |
| mgmt5-069 | `tools/permissions.yaml` (22 Finance permissions), `tools/access-capabilities.yaml` (`mgmt:access/billing-operations`, `mgmt:access/billing-service-configuration`, `mgmt:access/central-revenue-collection`) | Descriptions written from each operation's `purpose`; `described: true`. |
| mgmt5-086 | `knowledge-catalog/capabilities/profit-participation-rule-setting.md`, the policy above, `knowledge-catalog/contracts/team-purchase-payment.md` | "set by The Board each year" to "the board of directors"; "an upper dollar cap The Board sets" reworded to follow K-18 and P-02. Decision citations kept. |

`scripts/validate_tools.py` (read-only run) gives no error for these files.

## Graph changes needed (exact ids)

- R-02: change the `owned_by` edge of `mgmt:capability/treasury-controls-administration` from `mgmt:role/treasurer` to `mgmt:role/financial-controller`; add `relates_to` (contributes) from `mgmt:role/treasurer` to it; remove the Financial controller's contributing edge if one exists. Role map: Treasury controls administration moves to the Financial controller's accountable list and the Treasurer's contributes list. Then regenerate `tools/access-capabilities.yaml` (`mgmt:access/treasury-controls-administration` roles become `mgmt:role/financial-controller`).
- mgmt5-004: the description of `mgmt:capability/capital-allocation` (and of `mgmt:capability/funding-envelope-accounting`) still says "each product and team"; reword to the portfolio envelope and Product Team ventures only.
- mgmt5-001: `relates_to` from `mgmt:capability/funding-envelope-accounting` to `mgmt:subdomain/product-portfolio-management` with role "source of the venture envelope" (if the steward types it so; no source names the edge type).
- R-03: no graph change; `mgmt:role/billing-operations-specialist` exists.

## Error codes needed (retire, add with meaning, widen)

- Widen (retry value): `mgmt.not-permitted.billing-end-before-wind-down-notice-period`: retry "yes, after waiting": the same request succeeds unchanged once 60 days after the notice have passed (P-12).
- Widen (retry value): `mgmt.undecided.unclaimed-property-state-not-known`: retry "after change": succeeds once the applicable state is decided (P-13; waits on E-03).
- Narrow: `mgmt.undecided.non-payment-notice-not-defined`: meaning becomes "A resumption notice is to be sent and its content is not defined". P-08 defines the stop notice and the reminders. Still cited by `issue-customer-notice` and the non-payment contract; do not retire.
- `mgmt.not-ready.venture-envelope-beyond-portfolio-envelope`: "how to resolve" text per mgmt5-003 (steward's; candidate wording in the round files).
- No new code.

## Context-map links implied

- Product portfolio management (Strategy & Governance) to Accounting & financial reporting (Finance & Investor Relations), Management Team both sides: row 143 widened with "The venture envelope set at authorization (amount, time box, milestones)" (mgmt5-001). Cartographer.
- Accounting & financial reporting (Management Team) to Product economics & profit participation (Business Support Team): "team books & actuals" widened to "team and corporate books & actuals" (bss5-051). Both maps.
- Revenue collection & billing operations (Management Team) to Customer success & accounts (Product Team): the end of a long-stopped subscription reaches `record-subscription-end` on row 112, widened (pt5-063). Product Team row; cartographer.

## Other domains' files

- `mgmt-strategy-governance`: write the cross-domain contract for the row Product portfolio management to Accounting & financial reporting (as sender) and emit `mgmt:event/new-venture-authorization/venture-envelope-set` from `tools/operations/new-venture-authorization.yaml`; then I add the `consumes` entry on `record-funding-envelope`.
- Steward (`errors.md`): the three retry/meaning changes above.
- Domain map (Governance document; mgmt5-083, mgmt5-054): park C20 under Finance & Investor Relations in "Open questions"; reword open question 5 from "tabled" to: base and process settled (P-12, P-42, P-33), only the percentage open (P-04, first audited yearly accounts). Not edited by me.

## W rows done and not done

- Done: mgmt5-068 (one Finance question retested; no other Finance question cites a code changed here), mgmt5-069 (Finance permissions and three bundles), mgmt5-086 (own files).
- Already done before this apply: pt5-023 (contract and event `mgmt:event/billing-operations/billing-and-revenue-data-made-available` exist; flag review is `bss-data-management-security`'s).
- Not done: mgmt5-083 and the open question 5 fix (domain map, Governance's; see above). bss5-016 waits for the dollar cap figure (bss5-069). mgmt5-069 for `mgmt:access/non-payment-service-stop`: the generator wrote two bundles with that id; left for the generator rerun (mgmt5-039).

## Open points

- Whether P-29's answer is itself the adoption that ends the interim method's "provisional" label (the answer says the label stays "until The Board adopts the method").
- Which role signs a widening of the portfolio envelope, and which operation records "widened" or "returned with the room left" (mgmt5-002): no source names either.
- Content of the resumption notice: P-08 does not cover it.
- Event id for "The end of a long-stopped subscription" (`mgmt:event/non-payment-service-stop/subscription-ended`, a Product Team proposal): not adopted; needs a contract for the row first.
- Whether Payables' payment record carries the kind of service (mgmt5-027 condition): not confirmed by any source.
- My pt5-039 accounting-policy Proposal (book a late invoice in the period received as a corporate cost) is not written to the catalog; A leaves the place to Period close.
- Parked: mgmt5-061, mgmt5-062 (E-03); mgmt5-066 (E-04, retry the FASB host).

## Stage 2

Rows applied:

- `pt-finance`: profit participation policy, P-28 (applied: new point 11, held portion carried into the next allocation, time limit for the board of directors, "needs evidence" flag kept; summary line and footnote 6 cite P-28). P-29 and P-33 were already written in step 1 (points 6 and 10).
- `pt-finance`: P-29 method in Accounting & financial reporting's accounting policy (applied in step 1: `accounting-policy-maintenance` capability open question 5, contract guarantee 6; no further change).
- `pt-go-to-market`: `tools/operations/non-payment-service-stop.yaml` open question with both full operation ids, X14 side A (applied in step 1; the open question is the old line 260 and now says the Product Team operation records the end).
- `mgmt-strategy-governance`: `tools/operations/funding-envelope-accounting.yaml`: `consumes` entry for `mgmt:event/new-venture-authorization/venture-envelope-set` on `record-funding-envelope`, contract `mgmt:catalog/contract/product-portfolio-management-to-accounting-financial-reporting-venture-envelope` (applied); input note and open question updated. `contracts/funding-envelope-accounting.md`: input row, open question 7 and Links now cite the contract (applied).
- `mgmt-strategy-governance`: `contracts/capital-allocation.md`, mgmt5-002 wording (applied in step 1, guarantee 9).
- `bss-financial-advisory`: `contracts/accounting-financial-reporting-to-product-economics-profit-participation-team-books-and-actuals.md`: `carries` widened to "Team and corporate books and actuals, ..." to match the row the cartographer drew; open question 4 updated (applied). The Exposed row was added in step 1.
- `mgmt-team-management` (mgmt5-005, X13): `capabilities/team-purchase-payment.md` (description, exception, open question 1), `contracts/team-purchase-payment.md` (input source, error row, open question 1), `tools/operations/team-purchase-payment.yaml` (when to use, when not, input note, open note, open question; `mgmt:role/management-budget-steward` added as a caller, the role that records Team spending decisions), `specifications/team-purchase-payment.feature` (header comment) (applied). The step-1 note that the contract already said this was wrong; it is now done.

Rows not applied:

- `mgmt-shared-operations` (mgmt5-027): confirm that Payables' payment record carries the vendor and the kind of service. Not applied: no source says the payment record carries the kind of service; `contracts/supplier-payment.md` keeps the condition as open (step 1).

Still needed from the steward (Management):

- `errors.md`: narrow `mgmt.undecided.team-purchase-from-a-team-other-than-a-product-team` to the Technical Team only (the Business Support and Management Teams' own purchases are settled); still cited by `record-team-purchase-for-payment` and the contract, so do not retire. The step-1 error rows (P-12, P-13 retries; narrowed non-payment notice code) stand.
- Main session: `generate_tools.py` for the new caller on `record-team-purchase-for-payment` (access bundle roles).
