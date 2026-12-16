---
id: pt:catalog/contract/rule-classification-and-state-modeling
status: accepted
steward: pt:role/catalog-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/rule-classification-and-state-modeling
graph_nodes: [pt:capability/rule-classification-and-state-modeling]
sources:
  - pt:catalog/capability/rule-classification-and-state-modeling
  - pt:catalog/specification/rule-classification-and-state-modeling
  - pt:catalog/policy/rules-classified-by-kind
  - pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
  - pt:catalog/policy/catalog-updated-before-behavior-changes
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - guidelines/product-ontology/03-knowledge-authority.md
  - guidelines/product-ontology/08-how-to-build.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 1)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 3)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-055, Q-057)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-043.6, pt3-045)
  - tech:catalog/policy/engineering-principles-domain-modelling
---

# Rule classification and state modeling: capability contract

Promises the team that every rule found is classified as one of four kinds, that no external constraint or invariant is drafted without a cited source, that technical choices are kept apart from business meaning, and that the drafts of policies, invariants and state models go forward for approval only once the Catalog steward has accepted them. It promises that it approves no meaning. It sits in **Catalog stewardship & change control** (Product Team, Product Ontology domain). The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A rule found | A statement of how the business or the product behaves, with where it was found (a document, the code, a story, a specification or a domain agent's candidate rule) | Knowledge acquisition & practitioner research (same domain); Product engineer; Technical Team methods (`tech:capability/reverse-engineer-existing-product`, `tech:capability/rule-proposal-for-stewards`) as method only | no | always |
| The evidence behind a rule | A source the team holds in its RAG, cited for the rule | Knowledge acquisition & practitioner research (Practitioner researcher) | no | for an external constraint or an invariant |
| The jurisdiction a constraint applies in | The country, and the US state where it matters, named by the source | Knowledge acquisition & practitioner research (Practitioner researcher) | no | for an external constraint |
| A lifecycle in the domain model | An important lifecycle of the product's domain | Domain modeling & context mapping (Domain modeler) | no | for a state model |
| The Catalog steward's acceptance or refusal | Whether a draft may go forward | Catalog steward | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A classified rule | The rule with its kind: external constraint, domain invariant, application policy or configurable policy | Catalog stewardship & change control | no |
| A draft policy, invariant or state model | A draft catalog entry, accepted by the Catalog steward as fit to go forward, not yet approved meaning | Catalog stewardship & change control (Meaning approval, `pt:capability/meaning-approval`), after the team's agreement of the model | no |
| Rules needing evidence | The rules classified as external constraints or invariants that no held source supports | Practitioner researcher, Knowledge acquisition & practitioner research | no |
| A technical choice set apart | A rule found that states how the software is built, with the business decision it implements | Model decision record (`pt:capability/model-decision-record`, Domain modeling & context mapping, same domain), which links it to Product engineering's ADR set on the row "Domain modeling & context mapping \| Product engineering \| Links between Domain Decision Records and ADRs, both ways" (Product Ontology 3; second confirmation cycle, 10 December 2026, Q-057) | no |
| The decision behind a business rule | The business decision a drafted rule rests on | Model decision record (`pt:capability/model-decision-record`), recorded as a Domain Decision Record (Product Ontology 3) | no |

## Preconditions

1. A rule has been found and put forward (capability entry, Starts when).
2. To draft an external constraint or a domain invariant: a source the team holds supports it (scenario "An external constraint without a cited source is not drafted as one"; `pt:catalog/policy/rules-classified-by-kind`, point 2).
3. To draft an external constraint: the jurisdiction it applies in is named (scenario "An external constraint names the jurisdiction it applies in"; the same policy, point 2).
4. To send a draft forward: the Catalog steward has accepted it (scenario "A rule found is classified by its kind and drafted for approval"; capability entry, How it is done).

## Guarantees

1. Each rule that goes forward is classified as one of the four kinds (scenario "A rule found is classified by its kind and drafted for approval").
2. No external constraint or invariant is drafted without a cited source; such a rule is listed as needing evidence (scenario "An external constraint without a cited source is not drafted as one").
3. Every drafted external constraint names the jurisdiction it applies in, and none is presented as applying everywhere (scenario "An external constraint names the jurisdiction it applies in").
4. A rule that states how the software is built is not drafted as a policy or an invariant; it is set apart as a technical choice, linked to the business decision it implements (scenario "A technical choice is kept apart from business meaning").
5. Each drafted state model names states, allowed transitions, guards and triggers, in terms of business meaning (scenario "A state model is drafted for an important lifecycle").
6. Nothing drafted here is approved meaning or a rule of the product, and the capability approves none; the meaning is approved in Meaning approval under the team's decision rights, the first model by team consensus (scenario "A rule found is classified by its kind and drafted for approval"; `pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog`; Product Ontology 1, cited as settling this guarantee by the third open register, pt3-045 open question 7).
7. The decision behind each drafted business rule goes to Model decision record as a Domain Decision Record; a technical choice set apart goes to Product engineering's ADR set, and the two link both ways (scenario "A rule's decision is recorded as a Domain Decision Record"; Product Ontology 3).
8. When the product's documents, code or stories state the same rule differently, each version is listed as a gap on the draft rule and none is chosen on an assumption; the conflict goes to the steward only where its answer changes a journey's stages, a capability's owner or a specification's outcome (guide 8, step 16) (scenario "Conflicting versions of a rule are listed as gaps"; third open register, pt3-043.6 and pt3-045 open question 3, 10 December 2026; Product Ontology 17).
9. A rule that depends on the US state or the country is drafted as one rule with a variant per jurisdiction, each naming its jurisdiction: US federal or state first, then Canada. No state is assumed; a state not yet known is listed as an open question on the rule (scenario "A rule that depends on where it applies is drafted with a variant per jurisdiction"; third open register, pt3-045 open question 5, 10 December 2026).

## Error behaviour

Codes marked (new) are reported in the run's notes for `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An external constraint or invariant is to be drafted and no source the team holds supports it | `pt.not-ready.rule-source-not-cited` (new) | It is not drafted as one; it is listed as needing evidence (guarantee 2) | Gather evidence (the journey's stage 14), then classify again |
| An external constraint is to be drafted and its jurisdiction is not named | `pt.not-ready.external-constraint-jurisdiction-not-stated` (new) | Nothing is drafted (guarantee 3) | Find the jurisdiction in the source; if the source does not say, gather evidence |
| The Catalog steward does not accept a draft | `pt.declined.rule-draft-not-accepted` (new) | The draft does not go forward | Change the classification or the draft, and propose it again |
| A technical choice is to be drafted as a policy or an invariant | `pt.not-permitted.technical-choice-not-a-catalog-rule` (new) | Nothing is drafted as a catalog rule (guarantee 4) | Set it apart as a technical choice |
| A draft is to be approved here, or used as a rule of the product | `pt.not-permitted.rule-draft-is-not-approved-meaning` (new) | Nothing is approved (guarantee 6) | Take the draft to Meaning approval |
| *Proposed.* A draft or a classified rule is asked for and none exists | `pt.not-found.rule-draft-not-found` (new) | Nothing is changed | Check which rule is meant |

