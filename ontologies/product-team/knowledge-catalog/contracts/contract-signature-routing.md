---
id: pt:catalog/contract/contract-signature-routing
status: accepted
steward: pt:role/account-executive
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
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
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (C-01, P-41)
  - ontologies/management/domain-models/reviews/open-register-4/CHOICES.md (P-41 option A, full text)
---

# Contract signature routing: capability contract

Promises the Product Team that each customer contract with agreed terms, and with the team's own approval on record, is sent the one way its terms allow: for signature by a Contract support role on Governance's list of delegated signatories when it is on the published standard terms (the result comes back to Sales & customer contracts), and to Governance when any term lies outside them, with the route set by the one check in Business Support's Signature routing; and that the team learns the result. No value of a customer contract is tested against any limit: the value-based signature limit covers purchases only (K-17), and for a customer contract Signature routing checks the team's approval and the terms (The Board, C-01, 11 December 2026). Promises the corporation that routing itself signs nothing, that no contract is signed before the customer's trade-screening result is clear, and that no contract with non-standard terms is signed in the team. It states no law. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The contract for signature | The final contract, carrying the terms agreed with the customer | Sales & customer contracts (the agreed terms); Contract support (Business Support Team; the approved draft, checked by Signature routing and returned, context-map row "contract drafts for deals") | *Proposed:* Open: yes where the customer or a named signatory is a person | always |
| The team's own approval of the contract | That the contract was approved inside Sales & customer contracts as P-41 requires: by the Account executive alone on standard terms at published prices or within the agreed discount range, or by the team's consensus for a discount beyond that range within the team pricing limit or a plan exception (fourth open register P-41; `pt:capability/customer-terms-negotiation`) | Sales & customer contracts (Customer terms negotiation); for consensus, the Team decision record | no | always |
| The customer's trade-screening result | Clear, pending or blocked, as recorded by Customer screening referral | Sales & customer contracts (Customer screening referral) | yes where the customer is a person | always |
| The result of the one check | Whether the team's approval is on record, and whether any term lies outside the published standard terms, as returned by `bss:capability/signature-routing` (conflict 10; C-01). No value is tested | Business Support Team (Signature routing) | no | always |
| The result of the signature | Signed, and by whose signature and under which authority; or returned with reasons | A Contract support role on Governance's list of delegated signatories, for a contract on standard terms (conflict 10; `bss:capability/delegated-contract-signing`, which keeps the signature record itself, open register 2 bss2-027); Governance (Management Team; context-map row "limits, contract signature, escalations") | yes: who signed | to end |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The team's own approval, for the one check | That the team's approval required by P-41 is on record, with the contract it approves, passed on as the input Signature routing checks for a customer contract (C-01; `bss:catalog/contract/signature-routing`, guarantee 15). Carried by the draft cross-domain contract [`sales-customer-contracts-to-contract-support-customer-contract-approval`](sales-customer-contracts-to-contract-support-customer-contract-approval.md) on the row "contract drafts for deals" (fifth open register pt5-025) | Business Support Team (Signature routing) | no |
| The route | Delegated authority (standard terms) or the Management Team (a term outside the standard terms) | Account executive; Sales & customer contracts (held there) | no |
| The contract passed on for signature under delegated authority | The contract, that it is on standard terms and that the team's approval is on record | A Contract support role on Governance's list of delegated signatories (conflict 10); the signed result returns to Sales & customer contracts | *Proposed:* Open, as the contract |
| The signature request to the Management Team | The contract and the terms that lie outside the published standard terms | Governance (Management Team), sent by this capability (decision). The row exists in the Product Team context map (the above-limit contract row between Sales & customer contracts and the Management Team, Strategy & governance; open register pt-021, bss-017) | *Proposed:* Open, as the contract |
| The result made known to the team | Signed, or returned with reasons | Account executive; for a signed contract, the Customer contract register | yes: who signed |

## Preconditions

