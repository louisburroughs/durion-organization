---
id: bss:catalog/capability/contract-drafting
status: accepted
steward: bss:role/contract-counsel
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/contract-drafting]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/management/domain-models/context-map.md, ontologies/management/domain-models/journey-map.md, ontologies/product-team/domain-models/context-map.md, bss:catalog/policy/legal-advice-from-third-party-expert-service, bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team, "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 4)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 5)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 19)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 12)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 8)", "ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 12)", "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-119)", "ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (P-14, R-10, C-02)", "ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (bss5-043)"]
---

# Contract drafting

Drafts customer, partner and vendor contracts for a team's deals and purchases, and the contracts with vendors every product depends on that are held in the Management Team's Procurement.

## Where it sits

Contract support, in the Legal domain of the Business Support Team. (A subdomain says where the responsibility lives; it does not act.)

## Roles

- Accountable: Contract counsel (`bss:role/contract-counsel`), "drafting and negotiating the customer, partner and vendor contracts Product Teams need, and ... advising on what a contract obliges".
- Contributing: Regulatory advisor (`bss:role/regulatory-advisor`), "Regulatory terms the contract carries"; IP recorder (`bss:role/ip-recorder`), "IP ownership clauses and their record"; Vendor relationship advisor (`bss:role/vendor-relationship-advisor`), "Hand-off of vendor contract questions for drafting".
- In `mgmt:journey/product-sale-or-spin-off`, stage 3, the Chief executive officer (`mgmt:role/chief-executive-officer`) appears beside the Contract counsel; the Management entry for the sale gives the CEO "leadership of negotiations and signature for the corporation".

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **AI-led and human-approved**, **third-party**. "Drafting contract terms is legal judgement, so the outside legal service drafts; a role holder supplies deal facts and approves each contract." The provider follows the decision that legal advice is given by a third-party expert service ([policy](../policies/legal-advice-from-third-party-expert-service.md)).

## Starts when

A team asks for a contract for a deal, partnership or purchase (`bss:journey/contract-request-to-signature`: "A Product Team, or the Management Team's Procurement, asks for a contract for a deal, partnership or purchase").

In `mgmt:journey/product-sale-or-spin-off`, stage 3, "Negotiation and transaction contracts": the contracts of the sale or spin-off are to be drafted. Whether this capability covers them is open (open question 1): its description names customer, partner and vendor contracts.

## Ends when

A draft contract, drafted by the third-party expert service and approved by the Contract counsel, has been handed to the team that asked. The draft is not signed. Drafting and negotiation alternate (decided 7 December 2026, Legal 5): a first draft comes before negotiation, and the final draft, on the agreed terms, after it; the check in Signature routing (against the delegated signature limit for a purchase only; K-17, C-01, C-02), signature and filing follow the final draft.

Once per team per period, it also passes Service usage & demand reporting the count of the team's deal requests, a count only (bss4-058 A; fifth open register, bss5-043, 11 December 2026; contract, guarantee 14).

## Decided by the steward survey (7 December 2026)

