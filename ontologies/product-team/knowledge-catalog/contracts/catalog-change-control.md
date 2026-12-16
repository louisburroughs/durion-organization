---
id: pt:catalog/contract/catalog-change-control
status: accepted
steward: pt:role/catalog-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/catalog-change-control
graph_nodes: [pt:capability/catalog-change-control]
sources:
  - pt:catalog/capability/catalog-change-control
  - pt:catalog/specification/catalog-change-control
  - pt:catalog/policy/catalog-updated-before-behavior-changes
  - pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-043.5)
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/feature-implementation
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - guidelines/product-ontology/03-knowledge-authority.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 1)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 10)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 11)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 14)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 8)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-062)
---

# Catalog change control: capability contract

Promises the team, and Product engineering in particular, that a change of meaning is recorded in the catalog, checked with the validation tooling and approved by the Catalog steward before contracts, tests, code or tool metadata follow it, and that planned work needing behaviour the catalog does not describe is not confirmed ready. It sits in **Catalog stewardship & change control** (Product Team, Product Ontology). Written for `pt:journey/feature-delivery`, stage 2. The grouping of inputs and outputs, and the name "catalog update", are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The approved change of meaning | The catalog entries whose meaning is to change, and how, as approved | Catalog stewardship & change control (Meaning approval, `pt:capability/meaning-approval`), approved under the team's decision rights (Product Ontology 1) | no | always, for an update |
| The planned work, in this journey | The work the team has planned, and the behaviour it needs | *Proposed:* Project management (Work planning, stage 1). Open: no context-map row carries it to this subdomain (open question 1) | no | in `pt:journey/feature-delivery` |
| The validation tooling | The checks run on the ontology | Ontology quality & validation tooling (Technical Team; row "ontology validation tooling") | no | always, for an update |
| The approval or decline | That the Catalog steward approves or declines the prepared update | Catalog steward | no | always, before an update stands |
| The pre-release findings | Findings of the ontology checks, documentation and permission checks, contract checks and competency tests, including stale permission entries the tool catalog refresh flags (tech4-062) | Bundle indexing and competency testing; MCP catalog generation; Technical Team checks run by the team (`pt:journey/pre-release-ontology-check`, stages 1 to 5). A Technical Team check the team adopted into its pipeline runs in Delivery pipeline operation (DevOps, `pt:capability/delivery-pipeline-operation`), and its ontology results are read here (Product Development 8). *Proposed:* Open: no row carries them from DevOps (open question 3) | no | before a release (Product Ontology 11); the pipeline's ontology results whenever an adopted check has run |
| Support's unanswered questions | Recurring questions the approved catalog does not answer | *Proposed:* Customer support (Support issue pattern capture, `pt:capability/support-issue-pattern-capture`). Open: no context-map row carries them here (open question 3) | no | before a release; their absence is itself reported (Product Ontology 11) |
| A rollback of behaviour | That a change of behaviour has been rolled back, and whether its meaning is withdrawn | *Proposed:* DevOps (Release planning and rollback). Open: no row carries it here (open question 3) | no | when a rollback happens (Product Ontology 14) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The catalog update, prepared | The changed entries, not yet standing, with the result of the checks | Catalog steward | no |
| The updated catalog | The approved change recorded in the catalog | Catalog stewardship & change control; Contracts & MCP tool catalog (row "rules to enforce"); Change impact tracing (`pt:capability/change-impact-tracing`) | no |
| Whether the catalog is ready for the planned work | That the approved catalog describes the behaviour the planned work needs, or not | *Proposed:* Product engineer; Contract and tool curator. Open: no row carries it to Product engineering (open question 1) | no |
| The pre-release report | All findings in one report, with support's unanswered questions and any missing support input as gaps | Release planning and rollback (DevOps), for the team's release decision (Product Ontology 11). *Proposed:* Open: no row carries it to DevOps (open question 3) | no |

## Preconditions

1. Before an update is prepared: the change of meaning has been approved (scenario "The catalog is updated before the product's behaviour changes"; made true by Meaning approval; guide 3, step 2).
2. Before an update stands: the ontology has been checked with the validation tooling and the Catalog steward has approved the update under the team's decision rights (scenarios "The updated ontology is checked with the validation tooling" and "A catalog update stands only once the Catalog steward has approved it"; graph mode reason; Product Ontology 1).

