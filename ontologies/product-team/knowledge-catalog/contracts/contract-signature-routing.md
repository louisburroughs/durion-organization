---
id: pt:catalog/contract/contract-signature-routing
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: pt:capability/contract-signature-routing
graph_nodes: [pt:capability/contract-signature-routing]
sources:
  - pt:catalog/capability/contract-signature-routing
  - pt:catalog/specification/contract-signature-routing
  - pt:catalog/contract/customer-terms-negotiation
  - bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team
  - mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance
  - mgmt:catalog/policy/signing-authority-kept-in-governance
  - mgmt:catalog/contract/above-limit-contract-signature
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 1)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 2)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 10)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-021)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-017)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-026)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-027)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-007)
---

# Contract signature routing: capability contract

Promises the Product Team that each customer contract with agreed terms is sent the one way the delegated signature limit allows: for signature by a Contract support role on Governance's list of delegated signatories when within the limit (the result comes back to Sales & customer contracts), to Governance when above it, with the limit tested by the one check in Business Support's Signature routing; and that the team learns the result. Promises the corporation that routing itself signs nothing, that no contract is signed before the customer's trade-screening result is clear, and that no contract above the limit is signed in the team. It states no law. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The contract for signature | The final contract, carrying the terms agreed with the customer | Sales & customer contracts (the agreed terms); Contract support (Business Support Team; the approved draft, checked by Signature routing and returned, context-map row "contract drafts for deals") | Open: yes where the customer or a named signatory is a person | always |
| The customer's trade-screening result | Clear, pending or blocked, as recorded by Customer screening referral | Sales & customer contracts (Customer screening referral) | yes where the customer is a person | always |
| The result of the one delegated-limit check | Within or above the published limit, as returned by `bss:capability/signature-routing` (conflict 10) | Business Support Team (Signature routing; the limit is published by the service catalog and set by Governance). Open: no value is defined | no | always |
| The measure of the contract against the limit | The contract's total value over the committed term, after discounts, and whether any term lies outside the published standard terms (third open register P-62, pt3-067) | Sales & customer contracts (from the agreed terms and the contract) | no | always |
| The result of the signature | Signed, and by whose signature and under which authority; or returned with reasons | A Contract support role on Governance's list of delegated signatories, for a contract within the limit (conflict 10; `bss:capability/delegated-contract-signing`, which keeps the signature record itself, open register 2 bss2-027); Governance (Management Team; context-map row "limits, contract signature, escalations") | yes: who signed | to end |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The route | Within the limit (delegated authority) or above it (Management Team) | Account executive; Sales & customer contracts (held there) | no |
| The contract passed on for signature within the limit | The contract and that it is within the limit | A Contract support role on Governance's list of delegated signatories (conflict 10); the signed result returns to Sales & customer contracts | Open, as the contract |
| The above-limit signature request | The contract and that it exceeds the team's delegated signature limit | Governance (Management Team), sent by this capability (decision). The row exists in the Product Team context map (the above-limit contract row between Sales & customer contracts and the Management Team, Strategy & governance; open register pt-021, bss-017) | Open, as the contract |
| The result made known to the team | Signed, or returned with reasons | Account executive; for a signed contract, the Customer contract register | yes: who signed |

## Preconditions

1. The customer and the team have agreed the terms the contract carries (`pt:capability/customer-terms-negotiation`; scenarios 1 and 2, first Given).
2. The delegated signature limit is published (`bss:capability/delegated-limits-publication`; set by `mgmt:capability/delegated-limit-setting`) and the one check in `bss:capability/signature-routing` has returned its result. Open: the limit has no value, so this precondition cannot be met today.
3. For recording a result: the contract was routed, and a person with the authority to sign has signed it or the Management Team has returned it ("Routing signs nothing"; "The team learns the result of an above-limit signature request").
4. The customer's trade-screening result is clear (`pt:capability/customer-screening-referral`; "No contract is signed while the trade-screening result is not clear"; steward survey, Go-to-Market 2).

## Guarantees

