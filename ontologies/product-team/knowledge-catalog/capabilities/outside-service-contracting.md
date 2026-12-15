---
id: pt:catalog/capability/outside-service-contracting
status: accepted
steward: pt:role/team-purchasing-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/outside-service-contracting]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team
  - bss:catalog/policy/procurement-advice-is-advisory
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance
  - bss:catalog/contract/contract-drafting
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 11)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 12)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 13)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 10)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 2)
---

# Outside service contracting

Agreeing terms with outside service providers, with contract support, and routing anything above the delegated limits for signature. In the journey "Contract from request to signature" it is where a Product Team's need for a vendor contract starts: the team asks for the contract and gives the deal facts.

## Where it sits

Subdomain **Purchasing & outside services**, in the Product Team's **Finance** domain (`pt:subdomain/purchasing-outside-services`). The domain map gives the subdomain "Buying for the product and managing the team's own vendors within its limits, with Business Support's sourcing and vendor advice. The Management Team's Payables pays."

The graph relates the capability to three subdomains of other teams:

- **Contract support** (Business Support Team): support for the vendor contracts. No row of the Product Team context map carries a vendor contract between Contract support and Purchasing & outside services (open question 2).
- **Governance** (Management Team): the delegated signature limits, and the handling of contracts above them. Contracts above the limits go to the Management Team, and the decision and signature result come back, on the row "Above-limit purchases for decision and signature" (pt3-031, conflict A11); the limits themselves reach the team through Consensus decisions & escalation (open question 3).
- **Component sourcing: build or buy** (Technical Team): the build-or-buy position for technical components. No context-map row carries it to this subdomain (open question 2).

The outside service provider itself is an external party: the context map connects "Outside service providers" to Purchasing & outside services ("services within limits", two-way), through an anti-corruption layer.

## Roles

All roles are candidates from the graph. None is agreed.

- **Accountable:** Team purchasing coordinator (`pt:role/team-purchasing-coordinator`).
- **Contributing:** Team finance steward (`pt:role/team-finance-steward`): budget effect of contract commitments and renewals.
- **In "Contract from request to signature":** stage 1, Team purchasing coordinator, beside the Service request coordinator (Business Support Team) and, for a customer contract, the Account executive. The journey also names the Team purchasing coordinator at stage 5 (negotiation of terms with the counterparty).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph:

- **Mode:** AI-assisted, with AI-led and human-approved as the secondary mode.
- **Provider:** in-house.
- **Reason given in the graph:** "Negotiating and binding the team to terms needs an accountable person; AI drafts, compares terms and checks the delegated limits."

## Starts when

From the triggers of the journeys that use it (candidates):

- The team decides to engage an outside service provider that needs a contract (`pt:journey/outside-service-contracting`).
- A Product Team asks for a contract for a purchase (`bss:journey/contract-request-to-signature`, trigger and stage 1).
- A vendor contract is renegotiated at renewal, a replacement vendor is contracted, or terms are renegotiated in a dispute (Product Team journey map, "Reviewing and renewing a team vendor", "Exiting or replacing a team vendor", "Resolving a dispute with a team vendor").

## Ends when

- Terms are agreed with the provider and the contract has been passed on for signature: under the delegated authority within the delegated limits, to the Management Team above them (graph description; [`contract-signature-by-delegated-authority-or-the-management-team`](../../../business-support/knowledge-catalog/policies/contract-signature-by-delegated-authority-or-the-management-team.md), points 2 and 3).
- The signature result has come back to this capability: signed, or returned with reasons (steward survey, Finance 12), as it does for customer contracts.
- Or the team or the provider withdraws before signature, and nothing is signed.

Agreeing terms is not signing. The provider becomes a team vendor only once the contract is signed; the signed contract is then recorded, and the provider becomes a team vendor, in [`team-vendor-management`](team-vendor-management.md) (Finance 12).

## Exceptions

- **The provider is a vendor every product depends on.** Procurement publishes which vendors are shared and holds their contracts (context-map row "Contracts with vendors every product depends on", Into the Product Team; [`corporate-buying-sits-in-procurement`](../../../management/knowledge-catalog/policies/corporate-buying-sits-in-procurement.md)). The team reads that list first and considers shared vendors first, but is not bound to them (Finance 13). A shared vendor's contract stays with Procurement.
- **Supplier risk applies to shared vendors, not to the team's own vendor** (decided 9 December 2026, open point 2). The supplier risk condition covers the corporation's own purchases and the vendors every product depends on; Procurement (`mgmt:capability/supplier-risk-and-exit-planning`) produces its result. A team's own vendor contract, within the team's limits, needs no Procurement result. Signature routing checks only that the results that apply to that route are on record, without judging them, and no Product Team subdomain produces or judges a supplier risk result. On request, Procurement Advisory gives the team supplier-risk guidance and a checklist; the team makes and keeps its own result, and nobody outside the team approves it. The risk of a team vendor reaches Enterprise risk through the team's own risk report.
- **The delegated limits have no values.** A contract cannot yet be tested against them (`CLAUDE.md`, Known gaps; open question 1). When they have, the contract is tested by the one check of each limit against the value published in the service catalog, which this capability calls; above a limit the team may plan the contract, and the Management Team decides it (Finance 11).
- **The contract is returned unsigned, with reasons.** The provider is not a team vendor; the team may change the terms and pass the contract on again, or withdraw (Finance 12).
- **Contract support's view differs from the team's.** Drafting and negotiation support decide nothing about the deal: whether to enter it, with whom and on what commercial terms stays with the team (`bss:catalog/contract/contract-drafting`, guarantee 6; [`procurement-advice-is-advisory`](../../../business-support/knowledge-catalog/policies/procurement-advice-is-advisory.md)).
- **The contract's commitments do not fit the budget.** "Purchases stay within the team budget" (context-map row Team budget & P&L to Purchasing & outside services, "spend within budget"). What follows when a commitment does not fit is not recorded for a contract (open question 6).

