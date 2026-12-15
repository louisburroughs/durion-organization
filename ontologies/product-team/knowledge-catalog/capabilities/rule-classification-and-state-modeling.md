---
id: pt:catalog/capability/rule-classification-and-state-modeling
status: accepted
steward: pt:role/catalog-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/rule-classification-and-state-modeling]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - guidelines/product-ontology/README.md
  - guidelines/product-ontology/03-knowledge-authority.md
  - guidelines/product-ontology/08-how-to-build.md
  - mgmt:rag/organizational-operating-model
  - pt:catalog/policy/rules-classified-by-kind
  - pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
  - pt:catalog/policy/catalog-updated-before-behavior-changes
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 1)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 3)
---

# Rule classification and state modeling

Classifying each rule found by its kind, separating business meaning from technical choice, and drafting the product's policies, invariants and state models for approval.

## Where it sits

Subdomain **Catalog stewardship & change control**, in the Product Team's **Product Ontology** domain (`pt:subdomain/catalog-stewardship-change-control`). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to four other subdomains:

- **Specification & contract methods** (Technical Team): "Source of the ADR and DDR practice". The nearest context-map row is "Catalog stewardship & change control | specification & contract templates | Into the Product Team"; it does not carry the decision-record practice, which comes on "ontology methods, coaching" (third open register, pt3-045, 10 December 2026; Open questions, 5). The graph's role text on this edge still says "Source of the ADR and DDR practice".
- **Domain agent methods** (Technical Team): "Source of the method for agents' candidate rules for stewards". The context map carries "domain agent methods" to Knowledge acquisition & practitioner research, which stays the receiving subdomain; the method release is consumed by this capability's proposing step, and no row to this subdomain is added (second confirmation cycle, 10 December 2026, Q-055).
- **Knowledge acquisition & practitioner research** (Product Team, same domain): "Source citations for external constraints and invariants". Inside one domain the subdomains may share a model; the context-map row between them is "evidence".
- **Product engineering** (Product Team, Product Development domain): "Destination of technical choices as architecture decisions". A technical choice set apart here passes inside the Product Ontology domain to Model decision record and reaches Product engineering on the row "Domain modeling & context mapping | Product engineering | Links between Domain Decision Records and ADRs, both ways" (second confirmation cycle, 10 December 2026, Q-057).

## Roles

- **Accountable:** Catalog steward (`pt:role/catalog-steward`).
- **Contributing:** Domain modeler (`pt:role/domain-modeler`; "Lifecycles and states in the domain model"); Practitioner researcher (`pt:role/practitioner-researcher`; "Evidence behind external constraints and invariants"); Product engineer (`pt:role/product-engineer`; "Separation of technical choices from business rules").

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led, human-approved**; provider **in-house**. Reason given there: "AI can classify rules and draft policies, invariants and state models; separating business meaning from technical choice needs a person's review of each draft."

## Starts when

- Rules have been found in the product's existing knowledge, during the build of an existing product's ontology (`pt:journey/existing-product-ontology-build`, stage 13, "Classification of rules, decision records and state models", after the inventory of existing artifacts and the capabilities and specifications of stage 12), or in a new product's (`pt:journey/initial-ontology-establishment`, stage 12).
- Guide 8, step 16 (how-to guidance): "For every rule you found". Rules may come from the existing documents and code (`tech:capability/reverse-engineer-existing-product`, same stage), from the specifications ("rules a scenario depends on go to step 16"), or from domain agents' candidate rules (`tech:capability/rule-proposal-for-stewards`, same stage).

## Ends when

Each rule found is classified by its kind, technical choices are set apart from business meaning, and the drafts of the product's policies, invariants and state models have been accepted by the Catalog steward as fit to go forward for approval (graph description: "draft ... for approval"). In the build journey the drafts then go to the team's agreement of the model (stage 15) and the approval of first meaning (stage 16, Meaning approval). Rules that need evidence go to the gathering of evidence (stage 14).

## Exceptions

Settled by the sources:

- **An external constraint or invariant has no cited source.** It is not drafted as one; it is listed as needing evidence ([rules classified by kind](../policies/rules-classified-by-kind.md), point 2; guide 3, Established; the journey's stage 14, "Gathering of evidence for unsupported rules").
- **An external constraint names no jurisdiction.** It is not drafted until the jurisdiction it applies in is recorded (the same policy, point 2).
- **A rule is plausible but rests only on AI drafting.** It stays a proposal; it is not treated as an established industry fact (the same policy, point 3; guidelines rule 6, Established).
- **A rule found states how the software is built** (transport, error envelopes, logging, rendering: guide 8, step 16). It is not drafted as a catalog rule; it is set apart as a technical choice for an architecture decision, linked to the business decision it implements (the same policy, point 4; guidelines rule 10, Established).
- **The Catalog steward does not accept a draft.** It does not go forward (graph mode reason: "a person's review of each draft").
- **The capability is asked to approve meaning.** It approves none: it drafts "for approval" (graph description); approval is Meaning approval, and nothing drafted here is a rule of the product until then ([evidence becomes knowledge only through the catalog](../policies/evidence-becomes-knowledge-only-through-the-catalog.md)).

Decided 7 December 2026 (steward survey):

- The drafts' meaning is approved in Catalog stewardship & change control under the team's decision rights agreed in Ontology bundle setup; the first model needs team consensus (Product Ontology 1).
- The decision behind each business rule is recorded in Model decision record as a Domain Decision Record; technical choices go to Product engineering's ADR set, and the two link both ways (Product Ontology 3).

Decided 10 December 2026 (second confirmation cycle, Q-057): a technical choice set apart passes to Model decision record and reaches Product engineering on the existing Domain Decision Record and ADR row.

Not settled; each is an open question:

- What follows when the product's documents and its code state a rule differently (3). *Decided* 10 December 2026 (third open register, pt3-043.6): each version is listed as a gap; none is chosen on an assumption.
- Where a rule depends on the US state or the country a customer, an employee or the data is in (6). *Decided* 10 December 2026 (third open register, pt3-045): one rule with a variant per jurisdiction, US federal or state first, then Canada; no state assumed; an unknown state is an open question on the rule.

## Rules it depends on

- [Every rule of the product is classified by its kind, and technical choices are kept apart from business meaning](../policies/rules-classified-by-kind.md) (Product Team, draft, application policy): written with this entry, from the operating model and guide 3.
- [Evidence becomes approved knowledge only through the catalog](../policies/evidence-becomes-knowledge-only-through-the-catalog.md) (Product Team, draft): drafts and evidence are not rules until approved.
- [The catalog is updated before the product's behaviour changes](../policies/catalog-updated-before-behavior-changes.md) (Product Team, draft): point 3, "Meaning, not every fix", is the line between a business rule and an implementation matter.
- Approved engineering principles EP-DOM-06, EP-DOM-08, EP-DOM-09, EP-DOM-10, EP-DOM-13 and EP-DOM-14 ([engineering-principles-domain-modelling.md](../../../technical/knowledge-catalog/policies/engineering-principles-domain-modelling.md), Technical Team).

It also rests on guide 8, step 16 (how-to guidance): a state model gives "states, allowed transitions, guards, and who or what triggers each transition", and describes "meaning, not the enum that implements it".

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/existing-product-ontology-build`, Building the ontology of an existing product | 13, Classification of rules, decision records and state models |
| `pt:journey/initial-ontology-establishment`, Establishing a new product's ontology | 12, Classification of rules, decision records and state models |

Only the first journey has been taken through phases 5 to 8 for this capability.

## Specification

[`../specifications/rule-classification-and-state-modeling.feature`](../specifications/rule-classification-and-state-modeling.feature)

## Contract

[`../contracts/rule-classification-and-state-modeling.md`](../contracts/rule-classification-and-state-modeling.md) (draft)

## Open questions

1. *Decided* (Product Ontology 3): Model decision record holds each business rule's decision as a Domain Decision Record.
2. *Decided* (Product Ontology 1): under the team's decision rights; the first model by team consensus.
3. **Disagreeing sources.** What follows when the existing documents, the code and the stories state the same rule differently is not recorded. Guide 8, step 16 proposes that conflicts are reported and put to the steward only when they change a journey, an owner or an outcome (*Proposed*). *Decided* (third open register, pt3-043.6, 10 December 2026): each version is listed as a gap on the draft rule, none is chosen on an assumption, and the conflict goes to the steward only under step 16 (Product Ontology 17). `pt.undecided.conflicting-rule-sources` retires with no replacement.
4. **Technical choices.** *Decided* (Product Ontology 3; second confirmation cycle, 10 December 2026, Q-057): recorded in Product engineering's ADR set; they pass inside the domain to Model decision record and reach Product engineering on the row "Domain modeling & context mapping | Product engineering | Links between Domain Decision Records and ADRs, both ways". `pt.undecided.technical-choice-destination` is retired with no replacement.
5. **Methods from the Technical Team.** Whether the row "specification & contract templates" carries the ADR and DDR practice is not recorded. *Decided* (second confirmation cycle, Q-055): the method for agents' candidate rules arrives on the row "domain agent methods" to Knowledge acquisition & practitioner research and is consumed by the proposing step here; no row to this subdomain is added. *Decided* for the templates half (third open register, pt3-045, 10 December 2026): the row "specification & contract templates" carries only templates; the DDR practice comes on "ontology methods, coaching" into Domain modeling & context mapping, and the ADR practice reaches Product engineering on the Technical rows "technical standards" and "reference architectures".
6. **Location-dependent rules.** *Decided* (third open register, pt3-045, 10 December 2026): one rule with a variant per jurisdiction, each naming its jurisdiction (US federal or state first, then Canada); no state assumed; a state not yet known is an open question on the rule.
7. **State models in the graph.** The node and edge types for a product graph's states are not agreed (gap on stage 17 of the build journey); this entry drafts state models in the catalog only.
8. **The roles are candidates.** Who holds "Catalog steward" is a role question, parked in the Management domain map's open questions.
9. **Law.** No legal point is stated. The capability records that an external constraint cites a source and names its jurisdiction; it does not say what any US federal, US state (states not listed) or Canadian law requires.
