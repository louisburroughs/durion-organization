---
id: tech:catalog/policy/one-register-of-recommendations-and-adoptions
status: draft
steward: TBD
version: 0.1.0
supersedes:
graph_nodes: [tech:subdomain/reusable-frameworks-components, tech:capability/recommendation-and-adoption-register]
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

Draft. Not agreed until the steward approves it.

There is one register of what the Technical Team has recommended and which teams adopted it. It is not the record of what a product ships, and shared semantic models are not in it.

## Statement

1. **One register.** The Technical Team keeps one register of what it has recommended and who adopted it. It sits in Architecture & Standards, in Reusable frameworks & components, and covers components and packaged innovations.
2. **Shared semantic models are a separate record.** They stay in the Shared semantic model registry, because the team that built a model governs it.
3. **Not the record of what a product ships.** Each Product Team records the third-party and open-source components its own product ships, using tooling the Technical Team provides. The register holds what the Technical Team recommended and who adopted it.

## Where it comes from

- Technical Team domain map, Decisions from review, "How many registers does the Technical Team keep of what it has recommended and who adopted it?": "**One**, in Architecture & Standards (**Reusable frameworks & components**), covering components and packaged innovations. Shared semantic models stay a separate record in the **Shared semantic model registry**, because the team that built a model governs it."
- Technical Team domain map, Decisions from review, "Who records the third-party and open-source components products ship?": "Each Product Team, for its own product, using **tooling the Technical Team provides**. The Technical Team keeps a **register of what it has recommended and who adopted it**."
- The same decision in the Management domain map, Decisions from review, "Who records which third-party and open-source components each product ships?".
- Technical Team domain map, Reusable frameworks & components: "Also the one register of what the Technical Team has recommended (components and packaged innovations) and who adopted it."

## Standing of this entry

Draft. A policy, not an invariant: a choice Durion has recorded, which a later decision could change. The domain maps it cites are themselves `status: draft`. It states no law.

## Not settled by this rule

- What counts as a recommendation beyond components and packaged innovations. The graph's description of the capability adds "frameworks"; journeys that release reference architectures, a design system and the Technical Team's own tooling also use the register.
- How an adoption comes to be recorded: on the adopting team's confirmation, on a report from the Technical Team, or from a product's own record of what it ships; and whether a team is asked to report at all.
- When the register is reconciled with what products ship.
- Who outside the Technical Team may read the register.
- How long an entry is kept: the retention schedule sets no period.

## Governs

- [`../capabilities/recommendation-and-adoption-register.md`](../capabilities/recommendation-and-adoption-register.md)
