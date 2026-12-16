---
id: pt:catalog/contract/product-retirement-execution
status: accepted
steward: pt:role/retirement-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/product-retirement-execution
graph_nodes: [pt:capability/product-retirement-execution]
sources:
  - pt:catalog/capability/product-retirement-execution
  - pt:catalog/specification/product-retirement-execution
  - pt:catalog/policy/team-keeps-its-customer-contract-register
  - mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team
  - mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance
  - mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team
  - mgmt:catalog/invariant/only-management-ends-employment
  - mgmt:catalog/contract/product-succession-and-retirement
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - bss:catalog/contract/contract-ending-and-transfer-support
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 10)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 12)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 13)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 9)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 8)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 12)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (16)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-042, pt4-043, pt4-045, pt4-059)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-038; R-43, pt3-083; P-35; P-36; P-53, pt3-058)
  - ontologies/management/domain-models/reviews/open-register-3/CONFIRMATIONS-3.md (K-19)
  - pt:rag/research-note-retention-and-disposal-of-product-and-customer-records
---

# Product retirement execution: capability contract

Promises the Management Team that a retirement it has decided is carried out by the product's team (customers given notice, their data returned or deleted, contracts ended, the product switched off) and that nothing of the kind happens without its decision. It promises customers and Records management & retention that no data a legal hold or the retention schedule keeps is deleted, and it promises the other domains that it signs nothing above the delegated limit, assigns no intellectual property and ends nobody's employment. It sits in **Product succession & continuity** (Product Team, Product Evolution domain). It states no law. The grouping of inputs and outputs, and the name "retirement plan", are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The Management Team's decision to retire the product | Which product is to be retired | Product portfolio management, Management Team (`mgmt:catalog/contract/product-succession-and-retirement`, output "The succession decision"). The context-map row that carries succession decisions ends in New product & ontology proposals (open question 1) | no | always |
| The customer contracts to be ended | Which signed customer contracts the product has, and what each promises | Sales & customer contracts (Customer contract register; graph edge). No context-map row carries it (open question 1) | *Proposed:* Open: a register entry may name a person at the customer | always |
| The prepared notices and terminations | The documents prepared for each affected contract, approved by the Contract counsel and signed where a signature is needed | Contract support, Business Support Team (`bss:catalog/contract/contract-ending-and-transfer-support`); signature by delegated authority or the Management Team. No context-map row carries them here (open question 1) | *Proposed:* Open | always, before a contract is ended (Product Evolution 12); not before any other step |
| The data rules | The approved rules on what customer data is returned, kept or deleted, and whether a legal hold covers any of it | Records management & retention, Business Support Team (graph edge). The context-map row that carries the data rules ends in Customer success & accounts (open question 1) | no | approved, before any data is returned or deleted (Product Evolution 12); not before any other step |
| That the harvest is done | That the product's innovations and reusable knowledge have been gathered and handed to the Technical Team, or that there is nothing to harvest | Local innovation (same domain; Innovation capture and Innovation sharing) | no | before records are disposed of or the switch-off is ordered (Product Evolution 10) |
| That a step has been done where it sits | That customers were off-boarded, data returned or deleted, subscriptions ended, vendor arrangements ended, the product switched off | Customer success & accounts; DevOps; Pricing & subscriptions; Team purchasing coordinator; Site reliability engineer (graph edges and contributing roles). The steps are planned and recorded here and carried out there (Legal 12; open question 2) | no | to record the retirement as complete |
| The closure's disposal confirmation | For each customer environment closed: that deletion from production is done, and the date its backups expire. This is the record of disposal this capability cites; P-53's disposal method itself is stated once, as a guarantee, in Backup and restore operation (fourth open register pt4-059, option A) | Customer environment closure, DevOps (same team) | no | to record a customer's data as deleted, and to record the retirement as complete |
| The Retirement coordinator's confirmation | That the accountable role reports that the team's steps are done; *Proposed:* that it confirms the plan or a notice | Retirement coordinator | no | for the team's report that its steps are done; *Proposed:* for a notice to be given |
| Product portfolio management's confirmation that the retirement is complete | That the retirement is complete, data kept under a legal hold or the retention schedule counted as complete; given by `mgmt:operation/product-succession-and-retirement/record-succession-decision` at the close of the product in the portfolio (Legal 12; open register 2, Q-139) | Product portfolio management, Management Team, on the two-way row "Product succession & continuity ⇄ Product portfolio management" (Product Team context map). The Portfolio steward (`mgmt:role/portfolio-steward`) confirms, on the Retirement coordinator's report (third open register R-43, pt3-083) | no | to record the retirement as complete |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The retirement plan | The steps of the retirement, the contracts to be ended and the data to be returned, kept or deleted; held here (Product Evolution 13) | Retirement coordinator; Work coordinator, Project management, who schedules its steps only (`pt:journey/product-retirement`, stage 2; Product Evolution 13) | no |
| Notice of the retirement | *Proposed:* That the product is being retired, to each customer. Content and timing are Open (open question 3) | Customers, through the account relationship in Customer success & accounts (graph edge) | yes; the customer's contact; held in Customer success & accounts |
| An off-boarding case per customer | That a customer is to be off-boarded because the product is retired; one case per customer, each environment closure then called for and approved per customer (Customer Experience 9) | Customer off-boarding, Customer success & accounts. No context-map row inside the team carries it (open question 1) | *Proposed:* Open: the case names the customer, which may name a person |
| The final invoices of the ended vendors | That a team vendor has been ended at the product's end, with its final invoice (Finance & Investor Relations 8) | Payables, Management Team. No context-map row carries it (open question 1) | no |
| The paying company cards | The company cards that paid the ended vendors, each with the vendors it pays (Finance & Investor Relations 8) | Company card administration, Payables, Management Team. No context-map row carries it (open question 1) | *Proposed:* Open: a card may be held by a named person |
| The order to switch off | That the product is to be switched off, given once the harvest is done | Production infrastructure operation, DevOps, which carries the switch-off out (Product Evolution 13). No context-map row inside the team carries it (open question 1) | no |
| That the product is switched off | A fact about the product, reported back from DevOps | Product succession & continuity | no |
| The report that the team's steps are done | The Retirement coordinator's report that the last step of the plan is recorded, sent as the event `pt:event/product-retirement-execution/retirement-steps-done` (third open register pt3-038, option B: the report alone, with no separate team consensus) | Product portfolio management, Management Team (`mgmt:operation/product-succession-and-retirement/record-succession-decision` consumes it), on the two-way row "Product succession & continuity ⇄ Product portfolio management". No cross-domain contract is written yet (open question 1) | no |
| That the retirement is complete | A fact about the product, recorded once Product portfolio management has confirmed it (precondition 4) | Product succession & continuity. It is no longer sent to the Portfolio steward: the Portfolio steward confirms completion before it is recorded (open register 2, Q-139) | no |