## Rules enforced

- `pt:catalog/policy/rules-classified-by-kind`: preconditions 2 and 3; guarantees 1 to 4; the errors `pt.not-ready.rule-source-not-cited`, `pt.not-ready.external-constraint-jurisdiction-not-stated` and `pt.not-permitted.technical-choice-not-a-catalog-rule`.
- `pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog`: guarantee 6 and the error `pt.not-permitted.rule-draft-is-not-approved-meaning`.
- `pt:catalog/policy/catalog-updated-before-behavior-changes`, point 3: the line between business meaning and an implementation matter in guarantee 4.
- Guarantee 5 rests on guide 8, step 16 (how-to guidance); no policy states it.
- Guarantees 8 and 9 rest on the third open register's settled answers (pt3-043.6, pt3-045) and on Product Ontology 17; no policy states them.
- Engineering principles EP-DOM-06, EP-DOM-08, EP-DOM-09, EP-DOM-10, EP-DOM-13 and EP-DOM-14 (approved standards, 15 December 2026; `tech:catalog/policy/engineering-principles-domain-modelling`).

## Related capabilities

All four are typed edges in the graphs. Edges to capabilities of `pt:journey/existing-product-ontology-build` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/rule-classification-and-state-modeling` | precedes | `pt:capability/meaning-approval` | The drafts are made "for approval" (graph description); stage 13 comes before stage 16, "Approval of first meaning". Only order is shown: the team's agreement comes between (stage 15) |
| `pt:capability/rule-classification-and-state-modeling` | triggers | `pt:capability/rag-source-curation` | A rule classified as an external constraint or invariant with no held source is listed as needing evidence; stage 14 is "Gathering of evidence for unsupported rules", and RAG source curation takes "Where evidence is short" from the Domain modeler (its contract) |
| `pt:capability/rule-classification-and-state-modeling` | triggers | `pt:capability/model-decision-record` | Both at stage 13; each drafted rule's decision is recorded there as a Domain Decision Record (Product Ontology 3) |
| `pt:capability/rule-classification-and-state-modeling` | parallel_with | `tech:capability/rule-proposal-for-stewards` | Both at stage 13; the graph names Domain agent methods as "Source of the method for agents' candidate rules for stewards" |

## Links

- Capability entry: [`../capabilities/rule-classification-and-state-modeling.md`](../capabilities/rule-classification-and-state-modeling.md)
- Specification: [`../specifications/rule-classification-and-state-modeling.feature`](../specifications/rule-classification-and-state-modeling.feature)
- Rules: [`rules-classified-by-kind`](../policies/rules-classified-by-kind.md), [`evidence-becomes-knowledge-only-through-the-catalog`](../policies/evidence-becomes-knowledge-only-through-the-catalog.md), [`catalog-updated-before-behavior-changes`](../policies/catalog-updated-before-behavior-changes.md)
- Decisions: steward survey, Product Ontology 1 and 3 (`ontologies/product-team/domain-models/decisions-steward-survey.md`).
- Cross-domain contracts it relies on: `tech:catalog/contract/domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods`, for the rule-proposal method release consumed by `propose-rule-classification` (the row lands in Knowledge acquisition & practitioner research, same domain; second confirmation cycle, Q-055). Technical choices pass inside the domain to Model decision record and reach Product engineering on the existing Domain Decision Record and ADR row (Q-057); no cross-domain contract for that row is written. The row from Specification & contract methods does not name the decision-record practice (open question 6).

## Open questions

1. *Decided* (Product Ontology 3): yes, as a Domain Decision Record (guarantee 7).
2. *Decided* (Product Ontology 1): under the team's decision rights; the first model by team consensus.
3. *Decided* (third open register, pt3-043.6 and pt3-045, 10 December 2026): each version is listed as a gap and none is chosen on an assumption; the conflict goes to the steward only under guide 8 step 16 (guarantee 8). `pt.undecided.conflicting-rule-sources` retires with no replacement.
4. *Decided* (Product Ontology 3; second confirmation cycle, 10 December 2026, Q-057): technical choices are recorded in Product engineering's ADR set; a choice set apart here passes inside the domain to Model decision record and reaches Product engineering on the row "Domain modeling & context mapping | Product engineering | Links between Domain Decision Records and ADRs, both ways". `pt.undecided.technical-choice-destination` is retired with no replacement.
5. *Decided* (third open register, pt3-045, 10 December 2026): one rule with a variant per jurisdiction, US federal or state first, then Canada; no state assumed; an unknown state is an open question on the rule (guarantee 9). `pt.undecided.location-dependent-rule-drafting` is no longer raised by this contract.
6. Whether the row "specification & contract templates" carries the ADR and DDR practice. *Decided* (second confirmation cycle, Q-055): the method for agents' candidate rules reaches the domain on the row "domain agent methods" to Knowledge acquisition & practitioner research and is consumed by `propose-rule-classification`; no row to Catalog stewardship & change control is added. *Decided* for the templates half (third open register, pt3-045, 10 December 2026): no. The row "specification & contract templates" carries only templates; the DDR practice comes on "ontology methods, coaching" into Domain modeling & context mapping, where Model decision record sits; the ADR practice reaches Product engineering on the Technical rows "technical standards" and "reference architectures".
7. *Decided* (third open register, pt3-045, 10 December 2026): already settled by Product Ontology 1; guarantee 6 now cites it.
