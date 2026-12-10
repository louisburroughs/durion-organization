---
id: mgmt:domain-model/review/open-register-2/confirm-apply/apply-2/mgmt-risk-compliance
status: draft
owner: Management Team (Governance)
---

# Apply 2: Risk & Compliance (`mgmt-risk-compliance`)

Step 1 of [`APPLY-2.md`](../APPLY-2.md), for the subdomains Enterprise risk, Compliance and Disputes & claims. Sources: [`BOARD-ANSWERS.md`](../BOARD-ANSWERS.md) (C-06, C-11, C-14, C-19, C-24, C-25), [`ROUND-3-OUTCOME.md`](../ROUND-3-OUTCOME.md) (R3-2, Q-130) and [`ROUND-2-OUTCOME.md`](../ROUND-2-OUTCOME.md) (Q-026, Q-028, Q-030, Q-031, Q-032, Q-041, Q-044, Q-047, Q-062, Q-078, Q-083, Q-097, Q-105, Q-108, Q-135, Q-141). Nothing committed. The checks were not run from this agent (no shell); the main session runs them in Step 3.

**C-19: I agree to the row Procurement to Disputes & claims, "Contract facts for a vendor claim".** Disputes & claims pursues a claim against a supplier (domain map), and the facts of the vendor contract are Procurement's; the row lets `mgmt.undecided.vendor-issue-to-claim-handover` retire. My files now take the contract facts on that row (below).

## Changed

All paths under `ontologies/management/`.

**Compliance**

- `regulatory-filings-and-inspections` (entry, specification header, contract, tool design): Q-047 / R3-2. The input "request for Compliance's part in an offering filing" and `mgmt.undecided.compliance-part-in-offering-filing` removed from `propose-filing` and `approve-filing`; contract states the retirement (an offering filing is declined with `mgmt.declined.filing-kept-in-another-subdomain`); open question 1 marked decided. Gate clearance and inquiry takeover are unchanged.
- `sanctions-and-export-screening` (tool design, contract links): Q-032. Both events (`screening-result`, `match-decision`) now name `counterpart: pt:subdomain/sales-customer-contracts` and `cross_domain_contract: mgmt:catalog/contract/compliance-to-sales-customer-contracts-trade-screening`; open question 1 marked settled.
- **New** cross-domain contract `knowledge-catalog/contracts/compliance-to-sales-customer-contracts-trade-screening.md` (`mgmt:catalog/contract/compliance-to-sales-customer-contracts-trade-screening`, draft): trade-screening referrals in, the result and the match decision back, on the row Compliance to Sales & customer contracts. Written from the retired contract's text, nothing added.
- `compliance-to-product-engineering-trade-compliance-programme-and-screening.md`: `status: retired`, with a note pointing to the new contract (id kept, text kept for the record).
- `compliance-to-product-engineering-trade-compliance-programme-and-classification.md`: now the whole Product engineering row; `carries` narrowed to "Trade-compliance programme"; open question 1 settled; source added.
- `controller-fraud-outside-investigation` (tool design): Q-028 / C-06 item 5. The output "What to preserve" names its receiver, `mgmt:operation/finance-system-configuration/record-preservation-instruction` (Accounting & financial reporting).
- `obligations-register-publication` (tool design, contract): Q-097. `read-published-obligations` gains caller `bss:role/marketing-methods-steward` (owner of `bss:capability/marketing-compliance-guidance`); contract output row "Marketing obligations" to Marketing methods & training; guarantee 8 and open question 1 reworded.

**Enterprise risk**

- `insurance-programme-management` (entry, specification, contract, tool design): C-06 item 4 / Q-031. New command `mgmt:operation/insurance-programme-management/hand-over-condition-required` (permission `mgmt:permission/insurance-programme-management/hand-over-condition-required`; caller `mgmt:role/enterprise-risk-officer`, AI with a person; guarantee 7; errors `mgmt.not-ready.condition-source-missing`, `mgmt.not-ready.insurance-cover-not-recorded`), emitting `mgmt:event/conditions-of-employment-publication/condition-required-by-insurer-or-risk-position` to Talent acquisition on `mgmt:catalog/contract/enterprise-risk-to-talent-acquisition-conditions-required`. Guarantee 7 and the output say each condition travels with its source; the risk position's conditions are passed by Risk assessment and treatment, not here. New scenario "An insurer's condition without its source is not passed on".
- `enterprise-risk-to-talent-acquisition-conditions-required.md` (cross-domain contract Enterprise risk owns): the two source capabilities (insurance programme management for insurers, risk assessment and treatment for the risk position) recorded as decided (Q-031); open question 1 decided.
- `risk-assessment-and-treatment` (entry, contract, tool design): Q-031, Q-030 option A, C-11 item 4. `record-agreed-treatment` gets the output "A condition insurers or the risk position require, with its source" to Talent acquisition (only when an agreed treatment is a condition of employment), guarantee 8, error `mgmt.not-ready.condition-source-missing`, and emits the same event; the owner's agreement after Governance's direction is the team's own consensus once the matter is returned to it; disagreement travels on the widened row Enterprise risk to Governance. Guarantees 8 and 9 and the disagreement error row reworded; open question 3 decided.
- `enterprise-risk-register` (entry, contract, tool design): C-14 / Q-083: the Management Team's own report comes from `mgmt:capability/team-risk-reporting` (Project management) on the row Project management to Enterprise risk; `mgmt.undecided.risk-report-link-not-agreed` removed (R3-2 row 65). Q-026: new input "loss and risk entry" from Accounting & financial reporting when nobody there is implicated, with caller `mgmt:role/financial-controller`. Q-078 / C-25: entry notes that the delivery-risk rows are removed and stage 7 of `pt:journey/production-release` feeds the team's report, with this capability and the Enterprise risk officer leaving that stage. Open question 5 settled.
- `risk-insight-sharing` (entry, specification header, contract, tool design): Q-078 / R3-2 row 79. `mgmt.undecided.risk-insight-link-not-agreed` removed from both operations; "risk insight back" travels on the team-report rows (Management row 317, Product Team row 275).
- `corporate-continuity-planning` (entry, contract, tool design): supplier risk on the row Enterprise risk and Procurement; the Management Team's key-person input through its team report (C-14). `mgmt.undecided.continuity-input-link-not-agreed` **narrowed, not retired** in my files (see Open points 2).

