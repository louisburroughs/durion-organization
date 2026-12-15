---
id: pt:catalog/capability/product-retirement-execution
status: accepted
steward: pt:role/retirement-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/product-retirement-execution]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md (Product Evolution, Product succession & continuity; "What the team decides, and what is reserved"; Decisions from review, product retirement, customer off-boarding, legal holds and the retention schedule)
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/technical/domain-models/journey-map.md
  - mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team
  - mgmt:catalog/contract/product-succession-and-retirement
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - mgmt:rag/organizational-operating-model
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 10)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 12)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 13)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 9)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 8)
---

# Product retirement execution

Carrying out a retirement the Management Team has decided: giving customers notice, returning or deleting their data, ending contracts and switching the product off.

In the journey *Ending and transfer of contracts on product retirement, sale or spin-off* (stage 6, Carrying out of the retirement or transfer) it is where the notices and terminations Business Support has prepared, and that have been signed where a signature is needed, are carried out for a product that is retired. For a product that is sold, spun off or transferred, the same stage uses Product handover instead.

It holds the retirement plan and orders the product's switch-off; Production infrastructure operation, in DevOps, carries the switch-off out, and Work planning only schedules the plan's steps (decisions from the steward survey, Product Evolution 13). The harvest of innovations and reusable knowledge comes before records are disposed of and before the product is switched off (Product Evolution 10).

It opens one off-boarding case per customer in Customer success & accounts, and each customer's environment closure is called for and approved per customer (Customer Experience 9). Ending the team's vendors at the product's end sits here: it hands their final invoices to Payables and the paying company cards to Company card administration (Management Team, Payables), and each card records the vendors it pays (Management Team's decisions from the steward survey, Finance & Investor Relations 8).

## Where it sits

Subdomain **Product succession & continuity**, in the Product Team's **Product Evolution** domain (Product Team domain map, Decisions from review, "Who carries out a product retirement ...?"). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to: Product portfolio management (Management Team; "the retirement decision"), Customer success & accounts ("notice to customers and off-boarding of each customer through the account relationship"), Sales & customer contracts ("source of the signed contracts to be ended"), DevOps ("return or deletion of production data and switch-off of the product"), Pricing & subscriptions ("ending of the product's plans and subscriptions") and Records management & retention (Business Support Team; "source of the data rules for returning or deleting customer data").

No context-map row touches it. The row that carries succession decisions into the Product Team ends in New product & ontology proposals, and the rows that carry the off-boarding process and the data rules from Business Support end in Customer success & accounts. See Open questions, 1.

## Roles

