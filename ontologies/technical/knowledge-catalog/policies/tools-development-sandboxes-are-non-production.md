---
id: tech:catalog/policy/tools-development-sandboxes-are-non-production
status: draft
steward: TBD
version: 0.1.0
supersedes:
graph_nodes: [tech:subdomain/tools-development-sandboxes, tech:capability/sandbox-provisioning]
rule_kind: application-policy
sources:
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 12)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 1)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-047)
---

# Tools-development sandboxes are non-production and are for the Technical Team's tools development

The Technical Team's sandboxes are non-production environments for developing and testing its tools. The Technical Team runs nothing in production, and Product Teams keep their own sandboxes for product development.

## Statement

1. The Technical Team's tools-development sandboxes are **non-production** environments. The Technical Team runs nothing in production; its sandboxes are the only environments it runs.
2. They are for the Technical Team's **tools development**: developing and testing its tools. **Product Teams keep their own sandboxes** for product development.
3. A tools-development sandbox holds **no customer or personal data unless Business Support's policy allows it**. A sandbox found holding data it may not hold is in **breach**, and tools tested in a breached sandbox are **tested again** before they are relied on. Records still to be kept from a sandbox **move before it is retired**, to the record store in Tools-development sandboxes, under the retention schedule of Records management & retention and, where personal data is in it, as a restricted store (steward survey decisions, AI & Agent Engineering 12 and Experimentation & Innovation 1; open register, tech-047).

## Where it comes from

- Technical Team domain map, purpose: "Practices and tooling, not execution. The Technical Team runs nothing in production. Product Teams build, deploy and run their own products with what the Technical Team provides. Both keep their own sandboxes: Product Teams for product development, the Technical Team for tools development." (`ontologies/technical/domain-models/domain-map.md`).
- Technical Team domain map, Experimentation & Innovation, subdomain *Tools-development sandboxes*: "The non-production environments where the Technical Team develops and tests tools. Product Teams keep their own sandboxes for product development."
- Technical Team domain map, scope decision "Production operations": "None. The Technical Team runs only its own tools-development sandboxes."
- Technical Team domain map, Decisions from review, "Lab environments": "Both keep sandboxes: Product Teams for product development, the Technical Team for tools development."
- Technical Team context map, design principle 1 and the subdomain link Tools-development sandboxes to Technology research & experiments: "Tools are developed and tested in the Technical Team's own sandboxes, not in production" (`ontologies/technical/domain-models/context-map.md`).
- Steward survey, AI & Agent Engineering 12 (confirmed by The Board, 7 December 2026; `ontologies/technical/domain-models/decisions-steward-survey.md`): "A tools-development sandbox holds no customer or personal data unless Business Support's policy allows; holding forbidden data is a breach; tools tested in a breached sandbox are retested; kept records move to a store Records management & retention names before retirement." Point 3. Needs agreement from `bss-data-management-security`.
- Steward survey, Experimentation & Innovation 1: records still to be kept move to a Technical Team record store under Records management & retention's rules before a sandbox is retired. Point 3.

## Standing of this entry

Draft. A policy, not an invariant: a choice about how Durion divides the work between the Technical Team and the Product Teams, which a recorded decision could change. The domain map it cites is itself `status: draft`. The first half of point 1 ("runs nothing in production") is a rule of the whole Technical Team; it is restated here only as far as it bears on the sandboxes, and no team-wide entry exists for it yet. Point 3 rests on Business Support's policy for what it allows, which is not stated.

## Not settled by this rule

- What Business Support's policy allows into a sandbox. Point 3 settles that no customer or personal data enters unless that policy allows it; the policy itself is Business Support's and "not yet stated" (Technical journey map, *Providing a tools-development sandbox*, stage 4, gap).
- How a sandbox is kept separate from production systems and from Product Teams' sandboxes. That sits in the candidate capability Non-production isolation (`tech:capability/non-production-isolation`).
- Whether a validation may use a willing Product Team's own product-development sandbox besides the Technical Team's (Technical journey map, *Generalizing and validating an innovation*, stage 3, gap).
- Whether joint experiments with a Product Team or a research partner run in the Technical Team's sandboxes on the same terms as the team's own work (the journey map uses Sandbox provisioning in those journeys; no rule is recorded).

## Governs

- [`../capabilities/sandbox-provisioning.md`](../capabilities/sandbox-provisioning.md)
