---
id: tech:catalog/policy/one-register-of-recommendations-and-adoptions
status: accepted
steward: tech:role/component-maintainer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [tech:subdomain/reusable-frameworks-components, tech:capability/recommendation-and-adoption-register, tech:capability/innovation-adoption-register]
rule_kind: application-policy
sources:
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 1)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 8)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 4)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 9)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 6)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 17)
---

# The Technical Team keeps one register of what it has recommended and who adopted it

There is one register of what the Technical Team has recommended and which teams adopted it. It is not the record of what a product ships, and shared semantic models are not in it.

## Statement

1. **One register.** The Technical Team keeps one register of what it has recommended and who adopted it. It sits in Architecture & Standards, in Reusable frameworks & components, and covers components, packaged innovations and the standard billing integration, marked "required by policy".
2. **Shared semantic models are a separate record.** They stay in the Shared semantic model registry, because the team that built a model governs it.
3. **Not the record of what a product ships.** Each Product Team records the third-party and open-source components its own product ships, using tooling the Technical Team provides. The register holds what the Technical Team recommended and who adopted it.
4. **What else it holds.** Every version of an MCP generator, agent framework, automation tool or model integration that AI & Agent Engineering releases is entered in the register, with the teams that adopted it (AI & Agent Engineering 1 and 8). Ontology quality tooling is a component in the register (Knowledge Engineering 4).
5. **How adoption is shown.** Adoption is read from each team's own dependency and shipped-component records; no report is asked of the team (Knowledge Engineering 4; Architecture & Standards 9). For a vulnerability, adopters are found from each team's shipped-component inventory (Business Support, Data Management & Security 6).
6. **One owning record per fact.** The register owns what the Technical Team recommended and who adopted it; it refers to, and does not own, a product's record of what it ships, a shared semantic model (owned in the Shared semantic model registry) or a data asset (owned in Business Support's data catalog) (Business Support, Data Management & Security 17).

## Where it comes from

- Technical Team domain map, Decisions from review, "How many registers does the Technical Team keep of what it has recommended and who adopted it?": "**One**, in Architecture & Standards (**Reusable frameworks & components**), covering components, packaged innovations, the standard billing integration (marked "required by policy") and every released version of an MCP generator, agent framework, automation tool or model integration (AI & Agent Engineering 1; Architecture & Standards 9 and 10). Shared semantic models stay a separate record in the **Shared semantic model registry**, because the team that built a model governs it."
- Technical Team domain map, Decisions from review, "Who records the third-party and open-source components products ship?": "Each Product Team, for its own product, using **tooling the Technical Team provides**. The Technical Team keeps a **register of what it has recommended and who adopted it**."
- The same decision in the Management domain map, Decisions from review, "Who records which third-party and open-source components each product ships?".
- Technical Team domain map, Reusable frameworks & components: "Also the one register of what the Technical Team has recommended (components and packaged innovations) and who adopted it."

- Steward-survey decisions (7 December 2026): Technical, AI & Agent Engineering 1 and 8, Knowledge Engineering 4, Architecture & Standards 9; Business Support, Data Management & Security 6 and 17.

## Standing of this entry

A policy, not an invariant: a choice Durion has recorded, which a later decision could change. The domain maps it cites are themselves `status: draft`. It states no law.

## Not settled by this rule

- What counts as a recommendation beyond components, packaged innovations, the standard billing integration and the AI & Agent Engineering items in point 4. Journeys that release reference architectures and a design system also use the register.
- When the register is reconciled with what products ship.
- Who outside the Technical Team may read the register.
- How long an entry is kept: the retention schedule sets no period.

## Governs

- [`../capabilities/recommendation-and-adoption-register.md`](../capabilities/recommendation-and-adoption-register.md)
- [`../capabilities/innovation-adoption-register.md`](../capabilities/innovation-adoption-register.md)
