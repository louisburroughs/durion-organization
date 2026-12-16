---
id: tech:catalog/contract/automation-agent-tooling-to-customer-success-accounts-tools-that-automate-customer-off-boarding
status: accepted
steward: tech:role/off-boarding-automation-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/automation-agent-tooling
  to: pt:subdomain/customer-success-accounts
  carries: "Tools that automate customer off-boarding"
  maps: [ontologies/technical/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md]
graph_nodes: [tech:subdomain/automation-agent-tooling, pt:subdomain/customer-success-accounts]
sources: [ontologies/technical/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md, ontologies/technical/domain-models/domain-map.md, pt:catalog/policy/team-carries-out-customer-off-boarding, tech:catalog/capability/customer-off-boarding-automation-tooling, tech:catalog/specification/customer-off-boarding-automation-tooling, tech:catalog/contract/customer-off-boarding-automation-tooling, pt:catalog/contract/customer-off-boarding]
---

# Automation & agent tooling to Customer success & accounts, tools that automate customer off-boarding: cross-domain contract

Promises a Product Team that the off-boarding tools it is offered were built to the process Business Support supplied and approved by a person, and leaves the running of them, and every off-boarding, to the team.

## Context-map link realized

- Technical Team context map, section 4, Product Teams: "Automation & agent tooling | Tools that automate customer off-boarding | Out to the team" (`ontologies/technical/domain-models/context-map.md`).
- Product Team context map, section 4, Technical Team: "Customer success & accounts | Tools that automate customer off-boarding | Into the Product Team" (`ontologies/product-team/domain-models/context-map.md`).

The two maps word what crosses the same way. The Technical map names no receiving subdomain; it is taken from the Product Team map.

## Owner

Automation & agent tooling (Technical Team, AI & Agent Engineering) owns the tools and what they are said to do. Customer success & accounts (Product Team) is its customer: it carries out off-boarding and runs the tools on its own product. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

Source capability: `tech:capability/customer-off-boarding-automation-tooling`. Receiving capability: `pt:capability/customer-off-boarding` (its contract takes "The tools that automate off-boarding" as an input; whether they are needed is open there).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The approved off-boarding tools | Tools a Product Team can run on its own product, built to the supplied off-boarding process | no | Once the Off-boarding automation engineer has approved them (tooling contract, guarantees 2 and 3) |
| Which process the tools were built to | The off-boarding process, as supplied from Contract support, that the tools follow | no | With the tools |
| *Proposed.* A revised version | Open: how a team learns of one (open question 3) | no | Open |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* Nothing is recorded as flowing back on this row | The row is one-way, out to the team | no | Open: a fault report, and feedback from running the tools (open question 3) |

## Permitted interactions

Kind of interface: a **service** to the Product Team (an open host service: tools published once, adopted by choice). It is not an approval gate in either direction: the Technical Team approves no off-boarding, and a team needs nobody's leave to use the tools or not.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Automation & agent tooling | Make approved tools available; say which process they follow | Run the tools on a product; return, keep or delete a customer's data; carry out or approve an off-boarding; offer tools a person has not approved |
| Customer success & accounts (Product Team) | Run the tools on its own product; carry off-boarding out without them | *Proposed:* Open: nothing is recorded that the Product Team may not do. The off-boarding process, the data rules and the approval of a case stay as the Product Team's own contract states them |
| Either side | | Treat the tools as changing the off-boarding process or the data rules: those are Business Support's (Contract support; Records management & retention) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Off-boarding process | Product Team | Defined there from the domain-map decision |
| *Proposed.* Off-boarding tools | Technical Team | Proposed term; not yet in a glossary |
| Customer off-boarding | Product Team | |
| Tools-development sandbox | Technical Team | In the glossary; where the tools are built and tested |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| Tools are asked for and none have been approved | `tech.not-ready.off-boarding-tools-not-approved` | *Proposed:* Carries the process out without them meanwhile; asks again later |
| Tools are asked for and none exist | `tech.not-found.no-off-boarding-tools-available` | *Proposed:* Checks with Contract support whether the process has been supplied |
| The team asks through this link for the Technical Team to run the tools, carry out an off-boarding or handle a customer's data | `tech.declined.outside-off-boarding-tooling` | Runs the tools itself, on its own product |
| *Proposed.* A fault report or a notice of a revised version is to cross and no agreed link carries it | `tech.undecided.off-boarding-tools-release-and-fault-route` | Either side stops and raises the open question |
| *Proposed.* It is needed which steps the tools automate | `tech.undecided.off-boarding-steps-to-automate` | Either side stops and raises the open question; the steps stay with a person meanwhile |

## Links

- Capability contracts on each side: [`customer-off-boarding-automation-tooling.md`](customer-off-boarding-automation-tooling.md); Product Team: [`customer-off-boarding`](../../../product-team/knowledge-catalog/contracts/customer-off-boarding.md).
- Specifications: [`../specifications/customer-off-boarding-automation-tooling.feature`](../specifications/customer-off-boarding-automation-tooling.feature)
- Rules: [`team-carries-out-customer-off-boarding`](../../../product-team/knowledge-catalog/policies/team-carries-out-customer-off-boarding.md), [`../policies/tools-development-sandboxes-are-non-production.md`](../policies/tools-development-sandboxes-are-non-production.md)
- Decisions: Technical domain map, Decisions from review, "Who owns the end of a customer subscription (off-boarding)?" and "Which subdomains hold customer off-boarding in each team?"

## Open questions

1. Whether the tools are a condition of off-boarding, and what a team does while none exist (open question 1 of the Product Team's off-boarding contract).
2. Whether the tools also go to DevOps, which closes the customer's environment and returns or deletes the data (`pt:journey/customer-environment-closure`, stage 3, uses the tooling capability); the row ends in Customer success & accounts.
3. Whether anything comes back on this link (a fault report, feedback), and how a team learns of a revised version.
4. Which steps the tools automate and which stay with a person.
5. Needs agreement from `pt-customer-experience` and `pt-product-development`: the Product Team side is stated only as its context map, its policy and its off-boarding contract state it.
