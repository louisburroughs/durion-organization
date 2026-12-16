---
id: pt:catalog/contract/shipped-component-inventory
status: accepted
steward: pt:role/product-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/shipped-component-inventory
graph_nodes: [pt:capability/shipped-component-inventory]
sources:
  - pt:catalog/capability/shipped-component-inventory
  - pt:catalog/specification/shipped-component-inventory
  - pt:catalog/policy/team-records-the-components-its-product-ships
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - bss:catalog/contract/open-source-licence-advice
  - bss:catalog/contract/licence-clearance-recording
  - tech:catalog/contract/licence-clearance-record-keeping
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 6)
---

# Shipped component inventory: capability contract

Promises the Product Team, and whoever needs to know what a product ships, that the team's own inventory records the third-party and open-source components and versions in the product as of its last build, generated from the code, and that no other record is used in its place. Written for `bss:journey/open-source-licence-clearance`, stages 1 and 4; the capability's other journeys were read for inputs and triggers only. It sits in **Product engineering** (`pt:subdomain/product-engineering`). Roles are accepted (approval round 4a); the grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The product's code at a build | The code from which the components and versions are read | Product engineering; the build pipeline run in DevOps (Delivery engineer, graph contributing edge) | no | always |
| The inventory tooling | The tooling that generates the list, and its configuration | Technical Team (decision: "using tooling from the Technical Team"). *Proposed:* Open: on which row (open question 3); the configuration is owned by a role (graph mode reason) | no | always |
| The question asked of the inventory | Which component or version is asked about | The team; Product engineer. Security operations & incident response, on the row "Product engineering \| Dependency-watch findings and shipped-component inventory" (Data Management & Security 6) | no | when the inventory is read |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The shipped component inventory | The third-party and open-source components and versions the product ships, as of its last build | Product engineering; the team | no |
| Whether the product ships a component | That the product ships a named component or version, or does not | The team. Security operations & incident response, to find the adopters of a shared component for its single vulnerability notice (Data Management & Security 6). The Technical Team's register, for the team's adoption record, which the Product engineer records (third open register, R-28). Both rows are drawn (Product Team context map; third open register, pt3-047) | no |
| Whether licence advice is on record | For each component, licence advice on record, or "no licence advice on record" | The team; Product engineering | no |

## Preconditions

1. To generate the inventory: the product is built with the Technical Team's inventory tooling (scenario "The inventory is generated from the product's code when it is built"; `pt:catalog/policy/team-records-the-components-its-product-ships`, point 2).

## Guarantees

1. After each build the inventory records the third-party and open-source components and versions the product ships, generated from the code with no judgement (scenario "The inventory is generated from the product's code when it is built"; graph mode reason).
2. A component added, upgraded or removed is shown as changed once the product is next built (scenario "The inventory shows a component once the product is built with it").
3. What the product ships is answered from the team's own inventory; neither the Technical Team's register of recommendations and adoptions nor a licence clearance record is used in its place (scenario "No other record stands in for the team's inventory"; `tech:catalog/policy/one-register-of-recommendations-and-adoptions`, point 3).
4. Adopters of a shared component are found from the team's own inventory: the question whether the product ships the component comes from Security operations & incident response, and the answer comes from the inventory (scenario "Adopters of a shared component are found from the team's own inventory"; Data Management & Security 6).
5. It gives no licence advice, records no licence clearance and decides nothing about whether a component may be used (`bss:catalog/contract/open-source-licence-advice`; capability entry, Exceptions; no scenario).
6. Licence advice is an optional input, never a gate on shipping: a component may ship without it, and the inventory then marks it "no licence advice on record". The component's licence stays a legal obligation either way (scenario "A component may ship without licence advice, and the inventory says so"; third open register, pt3-047 `licence-advice-before-shipping`, replaced by this guarantee, 10 December 2026, with `bss-legal`'s consent).

It promises nothing about who outside the team may read the inventory beyond the two drawn rows (open question 2).

## Error behaviour

