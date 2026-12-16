---
id: tech:catalog/contract/billing-service-sourcing
status: accepted
steward: tech:role/sourcing-analyst
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/billing-service-sourcing
graph_nodes: [tech:capability/billing-service-sourcing]
sources:
  - tech:catalog/capability/billing-service-sourcing
  - tech:catalog/specification/billing-service-sourcing
  - tech:catalog/policy/one-standard-billing-service-for-every-product
  - tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement
  - tech:catalog/contract/shared-vendor-selection
  - tech:catalog/policy/engineering-principles-architecture
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 15)
---

# Billing service sourcing: capability contract

Promises Revenue collection & billing operations, and every team whose product will bill through it, that the one standard billing service was sourced against the Management Team's billing requirements on the Sourcing analyst's decision; and promises that sourcing holds no contract, configures nothing, runs no billing and collects no revenue. Written for `mgmt:journey/shared-vendor-contracting`, stage 1. The grouping of inputs and outputs, and the term "billing sourcing result", are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The billing requirements | What the standard billing service must do for the Management Team's revenue collection. An input fact, not a request that is approved. Open: what they hold (entry, open question 3) | Revenue collection & billing operations, Management Team (context-map row "billing requirements ⇄ standard billing service") | no | always |
| Material on candidate billing services | What each candidate provider's service does, in Durion's terms | Billing service providers (external party, through an anti-corruption layer) | no; *Proposed:* yes where a contact person at a provider is named, held in Component sourcing | always |
| Integration feasibility of candidate billing services | Whether an integration every product can embed is feasible for each candidate | Component maintainer (`tech:role/component-maintainer`), Reusable frameworks & components, same domain | no | always |
| A comparison of candidate billing services | How the candidates compare against the billing requirements, *Proposed:* prepared with AI | Component sourcing (build or buy), same subdomain | no | always |
| The Sourcing analyst's decision | The billing sourcing result | Sourcing analyst (`tech:role/sourcing-analyst`) | no | always |
| *Proposed.* The shared vendor selection | Which provider every product is to depend on | Shared vendor selection, same subdomain (`tech:catalog/contract/shared-vendor-selection`, guarantee 2) | no | before the service is made known as sourced |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The billing sourcing result | Which candidate billing services meet the billing requirements and how they compare | Component sourcing (build or buy); *Proposed:* Shared vendor selection, as its analysis of candidate vendors | no |
| The standard billing service, made known as sourced | Which service is the one standard billing service. Open: what else is handed back, and when (entry, open question 3) | Revenue collection & billing operations, Management Team (context-map row, "the standard billing service back") | no |
| *Proposed.* That nothing was sourced | That the request was for a second billing service, or that no result stands | Whoever asked | no |

## Preconditions

1. The Management Team's billing requirements are stated (specification, "No billing service is sourced before the billing requirements are stated"; context-map row "billing requirements ⇄ standard billing service").
2. Candidate billing services have been compared against the requirements, with the Component maintainer's view of integration feasibility (specification, first scenario, Given; graph, contributing role).
3. The Sourcing analyst has decided the billing sourcing result (graph mode reason; specification, "A comparison of billing services is not a result until the Sourcing analyst has decided").
4. *Proposed.* Before the service is made known as sourced: the provider has been selected in Shared vendor selection (specification, first scenario, Then; `tech:catalog/contract/shared-vendor-selection`, guarantees 1 and 2). Open: the split between the two capabilities (entry, open question 1).

## Guarantees

