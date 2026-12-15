---
id: bss:catalog/capability/contract-negotiation-support
status: accepted
steward: bss:role/contract-counsel
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/contract-negotiation-support]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/management/domain-models/journey-map.md, ontologies/product-team/domain-models/context-map.md, bss:catalog/policy/legal-advice-from-third-party-expert-service, bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team, "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 5)", "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-119)"]
---

# Contract negotiation support

Supports a team through negotiation of contract terms with customers, partners and vendors.

## Where it sits

Contract support, in the Legal domain of the Business Support Team. (A subdomain says where the responsibility lives; it does not act.)

## Roles

- Accountable: Contract counsel (`bss:role/contract-counsel`).
- Contributing: Vendor relationship advisor (`bss:role/vendor-relationship-advisor`), "Vendor relationship context during negotiation".
- The team leads: the graph gives the Product Team's Sales & customer contracts "leadership of the customer relationship during negotiation" and its Purchasing & outside services "leadership of the vendor relationship during negotiation".
- In `mgmt:journey/product-sale-or-spin-off`, stage 3, the Chief executive officer (`mgmt:role/chief-executive-officer`) appears beside the Contract counsel; the Management entry for the sale gives the CEO "leadership of negotiations".

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **AI-assisted**, **third-party**. "Positions on terms are legal judgement from the outside service; a role holder works closely with it and the team throughout." The provider follows the decision that legal advice is given by a third-party expert service ([policy](../policies/legal-advice-from-third-party-expert-service.md)); here the Business Support role "works with the result" and does not approve it as a separate step.

## Starts when

A team that is negotiating contract terms with a customer, partner or vendor asks for support (`bss:journey/contract-request-to-signature`, stage 5, "Negotiation of terms with the counterparty").

In `mgmt:journey/product-sale-or-spin-off`, stage 3, "Negotiation and transaction contracts": the terms of the sale or spin-off are being negotiated. Whether this capability covers that negotiation is open (open question 1).

## Ends when

Not recorded as such. Drafting and negotiation alternate (decided 7 December 2026, Legal 5): negotiation starts from a first draft, and once terms are agreed the team brings them back to contract drafting for the final draft, which then goes to the check in Signature routing (against the delegated signature limit for a purchase only; K-17, C-01, C-02). What ends the support when no agreement is reached is open (open question 4).

## Exceptions

Settled by a recorded source:

- **The team leads the relationship and decides.** Support gives positions on terms; it does not accept or refuse a term for the team, and it does not hold the customer or vendor relationship (graph; context map, design principles: Product Teams are customers, the interface is never an approval gate).
- **Agreed terms bind nobody until the contract is signed,** under delegated authority within the limits or by the Management Team above them ([policy](../policies/contract-signature-by-delegated-authority-or-the-management-team.md)).
- **A legal constraint comes with an explanation and a way forward.** "If a path is blocked, help find a viable path forward. Do not simply say no." (Business Support domain map, stance from the operating model; context map, design principle 2.)
- **The positions are the outside service's judgement** ([policy](../policies/legal-advice-from-third-party-expert-service.md)).

Not settled; each is an open question:

- The negotiation is of a sale or spin-off.

Settled by the open register (bss-119, confirmed 9 December 2026): Contract support does not support the negotiation of financing documents; financing counsel, instructed by the named Finance & Investor Relations subdomain, handles them, and Legal advises on request and does not instruct. `bss.undecided.transaction-contract-support-scope` is retired for this capability; the sale and spin-off half stays an open question with no code.
- The outside service cannot deliver a position in time for the negotiation.
- The counterparty withdraws, or no agreement is reached.
- The team acts against a position it was given.
- Whether the Contract counsel or the outside service may speak to the counterparty directly.

## Rules it depends on

- [Legal advice comes from a third-party expert service](../policies/legal-advice-from-third-party-expert-service.md) (Business Support Team, draft).
- [Contract support prepares; signature is under delegated authority or by the Management Team](../policies/contract-signature-by-delegated-authority-or-the-management-team.md) (Business Support Team, draft).
- "Enable, don't gate" (context map, design principles). Recorded, but no catalog entry states it as a rule.

## Used by

- `mgmt:journey/product-sale-or-spin-off`, stage 3, "Negotiation and transaction contracts"
- Business Support: `bss:journey/contract-request-to-signature` (stage 5), `bss:journey/contract-renewal-renegotiation-termination` (4), `bss:journey/contract-template-upkeep` (1), `bss:journey/vendor-renewal-or-exit-advice` (5)
- Management: `mgmt:journey/corporate-vendor-lifecycle` (3), `mgmt:journey/vendor-renewal` (4), `mgmt:journey/shared-vendor-contracting` (3), `mgmt:journey/strategic-partnership-planning` (3)
- Product Team: `pt:journey/lead-to-signed-contract` (3), `pt:journey/contract-amendment` (2), `pt:journey/outside-service-contracting` (3), `pt:journey/team-vendor-review-and-renewal` (4)
- Technical Team: `tech:journey/research-partnership` (3)

## Specification

[`../specifications/contract-negotiation-support.feature`](../specifications/contract-negotiation-support.feature)

## Contract

[`../contracts/contract-negotiation-support.md`](../contracts/contract-negotiation-support.md) (draft)

## Evidence

The RAG holds no source on contract law or on who may negotiate for a party, in the US (the states involved are not listed) or in Canada. This entry states no law.

## Open questions

1. **Does negotiation support cover the negotiation of a product's sale or spin-off?** The description names "customers, partners and vendors"; a buyer is none of them, and no context map names a buyer as an external party.
2. No context-map row names negotiation support. The one row between Contract support and a Product Team's deal is "contract drafts for deals" (Sales & customer contracts, two-way); none exists with Purchasing & outside services, the Technical Team, or the Management Team's Product portfolio management, Governance or Procurement for negotiation.
3. *Closed by Legal 5:* drafting and negotiation alternate, a first draft before negotiation and the final draft after it.
4. What ends the support: agreed terms, a decision of the team to stop, or the counterparty's withdrawal; and what is handed over at the end.
5. Whether the Contract counsel or the outside service may deal with the counterparty directly, or only through the team. External parties connect through an anti-corruption layer; none is recorded for a counterparty in Contract support.
6. Whether positions given during a negotiation are kept, where and for how long.
7. A negotiation may involve personal data (a counterparty who is a person, named signatories). Which subdomain holds it, and what may go to the outside service, is not recorded.
8. What happens when the outside service cannot deliver a position in time; no time limit is recorded.
9. A sale or spin-off is negotiated in confidence (graph, mode reason of the Management capability). Who in Business Support may know of it is not recorded; the disclosure policy sits in Governance.
