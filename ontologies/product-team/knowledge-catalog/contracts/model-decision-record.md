---
id: pt:catalog/contract/model-decision-record
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: pt:capability/model-decision-record
graph_nodes: [pt:capability/model-decision-record]
sources:
  - pt:catalog/capability/model-decision-record
  - pt:catalog/specification/model-decision-record
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
  - pt:catalog/contract/strategic-domain-modeling
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - guidelines/product-ontology/03-knowledge-authority.md
---

# Model decision record: capability contract

Promises the team, Catalog stewardship & change control and later members that a model decision record states the reasons behind a modeling or context-boundary choice as the people who made the choice confirmed them, and that a record never makes, changes or approves anything. It sits in **Domain modeling & context mapping** (Product Team, Product Ontology). Written for `pt:journey/existing-product-ontology-build`, stages 7, 8 and 13. The grouping of inputs and outputs, and the four parts of a record (context, options, choice, reasons), are *Proposed*, following guide 3 (DDRs, *Proposed*).

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The modeling choice | A modeling or context-boundary choice that has been made: a division of the domain, a context boundary, a relationship between contexts | Domain modeling & context mapping (Strategic domain modeling, Bounded context mapping); at stage 13, Catalog stewardship & change control (Rule classification and state modeling). Open: whether business-rule choices are in scope (open question 1) | no | always |
| The modeling discussion | The context of the choice and the options considered, as discussed | Domain modeler (`pt:role/domain-modeler`) and the members who made the choice | no | always |
| The confirmation | That the people who made the choice confirm the record states their reasons correctly | The people who made the choice, through the Domain modeler. Open: whether the record names who confirmed (open question 5) | no | always, before a record stands |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A drafted record | The draft of the context, options, choice and reasons, not yet confirmed | Domain modeler | no |
| The model decision record | The confirmed record of the choice and its reasons | Catalog stewardship & change control, filed with the agreed model (Catalog steward, `pt:role/catalog-steward`; context map "agreed model", inside one domain). Open: Product succession & continuity reads it at handover, but no row carries it there (open question 4) | no |

## Preconditions

1. A modeling or context-boundary choice has been made (scenario "A record of a modeling choice stands once the people who made the choice confirm it", first Given; entry, "Starts when").
2. Before a record stands: the people who made the choice have confirmed it states their reasons (graph mode reason; scenarios "A record of a modeling choice stands once the people who made the choice confirm it" and "A drafted record that has not been confirmed is not the record").

## Guarantees

1. A record stands only once the people who made the choice confirm it states their reasons, and it is then filed with the agreed model in Catalog stewardship & change control (scenario "A record of a modeling choice stands once the people who made the choice confirm it").
2. A drafted record that has not been confirmed is never the record, whoever or whatever drafted it, and nothing is filed from it (scenario "A drafted record that has not been confirmed is not the record").
3. A record makes or changes no modeling choice and approves no meaning into the catalog (scenario "Recording the reasons changes no choice and approves no meaning").
4. Every record states the context, the options considered, the choice and the reasons (scenario "A record of a modeling choice stands once the people who made the choice confirm it", second Given). *Proposed* shape (guide 3).

## Error behaviour

Codes marked *new* are reported in the run's notes for the team's `errors.md`; the others exist there.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A record is looked for and none exists for that choice | `pt.not-found.model-decision-record-not-found` (*new*) | Nothing is returned as a record | Check which choice is meant, or draft the record |
| A record is asked for and no modeling choice has been made | `pt.not-ready.modeling-choice-not-made` (*new*) | Nothing is drafted (precondition 1) | Make the choice first, in Strategic domain modeling or Bounded context mapping |
| A drafted record is to stand, or be filed, and has not been confirmed | `pt.not-ready.model-decision-record-not-confirmed` (*new*) | Nothing stands or is filed (guarantee 2) | Have the people who made the choice confirm it |
| The people who made the choice say the draft does not state their reasons | `pt.declined.model-decision-record-wording-not-accepted` (*new*) | The draft does not stand (guarantee 2) | Correct the draft and propose it again |
| The record is to be treated as approved meaning, or to record a model in the catalog | `pt.not-permitted.catalog-record-outside-change-control` | Nothing in the catalog changes (guarantee 3) | Take the agreed model to Catalog stewardship & change control |
| The choice is a business-rule or architecture decision and whether it is recorded here is not decided | `pt.undecided.model-decision-record-scope` (*new*) | Nothing is recorded on an assumed scope | Stop and raise the open question (open questions 1 and 2) |
| A record is to be revisited, superseded or confirmed by someone other than the people who made the choice | `pt.undecided.model-decision-record-superseding` (*new*) | The record stands as it is | Stop and raise the open question (open question 3) |

## Rules enforced

- `pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog`: guarantee 3 (a record is not approved knowledge).
- `pt:catalog/invariant/consensus-not-voting`: shown only through the choice recorded; this capability records reasons and agrees nothing (guarantee 3).

Recorded statements the contract shows, without adding a rule: guidelines rule 5 (*Established*, AI-generated work stays subject to human accountability) and the graph mode reason, guarantees 1 and 2; Product Team context map, "agreed model", guarantee 1.

## Related capabilities

Edges within `pt:journey/existing-product-ontology-build` only. Proposed; not in a graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/model-decision-record` | parallel_with | `pt:capability/strategic-domain-modeling` | Both at stage 7 with no order given; precondition 1 needs a choice, but the journey does not say the record waits for the whole domain map |
| `pt:capability/model-decision-record` | parallel_with | `pt:capability/bounded-context-mapping` | Both at stage 8 with no order given |
| `pt:capability/model-decision-record` | parallel_with | `pt:capability/rule-classification-and-state-modeling` | Both at stage 13 with no order given; whether business-rule decisions are recorded here is open (open question 1) |

## Links

- Capability entry: [`../capabilities/model-decision-record.md`](../capabilities/model-decision-record.md)
- Specification: [`../specifications/model-decision-record.feature`](../specifications/model-decision-record.feature)
- Rules: [`../policies/evidence-becomes-knowledge-only-through-the-catalog.md`](../policies/evidence-becomes-knowledge-only-through-the-catalog.md); [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md)
- Decisions: none recorded.
- Cross-domain contracts it relies on: none. The record passes inside the Product Ontology domain (row "agreed model"). No row carries it to Product succession & continuity.

## Open questions

1. Whether business-rule decisions are recorded here (journey gap, stage 13). If they are, precondition 1 widens and an edge to Rule classification and state modeling may become `requires`.
2. Whether architecture decisions (ADRs) are recorded here (Technical Team journey *Recording an architecture decision*, stage 2, gap).
3. How a record is revisited or superseded, and who confirms it once the people who made the choice have left the team.
4. No context-map row carries the record to Product succession & continuity (graph: "use of the record when the product and its knowledge are handed over").
5. Whether a record names the person who confirmed it (guide 8, step 16); that would be personal data held in Catalog stewardship & change control.
6. How long records are kept; the retention schedule sets no period.