- **Accountable:** Retirement coordinator (`pt:role/retirement-coordinator`).
- **Contributing:** Team purchasing coordinator (`pt:role/team-purchasing-coordinator`; ending of the team's vendor arrangements at switch-off); Site reliability engineer (`pt:role/site-reliability-engineer`; operational support for data return or deletion and switch-off).
- **In the journeys, from other roles:** Portfolio steward (`mgmt:role/portfolio-steward`; the decision and the report of completion); Work coordinator (`pt:role/work-coordinator`; planning); Customer success partner (`pt:role/customer-success-partner`; notice and off-boarding); Delivery engineer (`pt:role/delivery-engineer`; switch-off); Contract counsel (`bss:role/contract-counsel`; the prepared notices and terminations); Records manager (`bss:role/records-manager`; keeping or disposal of records).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**, with a deterministic secondary mode; provider **in-house**. Reason given there: "Customer notice and ending contracts need an accountable person; data return, deletion and switch-off can run as scripted steps."

## Starts when

The Management Team decides to retire the product (trigger of `pt:journey/product-retirement`; `mgmt:journey/product-succession-or-retirement`, stage 4, after the decision at stage 2). In `bss:journey/contract-ending-on-product-retirement-or-sale` it follows the preparation and signature of the notices and terminations (stages 3 to 5).

## Ends when

"Customers are off-boarded, contracts and vendors are ended, records are kept or disposed of by the rules, and the product is switched off" (outcome of `pt:journey/product-retirement`), and completion is reported to the Management Team (stage 9), which closes the product in the portfolio (`mgmt:journey/product-succession-or-retirement`, stage 6). The report travels as `retirement-steps-done` on the two-way row to Product portfolio management (pt3-038; Open questions, 5).

## Exceptions

Settled by a recorded decision or by the sources:

- **No retirement decided by the Management Team.** Nothing is carried out. Product portfolio management decides the retirement; the team carries it out and does not decide it ([policy](../../../management/knowledge-catalog/policies/product-succession-and-retirement-reserved-to-the-management-team.md), points 1 to 3). Abandoning a product without approval is reserved outside the team (Product Team domain map, "What the team decides, and what is reserved").
- **Customer data to be deleted is under a legal hold, or the retention schedule says it is kept.** It is not deleted. Legal holds and the retention schedule reach everything Durion holds, including customer data inside a product; Records management & retention sets the rules and whoever holds the record carries them out ([policy](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md); Product Team domain map, Decisions from review).
- **A termination or other contract document needs a signature above the delegated limit.** It is signed by the Management Team, not here ([policy](../../../management/knowledge-catalog/policies/contracts-above-delegated-limits-signed-in-governance.md)).
- **Employment is to end, a member is to move, or intellectual property is to be assigned with the retirement.** None is done here ([only the Management Team ends employment](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md); [IP assignment is reserved](../../../management/knowledge-catalog/policies/ip-assignment-reserved-to-the-management-team.md)).
- **The product is sold, spun off or transferred, not retired.** Not this capability: Product handover is used (stage 6 of the Business Support journey names both; the graph's description covers a retirement only).
- **Customer notice or the ending of a contract.** An accountable person gives the notice and ends the contract; no AI agent does either by itself (the graph's reason for the mode; candidate).
- **A contract is to be ended and its notice is not prepared, approved and signed.** The contract is not ended. Ending a contract waits for the notice Contract support prepared, approved and signed where a signature is needed (Product Evolution 12).
- **Customer data is to be returned or deleted and the data rules are not approved.** No data is returned or deleted. The other steps of the retirement go ahead without waiting for the signed documents or the approved rules (Product Evolution 12).
- **The product is to be switched off, or records disposed of, before the harvest.** Neither is ordered until the harvest of innovations and reusable knowledge (Innovation capture and Innovation sharing, Local innovation) is done (Product Evolution 10).
- **A step of the retirement is to be done here that sits elsewhere.** This capability plans and records the steps; Customer success & accounts (one off-boarding case per customer), DevOps and Pricing & subscriptions carry them out, and ending the team's vendors is done here (Business Support decisions steward survey, Legal 12; Product Evolution 13; Customer Experience 9; Finance & Investor Relations 8; open register 2, confirmation 16).

Not settled; each is an open question:

- What a customer notice must hold, and its timing beyond the 60-day minimum (P-35; K-19) (gap on stage 3 of `pt:journey/product-retirement`).
- A customer who does not answer, or who disputes the ending of the contract.
- What happens to the team and its members afterwards (gap on stage 9 of `pt:journey/product-retirement`; gap on stage 5 of `mgmt:journey/product-succession-or-retirement`).
- Telling the shared model registry that the governing team is gone (gap on stage 1 of `tech:journey/shared-model-governance-handover`).
- A retirement decision that is changed or withdrawn after execution has begun.

## Rules it depends on

- [The succession, transfer and retirement of a product are reserved to the Management Team](../../../management/knowledge-catalog/policies/product-succession-and-retirement-reserved-to-the-management-team.md) (Management Team, draft): point 2 is the decision that the Product Team carries a retirement out, in Product succession & continuity.
- [The retention schedule and legal holds reach everything](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft).
- [Contracts above delegated limits are signed in Governance](../../../management/knowledge-catalog/policies/contracts-above-delegated-limits-signed-in-governance.md) (Management Team, draft).
- [The team keeps its customer contract register](../policies/team-keeps-its-customer-contract-register.md) (Product Team, draft): the contracts to be ended are read from it.
- [Only the Management Team ends employment](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md) (Management Team, draft).
- [IP assignment is reserved to the Management Team](../../../management/knowledge-catalog/policies/ip-assignment-reserved-to-the-management-team.md) (Management Team, draft).
- The decision that customer off-boarding is carried out in Customer success & accounts, with DevOps closing the customer's environment and Pricing & subscriptions ending the subscription (Product Team domain map, Decisions from review). No catalog entry states it yet.

## Used by

- `bss:journey/contract-ending-on-product-retirement-or-sale`, "Ending and transfer of contracts on product retirement, sale or spin-off", stage 6, Carrying out of the retirement or transfer.
- Other journeys in the graphs, not taken through phase 5 for this capability: `pt:journey/product-retirement` (stages 2, 3, 8 and 9), `mgmt:journey/product-succession-or-retirement` (4), `mgmt:journey/product-financial-wind-down` (2 and 3), `bss:journey/subscription-end-data-disposition` (4), `tech:journey/shared-model-governance-handover` (1).

## Specification

[`../specifications/product-retirement-execution.feature`](../specifications/product-retirement-execution.feature)

## Contract

[`../contracts/product-retirement-execution.md`](../contracts/product-retirement-execution.md) (draft)

## Open questions

1. **No agreed message carries the retirement.** No context-map row carries the retirement decision to Product succession & continuity (the row "proposals ⇄ venture, succession & failure decisions" ends in New product & ontology proposals), the prepared notices and terminations from Contract support, or the data rules from Records management & retention (the row ends in Customer success & accounts). *Settled for the end of billing (fourth open register pt4-042, pt4-043, 11 December 2026):* no row from here is needed; each subscription's end travels from Pricing & subscriptions on the widened billing-data row to central billing, and the retired product's plans are withdrawn on the widened configuration row. (The report of completion now travels as `retirement-steps-done` on the drawn two-way row to Product portfolio management, pt3-038; rows for the signed notices, the data rules, off-boarding and the switch-off have since been drawn.) Inside the team, no row links Product succession & continuity with Sales & customer contracts or Pricing & subscriptions.
2. **Coordinating or doing.** *Settled (Product Evolution 13; Legal 12; open register 2, confirmation 16, 10 December 2026):* this capability holds the retirement plan and orders the switch-off, which Production infrastructure operation in DevOps carries out; Work planning schedules steps only; it plans and records the steps that Customer success & accounts, DevOps and Pricing & subscriptions carry out (Business Support's decision Legal 12, `ontologies/business-support/domain-models/decisions-steward-survey.md`). Legal 12's other part (data kept under a legal hold or the retention schedule counts as complete; Product portfolio management confirms completion) is carried into the contract's precondition 4 (open register 2, Q-139, second confirmation cycle, 10 December 2026).
3. **Customer notice.** What it must hold and by which channel are not defined. *Settled in part (third open register P-35 and P-36, mgmt3-078; draft; needs evidence):* notice 60 days before billing ends at a wind-down; unused prepayments refunded pro rata within 30 days after the end date. These figures are minimums: a customer contract or a law that asks for more wins (The Board, K-19, 10 December 2026). The rest depends on the contracts and on where the customers are. No legal point is stated here: no source in the RAG covers what US federal or state law (states not listed) or Canadian federal or provincial law requires on ending a subscription service or on notice to consumers or business customers.
4. **Return or deletion of customer data.** Which data is returned, kept or deleted comes from the data rules; the rules themselves, the form of a return and the time allowed are not recorded here. *Settled in part (third open register P-53, pt3-058, 10 December 2026; draft; needs evidence):* records are disposed of by deletion from production with backups expiring normally (key destruction where allowed), vendors delete and confirm in writing, and each disposal leaves a content-free disposal record (class, store, date, method, hold check, role); periods follow the schedule. The disposal is carried out in Backup and restore operation and Customer environment closure. *Settled (fourth open register pt4-059, option A):* Backup and restore operation states the method once; this capability records a customer's data as deleted on Customer environment closure's confirmation (production deletion done, backup expiry date). Evidence in part (`pt:rag/research-note-retention-and-disposal-of-product-and-customer-records`): US federal law asks for reasonable disposal measures, such as erasing electronic media so it cannot be read or rebuilt and choosing and monitoring a disposal vendor with care, but only for consumer-report data (16 CFR 682.3, finding 2); Canadian federal privacy law asks for secure destruction or effective anonymisation (PIPEDA Principle 5, finding 4, carried and not read again). Needs evidence: no federal rule was found on backups expiring normally, on a vendor's written confirmation or on a disposal record as proof; no source covers returning data at the end of a service; state (states not listed) and provincial law is not covered (E-03).
5. **What "complete" means and who confirms it.** *Settled in part (Legal 12; open register 2, Q-139):* the team reports that its steps are done, Product portfolio management confirms completion (data kept under a legal hold or the retention schedule counted as complete), and only then is the retirement recorded as complete here. *Settled (third open register, 10 December 2026):* the Portfolio steward (`mgmt:role/portfolio-steward`) confirms, on the Retirement coordinator's report (R-43, pt3-083); the report alone goes, as the event `retirement-steps-done` sent when the last step is recorded, and the team does not also agree completion by consensus (pt3-038). The typed edge `triggers` to `mgmt:capability/product-succession-and-retirement` is agreed (fourth open register pt4-045). The confirmation comes back as `mgmt:event/product-succession-and-retirement/retirement-completion-confirmed`, the id Management named (fourth open register pt4-030; still marked Proposed in its design), and `record-retirement-complete` consumes it (fifth open register pt5-028, 11 December 2026).
6. **The team after retirement.** Where the members go next and what becomes of the team's records, TMLUs, budget and profit participation is not decided (journey gaps; Management policy, open question 3).
7. **A changed or withdrawn decision** after notice has been given is not covered by any source.
8. **Role question, parked:** who holds the Retirement coordinator role, and whether it exists outside a retirement, is a role question for the Management domain map's open questions.
