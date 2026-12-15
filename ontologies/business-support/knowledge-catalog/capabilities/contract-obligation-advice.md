---
id: bss:catalog/capability/contract-obligation-advice
status: accepted
steward: bss:role/contract-counsel
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/contract-obligation-advice]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/product-team/domain-models/context-map.md, ontologies/management/knowledge-graph/graph.yaml, ontologies/product-team/knowledge-graph/graph.yaml, bss:catalog/policy/legal-advice-from-third-party-expert-service, bss:catalog/policy/delegated-limits-set-by-the-management-team-published-in-the-service-catalog, bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team, bss:catalog/capability/contract-ending-and-transfer-support, "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 6)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 7)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 8)", "ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (bss5-042)"]
---

# Contract obligation advice

Advises a team on what a signed contract obliges Durion and the other party to do, including notice, service level, credit, refund and liability terms, and, since 7 December 2026 (Legal 8), on a customer contract's renewal.

The capability comes from the domain map (graph, `basis: map`): Contract support is "also advising on what a contract obliges when a team considers a service credit or refund".

## Where it sits

Contract support, in the Legal domain of the Business Support Team. (A subdomain says where the responsibility lives; it does not act.)

## Roles

- Accountable: Contract counsel (`bss:role/contract-counsel`).
- Contributing: Vendor relationship advisor (`bss:role/vendor-relationship-advisor`), "Vendor contract questions routed to contract support".
- Other teams, from the graph: the Product Team's Sales & customer contracts holds "the register of signed customer contracts, which records the service levels promised"; its Customer success & accounts takes the "decision on the service credit or refund within the team pricing limit"; its Purchasing & outside services asks "what a signed vendor contract requires"; the Management Team's Revenue collection & billing operations issues "the credit or refund through central billing"; Pricing, budgeting & expense advisory (Business Support) advises "on the financial effect of the same service credit or refund".

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **AI-led and human-approved**, **third-party**. "Reading what a contract obliges is legal advice from the outside service; a role holder approves it before a team acts." The provider follows the decision that legal advice is given by a third-party expert service ([policy](../policies/legal-advice-from-third-party-expert-service.md)).

## Starts when

"A team asks what a signed customer or vendor contract requires, for example when it considers a service credit or refund" (`bss:journey/contract-obligation-question`, trigger), and the signed contract has been retrieved from the team that holds it (same journey, stage 2).

In `bss:journey/contract-ending-on-product-retirement-or-sale` it is used at stage 3, "Analysis of notice, termination and assignment terms", once the customer and vendor contracts the portfolio decision affects have been listed (stage 2), and only when a team, or Contract support for its own preparation, asks (Legal 6).

It also starts when a Product Team asks for advice on a customer contract's renewal (Legal 8; `bss:journey/contract-renewal-renegotiation-termination`, stage 2). Renewal and exit advice for vendors stays in Vendor management advice.

It also starts when the Technical Team (Automation & agent tooling, or Technology research & experiments) asks what the licence terms offered for an evaluation trial require, with those terms provided; the answer goes back on the same two-way row. A change of terms the team then wants is a separate request, not negotiation support (fifth open register, bss5-042, 11 December 2026; tech4-046; contract, guarantee 10).

## Ends when

"The team has written advice on the contract's obligations and makes its own decision with it" (`bss:journey/contract-obligation-question`, outcome), the advice approved by the Contract counsel before it reaches the team.

## Exceptions

Settled by a recorded source:

- **The advice decides nothing.** A service credit or refund is decided in the Product Team's Customer success & accounts, within the team pricing limit (domain map, Decisions from review, "Which Product Team subdomain decides a service credit or refund for a customer?"; [policy](../policies/delegated-limits-set-by-the-management-team-published-in-the-service-catalog.md), point 3). It is issued in Revenue collection & billing operations through central billing (same decision).
- **The financial effect is advised elsewhere.** Advice on credits and refunds sits "in two places, by question": what the contract obliges here, the financial effect in Pricing, budgeting & expense advisory (domain map, Decisions from review).
- **The reading of the contract is the outside service's judgement**, and it reaches the team only after a Business Support role has approved it ([policy](../policies/legal-advice-from-third-party-expert-service.md); graph mode reason).
- **Advising prepares and ends nothing.** Notices, terminations and assignments are prepared in [contract ending and transfer support](contract-ending-and-transfer-support.md) and carried out by the Product Team or the Management Team; nothing is signed here ([policy](../policies/contract-signature-by-delegated-authority-or-the-management-team.md)).
- **A dispute is not run here.** Disputes and litigation are owned by the Management Team's Disputes & claims; Legal advises and supports the case (domain map, Decisions from review).
- **A question that becomes a dispute passes whole to Disputes & claims** (Legal 7). This capability stops advising on it; Contract support's work continues only as [dispute case support](dispute-case-support.md).
- **Advice is always on request** (Legal 6), from a team or from Contract support for its own preparation, and feeds the capability that asked. It is never a fixed step or a precondition; what the contract obliges binds whether or not advice was asked.
Not settled; each is an open question:

- The signed contract cannot be found, or its history is incomplete.
- The outside service cannot deliver, or the Contract counsel does not accept what it returned.
- The contract is silent or unclear on the point asked.
- A team acts before the advice is approved, or acts against it.

## Rules it depends on

- [Legal advice comes from a third-party expert service](../policies/legal-advice-from-third-party-expert-service.md) (Business Support Team, draft).
- [The Management Team sets the delegated limits; Business Support publishes them in the service catalog](../policies/delegated-limits-set-by-the-management-team-published-in-the-service-catalog.md) (Business Support Team, draft): credits and refunds fall under the team pricing limit.
- [Contract support prepares; signature is under delegated authority or by the Management Team](../policies/contract-signature-by-delegated-authority-or-the-management-team.md) (Business Support Team, draft).
- Context map, design principle 2, "Enable, don't gate": advice, never approval. Not a catalog rule (open question 8).

## Used by

- `bss:journey/contract-ending-on-product-retirement-or-sale`, stage 3, "Analysis of notice, termination and assignment terms"
- Business Support: `bss:journey/contract-obligation-question` (stages 3 and 4), `bss:journey/credit-refund-financial-effect` (2), `bss:journey/contract-renewal-renegotiation-termination` (2), `bss:journey/customer-off-boarding-process-development` (1), `bss:journey/subscription-end-data-disposition` (2), `bss:journey/personal-data-breach-notification` (3), `bss:journey/ip-recording` (2), `bss:journey/vendor-performance-review` (2), `bss:journey/vendor-failure-advice` (3)
- Management: `mgmt:journey/service-credit-or-refund-issuance` (1), `mgmt:journey/customer-data-loss-risk-report` (3), `mgmt:journey/customer-dispute-claim` (2), `mgmt:journey/supplier-or-third-party-claim` (2), `mgmt:journey/vendor-performance-issue` (2)
- Product Team: `pt:journey/service-credit-or-refund` (2), `pt:journey/team-vendor-dispute` (3), `pt:journey/contract-amendment` (2), `pt:journey/price-and-plan-change` (7), `pt:journey/subscription-change` (2), `pt:journey/contract-closure` (1), `pt:journey/customer-dispute-referral` (1)

## Specification

[`../specifications/contract-obligation-advice.feature`](../specifications/contract-obligation-advice.feature)

## Contract

[`../contracts/contract-obligation-advice.md`](../contracts/contract-obligation-advice.md) (draft). The one context-map row for this capability is realized in [`../contracts/contract-support-to-customer-success-accounts-advice-on-what-a-contract-obliges.md`](../contracts/contract-support-to-customer-success-accounts-advice-on-what-a-contract-obliges.md) (draft).

## Evidence

The RAG holds no source on how a contract is read, on notice, termination, assignment, service-credit, refund or liability terms, or on which law governs a customer or vendor contract, in the US (Delaware, federal law or the states involved, which are not listed) or in Canada. This entry states no law.

## Open questions

1. The only context-map row for this advice is to the Product Team's Customer success & accounts, "when a service credit or refund is considered". The description and 22 journeys reach further: vendor contracts (Purchasing & outside services), contract endings on a product's retirement (Product succession & continuity), claims (Disputes & claims), data-loss and breach questions (Data Management & Security), IP recording. No row carries the advice to any of them.
2. No row carries the signed contract, or the list of affected contracts, in from Sales & customer contracts or Purchasing & outside services.
3. In the retirement journey this capability and contract ending and transfer support share stage 3; no source says which does the analysis of notice, termination and assignment terms, or whether one feeds the other.
4. A signed contract and the question about it may hold personal data (a customer who is a person, named contacts). Which subdomain holds it, and what may go to the outside service, is not recorded.
5. What happens when the outside service cannot deliver or the Contract counsel does not accept the result, and whether any time limit applies. Notice periods come from each contract and are not stated here.
6. What the Contract counsel's approval covers: the graph says only that a role holder approves the advice "before a team acts".
7. How the Vendor relationship advisor's routing of vendor contract questions reaches Contract support: no context-map row links Vendor management advice to Contract support (the row for vendor contracts is with Sourcing & purchasing advice).
8. "Advice, never approval" rests on the context map's design principle and no catalog rule; whether a policy for Legal like "Financial advice is advisory" is wanted is not decided.
9. Whether the written advice is kept, where and for how long, and whether it is protected from disclosure when passed on by a role that is not a lawyer (no source in the RAG; US states first, then Canada).
10. *Closed by Legal 7:* the matter passes whole to Disputes & claims, and Contract support continues only as dispute case support. The two Management claim journeys that use this capability at stage 2 are listed for the graph. *Answered by The Board (R-07, bss3-075, third open register):* the Regulatory advisor is named at stage 6 of `mgmt:journey/lawsuit-defence`; the Contract counsel contributes only where the claim concerns a contract.
11. Legal 8 widens this capability to customer renewals, and the graph description and domain map say so. No context-map row carries renewal advice to Sales & customer contracts or Renewal management.
