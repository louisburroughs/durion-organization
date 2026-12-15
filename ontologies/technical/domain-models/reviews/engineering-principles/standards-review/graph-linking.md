---
id: tech:review/engineering-principles/standards-review/graph-linking
status: draft
owner: tech:domain/knowledge-engineering
---

# How the 92 principles enter the Technical graph (form C)

Knowledge Engineering's answer to the CTO agent's request (`durion-cto.md`; `OUTCOME.md`, "For The Board"). Everything below is a **Proposal**. It uses only the node and edge types in `ontologies/_schemas/README.md` and only the `props` keys that file already lists, so it needs no change to `scripts/models.py` or the JSON Schema. It follows the pattern of the `Rule` nodes already in the graphs (for example `tech:policy/transfer-needs-selection-by-the-receiving-team`). The graph is written only in the apply, not here.

## 1. The six theme policies (catalog)

One catalog policy entry per theme, in `ontologies/technical/knowledge-catalog/policies/`, with each principle as a numbered rule:

| Theme | Code | Catalog id | Kept by (front-matter `owner`) |
| --- | --- | --- | --- |
| Architecture | ARC | `tech:catalog/policy/engineering-principles-architecture` | `tech:domain/architecture-standards` |
| Security | SEC | `tech:catalog/policy/engineering-principles-security` | `tech:domain/architecture-standards` |
| Delivery and operations | OPS | `tech:catalog/policy/engineering-principles-delivery` | `tech:domain/delivery-practices-tooling` |
| AI | AI | `tech:catalog/policy/engineering-principles-ai` | `tech:domain/ai-agent-engineering` |
| User experience | UX | `tech:catalog/policy/engineering-principles-user-experience` | `tech:domain/architecture-standards` |
| Domain modelling | DOM | `tech:catalog/policy/engineering-principles-domain-modelling` | `tech:domain/knowledge-engineering` |

The slugs follow the review files' names, so each entry can be traced to its source file. Front matter: `status: accepted`, `version: 1.0.0` (publication as version 1, `OUTCOME.md` point 3), `rule_kind: application-policy`, `graph_nodes` listing the theme's `Rule` nodes plus every node they govern (so catalog check E2 covers them), and `sources` naming the Management domain map (the approval) and the review file. The general clause and the transition rule are written once in each entry (`FINAL-APPLY.md` point 4).

## 2. One `Rule` node per principle (92 nodes)

```yaml
- id: tech:policy/ep-dom-01
  type: Rule
  label: "EP-DOM-01 One owner per fact, placed by meaning"
  props:
    status: accepted
    kind: policy
    rule_kind: application-policy
  sources: ["tech:catalog/policy/engineering-principles-domain-modelling"]
```

- **Id:** `tech:policy/ep-<code>-<nn>`, lower case (`tech:policy/ep-arc-04`, `tech:policy/ep-ai-08`). The code is already how every file cites a principle, and it never changes when a title is reworded (ids are stable; rename the `label`).
- **Label:** the code and the short title, as in the principles file.
- **`rule_kind: application-policy`:** an approved standard is a rule Durion chose for itself. It is not an `external-constraint` (that is a law or outside standard), even though Product Teams must accept it as it is.
- **No `theme` key.** `theme` is not a listed `Rule` key, so adding it would raise a validator warning and need a models change (The Board, M2). The theme is already in the id and in `sources`. If The Board wants a `theme` key, list it in the README and `scripts/models.py` first.
- **No node for a theme.** The outcome agreed 92 `Rule` nodes. The catalog entry groups them. *Alternative (not recommended):* six more `Rule` nodes (`tech:policy/engineering-principles-<theme>`) with each principle `part_of` its theme. That adds 6 nodes and 92 edges for a grouping that `sources` already gives.

## 3. Edges

| Edge | From | To | `props` | Where it is written |
| --- | --- | --- | --- | --- |
| `governed_by` | each capability, subdomain or domain named by graph id in the principle's "Applies to" | the principle's `Rule` | `basis: "EP-DOM-01, Applies to"` | in the graph of the **source** node, as existing cross-team `governed_by` edges are (for example `bss:capability/budget-planning-advice` → `mgmt:policy/...`, written in the Business Support graph) |
| `relates_to` | the `Rule` | the Technical domain that keeps its theme (the table above) | `role: "keeps this standard"` | Technical graph |

- Only ids that resolve to a graph node become edges. Agents, guides, templates and words in "Applies to" ("Business Support's retention schedule", "guide 3") stay as text in the catalog entry.
- The edges from `pt:` and `bss:` nodes go in the Product Team and Business Support graphs. Those teams have already agreed the principles. Writing the edges in their graphs still needs a confirmation from each graph's side: `pt-product-ontology` for the Product Team graph, and the Business Support agents for theirs. No single steward of the Business Support graph is recorded.
- No `relates_to` to `mgmt:subdomain/standards` is proposed. The approval is recorded in the Management domain map and in the catalog entry's `sources`.
- No principle-to-principle edges. Cross-references such as "see EP-ARC-01" stay in the text. `requires`, `precedes`, `triggers` and `parallel_with` are for capabilities.

## 4. Checks the apply should expect

- **E9:** every rule names a source. **E8:** every source exists. **E2:** every `graph_nodes` entry is a node.
- `validate_graphs.py` runs on all four graphs because of the cross-team edges.
- `generate_capability_maps.py --check` is unaffected, because it reads capabilities, roles and journeys only.
- Rough count: 92 nodes, 92 `relates_to` edges, and one `governed_by` edge per resolvable "Applies to" id. The apply should count the `governed_by` edges and report the total.

## Points left open

- Whether The Board wants a `theme` key (section 2).
- Agreement from the stewards of the Product Team and Business Support graphs to write the cross-team `governed_by` edges in their graphs (section 3).