1. The customer and the team have agreed the terms the contract carries (`pt:capability/customer-terms-negotiation`; "A customer contract on standard terms ...", first Given).
2. The team's own approval of the contract is on record as P-41 requires, and the one check in `bss:capability/signature-routing` has returned its result ("A customer contract is not routed while the team's own approval is not on record"; C-01).
3. For recording a result: the contract was routed, and a person with the authority to sign has signed it or the Management Team has returned it ("Routing signs nothing"; "The team learns the result of a signature request to the Management Team").
4. The customer's trade-screening result is clear (`pt:capability/customer-screening-referral`; "No contract is signed while the trade-screening result is not clear"; steward survey, Go-to-Market 2).

## Guarantees

1. Every customer contract routed goes through the one check in Business Support's Signature routing, which this capability calls and does not repeat. The check tests that the team's approval is on record and whether any term lies outside the published standard terms; it tests no value. The route follows the result as a rule: nobody chooses it case by case ("No value is tested for a customer contract"; "The one check is Business Support's Signature routing ..."; conflict 10; C-01).
2. A contract on standard terms, with the team's approval on record, is signed by a Contract support role on Governance's list of delegated signatories; Sales & customer contracts receives the signed result, and the contract is not sent to the Management Team ("A customer contract on standard terms with the team's approval on record is signed by a Contract support signatory ...").
3. A contract with any term outside the published standard terms (liability, indemnity, extra credits, termination rights) is sent by this capability to Governance for signature whatever its value, and is not signed in the team or under delegated authority ("A customer contract with terms outside the standard terms goes to the Management Team whatever its value"; P-62, kept for customer contracts by C-01). Sending the request needs no consensus of the team as such; consensus is needed only where P-41 already asks for it (open register pt-021; P-41). Nobody in Business Support signs it (bss-017).
4. Routing signs nothing: a contract is signed only by a person with the authority to sign, and until then neither Durion nor the customer is bound ("Routing signs nothing").
5. The Account executive knows the result of a request to the Management Team, and a contract returned with reasons is never treated as signed ("The team learns the result of a signature request to the Management Team").
6. No contract is signed, by either route, while the customer's trade-screening result is pending or missing; a blocked result closes the opportunity and nothing is signed ("No contract is signed while the trade-screening result is not clear").
7. A contract on standard terms stays within delegated authority (open register 2 bss2-026; conflict 10): if the listed signer cannot sign, Business Support passes it to another holder of the Contract support signing role on Governance's list; if a listed signer declines on the merits, or no listed holder can sign, it returns to the team with the reason, and the team may revise it and ask again. It is never sent to Governance for that reason. The signature record (who signed, when, under which entry of `mgmt:capability/signing-authority-register`) is kept by Contract support in `bss:capability/delegated-contract-signing`; the team receives the signed contract and records it, with the fact that it was signed and under which authority, in `pt:capability/customer-contract-register` (open register 2 bss2-027).
8. A contract is not routed until the team's own approval is on record: the Account executive's alone for standard terms at published prices or within the discount range the team set by consensus; the team's consensus first for a discount beyond that range but within the team pricing limit, or a plan exception; and, for a price above the team pricing limit, the above-limit route, where the chief executive officer decides (R-31) (fourth open register P-41, option A, The Board, 11 December 2026; draft). A discount counts as price against the team pricing limit (P-63). Signature stays in Signature routing in every case.

## Error behaviour

