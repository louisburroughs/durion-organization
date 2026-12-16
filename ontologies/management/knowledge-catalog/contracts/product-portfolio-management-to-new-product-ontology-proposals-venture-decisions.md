---
id: mgmt:catalog/contract/product-portfolio-management-to-new-product-ontology-proposals-venture-decisions
status: accepted
steward: mgmt:role/portfolio-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/product-portfolio-management
  to: pt:subdomain/new-product-ontology-proposals
  carries: "Proposals for new products or ontologies; decisions on new ventures, succession and failure"
  maps:
    - ontologies/management/domain-models/context-map.md
    - ontologies/product-team/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/product-portfolio-management
  - pt:subdomain/new-product-ontology-proposals
  - mgmt:capability/new-venture-authorization
sources:
  - ontologies/management/domain-models/context-map.md (section 3, Other Durion teams, Product Teams and Product portfolio management)
  - ontologies/product-team/domain-models/context-map.md (design rule 4; section 4, Management Team)
  - ontologies/management/domain-models/domain-map.md (Product portfolio management)
  - ontologies/product-team/domain-models/domain-map.md (New product & ontology proposals)
  - mgmt:catalog/capability/new-venture-authorization
  - mgmt:catalog/specification/new-venture-authorization
  - mgmt:catalog/contract/new-venture-authorization
  - mgmt:catalog/policy/venture-authorization-reserved-to-the-management-team
---

# Product portfolio management to New product & ontology proposals, venture decisions: cross-domain contract

Promises a Product Team that a proposal it submits for a new product or ontology comes back as one recorded decision of the Management Team: authorized, or declined with reasons. It covers the venture decision only; the same row also carries succession and failure decisions, which this contract does not govern.

## Context-map link realized

The two maps word the link differently; both are quoted and neither is chosen (open question 1).

- Management context map, "Other Durion teams" (`ontologies/management/domain-models/context-map.md`): Product Teams | Product portfolio management | "Proposals for new products or ontologies; decisions on new ventures, succession and failure" | Two-way.
- Product Team context map, section 4, Management Team (`ontologies/product-team/domain-models/context-map.md`): New product & ontology proposals | "proposals ⇄ venture, succession & failure decisions" | Two-way.

The row is two-way. The proposal is the Product Team's to expose; this contract is written from the side that owns the decision.

## Owner

Product portfolio management subdomain, Strategy & Governance domain, Management Team. It owns the meaning of the venture decision. New product & ontology proposals (Product Evolution domain, Product Team) is the other side: it owns the proposal. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

Source capability: `mgmt:capability/new-venture-authorization`. On the Product Team side the graph has `pt:capability/new-venture-proposal` and `pt:capability/authorized-venture-handover`.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The venture decision | Authorized, or declined | no | When the Management Team has decided (new venture authorization contract, guarantees 1, 2 and 4) |
| The reasons for a decline | Why the proposal was not authorized | no | With a decision to decline (guarantee 2) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The venture proposal | A proposal for a new product or ontology, made by the proposing team's consensus, carrying the opportunity assessment, the proposed ontology and the business model outline (Product Team glossary, "Venture proposal"). Whether every proposal needs a proposed ontology is open (`pt:catalog/contract/new-venture-proposal`, open question 2) | no | Before anything is evaluated or decided (new venture authorization contract, precondition 1) |

## Permitted interactions

Kind of interface: a reserved decision, returned as an agreed message. The venture decision is one of the explicit reserved decisions (Product Team context map, design rule 4; `mgmt:catalog/policy/venture-authorization-reserved-to-the-management-team`). It is not a routine approval gate: it concerns a new venture only, and nothing a team decides about its existing product passes through it.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| New product & ontology proposals (Product Team) | Submit a proposal for a new product or ontology, and read the decision and the reasons for a decline | Treat its own agreement to propose as an authorization, or replace its product mandate with a new product |
| Product portfolio management | Return the Management Team's decision, with reasons for a decline | Return an evaluation as if it were a decision, or decide anything about the proposing team's existing product through this link |
| Product portfolio management | | Change the proposal: it is the team's |

Whether a team may contest a decline or submit the proposal again is Open (open question 2).

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Product portfolio management | Management | |
| Portfolio | Management | Always the product portfolio |
| Venture | Management | Used in both maps and the operating model; in the glossary |
| Venture proposal | Product Team | "Proposal for a new product or ontology" in the maps; in the glossary; the Product Team owns its meaning (also in the Management glossary) |
| *Proposed.* Venture decision | Management | *Proposed* name for "decisions on new ventures"; authorized, or declined with reasons; in the glossary, proposed name |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A decision is asked for and no proposal has been submitted | `mgmt.not-ready.venture-proposal-not-submitted` | The team submits the proposal |
| A decision is asked for and the Management Team has not decided | `mgmt.not-ready.venture-decision-not-made` | The team waits; the proposal is neither authorized nor declined |
| *Proposed.* A decision is asked for a proposal the portfolio's record does not hold | `mgmt.not-found.venture-decision-not-found` | The team checks whether the proposal was submitted |
| Something that needs an authorized venture is asked for a declined proposal | `mgmt.declined.venture-not-authorized` | The team reads the reasons |
| A proposal is treated as authorized without the Management Team's decision | `mgmt.not-permitted.venture-authorization-outside-management-team` | The team submits the proposal for decision |

## Links

- Capability contracts on each side: Product portfolio management: [`new-venture-authorization`](new-venture-authorization.md). Product Team: [`new-venture-proposal`](../../../product-team/knowledge-catalog/contracts/new-venture-proposal.md).
- Specifications: [`../specifications/new-venture-authorization.feature`](../specifications/new-venture-authorization.feature)
- Rules: [`../policies/venture-authorization-reserved-to-the-management-team.md`](../policies/venture-authorization-reserved-to-the-management-team.md)
- Decisions: none in a "Decisions from review" table names this link; the Management domain map's Product portfolio management row and the operating model ("Product evolution and succession") state where the decision sits; steward survey, Strategy & Governance 1 and 12 (the decision is the Management Team's consensus; a proposal from any team carries all three parts).

## Open questions

1. The two maps word the row differently (quoted above). Neither is chosen.
2. Whether a team may contest a decline or submit a declined proposal again.
3. Succession and failure decisions travel on the same row and are not covered here; whether one contract or three is wanted is for the steward of the row.
4. Needs agreement from `pt-product-evolution`: this contract states the Product Team's side only as the maps state it. `pt-product-evolution` agrees the Product Team side as stated, with the Required row corrected (round 6).
