---
id: pt:catalog/policy/team-keeps-its-own-product-development-sandboxes
status: draft
steward: TBD
version: 0.1.0
supersedes:
graph_nodes: [pt:subdomain/sre, pt:capability/sandbox-environment-provisioning]
rule_kind: application-policy
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/technical/domain-models/domain-map.md
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
---

# The team keeps its own product-development sandboxes, provided in SRE, as non-production environments

Draft. Not agreed until the steward approves it.

A Product Team develops and tests its product in sandboxes of its own. They are provided in the team's SRE subdomain and are non-production environments.

## Statement

1. **The team's own.** Each Product Team keeps its own sandboxes for product development. They are not the Technical Team's tools-development sandboxes.
2. **Provided in SRE.** The team's product-development sandboxes are provided in its **SRE** subdomain, for Product engineering, where changes are tried first.
3. **Non-production.** A product-development sandbox is a non-production environment for development and testing.

## Where it comes from

- Product Team domain map, SRE: "SRE also provides the team's own product-development sandboxes, its non-production environments for development and testing." (`ontologies/product-team/domain-models/domain-map.md`).
- Product Team context map, subdomain connection "SRE | Product engineering | fixes, sandbox environments | Incidents become fixes, and SRE provides the sandboxes where changes are tried first".
- Technical Team domain map, Decisions from review, "Lab environments": "Both keep sandboxes: Product Teams for product development, the Technical Team for tools development." (`ontologies/technical/domain-models/domain-map.md`). The Technical Team's side is [`tech:catalog/policy/tools-development-sandboxes-are-non-production`](../../../technical/knowledge-catalog/policies/tools-development-sandboxes-are-non-production.md), point 2.

## Standing of this entry

Draft. A policy, not an invariant: a choice about where a responsibility sits, which a recorded decision could change. The domain maps cited are themselves `status: draft`. It states no law.

## What this entry does not say

- Which data may enter a sandbox, in particular production or customer data. The journey map records the gap (*Providing a development sandbox*, stage 2: "Rules for using production or customer data in sandboxes are not linked"); those rules would come from Business Support's security and privacy policies, and none is stated.
- How a sandbox is kept apart from production. The Technical Team's *Non-production isolation* covers only its own sandboxes.
- Who may use a team's sandbox from outside the team, for example a Technical Team validation (open in the Technical Team's policy).
- What a sandbox may cost, and how sandboxes are retired (journey map, *Providing a development sandbox*, stage 4, gap).

## Governs

- [`../capabilities/sandbox-environment-provisioning.md`](../capabilities/sandbox-environment-provisioning.md)