`mgmt.declined.contract-within-delegated-limit` and `mgmt.declined.contract-returned-with-reasons` exist; the codes with the prefix `pt` are new with this contract or with the steward-survey decisions. Since C-01 (fourth open register, 11 December 2026) no value of a customer contract is tested, so `bss.undecided.delegated-limit-values` is no longer cited here. `pt.not-permitted.non-standard-terms-signed-under-delegation` and `pt.not-ready.customer-contract-approval-not-recorded` are new with the fourth open register and proposed for `errors.md` (notes `open-register-4/apply-4/pt-go-to-market.md`); the first replaces `pt.not-permitted.team-signature-above-delegated-limit` here.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Routing is asked for and the customer and the team have not agreed the terms | `pt.not-ready.terms-not-agreed-with-customer` | Nothing is routed | Takes the terms to Customer terms negotiation |
| Routing is asked for and the approval P-41 requires is not on record (the Account executive's, or the team's consensus where P-41 asks for it) | `pt.not-ready.customer-contract-approval-not-recorded` | Nothing is routed or signed (precondition 2; guarantee 8) | Has the contract approved as P-41 says, then routes it again |
| A contract with a term outside the published standard terms is to be signed in the team, or under delegated authority | `pt.not-permitted.non-standard-terms-signed-under-delegation` | The contract is not signed (guarantee 3) | Passes it to the Management Team |
| A contract on standard terms is sent to the Management Team for signature | `mgmt.declined.contract-within-delegated-limit` (Management Team) | Nothing is signed there | Has it signed under the delegation |
| Routing is asked to sign, or a routed contract is to be treated as signed with no person's signature | `pt.not-permitted.routing-signs-nothing` | Nobody is bound (guarantee 4) | Waits for the signature of a person with the authority |
| A contract is to be signed or sent to Governance and the customer's trade-screening result is pending or has not come back | `pt.not-ready.screening-not-cleared` | Nothing is signed or sent (guarantee 6) | Waits for Compliance's result |
| A contract is to be signed and Compliance's result for the customer is blocked | `pt.declined.prospect-blocked-by-screening` | Nothing is signed; the opportunity is closed (guarantee 6) | Closes the opportunity (Opportunity management) |
| A listed signer declines a contract on standard terms on the merits, or no listed holder of the Contract support signing role can sign (an unavailable signer is first replaced by another holder on the list) | `bss.declined.within-limit-signature-declined` (Business Support; open register 2 bss2-026) | The contract is not signed and is not recorded as signed; it returns to the team with the reason and is never sent to Governance for that reason (guarantee 7) | Revises the contract and asks again, through routing |
| The Management Team returns the contract with reasons | `mgmt.declined.contract-returned-with-reasons` (Management Team) | The contract is not signed and is not recorded as signed (guarantee 5). *Proposed:* Open: what the team may then do | *Proposed:* Open |
| *Proposed.* A result is to be recorded for a contract that was not routed, or a route is looked for and none is recorded | `pt.not-found.signature-route-not-found` | Nothing is recorded | Routes the contract first |
| *Proposed.* The customer withdraws before signature | `pt.withdrawn.customer-withdrew-before-signature` | Nothing is signed. Open: what else follows | Open |

## Rules enforced

- `bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team`: guarantees 2, 3 and 4.
- `mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance`: guarantee 3 and the not-permitted error for non-standard terms. Whether that policy's wording ("above delegated limits") is to be read, for a customer contract, as "with non-standard terms" after C-01 is `mgmt-strategy-governance`'s to say (open question 4).
- `mgmt:catalog/policy/signing-authority-kept-in-governance`: guarantee 4 for the Management Team's signature.
- The Board's answers C-01 and P-41 (fourth open register, draft): precondition 2 and guarantees 1, 3 and 8. Not yet catalog rules.
- Guarantee 1 rests on decided scenarios and conflict 10. No external constraint is enforced: no law on signature is in the RAG.

## Related capabilities

Edges to capabilities of `bss:journey/contract-request-to-signature`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Contract signature routing | requires | Customer terms negotiation (`pt:capability/customer-terms-negotiation`) | Preconditions 1 and 2 hold only because the terms were agreed, and the contract approved, there (P-41) |
| Contract signature routing | requires | Signature routing (`bss:capability/signature-routing`) | The one check is made there and called here; this capability has none of its own (conflict 10; C-01). Replaces the earlier `precedes` from Signature routing and, before it, `parallel_with` |
| Contract signature routing | requires | Customer screening referral (`pt:capability/customer-screening-referral`) | No contract is signed until the screening result is clear (precondition 4; steward survey, Go-to-Market 2) |
| Contract signature routing | precedes | Above-limit contract signature (`mgmt:capability/above-limit-contract-signature`) | Stage 6 before stage 7, for a contract with non-standard terms. Not `requires` from that side: a contract also reaches it from Contract support |
| Contract signature routing | precedes | Customer contract register (`pt:capability/customer-contract-register`) | Stage 6 before stage 8. Not `requires`: a self-service customer is recorded with no routing |

