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

**Result (13 December 2026): no group G finding is left.** `validate_catalog.py` went from 305 warnings (118 G1, 185 G2, 2 rows it could not read) to none.

**First pass** (27 domain agents, [`notes/`](notes/)): of 305 items, 253 were `table-fixed` (the table was behind the graph or a recorded decision), 39 `graph-change` (the graph was behind a decision, or held a duplicate), 10 `proposal-marked` (the row is the agent's proposal, now marked so the check skips it) and 3 `other-agent`. The edits made no new finding: 42 were left, all graph changes or items for another agent.

**Round 2** ([`round-2/`](round-2/README.md), 9 agents on the other side of 15 items): 7 `table-fixed`, 6 `agree`, 2 `no-change`. 40 findings were left, all waiting on the graph.

**The Board's decision (13 December 2026, for Governance):** apply all 37 graph changes; the edge from Product continuity planning to Team vendor exit planning is `triggers`; remove the four duplicate edges now; group G becomes an error after five clean runs in a row on `main`, under Governance's rule of 11 December 2026. What was applied to the four `graph.yaml` files (each new edge carries `basis` and a `note` naming the decision and item):

- **Removed** (19 edges): the duplicates and edges no decision supports (G2-121, 163, 164, 169, 172, 183, 218, 219, 239, 240, 266, 283, 285, 299, 300, 301, 303), and the `parallel_with` pairs Vulnerability tracking and Component advisory and withdrawal (G2-173) and TMLU review and Disagreement mediation (G2-290), each drawn both ways.
- **Retyped:** Cash flow and treasury management to Risk appetite reporting, Escalation to the Management Team to Escalated deadlock resolution, Member exchange to Advancement outcome intake, Product Team rebuilding and Venture establishment to Team rebuild cooperation, all `triggers`; Dispute case support and Lawsuit and claim intake, `parallel_with`.
- **Turned round** (`precedes` replaced by `requires` the other way): Vacancy definition requires Consensus decision-making, in Business Support (G1-030) and in the common shape (G1-039); Customer off-boarding requires Subscription-end data handling (G1-083); Customer off-boarding automation tooling requires Off-boarding process development (G1-112).
- **Added:** G1-006, 018, 025 (conditional), 034, 047, 088, 094 (`triggers`), 096, 099, 109, 111.

The 15 contract rows that still described the old edges were then brought into line with the decision, citing it. `contract-checks.ttl` now matches `parallel_with` in either direction, so a pair listed one way is not reported against an edge drawn the other.

**What was still open** after that is settled in the next section.

### The points left open (13 December 2026)

The Board took the recommended option on each (Management domain map, Decisions from review):

- **Graph:** removed Product retirement execution `precedes` Company card administration (a duplicate of the `requires` the other way), Reliability monitoring `precedes` Team vendor exit planning (beside its `triggers`), the five edges to and from Credit and refund advice that rested only on the budget-tracking journey (Finance 10), and Signature routing `precedes` Team vendor management (G1-106, Finance 12). Both `precedes` edges between Member departure handover and Responsibility allocation stay as a loop, with a note on each (G2-220).
- **Contract rows:** the rows for the removed edges went, and the eight rows proposing an edge no decision supports were dropped (G1-013, G1-033, G1-049, G1-086, G1-087, G1-093, G1-097, G1-118). No row is marked as a proposal any more.
- **Context maps:** the rebuild notice the `triggers` decision implies now has a row in both teams' maps ("Notice that Product portfolio management is forming the team's first members or rebuilding the team"), and the Product Team's Team rebuild cooperation contract points to it and to the objections row (G1-104, G1-105). Its account of the rebuild, the formed members and the return of membership still have no row.
- **Without a decision** (mechanical): 62 rows that said an edge was "not yet in the graph" or "to be applied in the graph" now say it is in the graph; the edge citation for G2-232 now reads Team Management 3; the edges for G2-241 and Knowledge Engineering 12 and the Technical method contract now cite the Technical Team's survey.

Nothing from the review is left open.