## Preconditions

1. The Management Team has decided to retire the product (specification, all four scenarios; capability entry, Starts when).
2. To give notice or end a contract: *Proposed:* the customer contracts to be ended are listed in the customer contract register, and an accountable person gives the notice or ends the contract; to end a contract, its notice has also been prepared, approved and signed where a signature is needed (scenarios "A retirement the Management Team has decided is carried out" and "A contract is not ended without its signed notice"; Product Evolution 12).
3. To return or delete customer data: the data rules are approved, and no legal hold or retention rule keeps the data that is to be deleted (scenarios "A retirement the Management Team has decided is carried out", "Data waits for approved data rules and nothing else waits for them" and "Customer data under a legal hold is not deleted"; Product Evolution 12).
4. To record the retirement as complete: customers have been given notice, their data has been returned or deleted under the data rules (data kept under a legal hold or the retention schedule counts as done), the contracts are ended and the product is switched off, and the Portfolio steward has confirmed in Product portfolio management that the retirement is complete (scenario "A retirement the Management Team has decided is carried out"; Legal 12; open register 2, Q-139). Order: the Retirement coordinator reports that the team's steps are done (the report alone; the team does not agree completion by consensus, third open register pt3-038), the Portfolio steward in Product portfolio management records its confirmation (R-43, pt3-083), then this capability records the retirement as complete.
5. To order the switch-off: the harvest of innovations and reusable knowledge is done (scenario "The harvest comes before records are disposed of and the product is switched off"; Product Evolution 10).

