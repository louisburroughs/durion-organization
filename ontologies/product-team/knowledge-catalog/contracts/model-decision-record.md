---
id: pt:catalog/contract/model-decision-record
status: accepted
steward: pt:role/domain-modeler
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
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
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 3)
  - tech:catalog/policy/engineering-principles-domain-modelling
---

# Model decision record: capability contract

Promises the team, Catalog stewardship & change control and later members that a model decision record states the reasons behind a modeling or context-boundary choice as the people who made the choice confirmed them, and that a record never makes, changes or approves anything. It sits in **Domain modeling & context mapping** (Product Team, Product Ontology). Written for `pt:journey/existing-product-ontology-build`, stages 7, 8 and 13. The grouping of inputs and outputs, and the four parts of a record (context, options, choice, reasons), are *Proposed*, following guide 3 (DDRs, *Proposed*).

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The modeling choice | A modeling or context-boundary choice that has been made: a division of the domain, a context boundary, a relationship between contexts | Domain modeling & context mapping (Strategic domain modeling, Bounded context mapping); at stage 13, Catalog stewardship & change control (Rule classification and state modeling), for each business rule's decision (Product Ontology 3) | no | always |
| A linked ADR | An architecture decision record that implements the choice, held in Product engineering's ADR set | Product engineering (Product Development domain), on the row "Domain modeling & context mapping \| Product engineering \| Links between Domain Decision Records and ADRs, both ways" (Product Ontology 3); a technical choice set apart in Rule classification and state modeling reaches Product engineering this way (second confirmation cycle, 10 December 2026, Q-057) | no | when an architecture decision implements the choice |
| The modeling discussion | The context of the choice and the options considered, as discussed | Domain modeler (`pt:role/domain-modeler`) and the members who made the choice | no | always |
| The confirmation | That the people who made the choice confirm the record states their reasons correctly | The people who made the choice, through the Domain modeler. Open: whether the record names who confirmed (open question 5) | no | always, before a record stands |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A drafted record | The draft of the context, options, choice and reasons, not yet confirmed | Domain modeler | no |
| The model decision record | The confirmed record of the choice and its reasons | Catalog stewardship & change control, filed with the agreed model (Catalog steward, `pt:role/catalog-steward`; context map "agreed model", inside one domain). *Proposed:* Open: Product succession & continuity reads it at handover, but no row carries it there (open question 4) | no |

## Preconditions

1. A modeling or context-boundary choice, or a business rule's decision, has been made (scenarios "A record of a modeling choice stands once the people who made the choice confirm it", first Given, and "A business rule's decision is recorded as a Domain Decision Record"; entry, "Starts when"; Product Ontology 3).
2. Before a record stands: the people who made the choice have confirmed it states their reasons (graph mode reason; scenarios "A record of a modeling choice stands once the people who made the choice confirm it" and "A drafted record that has not been confirmed is not the record").

## Guarantees

1. A record stands only once the people who made the choice confirm it states their reasons, and it is then filed with the agreed model in Catalog stewardship & change control (scenario "A record of a modeling choice stands once the people who made the choice confirm it").
2. A drafted record that has not been confirmed is never the record, whoever or whatever drafted it, and nothing is filed from it (scenario "A drafted record that has not been confirmed is not the record").
3. A record makes or changes no modeling choice and approves no meaning into the catalog (scenario "Recording the reasons changes no choice and approves no meaning").
4. *Proposed.* Every record states the context, the options considered, the choice and the reasons (scenario "A record of a modeling choice stands once the people who made the choice confirm it", second Given). *Proposed* shape (guide 3).
5. A business rule's decision is recorded as a Domain Decision Record; an architecture decision is not recorded here: it stays in Product engineering's ADR set, and the record and the ADR link to each other (scenarios "A business rule's decision is recorded as a Domain Decision Record" and "An architecture decision is linked, not recorded here"; Product Ontology 3).

## Error behaviour

