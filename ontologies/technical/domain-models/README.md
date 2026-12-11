# Technical Team: domain models

**Start here:** [`domain-map.md`](domain-map.md) sets out the team's 24 subdomains in six domains, and [`context-map.md`](context-map.md) shows how they connect, how the domains couple, and the interfaces with external parties and the other Durion teams.

One Markdown file per area, named after its slug (for example `architecture-and-platform-services.md`). Start from [`../../_templates/domain-model.md`](../../_templates/domain-model.md).

A domain model describes what exists in an area: its concepts, actors, entities and how they relate. It is where a model is worked out and discussed. When the meaning is agreed:

- its terms, rules and states move into [`../knowledge-catalog/`](../knowledge-catalog/), which is authoritative;
- its concepts and relationships are added to [`../knowledge-graph/graph.yaml`](../knowledge-graph/graph.yaml).

[`standards-proposals/`](standards-proposals/) holds the drafts that Technical standards puts to Standards for approval: the contract template, the error scheme, the node and edge types, the permission-mapping standard, and guide 8 with versioning (fifth open register, tech5-052). They are proposals, not catalog entries, and carry no graph node. A proposal's `status` becomes `approved` only when Standards records its decision with the CTO's agreement.
