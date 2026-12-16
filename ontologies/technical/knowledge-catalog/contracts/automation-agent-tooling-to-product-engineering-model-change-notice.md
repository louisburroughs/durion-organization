---
id: tech:catalog/contract/automation-agent-tooling-to-product-engineering-model-change-notice
status: accepted
steward: tech:role/model-provider-watcher
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/automation-agent-tooling
  to: pt:subdomain/product-engineering
  carries: "Notice when an AI model provider changes a model or ends support"
  maps: [ontologies/technical/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md]
graph_nodes: [tech:subdomain/automation-agent-tooling, pt:subdomain/product-engineering]
sources: [ontologies/technical/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md, ontologies/technical/domain-models/domain-map.md, tech:catalog/policy/model-providers-watched-in-automation-agent-tooling, tech:catalog/capability/model-provider-watch, tech:catalog/specification/model-provider-watch, tech:catalog/contract/model-provider-watch, "ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 9)", "ontologies/product-team/domain-models/decisions-steward-survey.md (Finance other 18)"]
---

# Automation & agent tooling to Product engineering, model change notice: cross-domain contract

Promises a Product Team that it is told when an AI model provider changes a model the team is known to depend on, or ends its support, and leaves everything the team then does in its product to the team.

## Context-map link realized

- Technical Team context map, section 4, Product Teams: "Automation & agent tooling | Notice when an AI model provider changes a model or ends support | Out to the team" (`ontologies/technical/domain-models/context-map.md`).
- Product Team context map, section 4, Technical Team: "Product engineering | Notice when an AI model provider changes a model or ends support | Into the Product Team" (`ontologies/product-team/domain-models/context-map.md`).

The two maps word what crosses the same way. The Technical map names no receiving subdomain; it is taken from the Product Team map.

## Owner

Automation & agent tooling (Technical Team, AI & Agent Engineering) owns the meaning of the notice. Product engineering (Product Team) is its customer and owns what follows in the product. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

Source capability: `tech:capability/model-provider-watch`. Receiving journeys: `pt:journey/ai-model-change` (stage 1) and `pt:journey/external-change-into-roadmap` (stage 1); in `pt:journey/team-vendor-exit` (stage 1) the receiving roles sit in other subdomains, and Product engineering passes the notice to Purchasing & outside services and SRE inside the team (Product Team decisions-steward-survey, Finance other 18). Receiving role by task (R-08, The Board, fourth open register, 11 December 2026, tech4-086): the Product engineer (`pt:role/product-engineer`) for a model change or end of support affecting a product's model integration; the Team purchasing coordinator (`pt:role/team-purchasing-coordinator`), with the Site reliability engineer (`pt:role/site-reliability-engineer`) contributing, for a provider exit touching the team's vendor account. The sender stays the Model provider watcher (`tech:role/model-provider-watcher`).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The model change notice | Which model is affected and what the provider announced (a change, a deprecation or an end of support) | no | When the provider's announcement is detected and the team is known to depend on the model (watch contract, guarantee 1). *Proposed:* Open: how soon (open question 3) |
| *Proposed.* Migration guidance | Open: whether it is part of the notice (open question 3) | no | Open |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Which models the team's product depends on | The AI models the Product Team records with the components it ships, read by the watch from the product's shipped-component record; not kept in the one register (Technical decisions-steward-survey, Architecture & Standards 9; Finance other 18). *Proposed:* Open: whether this row or another carries it (open question 2) | no | To tell the team |

## Permitted interactions

Kind of interface: a **service** to the Product Team, as an agreed message. It is not an approval gate in either direction: the notice obliges the team to no action, and the team needs nobody's leave to act on it or not.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Automation & agent tooling | Tell a team known to depend on a model what the provider announced | Change anything in a product; choose the team's replacement; report the team's agent risk in its place; tell a team on an assumed dependency |
| Product engineering (Product Team) | Act on the notice in its own product, or not; ask what was announced | *Proposed:* Open: nothing is recorded that the Product Team may not do. Its own report of its agents' risk to Enterprise risk stays its own |
| Either side | | Treat a notice as a mandatory change: only a change the Management Team has declared mandatory binds (Technical domain map, Decisions from review) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| *Proposed.* Model change notice | Technical Team | Proposed term; not yet in a glossary |
| AI model provider | Technical Team | In the glossary (draft); the external party of the Technical context map |
| End of support (of a model) | Technical Team | In the glossary (draft), in the domain map's wording |
| *Proposed.* Team known to depend on a model | Technical Team | Proposed term; a dependency is known from the product's shipped-component record |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* A notice is asked about and no provider announcement has been detected for the model | `tech.not-found.no-provider-announcement` | Checks which model and provider are meant |
| A team expected a notice and its shipped-component record does not name the model | `tech.not-found.no-team-known-to-depend-on-model` | The team records the model with the components it ships; *Proposed:* it follows its own provider's announcements meanwhile |
| The team asks through this link for a change to its product, a choice of replacement or a risk report | `tech.declined.outside-model-provider-watch` | Does it itself, in its own product; reports its own risk |
| *Proposed.* It is needed how soon a notice comes or whether guidance comes with it | `tech.undecided.model-notice-timing-and-guidance` | Stops and raises the open question |

## Links

- Capability contracts on each side: [`model-provider-watch.md`](model-provider-watch.md); Product Team: [`production-ai-agent-oversight`](../../../product-team/knowledge-catalog/contracts/production-ai-agent-oversight.md) takes the notice as an input (through Product engineering); [`team-vendor-exit-planning`](../../../product-team/knowledge-catalog/contracts/team-vendor-exit-planning.md) takes the notice as an input and records that no row carries it to its subdomain.
- Specifications: [`../specifications/model-provider-watch.feature`](../specifications/model-provider-watch.feature)
- Rules: [`../policies/model-providers-watched-in-automation-agent-tooling.md`](../policies/model-providers-watched-in-automation-agent-tooling.md)
- Decisions: Technical domain map, Decisions from review, "Who watches the risk from AI agents and from the AI model providers they depend on?"

## Open questions

1. Decided: the notice reaches Purchasing & outside services and SRE inside the team, from Product engineering (Finance other 18). Which Product engineering capability passes it on is the Product Team's.
2. Decided: the watch reads the product's shipped-component record (Architecture & Standards 9; Finance other 18). Open: whether this row, which is one-way, or another row carries the record.
3. How soon a team is told, and whether migration guidance is part of what crosses.
4. Closed: the Product Team side is stated in `pt:catalog/contract/production-ai-agent-oversight`, Inputs row "A model change notice" (`pt-product-development`). Whether the watch reads the shipped-component record on this row or another stays open (open question 2).
