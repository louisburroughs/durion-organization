---
id: bss:catalog/policy/data-catalog-leaves-product-ontologies-with-their-teams
status: accepted
steward: bss:role/data-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [bss:subdomain/data-governance-stewardship, bss:capability/data-catalog-maintenance]
rule_kind: application-policy
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/knowledge-graph/graph.yaml, CLAUDE.md]
---

# The data catalog leaves product ontologies with their teams

The company-wide data catalog is kept in Data governance & stewardship. It describes business data assets, their meaning and where they live; it does not take over a product's ontology, which stays with the Product Team that owns the product.

## Where the rule is recorded

- Business Support domain map, Data Management & Security, Data governance & stewardship: "Business data ownership, data catalog and quality (product ontologies stay with their teams)" (`ontologies/business-support/domain-models/domain-map.md`).
- Graph (candidate): `bss:capability/data-catalog-maintenance`, "Keeps the company-wide catalog of business data assets, their meaning and where they live, without taking over product ontologies."
- `CLAUDE.md`, What this repository is: "product ontologies live with their Product Teams".

## Why it is a policy, not an invariant

It is a recorded statement of where a responsibility sits, which a later decision could change. It is classified `application-policy`.

## Related rules

- [Privacy requirements are published once, for every team](privacy-requirements-published-once-for-every-team.md) (Business Support Team): the catalog's marking of personal data serves the personal data inventory kept in Privacy & data protection; it sets no privacy requirement.

## Open questions

1. Where the line falls between a "business data asset" the catalog describes and a product ontology's own concepts is not recorded.
2. Whether the catalog may describe customer data held inside a product (the retention schedule reaches it: Decisions from review, "How far do legal holds and the retention schedule reach?") without taking over the product ontology is not recorded.
3. How the catalog relates to the Technical Team's Shared semantic model registry (context-map row "data catalog, stewardship", two-way) is not recorded.