1. A billing service is sourced only against stated billing requirements ("No billing service is sourced before the billing requirements are stated").
2. A billing sourcing result stands only by the Sourcing analyst's decision; a comparison, however complete, is not a result and nothing is made known on it ("A comparison of billing services is not a result until the Sourcing analyst has decided").
3. There is one standard billing service for every product: no second billing service is sourced for one product ("A second billing service is not sourced for one product"; `tech:catalog/policy/one-standard-billing-service-for-every-product`, point 1).
4. Sourcing holds no contract with the provider and owns no relationship with it; the contract is held in Procurement ("Sourcing the billing service holds no contract and runs no billing").
5. Sourcing configures nothing in the service, holds none of its data, runs no billing and collects no revenue (same scenario; `tech:catalog/policy/one-standard-billing-service-for-every-product`, point 4; Management domain map, Decisions from review, "Is the standard billing service part of the finance system?").
6. *Proposed.* The provider is selected and handed over for contracting in Shared vendor selection, not here ("Candidate billing services are set against the billing requirements and the result is decided by the Sourcing analyst"). *Proposed* split (entry, open question 1).
7. The standard billing service is made known to Revenue collection & billing operations once it is sourced (context-map row, "the standard billing service back"; no scenario, because what is handed back and when is open).
8. The billing service is sourced as a bought product; building it is not weighed. Sourcing puts no subscription in place and carries out no non-payment stop: subscriptions are put in place in Pricing & subscriptions, and a non-payment stop is carried out in the billing service by Revenue collection & billing operations ("The billing service is sourced as a bought product"; Business Support steward-survey decisions, Coaching & Advice 15).

## Error behaviour

All codes but the first are new and are proposed in this run's notes. No scenario covers the `undecided` and `provider-unavailable` rows. Guarantee 8 has no error row: no code is defined for a request to build the billing service.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* The service is to be made known as sourced and no provider has been selected in Shared vendor selection | `tech.not-found.no-shared-vendor-selected` | Nothing is made known as sourced (precondition 4) | Has the provider selected in Shared vendor selection |
| A billing service is to be sourced, or candidates compared, and the billing requirements are not stated | `tech.not-ready.billing-requirements-not-stated` | No result is recorded (guarantee 1) | Asks Revenue collection & billing operations for the billing requirements |
| A result is to be recorded as standing, read as standing or acted on, and the Sourcing analyst has not decided | `tech.not-ready.billing-sourcing-not-decided` | No result stands (guarantee 2) | Puts the comparison to the Sourcing analyst |
| *Proposed.* A sourcing result, or the sourced service, is asked about and there is none | `tech.not-found.no-billing-service-sourced` | Nothing is returned as a result; a comparison is not returned in its place | Asks for the sourcing to be done |
| A billing service of its own is asked for one product | `tech.declined.one-standard-billing-service-only` | No second service is sourced (guarantee 3) | The product uses the one standard billing service; a wish for an exception is an open question (policy, "Not settled") |
| The capability is asked to draft, sign or hold the contract, own the provider relationship, configure the service, give access to the provider's console, run billing or collect revenue | `tech.declined.sourcing-holds-no-contract-and-runs-no-billing` | None of it is done here (guarantees 4 and 5) | Procurement for the contract and relationship; Revenue collection & billing operations for configuration and collection; Workplace technology & support for console access |
| *Proposed.* A candidate provider's material cannot be obtained from the provider | `tech.provider-unavailable.billing-provider-material-not-obtained` | The candidate is not compared on an assumption | Asks the provider again, or compares without that candidate and says so |
| *Proposed.* It must be settled whether the provider is decided here or in Shared vendor selection | `tech.undecided.billing-sourcing-and-selection-split` | Nothing is decided twice or on an assumption | Stops and raises the open question (entry, open question 1) |
| *Proposed.* It is needed what is handed back to Revenue collection & billing operations, or when | `tech.undecided.standard-billing-service-hand-back-not-defined` | Open | Stops and raises the open question (entry, open question 3) |
| *Proposed.* A result is to stand and it is needed whose agreement, besides the Sourcing analyst's decision, it requires | `tech.undecided.billing-sourcing-agreement-not-defined` | Open | Stops and raises the open question (entry, open question 4) |
| *Proposed.* A comparison needs to know which states' or provinces' sales-tax handling the provider must support | `tech.undecided.billing-sales-tax-coverage-not-defined` | No candidate is treated as covering, or not covering, by assumption | Stops and raises the open question (entry, open question 5) |

