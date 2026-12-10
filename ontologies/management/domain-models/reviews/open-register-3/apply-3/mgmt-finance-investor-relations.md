# Apply 3: Finance & Investor Relations (`mgmt-finance-investor-relations`)

Step 1 of `../APPLY-3.md`, for the Finance & Investor Relations domain only. All changes are `status: draft`. No checks were run (no shell in this run); the expected failures are listed under Error codes needed and Open points.

Paths below are relative to `ontologies/management/`.

## Changed

| Item | Files |
| --- | --- |
| R-13 (Financial controller releases the payment run, provided they hold no payables or scheduling duty) | `knowledge-catalog/capabilities/treasury-controls-administration.md` (Roles; open question 2), `tools/operations/treasury-controls-administration.yaml` (open_note on `issue-payment-run-release`) |
| R-14, R-19, R-03 (Investor relations officer instructs financing counsel for raises and shareholder matters, Treasurer for credit facilities and planned capital; outside financing counsel as a role; CEO signs financing documents) | `knowledge-catalog/capabilities/financing-counsel-instruction.md` (Roles, Exceptions, open question 1, sources), `knowledge-catalog/contracts/financing-counsel-instruction.md` (input row role), `tools/operations/financing-counsel-instruction.yaml` (realization_note, two open_notes), `knowledge-catalog/capabilities/credit-facility-management.md` (open question 7), `knowledge-catalog/capabilities/offering-filings.md` (open question 3), `knowledge-catalog/capabilities/term-sheet-negotiation.md` (open question 2, R-03 collision note) |
| R-27 (Financial controller approves and carries out preservation, unless Accounting may be implicated; then the Records manager) | `tools/operations/finance-system-configuration.yaml` (`record-preservation-instruction`: callers `mgmt:role/financial-controller` and `bss:role/records-manager`, approver in words, open_note), `knowledge-catalog/capabilities/finance-system-configuration.md` (open question 9), `knowledge-catalog/contracts/finance-system-configuration.md` (open question 7), `knowledge-catalog/specifications/finance-system-configuration.feature` (header) |
| mgmt3-044 / R3-W1 | Removed `mgmt.undecided.vendor-issue-to-claim-handover` from `tools/operations/financial-fraud-investigation.yaml` (`hand-over-findings`), `knowledge-catalog/contracts/financial-fraud-investigation.md` (error row, intro, open question 5 settled), `knowledge-catalog/capabilities/financial-fraud-investigation.md` (exception, open question 5 settled) |
| mgmt3-017 (two cross-domain contracts for the fraud findings hand-overs) | New `knowledge-catalog/contracts/accounting-financial-reporting-to-employment-separation-fraud-findings-about-an-employee.md` (event `mgmt:event/financial-fraud-investigation/employee-findings-handed-over`) and `knowledge-catalog/contracts/accounting-financial-reporting-to-enterprise-risk-fraud-loss-and-risk-entry.md` (event `mgmt:event/financial-fraud-investigation/fraud-loss-and-risk-entry-reported`); `events:` block with both emits added to `tools/operations/financial-fraud-investigation.yaml`; Links, open question 1 and sources in the fraud contract |
| mgmt3-028 | `knowledge-catalog/contracts/financial-fraud-investigation.md` Related capabilities: investigation `precedes` Enterprise risk register (branch main); capability entry open question 3 |
| mgmt3-029 | `knowledge-catalog/contracts/team-purchase-payment.md` Related capabilities: conditional `requires` Above-limit purchase decision; open question 2 (R-31, P-31); sources |
| mgmt3-055 (due diligence both ways: a counterparty's request on Durion and our findings on a counterparty, both through Strategy) | `knowledge-catalog/contracts/due-diligence-support.md` (new input and output, precondition 1 widened, precondition 4, guarantees 6 and 7, error rows, open question 1 settled), `knowledge-catalog/specifications/due-diligence-support.feature` (header, 3 scenarios), `tools/operations/due-diligence-support.yaml` (propose and issue operations changed; new operation `hand-over-counterparty-financial-findings`, approval before_effect by the Investor relations officer), `knowledge-catalog/capabilities/due-diligence-support.md` |
| mgmt3-047 (refund or credit above the pricing limit only with a recorded exception) | `knowledge-catalog/contracts/refund-and-credit-issuance.md` (inputs, precondition 5, guarantees 6 and 8, error rows split, open questions 1 and 2, sources), `knowledge-catalog/specifications/refund-and-credit-issuance.feature` (header, 2 scenarios: P-36 pro rata within 30 days; above-limit only with a recorded exception), `tools/operations/refund-and-credit-issuance.yaml` (`issue-credit-or-refund`), capability entry |
| P-33, P-34 (incident after 4 hours; a stopped subscription ends after 90 days with reminders at 30 and 60) | `knowledge-catalog/policies/non-payment-stops-service-in-central-billing.md` (points 5 and 6, draft), `knowledge-catalog/contracts/non-payment-service-stop.md` (precondition 4, guarantees 6 and 8, error row removed, open question 2), `knowledge-catalog/specifications/non-payment-service-stop.feature` (header, 4-hour scenario, new 90-day scenario), `tools/operations/non-payment-service-stop.yaml` (`record-subscription-end`), capability entry |
| P-30, P-35 (first-fee cap is the highest first-period price in the approved offering; 60 days' notice before billing ends at a wind-down) | `knowledge-catalog/contracts/billing-service-configuration.md` (guarantees 10 and 11), `knowledge-catalog/specifications/billing-service-configuration.feature` (1 scenario), `knowledge-catalog/capabilities/billing-service-configuration.md`, `knowledge-catalog/contracts/billing-operations.md` (guarantee 7, open question 3), `knowledge-catalog/capabilities/billing-operations.md`, `knowledge-catalog/specifications/billing-operations.feature` (first-fee scenarios), `tools/operations/billing-operations.yaml` (two open_notes) |
| P-37, P-38 (90-day close window; suspense held 12 months at wind-down) | `knowledge-catalog/contracts/period-close.md`, `knowledge-catalog/capabilities/period-close.md`, `tools/operations/period-close.yaml`; `knowledge-catalog/contracts/central-revenue-collection.md` (guarantee 5, open question 1), capability entry, specification header, tool design open_note |
| P-01, P-20, P-42, P-49, R-23 (profit participation rules) | `knowledge-catalog/policies/profit-participation-rules-set-by-management-applied-by-business-support.md` (points 4 to 7, draft), `knowledge-catalog/capabilities/profit-participation-rule-setting.md` (open questions 3 and 4), `knowledge-catalog/capabilities/capital-allocation.md` (open question 7, exception) |
| R-38 (Account executive supplies chargeback evidence) | `knowledge-catalog/capabilities/payment-dispute-handling.md`, `knowledge-catalog/contracts/payment-dispute-handling.md` (open question 2), `tools/operations/payment-dispute-handling.yaml` (open_note) |
| Competency questions retested | `domain-models/competency-questions.md`: mgmt-budgetadvice-01, mgmt-transaction-01, mgmt-supplierclaim-01 gap (all still partly) |
| E-0 to E-3 escalation path | Checked: no file in this domain sends a team's disagreement to Governance or The Board (every "board" in these files is Durion's corporate board of directors). Nothing changed. |

## Graph changes needed

- Typed edge `mgmt:capability/financial-fraud-investigation` `precedes` `mgmt:capability/enterprise-risk-register` (props: basis Q-026, branch main; mgmt3-028).
- Typed edge `mgmt:capability/team-purchase-payment` `requires` `mgmt:capability/above-limit-purchase-decision`, with `props.condition`: only above the outside-buying limit (mgmt3-029).
- `mgmt:role/investor-relations-officer` `relates_to` `mgmt:capability/financing-counsel-instruction` (instructs for raises and shareholder matters; the Treasurer stays `owned_by`) (R-14).
- New candidate role "Outside financing counsel" (proposed id `mgmt:role/outside-financing-counsel`, external), `relates_to` `mgmt:capability/financing-counsel-instruction` (R-19). Not added: roles are not mine to add.
- `bss:role/records-manager` `relates_to` `mgmt:capability/finance-system-configuration` (R-27).
- `mgmt:role/financial-controller` `relates_to` `mgmt:capability/treasury-controls-administration` as the releaser of the payment run (R-13).
- `pt:role/account-executive` at stage 2 of `mgmt:journey/card-chargeback` (supplies evidence) (R-38).
- `mgmt:capability/due-diligence-support`: description widened to cover a counterparty's due diligence on Durion (mgmt3-055).
- `Document` nodes for the two new cross-domain contracts, if the graph keeps contracts as nodes.

## Error codes needed

- **Add** `mgmt.not-permitted.counterparty-contact-outside-strategy`: a counterparty's request arrives, or an answer or finding would go, other than through Strategy; nothing is taken in or sent; route it through Strategy. Raised by `mgmt:catalog/contract/due-diligence-support`. Until it is added, `validate_catalog.py` and `validate_tools.py` fail on it.
- **Widen** `mgmt.not-ready.due-diligence-release-not-approved` to cover findings on a counterparty as well as answers to one.
- **Widen** `pt.not-ready.above-limit-item-not-decided`: add raised by `mgmt:catalog/contract/refund-and-credit-issuance`.
- **Narrow** `mgmt.undecided.credit-or-refund-above-pricing-limit` to "the pricing limit has no value yet".
- **Retire** `mgmt.undecided.due-diligence-for-transaction-counterparty` (no longer cited here; check other citations).
- **Retire** `mgmt.undecided.stopped-subscription-period-not-set` (P-34; check other citations).
- `mgmt.undecided.vendor-issue-to-claim-handover`: remove this domain from its raised-by list only; it is still cited by Disputes & claims (lawsuit-and-claim-intake, supplier-claim-pursuit), narrowed per mgmt3-044.
- `mgmt.undecided.profit-definitions-not-set` may be narrowed once the policy points 4 to 7 are agreed; not now.

## Context-map links implied

- Management, Strategy ↔ New investor relations (row 167): widen the label to add "a counterparty's due diligence request on Durion; the cleared answer and findings back" (mgmt3-055).
- Revenue collection & billing operations (Management) → Business analytics (Product Team), with the wording in pt3-048 (R3-W6); both teams' maps.
- Accounting & financial reporting → Employment & separation and → Enterprise risk (rows 163 and 169): now have contracts; no row change.

## Other domains' files

- `mgmt-human-resources`: `tools/operations/corrective-outcome-decisions.yaml`, `record-corrective-outcome`: add `consumes` of `mgmt:event/financial-fraud-investigation/employee-findings-handed-over` with contract `mgmt:catalog/contract/accounting-financial-reporting-to-employment-separation-fraud-findings-about-an-employee`, and drop the "not yet written" note (around line 42).
- `mgmt-risk-compliance`: `tools/operations/enterprise-risk-register.yaml`, `record-risk-report`, and `tools/operations/insurance-programme-management.yaml`, `hand-over-claim-notification`: consume `mgmt:event/financial-fraud-investigation/fraud-loss-and-risk-entry-reported` with contract `mgmt:catalog/contract/accounting-financial-reporting-to-enterprise-risk-fraud-loss-and-risk-entry`. `knowledge-catalog/contracts/regulatory-filings-and-inspections.md` lines 98 to 102 (A12 / mgmt3-052): remove the `parallel_with` Offering filings row and reword line 98.
- `mgmt-strategy-governance`: above-limit price and purchase decision files to carry R-31; a contract for the row 167 due diligence request and answer; P-31 values (10% of the yearly budget, The Board's dollar cap) to be written before the narrowed limit codes can retire.
- `pt-customer-experience`: the recorded above-limit exception travels with the decision, on the existing contract.
- `mgmt-shared-operations`: `company-software-administration` files for R-16.

## Collisions with points to confirm

- R-13 collides with F&IR 4 and 9 (who releases the payment run); applied as The Board gave it.
- R-27 collides with Risk & Compliance 10, mgmt2-034 and R-13: the Financial controller both releases payment runs and holds preservation; applied as given.
- R-03 (CEO signs financing documents) against F&IR 2; noted in term-sheet-negotiation.
- R-16 against mgmt-081: the owning function that approves finance and billing access names no role in this domain; no file changed.
- P-30 replaces the earlier optional-cap decision (open points, point 3).
- P-37's 90-day close window against F&IR 7 ("settled to the end date").
- E-2: no collision in this domain's files.

## Open points

- Who judges that "Accounting may be implicated" (R-27).
- No operation yet sends the 30- and 60-day reminders (P-34), the 60-day wind-down notice (P-35), or returns or escheats suspense money after 12 months (P-38).
- Which US state's unclaimed-property law applies is unknown (E-01, parked).
- The Disputes & claims row's contract is still unwritten.
- Row 167 has no contract and no events yet.
- Personal-data flags on the changed operations are unreviewed by Data Management & Security.
- R2-4.17 (outbound disclosure compliance check) Proposal stays parked.
- The new permission `mgmt:permission/due-diligence-support/hand-over-counterparty-financial-findings` needs `python3 scripts/generate_tools.py`, then a description.
- mgmt3-023 (TODO descriptions in `tools/permissions.yaml` and `tools/access-capabilities.yaml`): not done in this run. The TODO rows found belong to other domains (for example the above-limit price and purchase decisions); this domain's rows checked were already described.
- No checks were run.
