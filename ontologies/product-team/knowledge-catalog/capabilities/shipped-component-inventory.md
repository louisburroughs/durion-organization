---
id: pt:catalog/capability/shipped-component-inventory
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/shipped-component-inventory]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 6)
  - pt:catalog/policy/team-records-the-components-its-product-ships
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - bss:catalog/contract/open-source-licence-advice
  - bss:catalog/contract/licence-clearance-recording
  - tech:catalog/contract/licence-clearance-record-keeping
  - tech:catalog/contract/recommendation-and-adoption-register
---

# Shipped component inventory

Recording which third-party and open-source components and versions the product ships, using the Technical Team's tooling. In the journey *Licence clearance of a third-party or open-source component* (`bss:journey/open-source-licence-clearance`) it shows the component a team wants to ship when licence advice is asked for (stage 1), and it is updated once the component is adopted (stage 4).

This is a candidate capability (`props.status: candidate`, `basis: map` in the graph). Nothing in this entry is agreed until its steward approves it.

## Where it sits

Subdomain **Product engineering**, in the Product Team's **Product Development** domain (`pt:subdomain/product-engineering`). The domain map's decision: "Who records the third-party and open-source components the product ships? **The Product Team**, using tooling from the Technical Team" ([policy](../policies/team-records-the-components-its-product-ships.md)).

The graph relates the capability to:

- **Security operations & incident response** (Business Support Team): adopters of a shared component are found from each team's shipped-component inventory, so that one vulnerability notice reaches them (Data Management & Security 6). The context-map row is drawn.
- **Reusable frameworks & components** (Technical Team): "the one register of recommended components and packaged innovations and who adopted them". A context-map row is drawn for it; the Product engineer records the team's adoptions there (third open register, R-28); the register is not this record ([`tech:catalog/policy/one-register-of-recommendations-and-adoptions`](../../../technical/knowledge-catalog/policies/one-register-of-recommendations-and-adoptions.md), point 3).

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Product engineer (`pt:role/product-engineer`).
- **Contributing:** Delivery engineer (`pt:role/delivery-engineer`): generation of the component inventory in the build pipeline.
- **Named on stages 1 and 4 of the licence clearance journey:** Product engineer.

## How it is done

Candidate, from the graph: **mode** deterministic; **provider** in-house. Reason given: "The build tooling generates the component list from the code with no judgement; a role owns the tooling configuration."

## Starts when

- The product is built: the build tooling generates the list from the code (graph mode reason; `pt:journey/component-and-dependency-upkeep`, stage 1).
- A component is added, upgraded, replaced or removed (`pt:journey/component-and-dependency-upkeep`, stage 5; `pt:journey/vulnerability-remediation`, stage 5).
- In the licence clearance journey: a team wants to use or ship a third-party or open-source component (journey trigger, stage 1), and later the component is adopted (stage 4).
- A vulnerability is to be matched against what the product ships (`pt:journey/vulnerability-remediation`, stage 1).

## Ends when

The inventory shows the components and versions the product ships as of its last build. In the licence clearance journey the outcome is "the component has licence advice on record and the team's decision is evidenced"; the advice and the clearance record are kept elsewhere (Intellectual property support, Business Support; licence clearance record keeping, Technical Team).

## Exceptions

Settled by a recorded decision or a catalog rule:

- **No other record stands in for it.** The Technical Team's register of recommendations and adoptions, and its licence clearance record, hold nothing about what a product ships (`tech:catalog/policy/one-register-of-recommendations-and-adoptions`, point 3; `tech:catalog/contract/licence-clearance-record-keeping`, guarantee 4); Business Support's clearance record changes no Product Team record (`bss:catalog/contract/licence-clearance-recording`, guarantee 4).
- **No licence advice is given here.** Licence advice is given in Intellectual property support, Business Support's Legal domain (`bss:catalog/contract/open-source-licence-advice`).
- **Licence advice is optional, never a gate.** A component may ship without licence advice on record; the inventory then marks it "no licence advice on record". The licence stays a legal obligation either way (third open register, pt3-047, 10 December 2026, with `bss-legal`'s consent).
- **Adoptions in the Technical Team's register** are recorded by the Product engineer (third open register, R-28, mgmt3-105), from this inventory; the register asks nothing of the team beyond the shipped-component record it already keeps. Both records travel on one widened row, Product engineering to Reusable frameworks & components (fourth open register, tech4-048 (a) and pt4-061).

Not settled; each is an open question:

- How a request for licence advice reaches Business Support: no context-map row (`bss:catalog/contract/open-source-licence-advice`, open question 1).
- Which tooling the Technical Team supplies and on which row.

## Rules it depends on

- [The team records the components its product ships](../policies/team-records-the-components-its-product-ships.md) (`pt`, application policy).
- [One register of recommendations and adoptions](../../../technical/knowledge-catalog/policies/one-register-of-recommendations-and-adoptions.md) (`tech`, application policy), point 3.

## Used by

| Journey | Stage |
| --- | --- |
| `bss:journey/open-source-licence-clearance` | 1, Request for licence advice; 4, Adoption and register update |
| `pt:journey/vulnerability-remediation` | 1 and 5 |
| `pt:journey/component-and-dependency-upkeep` | 1 and 5 |
| `pt:journey/product-trade-classification` | 2 |

Other teams' journeys (from their graphs; not examined for this draft): `bss:journey/vulnerability-remediation` (2), `tech:journey/shared-component-lifecycle` (4), `tech:journey/recommendation-register-upkeep` (2), `tech:journey/component-inventory-and-dependency-watch` (2), `tech:journey/innovation-adoption-by-a-team` (4).

## Specification

[`../specifications/shipped-component-inventory.feature`](../specifications/shipped-component-inventory.feature)

## Contract

[`../contracts/shipped-component-inventory.md`](../contracts/shipped-component-inventory.md) (draft)

## Open questions

1. **Licence advice before shipping.** Settled (third open register, pt3-047, 10 December 2026): advice is optional, never a gate; the inventory marks "no licence advice on record" (contract guarantee 6). `pt.undecided.licence-advice-before-shipping` retires.
2. **Hand-overs.** The rows to Security operations & incident response and to the Technical Team's register are drawn (Product Team context map lines 325 and 389), so `pt.undecided.shipped-component-inventory-handover-not-agreed` retires (third open register, pt3-047). No cross-domain contract carries either yet. A request for licence advice to Intellectual property support still has no row.
3. **The tooling.** Which Technical Team tooling generates the inventory, and on which row it reaches the team.
4. **What an entry holds** beyond component and version, for instance its licence or clearance status.
5. **How long the inventory is kept**: the retention schedule sets no period.
6. **Outside law** on disclosing the components a product ships, for instance to customers or under export control (US federal; Canada): no source in the RAG.