**Disputes & claims**

- `lawsuit-and-claim-intake` (entry, specification, contract, tool design): C-19. New conditional input "The contract facts for a vendor claim" from `mgmt:subdomain/procurement`; `mgmt.undecided.vendor-issue-to-claim-handover` removed; new scenario "A vendor claim arrives with the contract facts from Procurement"; open question 8 decided.
- `supplier-claim-pursuit` (entry, specification header, contract, tool design): C-19. The vendor-record input replaced by the contract facts for a vendor claim on the Procurement row; vendor-issue code removed; open question 3 updated.

Not changed: `emergency-declaration-and-coordination` (Q-141's change is in Brand & corporate communications and the Product Team; my need, that the approved message comes from the capability that consumes `emergency-declared-for-communications`, is met); `continuity-plan-exercising` (its unrowed inputs are unaffected).

## Graph changes needed

Management graph unless stated.

1. **C-14:** `mgmt:capability/team-risk-reporting` (node from `mgmt-team-management`'s notes) `precedes` `mgmt:capability/enterprise-risk-register`, basis "second confirmation cycle, C-14; Q-083".
2. **Q-031 / C-06 item 4:** `mgmt:capability/insurance-programme-management` `relates_to` `mgmt:subdomain/talent-acquisition` and `mgmt:capability/risk-assessment-and-treatment` `relates_to` `mgmt:subdomain/talent-acquisition`, if not already there; both `precedes` the Talent acquisition capability that consumes the condition (`mgmt:capability/conditions-of-employment-publication`), basis Q-031.
3. **C-19:** `mgmt:capability/lawsuit-and-claim-intake` and `mgmt:capability/supplier-claim-pursuit` `relates_to` `mgmt:subdomain/procurement`, if not there; the Procurement capability that sends the contract facts is for `mgmt-shared-operations` to name.
4. **Q-026:** the Accounting & financial reporting fraud-investigation capability `precedes` `mgmt:capability/enterprise-risk-register` on the main branch of `mgmt:journey/suspected-financial-fraud`, if not already drawn (`mgmt-finance-investor-relations` names its capability).
5. **Q-041:** reword the note on `mgmt:capability/certification-and-external-audits` `precedes` `mgmt:capability/control-remediation-follow-up` as ROUND-2-OUTCOME Q-041 gives.
6. **Q-062 (Product Team graph):** remove `pt:capability/team-vendor-exit-planning` `relates_to` `mgmt:subdomain/enterprise-risk`.
7. **C-25 (Product Team graph):** stage 7 of `pt:journey/production-release` no longer lists `mgmt:capability/enterprise-risk-register` or `mgmt:role/enterprise-risk-officer` (agreement given in round 3).
8. **Q-032:** a `Document` node for `mgmt:catalog/contract/compliance-to-sales-customer-contracts-trade-screening`, `documented_by` from `mgmt:capability/sanctions-and-export-screening`; the `Document` node of the retired `...-programme-and-screening` contract marked retired (id kept).

## Error codes needed

Management `errors.md`:

- **Retire** `mgmt.undecided.compliance-part-in-offering-filing` (Q-047 / R3-2), replacement `mgmt.declined.filing-kept-in-another-subdomain`. No Risk & Compliance file cites it now.
- **Retire** `mgmt.undecided.risk-report-link-not-agreed` (R3-2 row 65, once the Q-083 row is drawn). Still cited by `mgmt-shared-operations`'s `supplier-risk-and-exit-planning` (see Other domains' files).
- **Retire** `mgmt.undecided.risk-insight-link-not-agreed` (R3-2 row 79, Q-078). No file of mine cites it.
- **Retire** `mgmt.undecided.vendor-issue-to-claim-handover` (C-19). Still cited outside my domain (see Other domains' files).
- `mgmt.undecided.continuity-input-link-not-agreed`: R3-2 row 87 retires it once the Q-083 row is drawn. **I ask the steward to narrow it instead** to the inputs that still have no row (Standards' backup requirements, Workplace technology & support's emergency access, a Product Team's recovery results); see Open points 2.
- **Widen** `mgmt.not-ready.condition-source-missing`: raised also by `insurance-programme-management` (`hand-over-condition-required`) and `risk-assessment-and-treatment` (`record-agreed-treatment`).
- **Keep** `mgmt.undecided.served-papers-handover-not-agreed` (R3-2 row 82, conditional on `mgmt-strategy-governance`).
- `people-risk-aggregation-level` (Q-044, replaced by `fact-identifies-a-person`) is Human Resources' code; no Risk & Compliance file cites it.

## Context-map links implied

Each row in both teams' maps where the two teams differ.

| From | To | Teams | Label | Source |
| --- | --- | --- | --- | --- |
| Procurement | Disputes & claims | Management, Management | Contract facts for a vendor claim | C-19 (agreed by this agent) |
| Project management | Enterprise risk | Management, Management | The Management Team's own approved risk report; risk insight back | C-14, Q-083 (W-06) |
| Accounting & financial reporting | Enterprise risk | Management, Management | The loss and the risk entry from a fraud investigation where nobody in Accounting & financial reporting is implicated | Q-026 |
| Compliance | Sales & customer contracts | Management, Product Team | Trade-screening referrals; the result back | Q-032 (W-04) |
| Compliance | Product engineering | Management, Product Team | Narrow the existing row to "Trade-compliance programme" | Q-032 (W-04) |
| Compliance | Marketing methods & training | Management, Business Support | Published obligations for marketing | Q-097 |
| Enterprise risk | Governance | Management, Management | Widen the existing row with a treatment disagreement for direction | C-11 item 4 |
| Product Teams | Enterprise risk | Management (row 290), Product Team (line 237) | Remove "Delivery risk; risk insight back" | Q-078 (W-07) |

## Other domains' files

- `mgmt-shared-operations`: `tools/operations/supplier-risk-and-exit-planning.yaml` and its contract, drop `mgmt.undecided.risk-report-link-not-agreed` (row 126 now carries supplier risk). `corporate-vendor-management` and `shared-vendor-contract-ownership` (tool designs and contracts), drop `mgmt.undecided.vendor-issue-to-claim-handover` where cited and name the output "The contract facts for a vendor claim" to `mgmt:subdomain/disputes-claims` (C-19). `backup-and-recovery-requirements-approval` keeps `continuity-input-link-not-agreed` while it is narrowed.
- `mgmt-finance-investor-relations`: `financial-fraud-investigation` (tool design and contract), drop `mgmt.undecided.vendor-issue-to-claim-handover` if the row covers the fraud case, and name the Q-026 output "loss and risk entry" to `mgmt:subdomain/enterprise-risk`; `finance-system-configuration.yaml` operation `record-preservation-instruction` takes "What to preserve" from `mgmt:operation/controller-fraud-outside-investigation` (Q-028, C-06 item 5).
- `pt-go-to-market`: `ontologies/product-team/tools/operations/customer-screening-referral.yaml`, its `consumes` of `screening-result` and `match-decision` name `cross_domain_contract: mgmt:catalog/contract/compliance-to-sales-customer-contracts-trade-screening` (as its own notes ask).
- `mgmt-team-management`: the new `team-risk-reporting` entry, contract and tool design output its report to `mgmt:subdomain/enterprise-risk`, consumed by `mgmt:operation/enterprise-risk-register/record-risk-report`.
- `mgmt-human-resources`: `conditions-of-employment-publication` consumes the one event from two emitters (`insurance-programme-management`, `risk-assessment-and-treatment`).

## Open points

1. **C-19:** agreed (above).
2. **`continuity-input-link-not-agreed`:** R3-2 says it retires once the Q-083 row is drawn, but three inputs to continuity planning still have no row. Steward to choose: narrow (my recommendation; my files cite it narrowed) or retire and leave those inputs without a code.
3. **Old screening contract:** Q-032 said it "covers the programme only"; the programme already has its own contract, so I marked it `retired` rather than keep two contracts for one row. Management steward to confirm.
4. **One event, two emitters:** `condition-required-by-insurer-or-risk-position` keeps its `conditions-of-employment-publication` id prefix though neither emitter is in that capability; whether the event format allows that is for the Technical Team's method (ids never change).
5. **"Risk insight back"** is named on the team-report rows only; rows Standards to Enterprise risk, Enterprise risk and Procurement, and the new Accounting row do not say it. Whether risk insight goes back on them is open (none of the sources says).
6. **Q-047:** whether stage 6 of the capital-raise journey still uses `regulatory-filings-and-inspections` is a journey question for the steward.
7. `served-papers-handover-not-agreed` stays until `mgmt-strategy-governance` answers.
8. Checks (`validate_tools.py`, `validate_catalog.py`) not run from this agent.
