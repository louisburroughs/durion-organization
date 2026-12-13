---
id: tech:review/contract-tables
status: draft
owner: Technical Team (Knowledge Engineering)
date: 2026-12-13
sources:
  - ontologies/_schemas/shapes/contract-checks.ttl
  - ontologies/technical/domain-models/reviews/semantic-tooling.md
---

# Review: contract tables against the graph

The new contract-table check (group G, warnings since 13 December 2026) compares each capability contract's "Related capabilities" table with the typed edges between capabilities in the graphs (`requires`, `precedes`, `triggers`, `parallel_with`). On 13 December 2026 it gave 305 findings. The Board asked that they go to the domain agents who own them.

- **G1:** a row of a contract's table that is not an edge of the graph.
- **G2:** an edge of the graph that neither capability's contract lists.
- **Unreadable:** a row the check cannot read (2).

Each domain agent has a worklist in [`worklists/`](worklists/) (one file per agent, the items of the capabilities its domain owns) and writes its answers to `notes/<agent>.yaml`.

## Brief for each domain agent

For each item in your worklist, read the contract (`ontologies/<team>/knowledge-catalog/contracts/<slug>.md`, section "Related capabilities"), the graph edge if there is one (`ontologies/<team>/knowledge-graph/graph.yaml`), and the decisions that may settle it: your team's `domain-models/domain-map.md` (Decisions from review) and `domain-models/decisions-steward-survey.md`. Then give one verdict:

| Verdict | When | What you do |
| --- | --- | --- |
| `table-fixed` | The graph is right and the table is out of date (for example a later decision changed or removed the link, or the edge type in the table is wrong) | Edit your own contract's table: for G1, correct or remove the row; for G2, add the row to the contract of the edge's `from` capability if it is yours, otherwise say which contract should list it. Cite the basis in the row's "Why" cell. |
| `proposal-marked` | The row states a link nobody has decided | Keep the row, and mark its Edge cell as a proposal in brackets, for example `requires (proposal, not decided)`. The check skips such rows. |
| `graph-change` | The table is right and the graph is out of date (the link is recorded in a decision, or in the contract's own preconditions, and the graph lacks it or has the wrong type) | Change nothing. Give the edge to add, remove or retype, and its basis. These go to The Board as points to confirm. |
| `other-agent` | The item belongs to a capability of another domain | Change nothing. Name the agent. |
| `open` | Neither side can be settled from the record | Change nothing. Say in one line what is missing. |

Rules:

- Work only from the repository. Never invent a decision. A verdict of `table-fixed` or `graph-change` needs a basis you can cite (a decision row, a contract precondition or guarantee, a journey stage). Your own view on a link is a **Proposal** and goes under `proposal-marked` or `open`.
- Edit only the contracts of your own domain's capabilities, and only their "Related capabilities" table. Never edit a graph, another domain's file, or a generated file.
- For an unreadable row, rewrite the row so a reader and the check can both follow it: one capability per cell, by id or label, and one edge type from the four, or mark it as a proposal. "Triggered by" is written as the other capability `triggers` this one.
- Where `other_agents` names another agent, the other side may also list the link; say so in the note if their contract disagrees with yours, as a **Cross-team conflict**, without resolving it.

Notes file format (`notes/<agent>.yaml`):

```yaml
agent: pt-management
items:
  - id: G1-080
    verdict: table-fixed          # table-fixed | proposal-marked | graph-change | other-agent | open
    basis: pt domain map, Decisions from review, 9 December 2026, row "..."
    change: removed the row; the link was replaced by ...   # what you changed, or the graph change you propose
conflicts: []                     # cross-team conflicts, one line each
```

## Outcome

Filled in after the agents' pass: the counts by verdict, the graph changes for The Board, and what is still open.
