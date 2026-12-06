---
id: pt:catalog/contract/catalog-change-control
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: pt:capability/catalog-change-control
graph_nodes: [pt:capability/catalog-change-control]
sources:
  - pt:catalog/capability/catalog-change-control
  - pt:catalog/specification/catalog-change-control
  - pt:catalog/policy/catalog-updated-before-behavior-changes
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/feature-implementation
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - guidelines/product-ontology/03-knowledge-authority.md
---

# Catalog change control: capability contract

Promises the team, and Product engineering in particular, that a change of meaning is recorded in the catalog, checked with the validation tooling and approved by the Catalog steward before contracts, tests, code or tool metadata follow it, and that planned work needing behaviour the catalog does not describe is not confirmed ready. It sits in **Catalog stewardship & change control** (Product Team, Product Ontology). Written for `pt:journey/feature-delivery`, stage 2. The grouping of inputs and outputs, and the name "catalog update", are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The approved change of meaning | The catalog entries whose meaning is to change, and how, as approved | Catalog stewardship & change control (Meaning approval, `pt:capability/meaning-approval`). Open: who approves (open question 1) | no | always, for an update |
| The planned work, in this journey | The work the team has planned, and the behaviour it needs | Project management (Work planning, stage 1). Open: no context-map row carries it to this subdomain (open question 4) | no | in `pt:journey/feature-delivery` |
| The validation tooling | The checks run on the ontology | Ontology quality & validation tooling (Technical Team; row "ontology validation tooling") | no | always, for an update |
| The approval or decline | That the Catalog steward approves or declines the prepared update | Catalog steward | no | always, before an update stands |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The catalog update, prepared | The changed entries, not yet standing, with the result of the checks | Catalog steward | no |
| The updated catalog | The approved change recorded in the catalog | Catalog stewardship & change control; Contracts & MCP tool catalog (row "rules to enforce"); Change impact tracing (`pt:capability/change-impact-tracing`) | no |
| Whether the catalog is ready for the planned work | That the approved catalog describes the behaviour the planned work needs, or not | Product engineer; Contract and tool curator. Open: no row carries it to Product engineering (open question 4) | no |

## Preconditions

1. Before an update is prepared: the change of meaning has been approved (scenario "The catalog is updated before the product's behaviour changes"; made true by Meaning approval; guide 3, step 2).
2. Before an update stands: the ontology has been checked with the validation tooling and the Catalog steward has approved the update (scenarios "The updated ontology is checked with the validation tooling" and "A catalog update stands only once the Catalog steward has approved it"; graph mode reason).

## Guarantees

1. The catalog records the change before contracts, tests, code and tool metadata are updated; none of them changes ahead of it (scenario "The catalog is updated before the product's behaviour changes"; `pt:catalog/policy/catalog-updated-before-behavior-changes`).
2. No update stands without the Catalog steward's approval; a declined update leaves the catalog unchanged (scenario "A catalog update stands only once the Catalog steward has approved it").
3. The result of the validation checks is before the Catalog steward when the update is put for approval (scenario "The updated ontology is checked with the validation tooling").
4. Planned work needing behaviour the approved catalog and contracts do not describe is not confirmed ready, and is not built until the catalog has been updated (scenario "Planned work is not built on behaviour the catalog does not describe").
5. An ordinary implementation fix that changes no business meaning is not held for a catalog change (scenario "An ordinary implementation fix needs no catalog change").
6. It changes no contract, test, code or tool metadata itself; those are updated where they are held (guide 3, step 5; graph role edges). No scenario.

## Error behaviour

Codes marked *new* are reported in the run's notes for the team's `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An update is asked for a change of meaning that has not been approved | `pt.not-ready.change-of-meaning-not-approved` (*new*) | Nothing is prepared on it | Take the change to Meaning approval |
| Who must approve the change of meaning is needed and not decided | `pt.undecided.approver-of-meaning-not-defined` (existing) | Nothing is recorded as approved on an assumed authority | Stop and raise the open question (open question 1) |
| A prepared update is to stand and the Catalog steward has not approved it | `pt.not-ready.catalog-update-not-approved` (*new*) | The catalog is unchanged (guarantee 2) | Take the update to the Catalog steward |
| The Catalog steward declines an update | `pt.declined.catalog-update-not-accepted` (*new*) | The update does not stand | Change it and put it again |
| A prepared update is looked for and none exists | `pt.not-found.catalog-update-not-found` (*new*) | Nothing is changed | Check which update is meant |
| The validation tooling cannot be run | `pt.provider-unavailable.validation-tooling-unavailable` (*new*) | No result of checks is given; the update is not put for approval as checked | Restore the tooling and check again |
| The checks find a fault in the update | `pt.undecided.validation-fault-handling` (*new*) | The result is recorded with the update; nothing else is assumed | Stop and raise the open question (open question 2) |
| Planned work needs behaviour the approved catalog and contracts do not describe | `pt.not-ready.behaviour-not-in-approved-catalog` (existing) | Not confirmed ready; the behaviour is not built (guarantee 4) | Take the change through Meaning approval and this capability |
| Whether a change is a change of meaning or an ordinary fix is disputed | `pt.undecided.change-of-meaning-or-fix` (*new*) | Nothing is held or released on an assumption | Stop and raise the open question (open question 3) |

## Rules enforced

- `pt:catalog/policy/catalog-updated-before-behavior-changes`: guarantees 1, 4 and 5.
- `pt:catalog/invariant/consensus-not-voting`: where the team itself approves a change of meaning, it does so by consensus; who approves is open (open question 1).
- Precondition 2 and guarantee 2 rest on the graph's candidate mode, not on a catalog rule.

## Related capabilities

Edges within `pt:journey/feature-delivery` only. Proposed; not in a graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/work-planning` | precedes | `pt:capability/catalog-change-control` | Stage 1 before stage 2. Order only: no row carries planned work here |
| `pt:capability/roadmap-item-handoff` | precedes | `pt:capability/catalog-change-control` | Stage 1 before stage 2. Order only |
| `pt:capability/catalog-change-control` | precedes | `pt:capability/contract-definition` | Same stage; guide 3 orders the catalog update before the contracts. Not `requires`: a contract may enforce rules already in the catalog |

## Links

- Capability entry: [`../capabilities/catalog-change-control.md`](../capabilities/catalog-change-control.md)
- Specification: [`../specifications/catalog-change-control.feature`](../specifications/catalog-change-control.feature)
- Rules: [`../policies/catalog-updated-before-behavior-changes.md`](../policies/catalog-updated-before-behavior-changes.md); [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md)
- Decisions: Product Team domain map, Decisions from review, "Where does the method for checking that an ontology rule is right, not only consistent, come from?" (the method from the Technical Team, the review in this subdomain; not this capability, but the same pattern for tooling).
- Cross-domain contracts it relies on: none written. The Technical Team's row "ontology validation tooling" has no cross-domain contract yet (the Technical Team's to write); [`contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog`](contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog.md) carries what follows the catalog to Product engineering.

## Open questions

1. Who approves a change of meaning (entry, open question 1).
2. What follows a fault found by the validation tooling (entry, open question 2).
3. Where the line falls between a change of meaning and an ordinary fix (entry, open question 3).
4. No row carries planned work into this subdomain, or readiness back to Product engineering (entry, open question 4).
5. Whether the team must use the Technical Team's validation tooling (entry, open question 5).
