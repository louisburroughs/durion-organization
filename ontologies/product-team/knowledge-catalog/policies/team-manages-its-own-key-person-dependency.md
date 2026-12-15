---
id: pt:catalog/policy/team-manages-its-own-key-person-dependency
status: accepted
steward: pt:role/continuity-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [pt:capability/key-dependency-tracking, pt:subdomain/product-succession-continuity]
rule_kind: application-policy
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
---

# The team manages its own key-person dependency

A Product Team manages its own key-person dependency; nobody holds a company-wide view of it.

## Statement

1. Each Product Team manages its own key-person dependency.
2. Nobody holds the company-wide view of key-person dependency centrally. The Management, Business Support and Technical Teams each manage their own in the same way.

## Where it comes from

- Product Team domain map, Decisions from review: "Who holds the company-wide view of key-person dependency? Nobody centrally. **Each team manages its own**, including the Management, Business Support and Technical Teams." (`ontologies/product-team/domain-models/domain-map.md`). The same row is in the Management, Business Support and Technical domain maps.
- The graph places the Product Team's side in the subdomain Product succession & continuity, as the candidate capability `pt:capability/key-dependency-tracking` (`props.basis: map`). The placement in that subdomain is the graph's, not the decision's.
- The residual key-person dependency goes, as an aggregate with no personal data, into the team's own risk report (Product Team decisions-steward-survey.md, rows pt-030 and P-32; context-map row Product succession & continuity to Project management).

## Standing of this entry

A policy, not an invariant: a choice about where a responsibility sits, which a recorded decision could change. It states the Product Team's side of a decision that covers all four teams; the other teams have no catalog entry for it. The domain maps cited are themselves `status: draft`.

## What this entry does not say

- What counts as a key-person dependency, how often a team looks for one, or when one "threatens support of the product". None is recorded.
- Who holds emergency access. That is a separate decision: break-glass access to critical accounts held by one person or one team is held by the Management Team, in Workplace technology & support (Management domain map, Decisions from review; Product Team domain map, "What is reserved to the Management Team in an emergency?"). It has no catalog entry yet and is the Management Team's to write.

## Governs

- [`../capabilities/key-dependency-tracking.md`](../capabilities/key-dependency-tracking.md)