1. Every customer contract routed is tested against the published delegated signature limit by the one check in Business Support's Signature routing, which this capability calls and does not repeat, and the route follows the limit as a rule: nobody chooses the route case by case (scenarios 1 to 3; rests on the candidate mode; conflict 10).
2. A contract within the limit is signed by a Contract support role on Governance's list of delegated signatories, Sales & customer contracts receives the signed result, and the contract is not sent to the Management Team ("A customer contract within the delegated signature limit is signed by a Contract support signatory and the result goes to Sales").
3. A contract above the limit is sent by this capability to Governance for signature and is not signed in the team ("A customer contract above the delegated signature limit goes to the Management Team"). Sending the request needs no consensus of the team as such; consensus is needed only where the contract already needs it: a price or plan outside what the team agreed, or a commitment of capacity (open register pt-021). Nobody in Business Support signs above the limit (bss-017).
4. Routing signs nothing: a contract is signed only by a person with the authority to sign, and until then neither Durion nor the customer is bound ("Routing signs nothing").
5. The Account executive knows the result of an above-limit request, and a contract returned with reasons is never treated as signed ("The team learns the result of an above-limit signature request").
6. No contract is signed, within or above the limit, while the customer's trade-screening result is pending or missing; a blocked result closes the opportunity and nothing is signed ("No contract is signed while the trade-screening result is not clear").
7. A contract within the limit stays within delegated authority (open register 2 bss2-026; conflict 10): if the listed signer cannot sign, Business Support passes it to another holder of the Contract support signing role on Governance's list; if a listed signer declines on the merits, or no listed holder can sign, it returns to the team with the reason, and the team may revise it and ask again. It is never sent to Governance as above the limit. The signature record (who signed, when, under which entry of `mgmt:capability/signing-authority-register` and which limit) is kept by Contract support in `bss:capability/delegated-contract-signing`; the team receives the signed contract and records it, with the fact that it was signed and under which authority, in `pt:capability/customer-contract-register` (open register 2 bss2-027).
8. A customer contract is measured against the delegated signature limit by its total value over the committed term, after discounts; any contract with terms outside the published standard terms (liability, indemnity, extra credits, termination rights) goes to the higher route whatever its value. A discount counts as price against the team pricing limit, not against the signature limit (third open register P-62 and P-63, pt3-067; policy content set by The Board, 10 December 2026, draft). No scenario yet.

## Error behaviour

