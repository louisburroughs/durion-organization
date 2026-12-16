---
id: mgmt:catalog/contract/billing-provider-management
status: accepted
steward: mgmt:role/billing-operations-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/billing-provider-management
graph_nodes: [mgmt:capability/billing-provider-management]
sources:
  - mgmt:catalog/capability/billing-provider-management
  - mgmt:catalog/specification/billing-provider-management
  - mgmt:catalog/contract/shared-vendor-contract-ownership
  - mgmt:catalog/contract/billing-service-configuration
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 8)
---

# Billing provider management: capability contract

Promises everyone who relies on the standard billing service that a matter in the billing provider's handling of card payments or sales tax is taken up with the provider by a person and its outcome kept, and promises Procurement and Workplace technology & support that day-to-day work never changes the contract, owns the vendor relationship or grants console access. Written for `mgmt:journey/shared-vendor-contracting`, stage 6. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| That the contract is held | That a signed contract with the billing provider is held in Procurement (shared vendor contract ownership contract, Outputs) | Procurement (Shared Operations) | no | always |
| *Proposed.* The matter | What in the provider's handling of card payments or sales tax needs taking up, and why. An input fact, not a request that is approved | Revenue collection & billing operations; Open for other sources (entry, open question 5) | no by kind; yes where it concerns an individual customer's payment (held in Revenue collection & billing operations) | when a matter is raised |
| *Proposed.* The provider's answer | What the provider says or does about the matter (context map, Billing service provider: two-way) | Billing service provider (external party, through an anti-corruption layer) | as the matter | before an outcome is recorded |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The matter as raised | The matter put to the provider | Billing service provider (external party, through an anti-corruption layer) | as the matter; Open: what customer data may be shared (entry, open question 6) |
| *Proposed.* The outcome of the matter | What became of the matter. *Proposed:* shape only (entry, open question 3) | Revenue collection & billing operations | as the matter |
| The provider's sales tax handling, for review | How the provider handles sales tax, for the tax position (graph, Financial controller's contribution) | Financial controller; Tax & statutory filings (same domain). *Proposed:* Open: what the review needs (entry, open question 2) | no |
| *Proposed.* That a matter is not handled here | That the matter concerns the contract, the vendor relationship or console access | Whoever brought it | no |
| A billing provider performance matter | A matter in the provider's performance, with what was raised and its outcome so far (Shared Operations 8) | Procurement (Shared Operations; corporate vendor management), on the context-map row Revenue collection & billing operations – Procurement | as the matter |

## Preconditions

1. A signed contract with the billing provider is held in Procurement (`mgmt:capability/shared-vendor-contract-ownership`, guarantee 1; "Day-to-day work with the billing provider starts once its contract is held in Procurement").
2. *Proposed.* For raising a matter: the matter has been stated ("A matter in the provider's handling of card payments or sales tax is taken up with the provider", Given).
3. *Proposed.* For recording an outcome: the matter has been raised with the provider and the provider has answered (same scenario, last step).

## Guarantees

