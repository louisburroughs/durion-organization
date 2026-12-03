# Business Support Team: domain models

**Start here:** [`domain-map.md`](domain-map.md) sets out the team's 25 subdomains in seven domains, and [`context-map.md`](context-map.md) shows how they connect, where anti-corruption layers sit, and the interfaces with external parties and the other Durion teams.

One Markdown file per area, named after its slug (for example `finance-accounting-and-operations.md`). Start from [`../../_templates/domain-model.md`](../../_templates/domain-model.md).

A domain model describes what exists in an area: its concepts, actors, entities and how they relate. It is where a model is worked out and discussed. When the meaning is agreed:

- its terms, rules and states move into [`../knowledge-catalog/`](../knowledge-catalog/), which is authoritative;
- its concepts and relationships are added to [`../knowledge-graph/graph.yaml`](../knowledge-graph/graph.yaml).
