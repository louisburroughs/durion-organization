---
id: bss:catalog/capability/contract-ending-and-transfer-support
status: accepted
steward: bss:role/contract-counsel
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/contract-ending-and-transfer-support]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/management/domain-models/domain-map.md, ontologies/management/domain-models/journey-map.md, bss:catalog/policy/legal-advice-from-third-party-expert-service, bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team, mgmt:catalog/policy/product-level-and-company-level-moves, mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team, mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team, mgmt:catalog/contract/product-sale-and-spin-off, "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 1)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 9)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 11)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 12)", "ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 12)", "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-037)", "ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-051)"]
---

# Contract ending and transfer support

Prepares the notices, terminations and assignments of customer and vendor contracts for any contract ending a team or the Management Team asks support for, including a product's retirement, sale or spin-off and a single team vendor's exit, for the Product Team or the Management Team to carry out.

The steward survey widened it on 7 December 2026 (Legal 11) from a product's ending to any contract ending a team or the Management Team asks support for; the domain map's Contract support row and the graph description now say so.

## Where it sits

Contract support, in the Legal domain of the Business Support Team. (A subdomain says where the responsibility lives; it does not act.)

## Roles

- Accountable: Contract counsel (`bss:role/contract-counsel`).
- Contributing: IP recorder (`bss:role/ip-recorder`), "IP assignments a sale or spin-off needs"; Delegated contract signatory (`bss:role/delegated-contract-signatory`), "Signature or referral of the notices, terminations and assignments".
- Other teams, from the graph: the Product Team's Product succession & continuity carries out the retirement, "including customer notice and ending contracts"; its Sales & customer contracts holds "the register of signed customer contracts affected" and its Purchasing & outside services "the team's vendor contracts affected"; the decision on the retirement, sale or spin-off sits in the Management Team's Product portfolio management.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **AI-led and human-approved** (secondary: AI-assisted), **third-party**. "The outside service prepares notices and assignments for approval; a sale or spin-off needs a role holder working closely with it." The provider follows the decision that legal advice is given by a third-party expert service ([policy](../policies/legal-advice-from-third-party-expert-service.md)).

## Starts when

"The Management Team decides to retire, sell or spin off a product" (`bss:journey/contract-ending-on-product-retirement-or-sale`, trigger), and the customer and vendor contracts the decision affects have been listed (same journey, stage 2).

Since Legal 11, it also starts when a team or the Management Team asks support for ending any contract, for example a single team vendor's exit (`pt:journey/team-vendor-exit`, stage 4). At that stage, "Return of data and closure of the contract", it is used alongside `pt:capability/vendor-data-recovery` (Product Team DevOps), to which it passes what the vendor contract obliges on data return (open register 2, pt2-051, 10 December 2026); which capability `vendor-data-recovery` takes the place of at that stage is the Product Team's. For a customer non-renewal it is used only where the contract requires a written notice (Legal 9): otherwise the non-renewal is recorded in Sales & customer contracts' register and goes to off-boarding with no document prepared here.

In `mgmt:journey/product-sale-or-spin-off` the capability is used in stage 3, "Negotiation and transaction contracts", before stage 4, "Board approval and signature". Whether the notices and assignments are prepared before the transaction is approved and signed is open (open question 2).

## Ends when

"Every affected contract has a prepared notice, termination or assignment ready for the Product Team or Management Team to carry out" (`bss:journey/contract-ending-on-product-retirement-or-sale`, outcome), each approved by the Contract counsel.

## Exceptions

Settled by a recorded source:

- **Preparing is not carrying out.** The notices are given and the contracts ended or transferred by the Product Team or the Management Team (graph description; `bss:journey/contract-ending-on-product-retirement-or-sale`, stage 6, "Carrying out of the retirement or transfer").
- **Nothing prepared here is signed here.** Terminations and assignments go to signature routing (same journey, stage 5); a contract is signed under delegated authority within the limits or by the Management Team above them ([policy](../policies/contract-signature-by-delegated-authority-or-the-management-team.md)). A sale's terminations and assignments go straight to Management Team signature, not through the limit check (Legal 1).
- **What a vendor contract obliges on data return passes to the capability that recovers the data** (Legal 11). That capability is the Product Team's `pt:capability/vendor-data-recovery`, which stays `part_of` `pt:subdomain/devops`; no Business Support subdomain recovers a vendor's data. The row runs from Contract ending and transfer support (Contract support) to Product Team DevOps and carries what the vendor contract obliges on data return (open register, bss-037, confirmed 9 December 2026; needs agreement from `pt-product-development`, given as a consent in round 2).
- **A retirement is complete with data still kept under a legal hold or the retention schedule** (Legal 12); Product portfolio management confirms completion. Preparing the documents here does not hold a retirement open.
- **A retirement ends a contract only on a signed notice** (Product Evolution 12, Product Team). Product retirement execution ends a contract only on a notice that has been prepared, approved and signed; what is prepared and approved here reaches it only after signature.
- **The decision is not taken here.** Retiring a product is reserved to the Management Team ([Management policy](../../../management/knowledge-catalog/policies/product-succession-and-retirement-reserved-to-the-management-team.md)); selling or spinning one off sits in Product portfolio management ([Management policy](../../../management/knowledge-catalog/policies/product-level-and-company-level-moves.md)).
- **The product's intellectual property does not pass by an assignment of a contract.** The IP assignments a sale or spin-off needs are prepared in Intellectual property support and approved by the Management Team (graph; [Management policy](../../../management/knowledge-catalog/policies/ip-assignment-reserved-to-the-management-team.md)).
- **The analysis of notice, termination and assignment terms is the outside service's judgement** ([policy](../policies/legal-advice-from-third-party-expert-service.md)).