## Guarantees

1. The catalog records the change before contracts, tests, code and tool metadata are updated; none of them changes ahead of it (scenario "The catalog is updated before the product's behaviour changes"; `pt:catalog/policy/catalog-updated-before-behavior-changes`).
2. No update stands without the Catalog steward's approval; a declined update leaves the catalog unchanged (scenario "A catalog update stands only once the Catalog steward has approved it").
3. The result of the validation checks is before the Catalog steward when the update is put for approval (scenario "The updated ontology is checked with the validation tooling").
4. Planned work needing behaviour the approved catalog and contracts do not describe is not confirmed ready, and is not built until the catalog has been updated (scenario "Planned work is not built on behaviour the catalog does not describe").
5. An ordinary implementation fix that changes no business meaning is not held for a catalog change (scenario "An ordinary implementation fix needs no catalog change").
6. It changes no contract, test, code or tool metadata itself; those are updated where they are held (guide 3, step 5; graph role edges). No scenario.
7. A fault found by the checks is put before the approver as a finding and weighed under the team's decision rights; it stops the update only if an approved standard, or a check the team adopted into its own pipeline, makes it blocking (scenario "A fault found by the checks is a finding weighed under the team's decision rights"; Product Ontology 10).
8. Before a release, all findings are gathered into one pre-release report for Release planning and the team's release decision; a recurring unanswered support question is reported as a gap now, and missing support input as a separate gap (scenarios "The findings before a release are gathered into one report", "Support's unanswered questions are gaps in the pre-release report" and "Missing support input is a gap of its own"; Product Ontology 11). A stale permission entry (a `permissions.yaml` entry for an operation the current OpenAPI document no longer has, or not in that form) that the Technical Team's tool catalog refresh flags is named in the report as a finding; no tool is made from it, the refresh neither edits nor deletes it, and it stops delivery only if an approved standard or a check the team adopted makes it blocking (scenario "A stale permission entry is a finding in the pre-release report"; fourth open register, tech4-062, option A).
9. When a change of behaviour is rolled back, the catalog keeps the changed meaning unless the meaning is withdrawn (scenario "A rollback of behaviour leaves the catalog unless the meaning is withdrawn"; Product Ontology 14).
10. A change is a change of meaning when it alters the wording of an accepted catalog entry, the outcome of an accepted specification scenario, or a contract guarantee; anything else is an ordinary fix. If the team disputes which it is, the team settles it by consensus under its decision rights (row 130, Consensus decisions & escalation to Catalog stewardship & change control), and until then the change is treated as a change of meaning, so the catalog is updated first (scenarios "A change that alters approved wording, a scenario's outcome or a guarantee is a change of meaning" and "A disputed change is treated as a change of meaning until the team settles it"; third open register, pt3-043.5, 10 December 2026; the test's wording is the round-1 answer the agents consented to; Product Ontology 1).

## Error behaviour

Every code is defined in the team's `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An update is asked for a change of meaning that has not been approved | `pt.not-ready.change-of-meaning-not-approved` | Nothing is prepared on it | Take the change to Meaning approval |
| A prepared update is to stand and the Catalog steward has not approved it | `pt.not-ready.catalog-update-not-approved` | The catalog is unchanged (guarantee 2) | Take the update to the Catalog steward |
| The Catalog steward declines an update | `pt.declined.catalog-update-not-accepted` | The update does not stand | Change it and put it again |
| *Proposed.* A prepared update is looked for and none exists | `pt.not-found.catalog-update-not-found` | Nothing is changed | Check which update is meant |
| *Proposed.* The validation tooling cannot be run | `pt.provider-unavailable.validation-tooling-unavailable` | No result of checks is given; the update is not put for approval as checked | Restore the tooling and check again |
| The checks find a fault in the update and a blocking check applies | `pt.declined.blocking-check-failed` | The update does not stand (guarantee 7) | Correct the fault and check again |
| Planned work needs behaviour the approved catalog and contracts do not describe | `pt.not-ready.behaviour-not-in-approved-catalog` | Not confirmed ready; the behaviour is not built (guarantee 4) | Take the change through Meaning approval and this capability |
| Whether a change is a change of meaning or an ordinary fix is disputed, and the team has not settled it | `pt.not-ready.change-of-meaning-not-approved` | Treated as a change of meaning: the behaviour does not change ahead of the catalog (guarantee 10) | Put the dispute to the team for consensus; or take the change through Meaning approval |

## Rules enforced

- `pt:catalog/policy/catalog-updated-before-behavior-changes`: guarantees 1, 4, 5 and 10.
- `pt:catalog/invariant/consensus-not-voting`: the decision rights a change of meaning is approved under were agreed by consensus, and substantive changes need the team's consensus (Product Ontology 1).
- Precondition 2 and guarantee 2 rest on the specification's scenario "A catalog update stands only once the Catalog steward has approved it" (decided, approval round 5c), not on a catalog rule.
- `pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog`: it governs this capability in the graph and the specification; which term it enforces is open.

## Related capabilities

Edges within `pt:journey/feature-delivery` and `pt:journey/pre-release-ontology-check`, as in the Product Team graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/work-planning` | precedes | `pt:capability/catalog-change-control` | Stage 1 before stage 2. Order only: no row carries planned work here |
| `pt:capability/roadmap-item-handoff` | precedes | `pt:capability/catalog-change-control` | Stage 1 before stage 2. Order only |
| `pt:capability/catalog-change-control` | precedes | `pt:capability/contract-definition` | Same stage; guide 3 orders the catalog update before the contracts. Not `requires`: a contract may enforce rules already in the catalog |
| `pt:capability/support-issue-pattern-capture` | precedes | `pt:capability/catalog-change-control` | In `pt:journey/pre-release-ontology-check`, support's unanswered questions feed the pre-release report (Product Ontology 11). Order only: missing input is itself reported |
| `pt:capability/catalog-change-control` | triggers | `pt:capability/release-planning-and-rollback` | The pre-release report goes to Release planning (Product Ontology 11) |
| `pt:capability/bundle-indexing-and-competency-testing` | precedes | `pt:capability/catalog-change-control` | The check findings feed the one pre-release report (Product Ontology 11) |

## Links

- Capability entry: [`../capabilities/catalog-change-control.md`](../capabilities/catalog-change-control.md)
- Specification: [`../specifications/catalog-change-control.feature`](../specifications/catalog-change-control.feature)
- Rules: [`../policies/catalog-updated-before-behavior-changes.md`](../policies/catalog-updated-before-behavior-changes.md); [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md); [`../policies/evidence-becomes-knowledge-only-through-the-catalog.md`](../policies/evidence-becomes-knowledge-only-through-the-catalog.md)
- Decisions: Product Team domain map, Decisions from review, "Where does the method for checking that an ontology rule is right, not only consistent, come from?" (the method from the Technical Team, the review in this subdomain; not this capability, but the same pattern for tooling); steward survey, Product Ontology 1 (updates approved under the team's decision rights), 10 (guarantee 7), 11 and 14 (`ontologies/product-team/domain-models/decisions-steward-survey.md`); third open register, pt3-043.5, 10 December 2026 (guarantee 10 gives the written test and how a dispute is settled; `pt.undecided.change-of-meaning-or-fix` retires with no replacement, and a disputed case raises `pt.not-ready.change-of-meaning-not-approved` until the team settles it); fourth open register, tech4-062 (guarantee 8, stale permission entries).
- Cross-domain contracts it relies on: none written. The Technical Team's row "ontology validation tooling" has no cross-domain contract yet (the Technical Team's to write); [`contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog`](contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog.md) carries what follows the catalog to Product engineering.

## Open questions

1. No row carries planned work into this subdomain, or readiness back to Product engineering (entry, open question 4).
2. Whether the team must use the Technical Team's validation tooling (entry, open question 5).
3. No row carries support's unanswered questions into this subdomain, the pre-release report to Release planning, a rollback back here (Product Ontology 11 and 14), or the ontology results of adopted checks from Delivery pipeline operation (Product Development 8).
