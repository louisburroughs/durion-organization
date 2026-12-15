---
id: mgmt:catalog/capability/billing-provider-management
status: accepted
steward: mgmt:role/billing-operations-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/billing-provider-management]
sources:
  - ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Revenue collection & billing operations; Tax & statutory filings; Decisions from review, "Who holds the contract and owns the relationship with a vendor every product depends on, such as the billing provider?", "Is the standard billing service part of the finance system?", "When does a card chargeback become a legal claim?")
  - ontologies/management/domain-models/context-map.md (section 1, Workplace technology & support to Revenue collection & billing operations; section 3, Billing service provider)
  - ontologies/management/domain-models/journey-map.md (Contracting a vendor every product depends on, stage 6)
  - ontologies/management/knowledge-catalog/glossary.md (Standard billing service, Shared vendor, Billing provider's console)
  - mgmt:catalog/contract/shared-vendor-contract-ownership
  - mgmt:catalog/contract/billing-service-configuration
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 8)
---

# Billing provider management

Works with the billing service provider day to day on its handling of card payments and sales tax, under the contract and vendor relationship held in Procurement.

## Where it sits

Revenue collection & billing operations subdomain, Finance & Investor Relations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The contract with the provider and the vendor relationship, including supplier risk and exit planning, sit in Procurement ([Shared vendor contract ownership](shared-vendor-contract-ownership.md)). The configuration and data of the standard billing service sit in the same subdomain as this capability ([Billing service configuration](billing-service-configuration.md)). Staff accounts on, and access to, the provider's console sit in Workplace technology & support ([Company software administration](company-software-administration.md)). The provider is an external party and is reached through an anti-corruption layer (context map, "Billing service provider: Invoicing, card payments, sales tax").

## Roles

- Accountable: Billing operations specialist (`mgmt:role/billing-operations-specialist`).
- Contributing: Financial controller (review of the provider's sales tax handling for the tax position).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: day-to-day dealings with the provider are a working relationship a person holds; AI monitors service and prepares issues.

## Starts when

In `mgmt:journey/shared-vendor-contracting`, stage 6 ("Operational set-up"): the signed contract with the billing provider is held in Procurement (stage 5), and the day-to-day work with the provider is taken up. After that it runs whenever a matter arises in the provider's handling of card payments or sales tax.

## Ends when

For the journey: the day-to-day work with the provider is assigned (journey outcome: "A signed contract held by Procurement, with relationship, billing-console access and day-to-day work assigned"). For one matter: the matter raised with the provider has an outcome that is recorded. *Proposed:* "matter" and "outcome" are shape only; no source names what is kept.

## Exceptions

Settled by a decision or a map:

- Nothing here holds or changes the contract with the provider or owns the vendor relationship: both sit in Procurement (Decisions from review, shared vendor decision).
- No account on, or access to, the provider's console is granted here (Decisions from review, "Is the standard billing service part of the finance system?").
- The configuration of the billing service is not changed here; it changes only through [Billing service configuration](billing-service-configuration.md).
- Sales tax is handled by the billing provider (domain map, Tax & statutory filings). This capability works with the provider on that handling; it prepares and files no return.
- A chargeback the provider hands back to Durion is a legal claim, handled in Disputes & claims (Decisions from review). Receiving it is payment dispute handling's, not this capability's.

Not settled; each is an open question:

- When a day-to-day matter becomes a matter of the vendor's performance under the contract, and how it then reaches Procurement.
- What the provider's failure to respond, or an outage of its service, leads to.
- How the work on sales tax divides between this capability and sales tax oversight (Tax & statutory filings).

## Rules it depends on

- Management domain map, Decisions from review, "Who holds the contract and owns the relationship with a vendor every product depends on, such as the billing provider?" Recorded; no catalog entry of its own. See [Buying for the corporation sits in Procurement](../policies/corporate-buying-sits-in-procurement.md) (Management Team, draft).
- Management domain map, Decisions from review, "Is the standard billing service part of the finance system?" Recorded; no catalog entry.
- Context-map design rule: external parties always connect through an anti-corruption layer.
- Business Support's security and privacy policy for billing data (graph, billing operations). What it requires of dealings with the provider is not recorded.

## Used by

- `mgmt:journey/shared-vendor-contracting`, stage 6, "Operational set-up".
- Also, per the journey map: billing run and card charge (*subscription billing to cash*, stage 2), detection of a failed payment (stage 1), receipt of a chargeback from the provider (stage 1), sales tax set-up with the provider (stage 5), the check of sales tax handled by the provider (stage 2) and set-up of sales tax collection (stage 4); not examined for this entry.

## Specification

[`../specifications/billing-provider-management.feature`](../specifications/billing-provider-management.feature)

## Contract

[`../contracts/billing-provider-management.md`](../contracts/billing-provider-management.md) (draft). No cross-domain contract was written: no context-map row links Revenue collection & billing operations and Procurement, and the row from Workplace technology & support is that subdomain's to write.

## Personal data

A matter raised with the provider may concern a customer's payment. The customer's identity and payment records are personal data where the customer is an individual; they are held in Revenue collection & billing operations (in the standard billing service) and are named here by kind only.

## Evidence

No outside evidence is in the RAG for this capability. Nothing in this entry states a rule of sales tax law or of the card schemes. See the run notes, evidence needed.

## Open questions

1. When a day-to-day matter becomes a vendor performance matter for Procurement, and how it gets there. *Settled:* billing provider performance matters pass to Procurement (Shared Operations 8). Still open: the line between a day-to-day matter and a performance matter, and the context-map row that carries it.
2. How the work on sales tax divides between this capability and sales tax oversight in Tax & statutory filings, and what the Financial controller's review needs from it.
3. What is kept about a matter raised with the provider and its outcome (*Proposed* shape only).
4. What happens when the provider does not respond or its service is unavailable; which service levels the contract sets is not recorded.
5. Whether a Product Team may deal with the provider directly about its own embedded billing (the Product Team's DevOps runs billing in the product), or always through this capability.
6. What customer data may be shared with the provider when a matter is raised, under Business Support's security and privacy policy for billing data.
7. Outside rules on sales tax collected through a provider and on card payments (US states involved, not listed; then Canada) have no source in the RAG.