No edge to Delegated limits publication (`bss:capability/delegated-limits-publication`): removed, since no published value is tested for a customer contract (C-01; fifth open register pt5-050, option B, 11 December 2026); the `requires` edge to Signature routing stays. No edge to Signing authority register (`mgmt:capability/signing-authority-register`), which shares stage 6: no source says this capability reads the list; the Management Team's own signature does (its precondition 3).

## Links

- Capability entry: [`../capabilities/contract-signature-routing.md`](../capabilities/contract-signature-routing.md)
- Specification: [`../specifications/contract-signature-routing.feature`](../specifications/contract-signature-routing.feature)
- Rules: [`../../../business-support/knowledge-catalog/policies/contract-signature-by-delegated-authority-or-the-management-team.md`](../../../business-support/knowledge-catalog/policies/contract-signature-by-delegated-authority-or-the-management-team.md); [`../../../management/knowledge-catalog/policies/contracts-above-delegated-limits-signed-in-governance.md`](../../../management/knowledge-catalog/policies/contracts-above-delegated-limits-signed-in-governance.md); [`../../../management/knowledge-catalog/policies/signing-authority-kept-in-governance.md`](../../../management/knowledge-catalog/policies/signing-authority-kept-in-governance.md)
- Decisions: Product Team domain map, "What the team decides, and what is reserved" (sign external contracts above delegated limits: reserved); fourth open register C-01 and P-41 (`ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md`); Product Team steward survey, Go-to-Market 1 and 2; conflict 10; open registers pt-021, bss-017, bss2-026, bss2-027, pt2-007, pt5-050.
- Cross-domain contracts it relies on: [`sales-customer-contracts-to-contract-support-customer-contract-approval`](sales-customer-contracts-to-contract-support-customer-contract-approval.md) (the team's approval, to Signature routing; draft, pt5-025); [`contract-support-to-sales-customer-contracts-signed-contract-within-limit`](../../../business-support/knowledge-catalog/contracts/contract-support-to-sales-customer-contracts-signed-contract-within-limit.md) (the signed result under delegated authority, back to Sales & customer contracts). For the row to Governance, none exists. The row that carries a contract to Governance and the result back ("Consensus decisions & escalation | limits, contract signature, escalations | Two-way"; Management map: "Pricing, spending, outside-buying and signature limits out; contracts above delegated limits and escalated deadlocks in") starts in Consensus decisions & escalation and mixes three flows; none was written here (open question 2).

## Open questions

1. Settled (conflict 10, replacing steward survey Go-to-Market 1 on the check): the one check is in Business Support's Signature routing; this capability calls it and sends a contract with non-standard terms to Governance.
2. Settled in part (open register pt-021, bss-017): the above-limit contract row exists in the Product Team context map (between Sales & customer contracts and the Management Team, Strategy & governance), so none is added, and sending the request needs no team consensus as such. Still open: the cross-domain contract for that row is not written; the Management contract's open question 1 asks the same.
3. Settled (conflict 10, The Board, 9 December 2026): the signer under delegated authority is a Contract support role on Governance's list of delegated signatories; Sales receives the signed result. Whether a signing capability exists is Governance's call. Settled (open register 2 bss2-026, bss2-027): a contract a listed signer cannot sign passes to another listed holder; one declined on the merits, or that no listed holder can sign, returns to the team with the reason (guarantee 7); the signature record stays with Contract support. Who is on the list is Governance's register and a role question.
4. Settled (fifth open register pt5-050, option B): the graph edge to Delegated limits publication is removed. Settled (fourth open register, The Board, 11 December 2026): K-17 limits the value-based signature limit (P-31) to purchases; for a customer contract, Signature routing checks that the team's own approval is on record and applies P-62's rule that non-standard terms go to the Management Team, and it checks no value (C-01). The approval a customer contract needs inside Sales & customer contracts is P-41 (guarantee 8). Still open, for other teams: whether `mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance` and Business Support's signature policy are reworded to say "non-standard terms" for customer contracts (`mgmt-strategy-governance`, `bss-legal`); the names of the two new codes (for the steward).
5. No context-map row carries the published standard terms from Contract support or the service catalog to Sales & customer contracts; the service-catalog row lands in Purchasing & outside services.
6. The law of signature (entry, open question 5): evidence needed before any rule is written.