## Rules it depends on

- [Contract support prepares; a contract is signed under delegated authority within the limits, and by the Management Team above them](../../../business-support/knowledge-catalog/policies/contract-signature-by-delegated-authority-or-the-management-team.md) (`bss`, policy).
- [Contracts above delegated limits are signed in Governance](../../../management/knowledge-catalog/policies/contracts-above-delegated-limits-signed-in-governance.md) (`mgmt`, policy).
- [Buying for the corporation sits in Procurement](../../../management/knowledge-catalog/policies/corporate-buying-sits-in-procurement.md) (`mgmt`, policy), point 2: Product Teams place their own orders and manage their own vendors within their limits, with Business Support's advice.
- [Procurement advice is advisory: the team buys](../../../business-support/knowledge-catalog/policies/procurement-advice-is-advisory.md) (`bss`, policy).

Recorded statements with no catalog rule entry, not turned into rules here:

- "Sign external contracts above delegated limits" is reserved outside the Product Team (domain map, "What the team decides, and what is reserved").
- "Who places a team's orders and manages its vendors? The Product Team itself, within its limits, with Business Support's advice. The Management Team's Payables pays." (domain map, Decisions from review).

No legal point is stated here. What makes a signature bind the corporation (Delaware, US, and the corporate documents), and any contract-law requirement of the state or province of the provider, are not in the RAG.

## Used by

Product Team journeys (journey map):

| Journey | Stage |
| --- | --- |
| `pt:journey/outside-service-contracting`, Contracting an outside service provider | 3, Negotiation of terms with contract support |
| Reviewing and renewing a team vendor | 4, Renegotiation and signature of the renewal |
| Exiting or replacing a team vendor | 3, Contracting of the replacement |
| Resolving a dispute with a team vendor | 4, Negotiation with the vendor |
| Buying for the product (hosting and providers; marketing agencies) | stages that pair it with Product purchasing |

Other teams' journeys:

| Journey | Stage |
| --- | --- |
| `bss:journey/contract-request-to-signature`, Contract from request to signature | 1, Intake of the contract request |
| Business Support and Management journeys on purchase advice, recruiting partners, coaching providers, security testing and above-limit signature | the stage at which the team contracts or prepares the contract |

## Specification

[`../specifications/outside-service-contracting.feature`](../specifications/outside-service-contracting.feature)

## Contract

[`../contracts/outside-service-contracting.md`](../contracts/outside-service-contracting.md) (draft)

## Open questions

1. **The delegated signature limit has no value**, and neither has the outside-buying limit. Until they are set, no contract can be tested against them.
2. **No context-map row carries a vendor contract between Contract support and Purchasing & outside services.** The Product Team map has "contract drafts for deals" to Sales & customer contracts only, and "service catalog, service levels" (two-way) to this subdomain, which may carry the request but names no draft. Nor does a row carry the build-or-buy position from the Technical Team to this subdomain. Needs agreement from `bss-legal` and `tech-architecture-standards`.
3. **Which subdomain routes a vendor contract for signature.** The context map puts "limits, contract signature, escalations" in Consensus decisions & escalation; the graph gives the routing of a vendor contract to this capability; the Business Support journey uses its own Signature routing and, for customer contracts, the Product Team's Contract signature routing in Sales & customer contracts. Needs agreement from `pt-management`, `pt-go-to-market` and `bss-legal`.
4. Settled (conflict 10, The Board, 9 December 2026): within the delegated limits a Contract support role on Governance's list of delegated signatories signs. This capability `requires` `bss:capability/signature-routing` for the one limit check and has no check of its own; signature routing routes and never approves. Which role is on the list is a role question, parked.
5. Settled in part (Finance 13): Procurement publishes which vendors are shared and holds their contracts; a team considers them first but is not bound to them. Whether a team may also hold a separate contract of its own with a shared vendor is not stated.
6. **Whether the decision to engage a provider, or to accept the agreed terms, is a collective decision** made by consensus or one the Team purchasing coordinator makes within delegated authority, and what follows when the commitment does not fit the budget.
7. **Personal data.** Where the provider, its signatory or its contact is a person, the deal facts and the contract identify that person. Which facts are held, and where, is not recorded.
8. **Whether renewals, terminations and notices follow the same limits** as new contracts (open in Business Support's policy, question 4).
