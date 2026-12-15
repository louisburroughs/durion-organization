---
id: pt:catalog/capability/customer-terms-negotiation
status: accepted
steward: pt:role/account-executive
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/customer-terms-negotiation]
sources:
  - ontologies/product-team/domain-models/domain-map.md (Go-to-Market; Decisions from review, customer credit and non-payment)
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - bss:catalog/contract/contract-negotiation-support
  - bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 2)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 15)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 10)
---

# Customer terms negotiation

Agrees commercial terms with a customer on the plans and prices the team has set. (Graph description; candidate capability, `props.basis: map`.)

## Where it sits

Sales & customer contracts subdomain, Go-to-Market domain, Product Team: "Winning customers and agreeing terms" (domain map). (A subdomain says where the responsibility lives; it does not act.) The plans and prices come from Pricing & subscriptions, in the same domain.

## Roles

- Accountable: Account executive (`pt:role/account-executive`).
- Contributing: Pricing steward (`pt:role/pricing-steward`): "Plans and prices the terms rest on".
- In the journeys, the Contract counsel (`bss:role/contract-counsel`, Business Support Team) supports the negotiation at the team's request.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: agreeing terms binds Durion and depends on trust and accountability; AI prepares positions and checks them against set plans and prices.

## Starts when

A customer or prospect and the team have terms to agree: a sales opportunity has reached negotiation (*Winning a customer*, stage 3), or a renewal, expansion or change of terms is brought to be agreed (*Amending a customer contract for renewal or expansion*, stage 2). In `bss:journey/contract-request-to-signature` it is stage 5, "Negotiation of terms with the counterparty".

## Ends when

The commercial terms are agreed with the customer and recorded as agreed, or the negotiation ends without agreement. Agreed terms then go to signature ([Contract signature routing](contract-signature-routing.md)).

## Exceptions

Settled by a recorded rule or decision:

- Agreed terms bind nobody until the contract is signed, under delegated authority within the limits or by the Management Team above them ([contract signature rule](../../../business-support/knowledge-catalog/policies/contract-signature-by-delegated-authority-or-the-management-team.md)).
- The decision on every term stays with the team; Business Support's position on a term is support, never a decision ([Contract negotiation support contract](../../../business-support/knowledge-catalog/contracts/contract-negotiation-support.md), guarantee 3).
- No customer credit is agreed: customers pay subscription fees by card on file or prepayment, and neither customer credit nor what happens on non-payment is a case-by-case decision (Product Team domain map, Decisions from review, "Who decides customer credit and what happens on non-payment?").
- Negotiation may go on while the prospect's trade-screening match is pending; the result is a condition of signing and of activation, not of agreeing terms. A blocked result closes the opportunity, and the negotiation with it (steward survey, Go-to-Market 2).
- A negotiated expansion is one request with any renewal, and its setup is agreed before the subscription changes; a self-service upgrade within the plan's rules is not negotiated and goes straight to Subscription order handling (Go-to-Market 15).
- Discounts: the team agrees each plan's prices and the discount range a role may grant by consensus; the Account executive grants a discount inside that range; a discount outside it, or any other term outside the set plans and prices, needs the team's consensus; a price beyond the Management Team's pricing limit goes to Governance as a request (steward survey, Legal 10).
- A negotiated discount counts as price against the team pricing limit; a non-price term counts against the delegated signature limit. The Account executive may agree alone only terms within the agreed plans and a discount range the team set by consensus (third open register P-63, pt3-067; policy content set by The Board, 10 December 2026, draft).

Not settled; each is an open question:

- The limits are not yet set by Governance and published by Business Support (The Board gave their form in P-31: a discount up to 20% off the published price; journey gap, *Winning a customer*, stage 3).
- The customer withdraws, or the two sides do not agree.

## Rules it depends on

- [Contract support prepares; a contract is signed under delegated authority within the limits, and by the Management Team above them](../../../business-support/knowledge-catalog/policies/contract-signature-by-delegated-authority-or-the-management-team.md) (Business Support Team, draft).
- Domain map, Pricing & subscriptions: "Setting prices and plans within the Management Team's pricing limits"; context map: "Pricing & subscriptions | Sales & customer contracts | plans & prices | Sales sells the plans and prices the team set". Recorded, but no catalog entry states the pricing limit as a rule yet.
- Product Team domain map, Decisions from review: card on file or prepayment, no customer credit. Recorded; the catalog entry for it belongs with Pricing & subscriptions (Subscription payment terms) and is not written.

## Used by

- `bss:journey/contract-request-to-signature`, stage 5, "Negotiation of terms with the counterparty".
- Product Team journey map: *Winning a customer* (stage 3); *Amending a customer contract for renewal or expansion* (stage 2); the renewal and account-expansion journeys of Customer Experience ("Agreement of renewal terms and contract"; "Agreement of expanded terms").

## Specification

[`../specifications/customer-terms-negotiation.feature`](../specifications/customer-terms-negotiation.feature)

## Contract

[`../contracts/customer-terms-negotiation.md`](../contracts/customer-terms-negotiation.md) (draft)

## Open questions

1. Settled (third open register P-63, The Board, 10 December 2026): a negotiated discount counts as price against the team pricing limit, a non-standard non-price term against the signature limit. Still open: the limits are not yet set and published (domain map, open question 1; form in P-31). Settled (steward survey, Legal 10): what the Account executive may agree without the team's consensus is a discount inside the range the team agreed.
2. The order of negotiation and drafting: the Product Team journey negotiates (stage 3) before the draft (stage 4); the Business Support journey drafts (stage 4) before negotiation (stage 5).
3. Settled (steward survey, Go-to-Market 2): a trade-screening result is not a condition of agreeing terms; it is a condition of signing and of activation, and a blocked result closes the opportunity.
4. Which terms are "commercial" (the team's to agree) and which are legal terms on which Business Support's position is needed; whether the team may agree a term against a position it was given.
5. No context-map row carries a negotiation-support request to Contract support or a position back (the row names "contract drafts for deals" only), and none carries a renewal or expansion from Customer success & accounts to Sales & customer contracts.
6. What law governs the making of a contract with a customer and the terms a subscription contract must or may not carry (US federal and the customers' states, which are not listed; then Canada) is not in the RAG. No rule is stated here.
7. Whether a service level may be promised to one customer beyond what its plan offers (Plan and subscription design defines the service levels each plan offers).