New codes are proposed in the run's notes; those marked existing are defined.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* The inventory is asked for and none has been generated for the product | `pt.not-ready.shipped-component-inventory-not-generated` | Nothing is stated about what the product ships | Build the product with the inventory tooling |
| *Proposed.* The inventory tooling is not available to the team (precondition 1) | `pt.not-ready.component-inventory-tooling-not-available` | No inventory is generated; the last one stands | Ask the Technical Team for the tooling |
| A component or version asked about is not in the inventory | `pt.not-found.shipped-component-not-found` | It is stated that the product, as last built, does not ship it | Check the name and version, or build the product again |
| *Proposed.* A request for licence advice, or the advice, is to pass between the team and Intellectual property support and no agreed message carries it | `bss.undecided.licence-advice-handover-message` (existing) | Nothing crosses | Stop and raise the open question (open question 2) |
| *Proposed.* The inventory is to be disposed of and the retention schedule sets no period for it | `pt.undecided.product-records-retention-period` | Nothing is disposed of | Stop and raise the open question with Records management & retention |

## Rules enforced

- `pt:catalog/policy/team-records-the-components-its-product-ships`: precondition 1 and guarantees 1 and 3.
- `tech:catalog/policy/one-register-of-recommendations-and-adoptions`: guarantee 3 (point 3: the register is not the record of what a product ships).

## Related capabilities

Edges within `bss:journey/open-source-licence-clearance` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/shipped-component-inventory` | parallel_with | `tech:capability/component-intake` | Both at stage 1, Request for licence advice; no source orders them |
| `pt:capability/shipped-component-inventory` | parallel_with | `tech:capability/build-or-buy-evaluation` | Both at stage 1; no source orders them |
| `pt:capability/shipped-component-inventory` | precedes | `bss:capability/open-source-licence-advice` | Stage 1 before stage 2. Mere order: no row carries the request, so not `triggers` |
| `bss:capability/licence-clearance-recording` | precedes | `pt:capability/shipped-component-inventory` | Stage 3 before stage 4 (the update after adoption). Mere order: the inventory does not rest on the clearance record |
| `pt:capability/shipped-component-inventory` | parallel_with | `tech:capability/recommendation-and-adoption-register` | Both at stage 4; they are separate records and no source orders them |

## Links

- Capability entry: [`../capabilities/shipped-component-inventory.md`](../capabilities/shipped-component-inventory.md)
- Specification: [`../specifications/shipped-component-inventory.feature`](../specifications/shipped-component-inventory.feature)
- Rules: [`team-records-the-components-its-product-ships`](../policies/team-records-the-components-its-product-ships.md), [`one-register-of-recommendations-and-adoptions`](../../../technical/knowledge-catalog/policies/one-register-of-recommendations-and-adoptions.md)
- Decisions: Product Team, Management and Technical domain maps, Decisions from review, "Who records the third-party and open-source components the product ships?".
- Cross-domain contracts it relies on: [`product-engineering-to-reusable-frameworks-components-shipped-components-and-adoptions.md`](product-engineering-to-reusable-frameworks-components-shipped-components-and-adoptions.md) (draft; fifth open register, pt5-027). No context-map row links Product engineering with Intellectual property support. The row to Reusable frameworks & components (`tech:capability/recommendation-and-adoption-register`) carries both records on one widened row, "Shipped-component records, read for adoption; component adoptions recorded in the recommendation and adoption register by the adopting team's Product engineer (R-28)", out to the Technical Team (fourth open register, pt4-061 and tech4-048 (a), 11 December 2026; the cartographer widens it). Adoption still counts from this inventory, and the register asks nothing of the team beyond it (tech4-048).

## Open questions

Question 1 is for the steward; the rest are parked.

1. Whether a component may be shipped before licence advice is on record. Settled (third open register, pt3-047, 10 December 2026): yes; licence advice is optional, never a gate, and the inventory marks "no licence advice on record" (guarantee 6). `pt.undecided.licence-advice-before-shipping` is replaced by this guarantee and retires. No precondition is added, so stages 1 and 4 keep their order.
2. Security operations & incident response finds adopters from the inventory (settled, Data Management & Security 6). Both rows, to Security operations & incident response and to the Technical Team's register, are drawn (Product Team context map, rows "Product engineering \| Dependency-watch findings and shipped-component inventory" and "Product engineering \| Shipped-component records, read for adoption"), so `pt.undecided.shipped-component-inventory-handover-not-agreed` retires (third open register, pt3-047). The Product engineer records the team's adoptions in the Technical Team's register (third open register, R-28, mgmt3-105). No row carries a request for licence advice to Intellectual property support (`bss.undecided.licence-advice-handover-message`).
3. Which Technical Team tooling generates the inventory, and on which row it reaches the team.
4. What an entry holds beyond component and version (for instance licence or clearance status).
5. How long the inventory is kept: the retention schedule sets no period.