Codes marked *new* are reported in the run's notes for the team's `errors.md`; the others exist there.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A record is looked for and none exists for that choice | `pt.not-found.model-decision-record-not-found` (*new*) | Nothing is returned as a record | Check which choice is meant, or draft the record |
| A record is asked for and no modeling choice has been made | `pt.not-ready.modeling-choice-not-made` (*new*) | Nothing is drafted (precondition 1) | Make the choice first, in Strategic domain modeling or Bounded context mapping |
| A drafted record is to stand, or be filed, and has not been confirmed | `pt.not-ready.model-decision-record-not-confirmed` (*new*) | Nothing stands or is filed (guarantee 2) | Have the people who made the choice confirm it |
| The people who made the choice say the draft does not state their reasons | `pt.declined.model-decision-record-wording-not-accepted` (*new*) | The draft does not stand (guarantee 2) | Correct the draft and propose it again |
| The record is to be treated as approved meaning, or to record a model in the catalog | `pt.not-permitted.catalog-record-outside-change-control` | Nothing in the catalog changes (guarantee 3) | Take the agreed model to Catalog stewardship & change control |
| An architecture decision is offered to be recorded here | `pt.not-permitted.adr-recorded-outside-adr-set` | Nothing is recorded here; a link to the ADR may be added (guarantee 5) | Record it in Product engineering's ADR set and link it |
| *Proposed.* A record is to be revisited, superseded or confirmed by someone other than the people who made the choice | `pt.undecided.model-decision-record-superseding` (*new*) | The record stands as it is | Stop and raise the open question (open question 3) |

## Rules enforced

- `pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog`: guarantee 3 (a record is not approved knowledge).
- `pt:catalog/invariant/consensus-not-voting`: shown only through the choice recorded; this capability records reasons and agrees nothing (guarantee 3).
- EP-DOM-16 (write down what you chose not to build, and premises you withdrew): guarantees 1 and 4.

Recorded statements the contract shows, without adding a rule: guidelines rule 5 (*Established*, AI-generated work stays subject to human accountability) and the graph mode reason, guarantees 1 and 2; Product Team context map, "agreed model", guarantee 1.

## Related capabilities

Edges within `pt:journey/existing-product-ontology-build` only. All three are typed edges in the Product Team graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/model-decision-record` | parallel_with | `pt:capability/strategic-domain-modeling` | Both at stage 7 with no order given; precondition 1 needs a choice, but the journey does not say the record waits for the whole domain map |
| `pt:capability/model-decision-record` | parallel_with | `pt:capability/bounded-context-mapping` | Both at stage 8 with no order given |
| `pt:capability/rule-classification-and-state-modeling` | triggers | `pt:capability/model-decision-record` | Each business rule's decision is held here as a Domain Decision Record (steward survey, Product Ontology 3). Earlier shown as `parallel_with` (both at stage 13) |

## Links

- Capability entry: [`../capabilities/model-decision-record.md`](../capabilities/model-decision-record.md)
- Specification: [`../specifications/model-decision-record.feature`](../specifications/model-decision-record.feature)
- Rules: [`../policies/evidence-becomes-knowledge-only-through-the-catalog.md`](../policies/evidence-becomes-knowledge-only-through-the-catalog.md); [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md)
- Decisions: steward survey, Product Ontology 3 (`ontologies/product-team/domain-models/decisions-steward-survey.md`).
- Cross-domain contracts it relies on: none. The record passes inside the Product Ontology domain (row "agreed model"). No row carries it to Product succession & continuity.

## Open questions

1. *Decided* (Product Ontology 3): business-rule decisions are recorded here as DDRs (precondition 1, guarantee 5).
2. *Decided* (Product Ontology 3): ADRs stay in Product engineering's ADR set and are linked both ways (guarantee 5). The link travels on the row "Domain modeling & context mapping | Product engineering | Links between Domain Decision Records and ADRs, both ways", which also carries a technical choice set apart in Rule classification and state modeling (second confirmation cycle, 10 December 2026, Q-057). No cross-domain contract for the row is written.
3. How a record is revisited or superseded, and who confirms it once the people who made the choice have left the team.
4. No context-map row carries the record to Product succession & continuity (graph: "use of the record when the product and its knowledge are handed over").
5. Whether a record names the person who confirmed it (guide 8, step 16); that would be personal data held in Catalog stewardship & change control.
6. How long records are kept; the retention schedule sets no period.
