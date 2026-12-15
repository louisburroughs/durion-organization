---
id: mgmt:catalog/policy/strategic-partnerships-planned-up-to-agreement
status: accepted
steward: mgmt:role/chief-executive-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [mgmt:capability/strategic-partnership-planning, mgmt:subdomain/strategy]
rule_kind: application-policy
sources:
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/knowledge-graph/graph.yaml
---

# Strategic partnerships are planned in Strategy, up to the point a partnership is agreed

1. **Strategic partners connect to Strategy.** Strategic partners are an external party of the Management Team; alliances and joint plans flow between them and the Strategy subdomain, both ways.[^1]
2. **Through an anti-corruption layer.** Like every external party, a strategic partner connects through an anti-corruption layer: the partner's own terms are translated at the edge and do not become Management Team terms.[^2]
3. **Partners inform strategy.** Corporate strategy is informed by investors, strategic partners, key accounts and market intelligence.[^3]
4. **Planning ends where the partnership is agreed.** Strategic partnership planning covers identifying and planning alliances with strategic partners up to the point a partnership is agreed.[^4] Running a strategic partner once a partnership is agreed is out of scope for now.[^5]
5. **Licensing Durion's intellectual property to others is out of scope for now**, by the same decision.[^5]

## Classification

`application-policy`: a scope decision recorded in the Management domain map's "Decisions from review", a responsibility recorded in the domain map, and an external-party row of the Management context map. It states no law.

## Open questions

- Which subdomain takes on a strategic partner once agreed, when the matter comes back into scope.
- Whether a research partnership with a university or the research community (Technical Team, `tech:journey/research-partnership`, stage 2) counts as a strategic partnership under point 4.
- Point 4 rests on the candidate graph description of `mgmt:capability/strategic-partnership-planning`, not on a decision; the out-of-scope half rests on a decision.

[^1]: `ontologies/management/domain-models/context-map.md`, section 3, External parties: "Strategic partners | Strategy | Alliances, joint plans | Two-way".
[^2]: `ontologies/management/domain-models/context-map.md`, section 3, External parties ("Every external interface goes through an anti-corruption layer").
[^3]: `ontologies/management/domain-models/domain-map.md`, Strategy & Governance, Strategy row.
[^4]: `ontologies/management/knowledge-graph/graph.yaml`, `mgmt:capability/strategic-partnership-planning`, description (candidate).
[^5]: `ontologies/management/domain-models/domain-map.md`, Decisions from review: "Who owns licensing Durion's intellectual property to others, and running a strategic partner once a partnership is agreed? | Out of scope for now, like sales partners."