Not settled; each is an open question:

- The list of affected contracts is incomplete, or a contract is found later.
- A contract cannot be assigned, or can be ended only on terms the Management Team has not considered.
- The sale is abandoned after notices or assignments were prepared (the Management contract records `mgmt.withdrawn.product-sale-abandoned` with what follows open).
- The outside service cannot deliver, or the Contract counsel does not accept what it prepared.

## Rules it depends on

- [Legal advice comes from a third-party expert service](../policies/legal-advice-from-third-party-expert-service.md) (Business Support Team, draft).
- [Contract support prepares; signature is under delegated authority or by the Management Team](../policies/contract-signature-by-delegated-authority-or-the-management-team.md) (Business Support Team, draft).
- [Product succession and retirement are reserved to the Management Team](../../../management/knowledge-catalog/policies/product-succession-and-retirement-reserved-to-the-management-team.md) (Management Team, draft).
- [Product-level moves sit in Product portfolio management, company-level ones in Strategy](../../../management/knowledge-catalog/policies/product-level-and-company-level-moves.md) (Management Team, draft).
- [Assigning intellectual property is reserved to the Management Team](../../../management/knowledge-catalog/policies/ip-assignment-reserved-to-the-management-team.md) (Management Team, draft).
- [The retention schedule and legal holds reach everything Durion holds](../policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft): what happens to customer data and records when a contract ends is set in Records management & retention, not here.

## Used by

- `mgmt:journey/product-sale-or-spin-off`, stage 3, "Negotiation and transaction contracts"
- Business Support: `bss:journey/contract-ending-on-product-retirement-or-sale` (stages 3 and 4), `bss:journey/recruiting-partner-exit` (2), `bss:journey/vendor-renewal-or-exit-advice` (5)
- Management: `mgmt:journey/product-succession-or-retirement` (3), `mgmt:journey/corporate-vendor-lifecycle` (5), `mgmt:journey/supplier-exit` (6)
- Product Team: `pt:journey/product-retirement` (3 and 5), `pt:journey/product-transfer` (4), `pt:journey/customer-off-boarding` (1), `pt:journey/contract-closure` (2), `pt:journey/team-vendor-exit` (4)

## Specification

[`../specifications/contract-ending-and-transfer-support.feature`](../specifications/contract-ending-and-transfer-support.feature)

## Contract

[`../contracts/contract-ending-and-transfer-support.md`](../contracts/contract-ending-and-transfer-support.md) (draft)

## Evidence

The RAG holds no source on ending or assigning a contract, on a customer's or vendor's consent to an assignment, or on what happens to contracts when a business is sold, in the US (the states involved are not listed) or in Canada. This entry states no law. The Management RAG's research notes on a collective separation concern employment, not customer or vendor contracts.

## Open questions

1. *Closed by Legal 11:* the capability covers any contract ending a team or the Management Team asks support for, so the seven journeys that use it where no product ends are in scope.
2. In the sale journey, are notices, terminations and assignments prepared during negotiation (stage 3), before the transaction is approved and signed (stage 4)? The Business Support journey starts on the Management Team's decision; how and when that decision is reached is itself open (`mgmt.undecided.product-sale-decision-authority`).
3. No context-map row carries the portfolio decision to Contract support, the list of affected contracts in from the Product Team, or the prepared documents out to the Product Team's Product succession & continuity or to the Management Team. The only rows are "contract drafts for deals" (Sales & customer contracts) and "contracts above delegated limits" (Governance).
4. *Closed by bss5-045 (signature policy, point 10):* a termination or assignment other than a sale's is routed as the contract it ends or transfers was; a settlement goes to the Management Team; a notice on the existing terms is not measured again; a sale's go straight to Management Team signature (Legal 1). Who gives a notice stays open.
5. A buyer, or a spin-off entity, is an external party no context map names; so is a customer or vendor whose consent an assignment may need.
6. Customer contracts and the list of affected contracts may hold personal data (a customer who is a person, named contacts). Which subdomain holds it, and what may go to the outside service, is not recorded.
7. How this capability relates to the customer off-boarding process Contract support develops (`bss:capability/off-boarding-process-development`): a product's retirement ends many subscriptions at once.
8. Whether IP assignment preparation comes before this capability (the sale journey: stage 2, then 3) or beside it (the Business Support journey: one stage).
9. Whether the prepared documents are kept, where and for how long.
10. What happens when the outside service cannot deliver, and whether any time limit applies. Notice periods come from each contract and are not stated here.
