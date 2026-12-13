---
id: pt:catalog/contract/customer-integration-building
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: pt:capability/customer-integration-building
graph_nodes: [pt:capability/customer-integration-building]
sources:
  - pt:catalog/capability/customer-integration-building
  - pt:catalog/specification/customer-integration-building
  - pt:catalog/contract/customer-environment-and-data-migration
  - bss:catalog/policy/access-follows-access-policy
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 9)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 10)
---

# Customer integration building: capability contract

Promises Customer onboarding & education that, once it has stated which integrations a new customer's setup needs and the customer's environment is in place, the integrations are built and handed back for the customer's acceptance only after the accountable role has approved them. It promises the customer nothing directly: the setup and its acceptance are led in Customer onboarding & education. The capability sits in **Product engineering** (`pt:subdomain/product-engineering`). It is a draft of a candidate capability; all roles named are candidates, and the grouping of inputs and outputs and the names "integration request" and "built integration" are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The integration request | Which integrations the customer-specific setup needs | Customer onboarding & education; Onboarding specialist (context map: "Integration work for a new customer's setup") | Open: yes where the customer is a person or a contact person is named; held in Customer onboarding & education | always |
| The environment the integrations run in | That the customer's environment is available for integration building | DevOps; Delivery engineer (output of `pt:catalog/contract/customer-environment-and-data-migration`; same domain) | no | always |
| The contracts the integration is built to | What the integration must do, by contract | Contracts & MCP tool catalog (context map: "Contracts & MCP tool catalog \| Product engineering \| contracts, MCP catalog"; graph mode reason "builds the integration to the contract") | no | Open: which contract governs a customer integration is not recorded |
| Contact with the customer's technical people | That the customer's technical people are available and how | Customer onboarding & education, which leads and arranges the contact (Product Development 10) | Open: names a contact person | when the integration needs it |
| Technical facts about the customer's systems | How the customer's systems can be connected to | External party: customers, through an anti-corruption layer on Product engineering's own external-party row (Product Development 10; the row is not yet in the context map) | Open | when the integration connects to them |
| The approval | That the accountable role approves or declines the built integration | Product engineer | no | always, before the hand-back |
| The deployment | That the approved integration is deployed to production | Release deployment, DevOps (same domain; Product Development 9) | no | always, before the hand-back |
| The data handling rules for customer data an integration carries | How the data is classified and what privacy requires of it | Open: not linked (open question 2) | no | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The built integration | That an integration the setup needs is built, and what it connects | Product engineer, for approval; once approved, DevOps as a release (row "Product engineering \| DevOps \| releases"); once deployed, Customer onboarding & education; Onboarding specialist (`pt:journey/customer-environment-setup`, stage 6) | Open, as the customer's data it carries |
| What was not built | Which stated integrations were not built, and why | Customer onboarding & education; Onboarding specialist | no |

## Preconditions

1. Customer onboarding has stated which integrations the customer-specific setup needs (scenario "No integration is built before the setup states it"; graph edge to Customer onboarding & education; `pt:journey/customer-environment-setup`, stage 1).
2. The customer's environment the integrations run in has been provided in DevOps (scenario "The integrations a new customer's setup needs are built and handed back for acceptance"; graph edge to DevOps; `pt:capability/customer-environment-and-data-migration`).
3. Before an integration is handed back: the Product engineer has approved it (scenario "An integration is not handed back until the Product engineer has approved it"; rests on the candidate mode and its reason).
4. Before an integration is handed back: DevOps has deployed it through Release deployment (scenarios "The integrations a new customer's setup needs are built and handed back for acceptance" and "An approved integration not yet deployed is not handed back"; made true by `pt:capability/release-deployment`; Product Development 9).

## Guarantees