## Rules enforced

- `tech:catalog/policy/one-standard-billing-service-for-every-product`: guarantees 3, 5 and 7, and the first declined error.
- [tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement](../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md) (points 1 and 2): guarantees 4 and 6.
- Management domain map, Decisions from review, "Is the standard billing service part of the finance system?" (no catalog entry in this team): guarantee 5.
- [`tech:catalog/policy/engineering-principles-architecture`](../policies/engineering-principles-architecture.md), EP-ARC-10 (accepted, The Board, 15 December 2026). Which guarantee it backs is open.

## Related capabilities

Edges to other capabilities of `mgmt:journey/shared-vendor-contracting`. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| *Proposed.* Billing service sourcing | requires | Shared vendor selection (`tech:capability/shared-vendor-selection`) | Precondition 4: the service is made known as sourced only because a provider was selected there. Rests on the *Proposed* split (entry, open question 1) |
| *Proposed.* Billing service sourcing | parallel_with | Vendor and licence assessment (`tech:capability/vendor-and-licence-assessment`) | Same stage here and in `tech:journey/billing-service-sourcing-and-integration`, stage 2; no source makes one wait for the other |
| *Proposed.* Billing service sourcing | precedes | Billing service configuration (`mgmt:capability/billing-service-configuration`) | Order only: stage 1 before stage 6; the service handed back is what is configured there |
| *Proposed.* Billing service sourcing | precedes | Standard billing integration (`tech:capability/standard-billing-integration`) | Order only: stage 1 before stage 6; that capability's own precondition rests on the selection, not on this result |

No edge to Build-or-buy evaluation (same stage) is reported: building the billing service is not weighed in Build-or-buy evaluation (Coaching & Advice 15). No edge to Vendor security requirements, Sanctions and export screening or Supplier risk and exit planning (stage 2) is reported: the two journeys that use this capability order the checks differently (entry, open question 7).

## Links

- Capability entry: [`../capabilities/billing-service-sourcing.md`](../capabilities/billing-service-sourcing.md)
- Specification: [`../specifications/billing-service-sourcing.feature`](../specifications/billing-service-sourcing.feature)
- Rules: [`../policies/one-standard-billing-service-for-every-product.md`](../policies/one-standard-billing-service-for-every-product.md); [`../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md`](../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md)
- Decisions: Technical domain map, scope decision "Billing" and Decisions from review, "Billing component"; Management domain map, Decisions from review, "Is the standard billing service part of the finance system?"
- Cross-domain contracts it relies on: [`component-sourcing-build-or-buy-to-revenue-collection-billing-operations-standard-billing-service.md`](component-sourcing-build-or-buy-to-revenue-collection-billing-operations-standard-billing-service.md) (draft, written with this contract); [`component-sourcing-build-or-buy-to-procurement-selection-of-vendors-every-product-depends-on.md`](component-sourcing-build-or-buy-to-procurement-selection-of-vendors-every-product-depends-on.md) (draft; carried by Shared vendor selection).

## Open questions

1. The split with Shared vendor selection (entry, open question 1): precondition 4, guarantee 6 and the `requires` edge rest on a proposed split.
2. Settled: the billing service is a bought product (Coaching & Advice 15; guarantee 8). The undecided error row for it was removed.
3. What the billing requirements hold; what "the standard billing service back" hands over and when (entry, open question 3): guarantee 7 has no scenario.
4. Whose agreement the result needs (entry, open question 4).
5. Which states' and provinces' sales-tax handling the provider must support (entry, open question 5).
6. The graph relates the capability to Pricing & subscriptions (Product Team) and no context-map row runs there; vendor security requirements reach Component sourcing on no row (entry, open question 6). Nothing is promised to either under this contract; that subscriptions are put in place in Pricing & subscriptions is stated in guarantee 8.
7. No law is stated. Card-data and sales-tax rules that bear on choosing a billing provider (US: federal and the states involved, not listed; Canada differs federally and by province) have no source in the RAG.
