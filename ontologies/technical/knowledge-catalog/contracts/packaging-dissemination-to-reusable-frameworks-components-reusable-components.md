---
id: tech:catalog/contract/packaging-dissemination-to-reusable-frameworks-components-reusable-components
status: accepted
steward: tech:role/innovation-disseminator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/packaging-dissemination
  to: tech:subdomain/reusable-frameworks-components
  carries: "reusable components"
  maps: [ontologies/technical/domain-models/context-map.md]
graph_nodes: [tech:subdomain/packaging-dissemination, tech:subdomain/reusable-frameworks-components]
sources:
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - tech:catalog/capability/innovation-packaging
  - tech:catalog/contract/innovation-packaging
  - tech:catalog/contract/component-intake
  - tech:catalog/contract/recommendation-and-adoption-register
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
---

# Packaging & dissemination to Reusable frameworks & components, reusable components: cross-domain contract

Promises Reusable frameworks & components (Architecture & Standards) that what Packaging & dissemination hands it on this row is a packaged innovation the Innovation disseminator has approved, and that the hand-over neither takes the asset into the maintained set nor records it in the register: both stay with Reusable frameworks & components.

## Context-map link realized

Technical Team context map, section 1, subdomain connections: "Packaging & dissemination | Reusable frameworks & components | reusable components | Packaged assets become maintained components" (`ontologies/technical/domain-models/context-map.md`). Section 2, between domains: "Experimentation & Innovation → Architecture & Standards | Customer–supplier | Packaged components join the reusable frameworks."

The link is inside the Technical Team, so one map shows it. The graph has Innovation packaging `relates_to` Reusable frameworks & components, "take-on of packaged assets as maintained components".

## Owner

Packaging & dissemination (Technical Team, Experimentation & Innovation) owns the meaning of a packaged innovation. Reusable frameworks & components (Technical Team, Architecture & Standards) is its customer and owns what it does with it: intake into the maintained set and the one register. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

Source capability: `tech:capability/innovation-packaging` (guarantee 1). Receiving capabilities: `tech:capability/component-intake` (input "A packaged reusable component", row "reusable components") and, for a recommendation, `tech:capability/recommendation-and-adoption-register` (input "A recommendation … Packaging & dissemination, for packaged innovations"); agent tooling built from a domain agent method or another team's process goes through Component intake (AI & Agent Engineering 11); for other packaged innovations which applies is open (open questions 1 and 2).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| A packaged innovation | A reusable asset made from a validated innovation, approved by the Innovation disseminator. *Proposed:* What a package holds is not recorded (Technical glossary, "Packaged innovation") | no | Once the Innovation disseminator has approved the package (`tech:catalog/contract/innovation-packaging`, guarantee 1) |
| *Proposed.* Where it was shown to work | The approved validation result the package rests on | no | With the packaged innovation (`tech:catalog/contract/cross-context-validation`, guarantee 1) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Nothing is recorded as required back | – | – | – |

Nothing is recorded as flowing back on this row. What Packaging & dissemination learns of a declined intake is open (`tech:catalog/contract/component-intake`, open question 3).

## Permitted interactions

Kind of interface: an **agreed message** between two domains of the Technical Team (customer–supplier; context map, design principle 4, "Between domains, only agreed messages cross").

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Packaging & dissemination | Hand over a packaged innovation it has approved | *Proposed:* Hand over an assembled package not yet approved; take the asset into the maintained set or record it in the register itself (`tech:catalog/policy/one-register-of-recommendations-and-adoptions`, point 1); run it in a product (`tech:catalog/policy/tools-development-sandboxes-are-non-production`, point 1) |
| Reusable frameworks & components | Take the asset in, or decline it, by its own intake; record a recommendation in the one register | Treat the hand-over as an intake already accepted (`tech:catalog/contract/component-intake`, guarantee 1) or as a recommendation already decided |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Packaged innovation | Technical Team | In the glossary (draft) |
| Reusable component | Technical Team | In the glossary (draft); whether every packaged innovation is taken in is open |
| Recommendation (Technical Team) | Technical Team | In the glossary (draft); whether the Technical Team's own tooling is one is undecided |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* A packaged innovation is asked for and none has been approved | `tech.not-found.packaged-innovation-not-found` (proposed in this run) | Waits for the package to be approved |
| Packaging & dissemination is asked to record the item in the register | `tech.declined.packaging-is-not-registering` (existing) | Records it through Recommendation and adoption register |
| *Proposed.* It is needed whether the packaged tooling is a recommendation the register holds | `tech.undecided.what-counts-as-a-recommendation` (existing) | Stops and raises the open question |
| *Proposed.* The receiving side declines the candidate at intake | `tech.declined.component-intake-not-accepted` (existing, raised by Component intake) | Open: what Packaging & dissemination does next (open question 3) |

## Links

- Capability contracts on each side: [`innovation-packaging.md`](innovation-packaging.md); [`component-intake.md`](component-intake.md); [`recommendation-and-adoption-register.md`](recommendation-and-adoption-register.md).
- Specifications: [`../specifications/innovation-packaging.feature`](../specifications/innovation-packaging.feature); [`../specifications/component-intake.feature`](../specifications/component-intake.feature)
- Rules: [`../policies/one-register-of-recommendations-and-adoptions.md`](../policies/one-register-of-recommendations-and-adoptions.md); [`../policies/tools-development-sandboxes-are-non-production.md`](../policies/tools-development-sandboxes-are-non-production.md)
- Decisions: Technical domain map, Decisions from review, "How many registers does the Technical Team keep of what it has recommended and who adopted it?"

## Open questions

1. *Settled for agent tooling* (AI & Agent Engineering 11): it goes through Component intake. Whether every other packaged innovation does is open. Needs agreement from `tech-architecture-standards`.
2. Whether a recommendation for the register crosses on this row. The register's contract names Packaging & dissemination as a source of recommendations for packaged innovations and cites no row for it.
3. What follows a declined intake (`tech:catalog/contract/component-intake`, open question 3).
4. Needs agreement from `tech-architecture-standards`: the receiving side is stated only as its own contracts state it.
