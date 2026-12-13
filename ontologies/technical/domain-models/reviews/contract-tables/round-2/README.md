# Contract tables, round 2: the other side of each disagreement

The first pass left twelve disagreements between two contracts, or between a contract and another team's graph proposal, and three items one agent passed to another. Each goes here to the agent on the other side. Same rules as the first pass ([brief](../README.md)): edit only your own contracts' "Related capabilities" tables, never a graph; cite a basis; your own view is a **Proposal**.

For each item answer one of:

- `table-fixed`: your table was behind the graph or a recorded decision; you corrected it.
- `agree`: you agree with the other agent's proposed graph change (say so; The Board confirms it).
- `disagree`: you hold a different view. Give your basis in one line. The item goes to The Board with both views.
- `no-change`: nothing to do (say why).

Write your answers to `round-2/notes/<agent>.yaml` with the same layout as the first pass (`items:` with `id`, `verdict`, `basis`, `change`).

## Items

| Agent | Id | What the other side said |
| --- | --- | --- |
| tech-architecture-standards | G2-173 | bss-data-management-security: `component-advisory-and-withdrawal.md` lists only `parallel_with` vulnerability-tracking; decision bss-057 (The Board, answer A) drew a `triggers` edge and a context-map row. Your table may be out of date. |
| pt-product-evolution | G2-178 | mgmt-finance-investor-relations: `product-retirement-execution.md` lists `precedes` mgmt company-card-administration; the graph and Management's contract have company-card-administration `requires` product-retirement-execution (Finance & Investor Relations 8). |
| mgmt-strategy-governance | G1-066 | mgmt-risk-compliance: `delegated-limit-setting.md` still lists risk-assessment-and-treatment `precedes` it; the graph has `requires` (Risk & Compliance 3). |
| mgmt-strategy-governance | G1-104, G1-105 | pt-management: the Product Team's `team-rebuild-cooperation.md` read the links from product-team-rebuilding and venture-establishment as `triggers` (its precondition 1); your contracts and graph have `parallel_with`. It marked its rows as proposals. Which type holds? |
| bss-team-management | G1-048 | mgmt-strategy-governance proposes retyping bss escalation-to-management-team → mgmt escalated-deadlock-resolution from `precedes` to `triggers` (its contract's precondition 1). Your contract and graph say `precedes`. |
| bss-data-management-security | G1-083 | pt-customer-experience proposes that pt customer-off-boarding `requires` bss subscription-end-data-handling (its precondition 3), replacing the graph's `precedes`. Your contract lists `precedes`. |
| bss-data-management-security | G1-025 | bss-procurement-advisory proposes purchase-requirements-definition `requires` vendor-security-requirements (its precondition 3); the graph has no edge; your contract lists `precedes`. Which type? |
| bss-legal | G1-106 | pt-finance: `signature-routing.md` lists `precedes` pt team-vendor-management, an edge the graph no longer has; under Product Team Finance 12 the signed contract reaches outside-service-contracting. |
| bss-legal | G1-112 | tech-ai-agent-engineering proposes that tech customer-off-boarding-automation-tooling `requires` bss off-boarding-process-development (its precondition 1), replacing the graph's process `precedes` tooling. Your contract (line 98) lists `precedes`. |
| bss-financial-advisory | G2-266 | pt-finance: `budget-planning-advice.md` lists `requires` pt operating-budget-planning; the graph has operating-budget-planning `precedes` budget-planning-advice (Product Team Finance 5). |
| bss-coaching-advice | G2-290 | pt-management: the graph holds both pt tmlu-review `parallel_with` and `precedes` disagreement-mediation; your contract lists only `parallel_with`. Should one edge go? |
| mgmt-human-resources | G2-179, G2-180, G2-181 | mgmt-team-management: consensus decision-making has no Management contract of its own, so the graph edges between it and your pay-and-reward, benefits-programme and collective-separation capabilities should be listed in your contracts. Check each edge with `grep` in the Management graph. |