1. On a stated setup and an environment in place, the integrations are built and the approved ones are handed back to Customer onboarding as part of the setup for the customer's acceptance ("The integrations a new customer's setup needs are built and handed back for acceptance").
2. Nothing is handed back before the Product engineer has approved it, and a declined integration does not stand ("An integration is not handed back until the Product engineer has approved it").
3. No integration is built for a setup that has not stated it ("No integration is built before the setup states it").
4. It leads no setup, records no acceptance by the customer, sets up no environment, migrates no data and deploys nothing to production ("The setup, the environment, the customer's acceptance and deployment sit elsewhere"; Decisions from review; context-map row "Product engineering | DevOps | releases").
5. It grants no access to the customer's environment ("Access to a customer's environment is not granted here"; `bss:catalog/policy/access-follows-access-policy`).
6. An integration is handed back only once approved and deployed through Release deployment; afterwards DevOps runs it and SRE supports it like the rest of the product (scenarios "The integrations a new customer's setup needs are built and handed back for acceptance" and "An approved integration not yet deployed is not handed back"; Product Development 9).
7. Contact with the customer's technical people is led and arranged by Customer onboarding & education; the customer's systems are reached only through an anti-corruption layer (scenario "The customer's people are reached through Customer onboarding & education and its systems through an anti-corruption layer"; Product Development 10; context-map design rule on external parties).
8. When an integration cannot be built, or the customer does not accept it, nothing is released or changed in production for it; that it could not be built, or was not accepted, is reported back to Customer onboarding & education, which decides with the customer what follows (scenario "An integration that cannot be built or is not accepted changes nothing in production"; third open register, pt3-047 `integration-unbuildable-or-unaccepted`, retired, 10 December 2026, with `pt-customer-experience`'s consent; *draft*).

It promises nothing about how long building takes or how customer data an integration carries is classified (open question 2).

## Error behaviour

`pt.not-found.customer-environment-not-found`, `pt.not-permitted.production-access-granted-in-identity-access-management`, `pt.provider-unavailable.cloud-or-technology-provider-unavailable` and `pt.undecided.approved-standards-not-written` exist; the other codes are new with this contract and are proposed in the notes. No scenario covers the `undecided` or `provider-unavailable` rows.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An integration is to be built and Customer onboarding has not stated it (precondition 1) | `pt.not-ready.customer-integrations-not-stated` | No integration is built (guarantee 3) | Has the Onboarding specialist state the integrations the setup needs |
| An integration is to be built and the customer's environment does not exist (precondition 2) | `pt.not-found.customer-environment-not-found` | No integration is built | Checks with DevOps whether the environment was set up |
| An integration is to be built and the customer's environment exists but has not been handed on by DevOps (precondition 2) | `pt.not-ready.customer-environment-not-ready-for-integrations` | No integration is built | Waits for the Delivery engineer's approval of the environment |
| An integration is to be handed back and the Product engineer has not approved it (precondition 3) | `pt.not-ready.customer-integration-not-approved` | Nothing is handed back (guarantee 2) | Takes the integration to the Product engineer |
| The Product engineer declines the built integration | `pt.declined.customer-integration-not-accepted` | The integration does not stand; nothing is handed back | Has the integration built again |
| A built integration is looked for and none exists | `pt.not-found.customer-integration-not-found` | Nothing is changed | Checks whether the integration was stated |
| The capability is asked to lead the setup, record the customer's acceptance, set up an environment, migrate data or deploy to production | `pt.not-permitted.setup-step-outside-integration-building` | None of it is done here (guarantee 4) | Takes it to where it sits: Customer onboarding & education, or DevOps |
| The capability is asked to grant access to the customer's environment | `pt.not-permitted.production-access-granted-in-identity-access-management` | No access is changed here (guarantee 5) | Passes an access request to Identity & access management (Business Support Team) |
| The cloud or technology provider the environment runs on is unavailable | `pt.provider-unavailable.cloud-or-technology-provider-unavailable` | No integration is recorded as built | Tries again; a failing product is handled as a product incident |
| The customer's system the integration connects to cannot be reached | `pt.provider-unavailable.customer-system-not-reachable` | No integration is recorded as built | Tries again; tells the Onboarding specialist |
| An integration is to be handed back and it has not been deployed through Release deployment (precondition 4) | `pt.not-ready.customer-integration-not-deployed` | Nothing is handed back (guarantee 6) | Passes the approved integration to DevOps as a release |
| The customer's technical people are to be contacted directly from Product engineering | `pt.not-permitted.customer-contact-led-in-onboarding` | No contact is made here (guarantee 7) | Asks Customer onboarding & education to arrange it |
| It must be said how customer data an integration carries is classified or what privacy requires of it | `pt.undecided.integration-customer-data-handling-rules` | Open: no rule is linked | Stops and raises the open question (open question 2) |
| A choice in the integration must be checked against an approved standard and none is written | `pt.undecided.approved-standards-not-written` | Nothing is recorded as meeting a standard | Stops and raises the open question with Standards (Management Team) (open question 6) |

## Rules enforced

- `bss:catalog/policy/access-follows-access-policy`: guarantee 5.
- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: reaches customer data an integration carries or holds; it shows in no precondition or guarantee yet (open question 2).
- Precondition 3 and guarantee 2 rest on the candidate mode in the graph, not on a catalog rule. Guarantee 4 rests on a domain-map decision and a context-map row for which no policy entry exists.

## Related capabilities

Edges within `pt:journey/customer-environment-setup`. Report only; proposed, not in a graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/customer-integration-building` | requires | `pt:capability/customer-onboarding` | Precondition 1 holds only because Customer onboarding stated the integrations (stage 1; graph edge to Customer onboarding & education) |
| `pt:capability/customer-integration-building` | requires | `pt:capability/customer-environment-and-data-migration` | Precondition 2 holds only because that capability provided the environment the integrations run in (its contract's output; graph edge to DevOps) |
| `pt:capability/customer-integration-building` | precedes | `pt:capability/billing-integration-operation` | Stage 4 before stage 5. Mere order |
| `pt:capability/customer-integration-building` | requires | `pt:capability/release-deployment` | Every change bound for production, customer integrations included, is deployed through Release deployment before hand-back (decisions-steward-survey, Product Development 9; the graph's edge) |

Not yet in the graph (Product Development 9): a release stage in `pt:journey/customer-environment-setup` before the hand-back, using `pt:capability/release-deployment`; `pt:capability/customer-integration-building` precedes `pt:capability/release-deployment`, and `pt:capability/customer-onboarding` (hand-back) requires `pt:capability/release-deployment`.

## Links

- Capability entry: [`../capabilities/customer-integration-building.md`](../capabilities/customer-integration-building.md)
- Specification: [`../specifications/customer-integration-building.feature`](../specifications/customer-integration-building.feature)
- Rules: [`access-follows-access-policy`](../../../business-support/knowledge-catalog/policies/access-follows-access-policy.md), [`retention-schedule-and-legal-holds-reach-everything`](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)
- Decisions (domain map "Decisions from review" row, ADR or DDR): Product Team domain map, "Where does customer-specific setup sit when a new customer starts (configuration, data migration, integration, customer acceptance)?"
- Cross-domain contracts it relies on: none written. The row "Customer onboarding & education | Product engineering | Integration work for a new customer's setup" has no contract; by the existing practice its "From" side, Customer onboarding & education, owns what is exposed and would write it (open question 3).

## Open questions

Question 1 was for the steward; the rest are parked.

1. **How the customer's technical people and systems are reached.** Settled on 7 December 2026 (Product Development 10): Customer onboarding & education leads and arranges contact with people; Product engineering connects to the customer's systems on its own external-party row through an anti-corruption layer. The row is not yet in the context map. Needs agreement from `pt-customer-experience`.
2. **Data handling rules for customer data an integration carries** (classification, privacy): not linked. No law is stated.
3. **What the integration request must hold**, and the cross-domain contract for the context-map row.
4. **An integration that cannot be built, or that the customer does not accept.** Settled (third open register, pt3-047, 10 December 2026): nothing is released or changed in production; Customer onboarding & education decides with the customer what follows (guarantee 8). `pt.undecided.integration-unbuildable-or-unaccepted` is retired, and the gap on stage 6 of `pt:journey/customer-onboarding` it names can be cleared by the steward.
5. **Release and running.** Settled on 7 December 2026 (Product Development 9): it is deployed through Release deployment before the hand-back; DevOps runs it and SRE supports it. Needs agreement from `pt-customer-experience`.
6. **Which approved standards bind an integration**; none is written.
7. **What the Product engineer approves**, and whether another role's view is a condition.
8. **Which contract an integration is built to**: the graph's mode reason says "to the contract", and none is named.