- **Drafting and negotiation alternate** (Legal 5): first draft before negotiation, final draft after it.
- **Purchase requirements reach drafting only with the team's contract request** (Legal 5) and are not redefined at drafting; they do not pass directly from Sourcing & purchasing advice.
- **Templates are a drafting aid** (Legal 4): keeping standard contract templates is part of drafting in Contract support, and no template is a precondition of drafting. A draft may start from a template or without one.
- **Shared vendors** (Legal other 19): for a vendor every product depends on, Procurement holds and files the one contract and Contract support drafts it; until Procurement publishes its rule for "shared", the requesting team files the contract.
- **Security and privacy terms** (Data Management & Security 12): the security and privacy checks come before the team's choice of vendor, and their results reach drafting as recommended terms; the team adopts them, and the draft carries the terms it adopted.
- **The party's screening result** (Risk & Compliance 12, Management Team): drafting requires Compliance's screening result for the counterparty, and waits until it is on record.
- **Exit and data-return terms** (Procurement Advisory 8): at stage 4 of `bss:journey/vendor-dependency-preparation` they are drafted here beside Renewal and exit advice in Vendor management advice; Data loss recovery support leaves that stage.
- **Research agreements** (third open register, bss3-038, 10 December 2026): Technology research & experiments (Technical Team) may ask for a research agreement on its own two-way row (Q-084). It is drafted as a partner contract and passes Signature routing like any other; as a contract with no purchase it goes to the Management Team for signature (C-02, fourth open register). What the agreement must settle is set by The Board (P-14, bss4-068, 11 December 2026; draft): eight points in writing, namely parties and scope, background IP (each side keeps what it brings), results (ownership, any licence, Durion's share recorded by Intellectual property support, any assignment approved by the Management Team), data sharing (no customer or personal data unless the privacy check is on record, as P-78), publication and Durion's review time, confidentiality, term and ending with return or deletion of shared data, and governing law (which US state is an open question for each agreement). The Technology researcher gives the Contract counsel the research question, the partner and what would be shared (R-10). Contract, guarantee 13.
- **Financing documents are not drafted here** (open register, bss-119, confirmed 9 December 2026). Contract support does not draft financing documents: financing counsel, instructed by the named Finance & Investor Relations subdomain, drafts them; Legal advises on request and does not instruct. This capability stays with customer, partner and vendor contracts. The code `bss.undecided.transaction-contract-support-scope` is retired for this capability.

## Exceptions

Settled by a recorded source:

- **A draft binds nobody.** A contract is signed under delegated authority within the limits and by the Management Team above them ([policy](../policies/contract-signature-by-delegated-authority-or-the-management-team.md)); the check against the limits is `bss:capability/signature-routing`.
- **The deal stays with the team that asked.** The graph gives the Product Team's Sales & customer contracts "ownership of the deal"; Product Teams are customers and the interface is a service, never an approval gate (context map, design principles).
- **The contract and the relationship with a vendor every product depends on are held in the Management Team's Procurement;** the drafting sits here (graph; context maps, "Contract drafting for vendors every product depends on").
- **Regulatory terms come from Regulatory & compliance advisory** (context map, section 1, "regulatory terms": "Contracts carry the legal constraints").
- **IP clauses pass to Intellectual property support** (context map, section 1, "IP clauses": "Contracts decide who owns what").
- **Vendor contracts are drafted with Sourcing & purchasing advice** (context map, section 1, "vendor contracts", both ways; Legal and Procurement Advisory are in partnership).
- **The outside service's own terms are translated at the edge** and never become Business Support's model (context map, section 3).

Not settled; each is an open question:

- The request is for the transaction contracts of a sale or spin-off. (Financing documents are settled: bss-119, above.)
- The outside service cannot deliver, or delivers late.
- The Contract counsel does not accept the draft.
- The team withdraws the request, or the deal falls away.
- The request comes from a domain with no context-map row to Contract support for it.

## Rules it depends on

- [Legal advice comes from a third-party expert service](../policies/legal-advice-from-third-party-expert-service.md) (Business Support Team, draft).
- [Contract support prepares; signature is under delegated authority or by the Management Team](../policies/contract-signature-by-delegated-authority-or-the-management-team.md) (Business Support Team, draft; written with this entry).
- [Corporate buying sits in Procurement](../../../management/knowledge-catalog/policies/corporate-buying-sits-in-procurement.md) (Management Team, draft): for the contracts with vendors every product depends on.
- "Enable, don't gate" (context map, design principles). Recorded, but no catalog entry states it as a rule.

## Used by

- `mgmt:journey/product-sale-or-spin-off`, stage 3, "Negotiation and transaction contracts"
- Business Support: `bss:journey/contract-request-to-signature` (stage 4), `bss:journey/contract-renewal-renegotiation-termination` (3), `bss:journey/ip-assignment` (2), `bss:journey/outside-counsel-engagement` (2), `bss:journey/trade-compliance-advice` (5), `bss:journey/external-coach-engagement` (4), `bss:journey/vendor-security-assessment` (4), `bss:journey/external-programme-adoption` (2), `bss:journey/external-training-programme-adoption` (4), `bss:journey/recruiting-partner-engagement` (5), `bss:journey/vendor-dependency-preparation` (4)
- Management: `mgmt:journey/above-limit-contract-signature` (1), `mgmt:journey/corporate-purchase` (3), `mgmt:journey/corporate-vendor-lifecycle` (3), `mgmt:journey/shared-vendor-contracting` (3), `mgmt:journey/strategic-partnership-planning` (3), `mgmt:journey/company-restructuring-or-transaction` (3), `mgmt:journey/internal-system-lifecycle` (2)
- Product Team: `pt:journey/lead-to-signed-contract` (4), `pt:journey/contract-amendment` (3), `pt:journey/outside-service-contracting` (3)
- Technical Team: `tech:journey/build-or-buy-decision` (4), `tech:journey/billing-service-sourcing-and-integration` (4), `tech:journey/shared-vendor-reselection` (3), `tech:journey/research-partnership` (3)

## Specification

[`../specifications/contract-drafting.feature`](../specifications/contract-drafting.feature)

## Contract

[`../contracts/contract-drafting.md`](../contracts/contract-drafting.md) (draft). The hand-overs that a context-map row carries are in two cross-domain contracts, both draft: [`contract-support-to-sales-customer-contracts-contract-drafts-for-deals.md`](../contracts/contract-support-to-sales-customer-contracts-contract-drafts-for-deals.md) and [`contract-support-to-procurement-contract-drafting-for-shared-vendors.md`](../contracts/contract-support-to-procurement-contract-drafting-for-shared-vendors.md).

## Evidence

The RAG holds no source on contract law, in the US (the states involved are not listed) or in Canada. This entry states no law.

## Open questions

1. **Does contract drafting cover the transaction contracts of a product's sale or spin-off?** The description names "customer, partner and vendor contracts for a team's deals and purchases" and the shared-vendor contracts. If it does not cover them, stage 3 of `mgmt:journey/product-sale-or-spin-off` has no drafting capability. *Financing documents, closed by bss-119 (9 December 2026):* Contract support does not draft them. The decision names financing documents only; the sale and spin-off half of this question is not settled by it and stays open, with no error code of its own now that `bss.undecided.transaction-contract-support-scope` is retired.
2. No context-map row carries a draft to Product portfolio management or Governance for a sale or spin-off; the Management rows with Contract support are "contracts above delegated limits" (Governance) and "Contract drafting for vendors every product depends on" (Procurement). The Management contract for the sale records the same gap.
3. *Partly closed (third open register, bss3-038, 10 December 2026):* Technology research & experiments is a requester for a research agreement, on its own two-way row with Contract support (Q-084); the agreement is drafted as a partner contract and signed through Signature routing. Other Technical Team journeys that use this capability have no row of their own. The Product Team's Purchasing & outside services has none either: the one Product Team row, "contract drafts for deals", is with Sales & customer contracts.
4. Is the third-party expert service the context map's "External law firms" party ("External law firms | Contract support | specialist drafting | Two-way")?
5. *Closed by Legal 5:* drafting and negotiation alternate, a first draft before negotiation and the final draft after it. The journeys' stage orders (`bss:journey/contract-request-to-signature` drafts at stage 4 before negotiating at 5; `pt:journey/lead-to-signed-contract` negotiates at 3 before drafting at 4) are listed for the graph.
6. What the Contract counsel's approval covers (that the draft matches the deal facts and is in Durion's terms, or also its legal soundness) is not recorded.
7. A draft may hold personal data (for example, the identity of a counterparty who is a person, or named signatories). Which subdomain holds it, and what may go to the outside service, is not recorded.
8. *Closed by Legal 4:* a draft may start from a standard template (`bss:capability/contract-template-maintenance`); where none fits, drafting goes on without one.
9. What happens when the outside service cannot deliver, and whether any time limit applies.
10. Whether drafts are kept, where and for how long. The signed copy goes to "the register that holds it"; the Product Team keeps the register of signed customer contracts (Management domain map, Decisions from review).
11. A sale or spin-off is negotiated in confidence (graph, mode reason of the Management capability). Who in Business Support may know of it, and when, is not recorded; the disclosure policy sits in Governance.
