# Knowledge-graph format

A deliberately small, human-editable format: one YAML file lists a team's nodes and the typed edges between them. It is easy to review in a pull request and simple to load into a graph library, a graph database or RDF later.

```yaml
graph: technical          # graph name (the team folder)
prefix: tech              # prefix every node id in this file uses
version: 0.1.0

nodes:
  - id: tech:capability/devops-ci-cd-and-reliability
    type: Capability
    label: "DevOps, CI/CD & reliability"
    description: optional text
    props: {}             # any extra key/values
    sources: []           # ids of catalog entries or RAG documents that support this node

edges:
  - from: tech:capability/devops-ci-cd-and-reliability
    to: tech:team
    type: owned_by
    props: {}
```

**Node ids** are `<prefix>:<kind>/<slug>` (the team node is `<prefix>:team`). Ids are stable: rename the `label`, not the id.

**Node types:** `Team`, `Capability`, `Concept`, `Actor`, `Entity`, `Rule`, `Activity`, `Document`.

**Edge types:**

| Type | Meaning |
| --- | --- |
| `owned_by` | Capability or entity is the responsibility of a team or actor |
| `part_of` | Is a component of |
| `is_a` | Is a kind of |
| `relates_to` | General association (prefer a specific type) |
| `requires` | Prerequisite: needs the target first |
| `triggers` | Starting this starts the target |
| `precedes` | Happens before the target in a sequence |
| `parallel_with` | Can run at the same time as the target |
| `governed_by` | Constrained by a rule or policy |
| `uses` | Depends on a capability, tool or entity |
| `documented_by` | Evidence or catalog entry for this node |

Edges may point at nodes in other teams' graphs by full id. Add a new node or edge type here, and to [`knowledge-graph.schema.json`](knowledge-graph.schema.json), before using it.

Validate every graph with `python3 scripts/validate_graphs.py` (needs PyYAML).
