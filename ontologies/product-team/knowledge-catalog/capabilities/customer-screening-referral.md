---
id: pt:catalog/capability/customer-screening-referral
status: accepted
steward: pt:role/account-executive
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/customer-screening-referral]
sources:
  - ontologies/product-team/domain-models/domain-map.md (Decisions from review, trade compliance)
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/contract/customer-terms-negotiation
  - bss:catalog/contract/trade-compliance-advice
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 2)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-023)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-066)
---

# Customer screening referral

Passes a prospective customer's details to Compliance for trade screening before the contract is signed or the subscription activated, and acts on the result. (Graph description, reworded under open register pt-066; candidate capability, `props.basis: proposal`.) By decision, the result is a condition of signing and of activation, not of negotiation: terms may be negotiated while a match is pending, a blocked result binds and closes the opportunity, and the result comes back to Sales & customer contracts; a self-service sign-up waits for a clear result before it is billed (steward survey, Go-to-Market 2).

## Where it sits

Sales & customer contracts subdomain, Go-to-Market domain, Product Team. (A subdomain says where the responsibility lives; it does not act.) The trade-compliance programme and the screening itself sit in Compliance (Management Team); advice on trade compliance sits in Regulatory & compliance advisory (Business Support Team). By decision: "**Compliance** owns the programme and the screening; each **Product Team** classifies its own product. Business Support's Legal domain advises" (Product Team domain map, Decisions from review).

## Roles

- Accountable: Account executive (`pt:role/account-executive`).
- Contributing: none recorded in the graph. In the journeys, the Trade compliance officer (`mgmt:role/trade-compliance-officer`, Management Team) screens, and the Regulatory advisor (`bss:role/regulatory-advisor`, Business Support Team) advises at the team's request.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: deterministic, with AI-assisted as a secondary mode. Provider: in-house. Reason (reworded to Go-to-Market 2, open register pt-066): sending prospect details to Compliance and holding signature and activation until the result is clear is rule-driven; acting on an adverse result needs a person. What waits for a clear result is signature, activation and the first billing of a self-service sign-up, not the agreeing of terms (steward survey, Go-to-Market 2).

## Starts when

A prospective customer is known and nothing is yet signed or activated for it: a qualified opportunity (*Winning a customer*, stage 2) or a self-service sign-up (*Self-service sign-up to an active subscription*, stage 2).

## Ends when

The result of the screening has come back from Compliance, is recorded against the prospect in Sales & customer contracts, and has been acted on (Management journey map: "Action on the result by the referring team"). A clear result lets signature and activation go ahead; a blocked result closes the opportunity.

## Exceptions

Settled by a recorded decision:

- The referral screens nobody and decides no result: the screening is Compliance's.
- Business Support's trade advice classifies nothing, screens nobody and approves or refuses no deal ([Trade compliance advice contract](../../../business-support/knowledge-catalog/contracts/trade-compliance-advice.md)).
- Negotiation may go on while a match is pending; the contract is not signed and the subscription is not activated until the result is clear (steward survey, Go-to-Market 2).
- A blocked result binds the team, a legal obligation it accepts as it is: the opportunity is closed (steward survey, Go-to-Market 2).
- A self-service sign-up is screened too, and is not billed until its result is clear (steward survey, Go-to-Market 2).
- When screening blocks a prospect, the prospect is told one fixed message from Sales & customer contracts: Durion cannot go ahead with the sale, with no reason, no screening detail and no result; any question is referred to Compliance; the opportunity is closed (`pt.declined.prospect-blocked-by-screening`). the wording is approved once in Compliance, with advice from Business Support's Legal domain; the Product Team does not set it alone (open register pt-023).

Not settled; each is an open question:

- The wording of that message and what may lawfully be disclosed to a blocked party (needs outside evidence; Compliance and Legal).
- A customer already under contract whose screening result changes.

## Rules it depends on

- Product Team domain map, Decisions from review, "Who owns trade compliance (sanctions screening, export control, product classification)?". Recorded; the rule belongs to Compliance (Management Team) and no catalog entry for it is known to this entry.
- No law on sanctions or export control is stated here. What US federal law and Canadian law require of a seller before it deals with a customer is for Compliance's entry and the RAG (open question 5).

## Used by

- `pt:journey/lead-to-signed-contract` (*Winning a customer*), stage 2, "Trade screening of the prospect".
- Product Team journey map: *Self-service sign-up to an active subscription*, stage 2, "Trade screening of the sign-up".
- Management journey map: the trade screening journey, stages 1 ("Referral of the party") and 4 ("Action on the result by the referring team").
- Business Support journey map: the trade-question journey, stage 1 ("Intake of the trade question").

## Specification

[`../specifications/customer-screening-referral.feature`](../specifications/customer-screening-referral.feature)

## Contract

[`../contracts/customer-screening-referral.md`](../contracts/customer-screening-referral.md) (draft)

## Open questions

1. Settled (steward survey, Go-to-Market 2): a screening result is a condition of signing and of activating a subscription, not of agreeing terms. The graph's description and mode reason are reworded to this (open register pt-066).
2. Settled (steward survey, Go-to-Market 2; open register pt-023): a blocked result binds, the opportunity is closed and the prospect is told one fixed message. Still open: the wording and what may be disclosed (evidence needed).
3. Settled: the referral and the result cross on the context-map row "Sales & customer contracts: Trade-screening referrals; the result back" (two-way, Product Team and Management Team maps; Go-to-Market 2). The Product engineering row stays for the product's classification. No cross-domain contract is written for the referral row yet.
4. Settled in part (steward survey, Go-to-Market 2): self-service sign-ups are screened and are not billed until the result is clear. Whether the screening runs inside the sign-up or billing flow, and whether existing customers are screened again, are not recorded.
5. Which details of a prospect are passed, and what US federal law (and the law of the states involved, which are not listed), then Canadian law, requires. Not in the Product Team's sources; no rule is stated.
6. A prospect's details can name a person. No privacy requirement for sales is published to this subdomain.
