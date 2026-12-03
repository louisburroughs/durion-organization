# Product Team ontology

**Product Team** (one per product; autonomous enterprise). Knowledge-graph prefix: `pt`.

This ontology describes how **every** Product Team runs: its work, its self-management, its economics and its interfaces with the Management, Business Support and Technical Teams. It is generic: each Product Team follows it.

It is **not** a product ontology. What a product knows about its own business (for example Workshop, Positivity's ontology) lives with that product and follows the [product ontology guidelines](../../guidelines/product-ontology/README.md).

## Responsibilities

The poster shows each Product Team with three areas; the [domain map](domain-models/domain-map.md) breaks them down further.

| Area | Graph node |
| --- | --- |
| Engineering | `pt:capability/engineering` |
| Sales & Marketing | `pt:capability/sales-and-marketing` |
| Customer Experience | `pt:capability/customer-experience` |

## Layout

| Folder | What goes in it |
| --- | --- |
| [`domain-models/`](domain-models/) | Concepts, actors, entities and their relationships for each area |
| [`rag/`](rag/) | Source documents and evidence that ground AI answers, listed in `manifest.yaml` |
| [`knowledge-graph/`](knowledge-graph/) | `graph.yaml`: typed nodes and edges in the shared graph format |
| [`knowledge-catalog/`](knowledge-catalog/) | The accepted, versioned business meaning: glossary, policies, invariants, state models, specifications |
| [`tools/`](tools/) | MCP tool contracts (to be decided) |

See [../README.md](../README.md) for how the layers fit together.