1. The day-to-day work with the provider is taken up in Revenue collection & billing operations once the contract is held ("Day-to-day work with the billing provider starts once its contract is held in Procurement").
2. *Proposed.* A stated matter in the provider's handling of card payments or sales tax is raised with the provider, and its outcome is recorded once the provider has answered ("A matter in the provider's handling of card payments or sales tax is taken up with the provider").
3. Nothing here holds or changes the contract with the provider or owns the vendor relationship; such a matter is referred to Procurement ("The contract and the vendor relationship are not handled in day-to-day work").
4. No account on, or access to, the provider's console is granted here ("Access to the provider's console is not granted in day-to-day work").
5. No tax return is prepared or filed here ("Working with the provider on sales tax files no return").
6. The configuration of the billing service is not changed here (entry, Exceptions; billing service configuration contract, guarantee 1; no scenario).
7. *Proposed.* A matter is raised with the provider by a person: no AI agent deals with the provider with no person present (rests on the capability's candidate mode; no scenario).
8. A billing provider performance matter passes to Procurement (Shared Operations 8; "A billing provider performance matter passes to Procurement").

## Error behaviour

No scenario covers the `undecided`, `not-found` and `provider-unavailable` ones.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Work with the provider is to start, or a matter is to be raised, and no signed contract with the provider is held in Procurement | `mgmt.not-found.shared-vendor-contract-not-held` | Nothing is raised with the provider | Checks with Procurement whether the contract was signed and is held |
| *Proposed.* A matter is to be raised and has not been stated | `mgmt.not-ready.provider-matter-not-stated` | Nothing is raised | States the matter, then starts again |
| The matter concerns the terms of the contract or the vendor relationship | `mgmt.not-permitted.provider-contract-matter-sits-in-procurement` | The contract is unchanged (guarantee 3) | Takes the matter to Procurement |
| An account on, or access to, the provider's console is asked for here | `mgmt.not-permitted.console-access-outside-workplace-technology` | No account or access is granted (guarantee 4) | Takes the need to Workplace technology & support |
| A change to the configuration of the billing service is asked for here | `mgmt.not-permitted.billing-configuration-change-outside-configuration` | The configuration is unchanged (guarantee 6) | Uses billing service configuration (`mgmt:catalog/contract/billing-service-configuration`) |
| *Proposed.* An outcome is to be recorded and the provider has not answered | `mgmt.provider-unavailable.billing-provider-not-answered` | No outcome is recorded; the matter stays raised | Asks the provider again; Open (entry, open question 4) |
| *Proposed.* A matter or its outcome is asked about and none is held | `mgmt.not-found.provider-matter-not-found` | Nothing is returned | Checks whether the matter was raised |
| *Proposed.* It must be settled whether a day-to-day matter has become a performance matter (a performance matter passes to Procurement: Shared Operations 8) | `mgmt.undecided.provider-matter-to-procurement-handover` | Nothing is handed over by assumption; the contract is unchanged | Stops and raises the open question (entry, open question 1) |
| *Proposed.* It must be settled how sales tax work divides with sales tax oversight | `mgmt.undecided.sales-tax-work-division-with-oversight` | No return is prepared or filed here (guarantee 5) | Stops and raises the open question (entry, open question 2) |
| *Proposed.* It must be settled what customer data may be shared with the provider for a matter | `mgmt.undecided.customer-data-shared-with-billing-provider` | No customer data is shared by assumption | Stops and raises the open question (entry, open question 6) |

## Rules enforced

- Management domain map, Decisions from review, "Who holds the contract and owns the relationship with a vendor every product depends on, such as the billing provider?" (no catalog entry of its own; see `mgmt:catalog/policy/corporate-buying-sits-in-procurement`): precondition 1 and guarantee 3.
- Management domain map, Decisions from review, "Is the standard billing service part of the finance system?" (no catalog entry): guarantees 4 and 6.
- Management domain map, Tax & statutory filings ("sales tax is handled by the billing provider"): guarantee 5.
- The capability's candidate mode (graph: "a working relationship a person holds"): guarantee 7. A candidate, not a rule.

## Related capabilities

Edges to other capabilities of the journey *Contracting a vendor every product depends on* (`mgmt:journey/shared-vendor-contracting`).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Billing provider management | requires | Shared vendor contract ownership (`mgmt:capability/shared-vendor-contract-ownership`) | Precondition 1 holds only because that capability holds the signed contract (its guarantee 1); stage 5 to stage 6 |
| Billing provider management | parallel_with | Billing service configuration (`mgmt:capability/billing-service-configuration`) | Both are in stage 6; no source makes one wait for the other |
| Billing provider management | parallel_with | Company software administration (`mgmt:capability/company-software-administration`) | Same stage; no source says console access must exist before day-to-day work starts |
| Billing provider management | parallel_with | Standard billing integration (`tech:capability/standard-billing-integration`) | Same stage; no source makes one wait for the other |
| Billing provider management | parallel_with | Billing integration operation (`pt:capability/billing-integration-operation`) | Same stage; no source makes one wait for the other |

## Links

- Capability entry: [`../capabilities/billing-provider-management.md`](../capabilities/billing-provider-management.md)
- Specification: [`../specifications/billing-provider-management.feature`](../specifications/billing-provider-management.feature)
- Rules: [`../policies/corporate-buying-sits-in-procurement.md`](../policies/corporate-buying-sits-in-procurement.md); otherwise the decisions below.
- Decisions: Management domain map, Decisions from review, "Who holds the contract and owns the relationship with a vendor every product depends on, such as the billing provider?"; "Is the standard billing service part of the finance system?"; "When does a card chargeback become a legal claim?"
- Cross-domain contracts it relies on: none written for the context-map row Revenue collection & billing operations – Procurement (billing provider performance matters); [`shared-vendor-contract-ownership`](shared-vendor-contract-ownership.md) is the capability contract on the other side.

## Open questions

1. *Settled in direction* (Shared Operations 8): billing provider performance matters pass to Procurement (guarantee 8), and the Billing operations role may record vendor experience there. Still open: where a day-to-day matter becomes a performance matter (entry, open question 1).
2. The division of sales tax work with sales tax oversight (entry, open question 2). The output "The provider's sales tax handling, for review" stays inside Finance & Investor Relations.
3. The outputs "The outcome of the matter" and "That a matter is not handled here" are *Proposed* shape with no row behind them.
4. A provider that does not answer, and the service levels of the contract (entry, open question 4).
5. Whether a Product Team deals with the provider directly (entry, open question 5).
6. What customer data may be shared with the provider (entry, open question 6).