`bss.undecided.delegated-limit-values`, `mgmt.declined.contract-within-delegated-limit` and `mgmt.declined.contract-returned-with-reasons` exist; the codes with the prefix `pt` are new with this contract. `pt.undecided.contract-measure-against-signature-limit` is no longer cited: the measure is set (guarantee 8; third open register P-62). `pt.not-ready.screening-not-cleared` and `pt.declined.prospect-blocked-by-screening` are new with the steward-survey decisions and are defined in `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The contract cannot be tested because the delegated signature limit has no value | `bss.undecided.delegated-limit-values` | No route is recorded and nothing is assumed about the limit | Stops and raises the open question |
| Routing is asked for and the customer and the team have not agreed the terms | `pt.not-ready.terms-not-agreed-with-customer` | Nothing is routed | Takes the terms to Customer terms negotiation |
| A contract above the limit is to be signed in the team, or under the delegated authority | `pt.not-permitted.team-signature-above-delegated-limit` | The contract is not signed (guarantee 3) | Passes it to the Management Team |
| A contract within the limit is sent to the Management Team for signature | `mgmt.declined.contract-within-delegated-limit` (Management Team) | Nothing is signed there | Has it signed under the delegation |
| Routing is asked to sign, or a routed contract is to be treated as signed with no person's signature | `pt.not-permitted.routing-signs-nothing` | Nobody is bound (guarantee 4) | Waits for the signature of a person with the authority |
| A contract is to be signed or sent to Governance and the customer's trade-screening result is pending or has not come back | `pt.not-ready.screening-not-cleared` | Nothing is signed or sent (guarantee 6) | Waits for Compliance's result |
| A contract is to be signed and Compliance's result for the customer is blocked | `pt.declined.prospect-blocked-by-screening` | Nothing is signed; the opportunity is closed (guarantee 6) | Closes the opportunity (Opportunity management) |
| A listed signer declines a contract within the limit on the merits, or no listed holder of the Contract support signing role can sign (an unavailable signer is first replaced by another holder on the list) | `bss.declined.within-limit-signature-declined` (Business Support; open register 2 bss2-026) | The contract is not signed and is not recorded as signed; it returns to the team with the reason and is never sent to Governance as above the limit (guarantee 7) | Revises the contract and asks again, through routing |
| The Management Team returns the contract with reasons | `mgmt.declined.contract-returned-with-reasons` (Management Team) | The contract is not signed and is not recorded as signed (guarantee 5). Open: what the team may then do | Open |
| A result is to be recorded for a contract that was not routed, or a route is looked for and none is recorded | `pt.not-found.signature-route-not-found` | Nothing is recorded | Routes the contract first |
| The customer withdraws before signature | `pt.withdrawn.customer-withdrew-before-signature` | Nothing is signed. Open: what else follows | Open |

## Rules enforced

- `bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team`: guarantees 2, 3 and 4.
- `mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance`: precondition 2, guarantee 3 and the not-permitted error for a signature above the limit.
- `mgmt:catalog/policy/signing-authority-kept-in-governance`: guarantee 4 above the limit.
- Guarantee 1 rests on the graph's mode (candidate). No external constraint is enforced: no law on signature is in the RAG.

## Related capabilities

Edges to capabilities of `bss:journey/contract-request-to-signature`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Contract signature routing | requires | Customer terms negotiation (`pt:capability/customer-terms-negotiation`) | Precondition 1 holds only because the terms were agreed there |
| Contract signature routing | requires | Delegated limits publication (`bss:capability/delegated-limits-publication`) | Precondition 2: the limit tested against is the published one |
| Contract signature routing | requires | Signature routing (`bss:capability/signature-routing`) | The one delegated-limit check is made there and called here; this capability has none of its own (conflict 10). Replaces the earlier `precedes` from Signature routing and, before it, `parallel_with` |
| Contract signature routing | requires | Customer screening referral (`pt:capability/customer-screening-referral`) | No contract is signed until the screening result is clear (precondition 4; steward survey, Go-to-Market 2) |
| Contract signature routing | precedes | Above-limit contract signature (`mgmt:capability/above-limit-contract-signature`) | Stage 6 before stage 7. Not `requires` from that side: a contract also reaches it from Contract support |
| Contract signature routing | precedes | Customer contract register (`pt:capability/customer-contract-register`) | Stage 6 before stage 8. Not `requires`: a self-service customer is recorded with no routing |

No edge to Signing authority register (`mgmt:capability/signing-authority-register`), which shares stage 6: no source says this capability reads the list; the Management Team's own signature does (its precondition 3).

## Links

- Capability entry: [`../capabilities/contract-signature-routing.md`](../capabilities/contract-signature-routing.md)
- Specification: [`../specifications/contract-signature-routing.feature`](../specifications/contract-signature-routing.feature)
- Rules: [`../../../business-support/knowledge-catalog/policies/contract-signature-by-delegated-authority-or-the-management-team.md`](../../../business-support/knowledge-catalog/policies/contract-signature-by-delegated-authority-or-the-management-team.md); [`../../../management/knowledge-catalog/policies/contracts-above-delegated-limits-signed-in-governance.md`](../../../management/knowledge-catalog/policies/contracts-above-delegated-limits-signed-in-governance.md); [`../../../management/knowledge-catalog/policies/signing-authority-kept-in-governance.md`](../../../management/knowledge-catalog/policies/signing-authority-kept-in-governance.md)
- Decisions: Product Team domain map, "What the team decides, and what is reserved" (sign external contracts above delegated limits: reserved).
- Cross-domain contracts it relies on: none exists. The row that carries a contract to Governance and the result back ("Consensus decisions & escalation | limits, contract signature, escalations | Two-way"; Management map: "Pricing, spending, outside-buying and signature limits out; contracts above delegated limits and escalated deadlocks in") starts in Consensus decisions & escalation and mixes three flows; none was written here (open question 2).

## Open questions

1. Settled (conflict 10, replacing steward survey Go-to-Market 1 on the check): the one limit check is in Business Support's Signature routing; this capability calls it and sends an above-limit contract to Governance.
2. Settled in part (open register pt-021, bss-017): the above-limit contract row exists in the Product Team context map (between Sales & customer contracts and the Management Team, Strategy & governance), so none is added, and sending the request needs no team consensus as such. Still open: the cross-domain contract for that row is not written; the Management contract's open question 1 asks the same.
3. Settled (conflict 10, The Board, 9 December 2026): the within-limit signer is a Contract support role on Governance's list of delegated signatories; Sales receives the signed result. Whether a signing capability exists is Governance's call. Settled (open register 2 bss2-026, bss2-027): a within-limit contract a listed signer cannot sign passes to another listed holder; one declined on the merits, or that no listed holder can sign, returns to the team with the reason (guarantee 7); the signature record stays with Contract support. Who is on the list is Governance's register and a role question.
4. Settled for the measure (third open register P-62 and P-63, The Board, 10 December 2026; guarantee 8). The Board also set the limit's form (P-31, mgmt3-075, draft): a contract may be signed under delegated authority within the outside-buying limit (one purchase up to 10% of the team's approved yearly budget), for 12 months or less, on standard terms; The Management Team sets the upper dollar cap at the first operating budget (K-18). The Board confirmed on 10 December 2026 (K-17) that P-31's signature limit applies to purchases only; a customer contract follows Sales & customer contracts' own approval, so that form is not the test for a customer contract, and what that approval is stays open here. Until Governance sets and Business Support publishes the limit, every routing still ends in `bss.undecided.delegated-limit-values` (entry, open question 1).
5. No context-map row carries the published limits from the service catalog to Sales & customer contracts; the service-catalog row lands in Purchasing & outside services.
6. The law of signature (entry, open question 5): evidence needed before any rule is written.