## Guarantees

1. Nothing is carried out unless precondition 1 holds; the retirement remains a decision of the Management Team (scenario "Nothing is carried out without the Management Team's decision").
2. *Proposed.* Customers are given notice and contracts are ended by an accountable person; no AI agent gives notice or ends a contract by itself (scenario "A retirement the Management Team has decided is carried out"; rests on the capability's candidate mode).
3. Customer data is returned or deleted only under the data rules; data a legal hold covers is kept, and the retirement is not recorded as complete on the ground that it was deleted (scenario "Customer data under a legal hold is not deleted"). A customer's data is recorded as deleted only on Customer environment closure's disposal confirmation (production deletion done, backup expiry date); this capability states no disposal method of its own (fourth open register pt4-059; scenario "A deletion is recorded on the closure's disposal confirmation").
4. The retirement is recorded as complete only when precondition 4 holds (scenarios "A retirement the Management Team has decided is carried out" and "Completion is recorded only after Product portfolio management confirms it").
5. It signs nothing above the delegated limit, assigns no intellectual property, moves no member and ends nobody's employment (scenario "The retirement signs nothing above the delegated limit and ends nobody's employment").
6. It decides no retirement, sale, spin-off or transfer, and hands the product to nobody (capability entry, Exceptions; scenario "The retirement decides no sale, spin-off or transfer").
7. Only ending a contract waits for the signed notice, and only returning or deleting data waits for the approved data rules; the other steps go ahead without waiting for either (scenarios "A contract is not ended without its signed notice" and "Data waits for approved data rules and nothing else waits for them"; Product Evolution 12).
8. The retirement plan is held here and the switch-off is ordered here; Production infrastructure operation carries the switch-off out and Work planning schedules steps only (scenario "The retirement plan is held here and Work planning only schedules it"; Product Evolution 13).
9. No switch-off is ordered, and no record disposal is asked for, before the harvest is done (precondition 5; Product Evolution 10).
10. Each customer is off-boarded through one case per customer opened in Customer success & accounts, and each customer's environment closure is called for and approved per customer (scenario "One off-boarding case is opened per customer"; Customer Experience 9).
11. The team's vendors are ended here at the product's end; their final invoices go to Payables and the paying company cards to Company card administration, each card with the vendors it pays (scenario "Vendors are ended and their final invoices and cards handed to Payables"; Finance & Investor Relations 8).

## Error behaviour

New codes are proposed in the notes for the team's `contracts/errors.md`. No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A retirement is asked for and the Management Team has not decided to retire the product | `pt.not-ready.product-retirement-not-decided` | Nothing is carried out (guarantee 1) | Bring a succession case to the Management Team, or wait for its decision |
| The capability is asked to decide the retirement, a sale, a spin-off or a transfer | `pt.not-permitted.matter-reserved-outside-team` (existing) | Nothing is decided here (guarantee 6) | Take it to Product portfolio management (Management Team) |
| *Proposed.* Notice is to be given or a contract ended and the customer contracts to be ended are not listed | `pt.not-ready.contracts-to-end-not-listed` | No notice is given and no contract is ended (precondition 2) | Have the register brought up to date in Sales & customer contracts, then ask again |
| *Proposed.* Notice is to be given or a contract ended and no accountable person has confirmed it | `pt.not-ready.retirement-notice-not-confirmed` | No notice is given and no contract is ended (guarantee 2) | Have the Retirement coordinator confirm it |
| Customer data is to be returned or deleted and the data rules are not available or not approved | `pt.not-ready.retirement-data-rules-not-available` | No data is returned or deleted; the other steps go ahead (precondition 3; guarantee 7) | Ask Records management & retention (Business Support Team) for the approved data rules |
| A contract is to be ended and its notice has not been prepared, approved and signed | `pt.not-ready.contract-ending-notice-not-signed` | The contract is not ended; the other steps go ahead (precondition 2; guarantee 7) | Have Contract support prepare the notice, the Contract counsel approve it and the signer sign it, then ask again |
| The switch-off is to be ordered, or record disposal asked for, before the harvest is done | `pt.not-ready.retirement-harvest-not-done` | Nothing is switched off and no disposal is asked for (precondition 5; guarantee 9) | Have the harvest done in Local innovation, then ask again |
| Customer data is to be deleted and a legal hold or a retention rule keeps it | `pt.declined.customer-data-under-legal-hold` | The data is kept (guarantee 3) | Wait for the hold to be lifted in Records management & retention or for the retention period to pass |
| The retirement is to be recorded as complete and a part of it is not done, or Product portfolio management has not yet confirmed completion | `pt.not-ready.retirement-steps-not-complete` | The retirement is not recorded as complete (guarantee 4) | Have the remaining step done where it sits, or wait for Product portfolio management's confirmation, then ask again |
| A signature above the delegated limit, an assignment of intellectual property, a member's move or an ending of employment is asked of the retirement | `pt.not-permitted.not-part-of-product-retirement` | None of it is done here (guarantee 5) | Take it to the Management Team (Governance; Employment & separation) or to Membership & hiring, where each sits |
| *Proposed.* A retirement is looked for and none exists for the product | `pt.not-found.product-retirement-not-found` | Nothing is changed | Check whether a retirement was decided |
| *Proposed.* It must be said what a customer notice holds or when it must be given, and no rule says | `pt.undecided.customer-retirement-notice-terms` | Open: no notice is given on an assumed term | Stop and raise the open question (open question 3) |
| *Proposed.* The retirement decision is changed or withdrawn after execution has begun | `pt.undecided.retirement-decision-changed` | Open | Stop and raise the open question (open question 7) |

## Rules enforced

- `mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team`: precondition 1 and guarantees 1 and 6.
- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: precondition 3 and guarantee 3.
- `mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance`, `mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team` and `mgmt:catalog/invariant/only-management-ends-employment`: guarantee 5.
- `pt:catalog/policy/team-keeps-its-customer-contract-register`: precondition 2 (the register is where the contracts to be ended are read).
- Guarantee 2 rests on the graph's candidate mode and its reason; no rule in a catalog states it.

## Related capabilities

Edges in the graphs.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/product-retirement-execution` | requires | `mgmt:capability/product-succession-and-retirement` | Precondition 1 holds only because that capability produced the retirement decision (journey stage 1; its contract, guarantee 4) |
| `pt:capability/product-retirement-execution` | requires | `pt:capability/customer-contract-register` | Precondition 2: the contracts to be ended are read from the register (graph edge "source of the signed contracts to be ended"; journey stage 2) |
| `pt:capability/product-retirement-execution` | requires | `bss:capability/contract-ending-and-transfer-support` | Precondition 2: a contract is ended only on the notice prepared there, approved and signed (Product Evolution 12). Replaces the earlier `precedes` from that capability; now in the graph |
| `pt:capability/product-retirement-execution` | triggers | `pt:capability/production-infrastructure-operation` | The order to switch off is what DevOps carries out (Product Evolution 13); now in the graph |
| `pt:capability/innovation-sharing` | precedes | `pt:capability/production-infrastructure-operation` and `bss:capability/records-disposal` | The harvest comes before switch-off and record disposal (Product Evolution 10); replaces this capability's `precedes` to Innovation sharing; now in the graph |
| `bss:capability/signature-routing` | precedes | `pt:capability/product-retirement-execution` | Stage 5 before stage 6. Mere order |
| `mgmt:capability/above-limit-contract-signature` | precedes | `pt:capability/product-retirement-execution` | Stage 5 before stage 6; guarantee 5 leaves that signature to the Management Team. Mere order |
| `pt:capability/team-vendor-management` | precedes | `pt:capability/product-retirement-execution` | Stage 2 before stage 6; the vendor arrangements to be ended at switch-off are inventoried there. Mere order |
| `pt:capability/product-retirement-execution` | triggers | `pt:capability/customer-off-boarding` | One off-boarding case per customer is opened from the retirement (guarantee 10; Customer Experience 9); now in the graph |
| `mgmt:capability/company-card-administration` | requires | `pt:capability/product-retirement-execution` | At a product's end, the paying cards are handed over to company card administration once the vendors are ended (guarantee 11; Finance & Investor Relations 8; graph edge) |
| `pt:capability/product-retirement-execution` | triggers | `mgmt:capability/product-succession-and-retirement` | The report that the team's steps are done starts the Portfolio steward's confirmation. Edge props agreed (fourth open register pt4-045): `props.condition` "when the team reports that the retirement's steps are done (`pt:event/product-retirement-execution/retirement-steps-done`); Product portfolio management confirms completion (Q-139, pt3-038)" and `props.basis: pt3-038 B, R-43`; the event stays the carrier. Now in the graph |
| `mgmt:capability/refund-and-credit-issuance` | parallel_with | `pt:capability/product-retirement-execution` | Management journey map, same journey, stage 2. Both in stage 2; no source makes one wait for the other |
| `mgmt:capability/team-purchase-payment` | requires | `pt:capability/product-retirement-execution` | Management decisions from the steward survey (Finance & Investor Relations 8). At a product's end, product retirement execution hands the final invoices to Payables |
| `pt:capability/product-retirement-execution` | requires | `bss:capability/subscription-end-data-handling` | Precondition 3; `bss:catalog/contract/subscription-end-data-handling`, guarantee 2. Precondition 3 (the data rules are available before customer data is returned or deleted) holds only because the data rules were supplied |
| `pt:capability/customer-off-boarding` | parallel_with | `pt:capability/product-retirement-execution` | Management journey map; input "That a step has been done where it sits". Both are stage 4; the retirement is recorded complete only when customers have been off-boarded |
| `pt:capability/work-planning` | requires | `pt:capability/product-retirement-execution` | Work planning contract, precondition 2; this contract, Outputs. Planning the retirement starts from the retirement plan, an output of Product retirement execution passed to the Work coordinator (both in stage 2) |

Not reported: an edge with `pt:capability/product-handover`. Both are at stage 6, but as alternatives (a retirement, or a sale, spin-off or transfer), not in parallel.

## Links

- Capability entry: [`../capabilities/product-retirement-execution.md`](../capabilities/product-retirement-execution.md)
- Specification: [`../specifications/product-retirement-execution.feature`](../specifications/product-retirement-execution.feature)
- Rules: [`product-succession-and-retirement-reserved-to-the-management-team`](../../../management/knowledge-catalog/policies/product-succession-and-retirement-reserved-to-the-management-team.md), [`retention-schedule-and-legal-holds-reach-everything`](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md), [`contracts-above-delegated-limits-signed-in-governance`](../../../management/knowledge-catalog/policies/contracts-above-delegated-limits-signed-in-governance.md), [`ip-assignment-reserved-to-the-management-team`](../../../management/knowledge-catalog/policies/ip-assignment-reserved-to-the-management-team.md), [`only-management-ends-employment`](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md), [`../policies/team-keeps-its-customer-contract-register.md`](../policies/team-keeps-its-customer-contract-register.md)
- Decisions: Product Team domain map, Decisions from review, "Who carries out a product retirement (customer notice, data return or deletion, ending contracts, switching off)?", "Which subdomains hold customer off-boarding in each team?" and "How far do legal holds and the retention schedule reach?"
- Cross-domain contracts it relies on: [`product-succession-continuity-to-product-portfolio-management-retirement-completion.md`](product-succession-continuity-to-product-portfolio-management-retirement-completion.md) (the completion report and the confirmation back; third open register pt3-038). No other is written (open question 1). The Management Team's side is `mgmt:catalog/contract/product-succession-and-retirement`; Business Support's is `bss:catalog/contract/contract-ending-and-transfer-support`.

## Open questions

1. No context-map row carries the retirement decision to Product succession & continuity; and no row inside the team links Product succession & continuity with Sales & customer contracts. Since this contract was written, rows were drawn for the signed contract-ending notices, the approved data rules, the off-boarding case per customer (Customer success & accounts), the switch-off order (DevOps) and the completion report with Product portfolio management's confirmation back (Q-139). The completion report travels as `pt:event/product-retirement-execution/retirement-steps-done` (pt3-038), on the cross-domain contract `product-succession-continuity-to-product-portfolio-management-retirement-completion`; the confirmation back has no event id yet (Management's to name, fourth open register pt4-030). *Settled for the end of billing (fourth open register pt4-043 and pt4-042, 11 December 2026):* no row from Product succession & continuity is needed. Each subscription's end travels from Pricing & subscriptions to central billing on the existing row "billing data, including each subscription's end at off-boarding or retirement", and the product's plans are withdrawn on the existing two-way configuration row, widened to "and the withdrawal of a retired product's plans"; the off-boarding row (to Customer success & accounts) and the subscription-change row (to Pricing & subscriptions) together carry each subscription's end. `pt.undecided.retirement-completion-report-not-agreed` is no longer raised here.
2. *Settled (Product Evolution 13; Business Support decisions steward survey, Legal 12; Customer Experience 9):* this capability holds the retirement plan, orders the switch-off, and plans and records the steps, which Customer success & accounts (one off-boarding case per customer), DevOps and Pricing & subscriptions carry out; Work planning schedules steps only. `pt.undecided.retirement-step-ownership` is no longer raised here (open register 2, confirmation 16, 10 December 2026). Legal 12's other part (data kept under a legal hold or the retention schedule counts as complete; Product portfolio management confirms completion) is carried into precondition 4 and the inputs (open register 2, Q-139, second confirmation cycle, 10 December 2026).
3. What a customer notice holds, when and how it is given. *Settled in part (third open register P-35, mgmt3-078, 10 December 2026; draft; needs evidence):* customers get notice 60 days before billing ends when a product is wound down; unused prepayments are refunded pro rata within 30 days after the end date (P-36). The 60 days and the 30 days are minimums: a customer contract or a law that asks for more wins (The Board, K-19, 10 December 2026). These are Management's policy content; what the notice holds and how it is given stay open (`pt.undecided.customer-retirement-notice-terms`). No legal point is stated; US federal and state law (states not listed), Canadian federal and provincial law and the customer contracts would bear on it and no source is in the RAG.
4. What is returned, kept or deleted; the data rules are not in the repository. *Settled in part (third open register P-53, pt3-058, 10 December 2026; draft; needs evidence):* records are disposed of by deletion from production with backups expiring normally (key destruction where allowed); vendors delete and confirm in writing; each disposal leaves a content-free disposal record (class, store, date, method, hold check, role); periods follow the retention schedule. The disposal itself is carried out in Backup and restore operation and Customer environment closure, not here. *Where the method is stated (fourth open register pt4-059, option A, 11 December 2026):* Backup and restore operation states P-53's method once, as a guarantee; Customer environment closure cites it and keeps its own confirmation (production deletion done, backup expiry date), and that confirmation is the record this capability cites (input "The closure's disposal confirmation"). The disposal record names the legal-hold check against Records management's holds (`bss-data-management-security`'s condition). Evidence in part (`pt:rag/research-note-retention-and-disposal-of-product-and-customer-records`): US federal law asks for reasonable disposal measures, such as erasing electronic media so it cannot be read or rebuilt and choosing and monitoring a disposal vendor with care, but only for consumer-report data (16 CFR 682.3, finding 2); Canadian federal privacy law asks for secure destruction or effective anonymisation (PIPEDA Principle 5, finding 4, carried and not read again). Needs evidence: no federal rule was found on backups expiring normally, on a vendor's written confirmation or on a disposal record as proof; state and provincial law is not covered (E-03).
5. *Settled (Legal 12; open register 2, Q-139; third open register pt3-038 and R-43, 10 December 2026):* Product portfolio management confirms completion, and data kept under a legal hold or the retention schedule counts as complete. The Portfolio steward confirms, on the Retirement coordinator's report; the team does not also agree completion by consensus.
6. What happens to the team, its members and its records after the retirement.
7. A retirement decision changed or withdrawn after execution has begun.
8. *Settled (fourth open register pt4-032):* guarantee 6 now has a scenario.
