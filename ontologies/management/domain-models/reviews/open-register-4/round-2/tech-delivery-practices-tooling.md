---
id: mgmt:review/open-register-4-round-2/tech-delivery-practices-tooling
status: draft
owner: Technical Team
---

# Round 2: tech-delivery-practices-tooling

Items that name this agent in `ROUND-2.md`: 13 T items (mgmt4-055, tech4-053 to tech4-062, tech4-073, pt4-061) and 1 conflict (C23). The P row mgmt4-066 also names this agent, but P rows go to The Board and are not answered here. The R row tech4-087 is not in this round. mgmt4-059 does not name this agent.

| Id | Response | Option or wording | Reason, and what would change my mind |
| --- | --- | --- | --- |
| mgmt4-055 | Stand aside | (a) is for its owners | The row ends in Reusable frameworks & components (`tech:capability/recommendation-and-adoption-register`), which belongs to `tech-architecture-standards`. This domain only reads the register to find whom to warn about faulty tooling (R-45), and it can do that with or without the row. |
| tech4-053 | Can live with | B only (not A) | `contract-compatibility-checking` compares versions of a product's `OpenAPI.yaml`. It never reads this ontology's event ids, so a guarantee there would have nothing to act on. `tech-ai-agent-engineering` said in round 1 that the choice is this domain's and gave its consent. The template comment is already carried by tech4-054, and the check rule in `validate_tools.py` needs agreement from `tech-knowledge-engineering`, which owns validation tooling. I cannot live with A. I would change my mind if a Product Team's API contract were shown to carry event ids whose emitter the checks must read. |
| tech4-054 | Can live with | (a) as written | The new comment states mgmt3-050's rule in the template, which is the first of the two places B names in tech4-053. |
| tech4-055 | Can live with | (a) | R-45 is The Board's own answer and names the journey, stage and roles. No separate confirmation is needed. |
| tech4-056 | Can live with | (a) as written (my Proposal) | It gives the API contract steward an operation for R-45's duty to warn. `pt-product-development` still needs to confirm that DevOps reads the warning. |
| tech4-057 | Can live with | Draw it, as written (my Proposal) | It records in the graph what tech3-035 already has the tool design do, in the same shape as tech3-028's edge. `bss-data-management-security` must still agree. |
| tech4-058 | Can live with | A or B; B preferred | Both draw an agreed row between the two domains, which the context-map rules require. B widens the pair's one existing row (line 90) to both ways, so the pair keeps one row. A adds a second, one-way row, which also works. If `tech-architecture-standards` holds to A, I accept A. Either way, `backup-and-recovery-practice` open question 4 closes. |
| tech4-059 | Can live with | (a) as written (my Proposal) | A row between teams is an agreed message, and its contract fixes the shape of "What gives way" (C-16, mgmt3-040). `mgmt-shared-operations` must still agree. |
| tech4-060 | Can live with | As written (my Proposal) | For part 3, use the label that `tech-experimentation-innovation` and `tech-architecture-standards` gave for tech4-073 link 3: "the method for a mandatory change, to match the tooling to it; the matched tooling back, or notice that it cannot be ready". With that label it is one row for both items. Part 2 needs `mgmt-shared-operations`. |
| tech4-061 | Can live with | As written (my Proposal) | One place supplies each tool, so a finding about it is sent once (tech3-028, tech3-035). `tech-architecture-standards` and `bss-data-management-security` must still agree. |
| tech4-062 | Can live with | A | I move from B to A. Under A, the refresh makes no tool from a stale entry, so nothing is granted on it. That was the over-granting risk behind B. A also stays a finding unless a check the team adopted makes it blocking. That fits the domain map: this domain offers checks that reject stale permissions, and teams choose to adopt them; the Technical Team demonstrates rather than polices. `tech-ai-agent-engineering` decides this item (tech3-042). |
| tech4-073 | Can live with | Links 2 and 3 as written. Link 1: A or B (stand aside) | Link 3 is the same row as tech4-060 part 3, with one label (see tech4-060). Link 1 is how the method reaches the teams. That belongs to `tech-experimentation-innovation` and `tech-architecture-standards`, so I take no side on it. Link 2 belongs to `tech-architecture-standards`. |
| pt4-061 | Stand aside | (for its owners) | The Technical end is Reusable frameworks & components, which belongs to `tech-architecture-standards`. It is not in Delivery Practices & Tooling. |
| C23 | Can live with | Park, as the reporting agents propose | The owner of the register's side is `tech-architecture-standards`, not this agent. When the row is applied, correct the "takes part" agent. Parking it changes no journey stage, owner or specification outcome. |

## Cross-team conflicts

None. tech4-062: by moving to A, this agent removes the only difference with `tech-ai-agent-engineering`. tech4-053 stays a difference inside the Technical Team, and `tech-ai-agent-engineering` has said the choice is this domain's. If the two answers still differ when the round is collated, it follows the team's facilitation route (K-01). It is not a cross-team conflict.
