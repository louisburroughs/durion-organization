---
id: pt:catalog/policy/rules-classified-by-kind
status: accepted
steward: pt:role/catalog-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [pt:subdomain/catalog-stewardship-change-control, pt:capability/rule-classification-and-state-modeling, pt:capability/model-decision-record]
rule_kind: application-policy
sources:
  - mgmt:rag/organizational-operating-model
  - guidelines/product-ontology/README.md
  - guidelines/product-ontology/03-knowledge-authority.md
  - ontologies/product-team/domain-models/domain-map.md
---

# Every rule of the product is classified by its kind, and technical choices are kept apart from business meaning

Each rule proposed for the product's catalog is classified as one of four kinds before it is approved. Business meaning goes into the catalog; how the software is built is an architecture decision, kept apart and linked to the business decision it implements.

## Statement

1. **Four kinds.** Every proposed rule is classified as an external constraint (imposed from outside, by a regulation or a standard), a domain invariant (always true in the domain, whatever the product chooses), an application policy (one behaviour the product selects among valid alternatives) or a configurable policy (an explicitly permitted choice, with its default and consequences).
2. **Sources for the first two.** An external constraint or a domain invariant needs a cited source. An external constraint also records the jurisdiction it applies in; no one country's rule is presented as applying everywhere.
3. **Not industry fact by plausibility.** A plausible rule drafted by AI is not treated as an established industry fact; it stays a proposal until a steward approves it.
4. **Technical choices apart.** Each business rule's decision is kept in Model decision record as a Domain Decision Record. Architecture decisions are kept in Product engineering's architecture decision records, linked both ways to the business decisions they implement; they are not catalog rules (Product Ontology 3).

## Where it comes from

- Operating model (a working draft, evidence and not policy), section on agent-assisted domain engineering: "Distinguish external constraints (regulations or standards), domain invariants, application policies (a selected behavior among valid alternatives), and configurable policies (explicitly permitted choices, defaults and consequences). Do not treat plausible AI-generated rules as established industry facts." On the catalog: "Keep technical architecture decisions in ADRs, with links to the business decisions they implement."
- Product ontology guidelines, guide 3, "Four kinds of rule" (*Established*): the table of kinds, and "An external constraint or invariant needs a cited source, and an external constraint also records the jurisdiction it applies in."
- Product ontology guidelines, rules 6 and 10 (*Established*); rule 18 (*Proposed*, not ratified) for the jurisdiction of an external constraint.
- Product Team domain map, Product Ontology: "The team is accountable for its product ontology ... the product ontology guidelines set the rules."

## Standing of this entry

A policy, not an invariant: a practice Durion has chosen for building its product ontologies, which a recorded decision could change. The guidelines are themselves a draft approved by no Management Team decision recorded here, and rule 18 is only proposed. It states no law: it says that an external constraint must cite its source and jurisdiction, not what any law requires.

## What this entry does not say

- What follows when the product's existing documents and its code state the same rule differently.

## Governs

- [`../capabilities/rule-classification-and-state-modeling.md`](../capabilities/rule-classification-and-state-modeling.md)
