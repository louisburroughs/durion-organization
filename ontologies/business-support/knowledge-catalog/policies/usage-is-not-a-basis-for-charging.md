---
id: bss:catalog/policy/usage-is-not-a-basis-for-charging
status: accepted
steward: bss:role/service-demand-analyst
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [bss:subdomain/service-usage-demand-reporting, bss:capability/demand-and-capacity-planning, bss:capability/service-usage-recording, bss:capability/team-usage-reporting]
rule_kind: application-policy
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, mgmt:rag/organizational-operating-model]
---

# Usage is for planning capacity, never a basis for charging a team

What each team uses of Business Support's services is recorded and reported transparently so that Business Support can plan its capacity. It is never used to charge a team: Business Support is funded by an agreed percentage of total company profits, and teams are not charged for its services.

Two things follow from the recorded sources:

1. **For planning.** Usage, and the view of demand made from it, serve the planning of Business Support's capacity.
2. **Not for charging.** No charge to a team is worked out from its usage or from the demand view.

## Where the rule is recorded

- Domain map, Service Management: "Business Support is funded by an agreed percentage of total company profits, so teams are **not charged** for services." (`ontologies/business-support/domain-models/domain-map.md`, "Service Management")
- Domain map, Service usage & demand reporting: "What each team uses, reported transparently, to plan Business Support's capacity (not to charge teams)" (same file, subdomain table)
- Domain map, Scope decisions, "Funding": "An agreed percentage of total company profits. No charges to teams."
- Context map, design principle 1: "Business Support is funded by an agreed share of total profits, so services are not charged" (`ontologies/business-support/domain-models/context-map.md`)
- Operating model (evidence, a working draft): the Business Support Team's funding is an "Agreed percentage of total profits; transverse enablement." (`mgmt:rag/organizational-operating-model`)

## Why it is a policy, not an invariant

It is a choice about how Durion funds Business Support, recorded in a domain map that is itself `status: draft`. It could be changed by a decision. It is classified `application-policy`.

## Scope

It governs every capability in Service usage & demand reporting: Service usage recording, Team usage reporting, and Demand and capacity planning.

## Open questions

1. How Business Support's capacity needs feed into the agreement on its percentage of total company profits is not decided (gap in `bss:journey/demand-and-capacity-planning`, stage "Fit with Business Support's budget").
2. Whether a product's P&L may carry any allocation of Business Support's cost, and whether usage may inform such an allocation, is not stated in these sources. It is a question for Product economics & profit participation and the Management Team, not settled here.
