---
id: mgmt:review/open-register-5-apply/steward-management
status: draft
owner: knowledge-steward (Management Team)
---

# Fifth open register, apply step 2: steward for the Management Team

Read: APPLY.md, the sources, and all 30 notes in `apply/`. Paths are under `ontologies/` unless given in full. Checks at the end: `validate_graphs.py` 0 errors; `validate_catalog.py` 0 errors; `generate_agents.py --check` up to date after one run. `validate_tools.py` reports 2 errors, neither from this step (see Still open).

## Applied

### 1. errors.md (`management/knowledge-catalog/contracts/errors.md`)

- **Widened** `mgmt.not-ready.executive-or-board-outcome-not-decided`: also when the decider "made or approved the pay decision it is about" (mgmt5-020).
- **Narrowed** `mgmt.undecided.leaver-signal-not-defined`: only *when* the signal is given stays open; what it carries (person reference and leaving date, never the reason) is settled (mgmt5-009). The row stays, because three contracts and three tool designs still cite it.
- **Widened** `mgmt.not-permitted.fraud-hold-notice-outside-compliance`: the meaning now says anything about the hold goes to, or is asked for by, Accounting & financial reporting only where it may be implicated, and what to preserve goes to Records management & retention (mgmt5-012, L4-21).
- **Widened** `mgmt.undecided.no-consensus-after-direction`: on a hiring decision "keeps working towards consensus, or withdraws the need; no vacancy is opened and nobody is handed over meanwhile" (mgmt5-021 B). "The Board" in that row became "the board of directors", and the board's answer on a hiring decision reads "input" (K-03).
- **Narrowed** `mgmt.undecided.non-payment-notice-not-defined`: now only the resumption notice (P-08 defines the stop notice and the reminders). Still cited by `issue-customer-notice` and the non-payment contract, so not retired.
- **Retry values set:** `mgmt.not-permitted.billing-end-before-wind-down-notice-period` to "yes, after waiting" (P-12); `mgmt.undecided.unclaimed-property-state-not-known` to "after change" (P-13, waits on E-03).
- **"How to resolve" text** of `mgmt.not-ready.venture-envelope-beyond-portfolio-envelope` set to the mgmt5-003 (b) wording; its "rule or decision" cell now lists the two new citing contracts.
- **Renamed** (mgmt5-029 B): new row `mgmt.declined.service-agreement-change-not-agreed`; old `mgmt.undecided.service-agreement-disagreement` kept as a **retired** row "replaced by ... (mgmt5-029, fifth open register, 11 December 2026)". The three Management citing files are changed: `knowledge-catalog/contracts/service-agreement-management.md`, `tools/operations/service-agreement-management.yaml`, `knowledge-catalog/contracts/shared-services-management-to-service-catalog-service-levels-service-agreements.md`. The fourth, Business Support's `service-catalog-publication.md`, already holds the new id (done by `bss-service-management`'s side). A search finds no remaining citation of the old id outside review notes and the retired row.
- **Added** `mgmt.not-ready.emergency-access-custodian-not-named` (mgmt5-009; cited in `break-glass-access-custody.yaml` and its contract). The retry value "after change" and the "what the caller does next" come from the contract's own row.
- **Added** `mgmt.not-permitted.item-not-on-short-list` (mgmt5-037 (a), candidate wording). The contract row gives no retry value, so the cell reads "not stated".
- **Retire check:** `mgmt.undecided.outcome-decider-named-in-complaint` was already marked retired (R-02, fourth open register). Search: no contract table and no tool design cites it; the only mention is a "replaces" note in `corrective-outcome-decisions.md` line 83. I added that finding to its row.
- **Retire not done:** `mgmt.undecided.mandatory-change-method-and-tooling-route` (see Not applied).
- **Kept** (mgmt5-030 (a)): `mgmt.undecided.emergency-binding-decision-scope`, narrowed as it is. No change.

### 2. Other domains' files

- `_templates/contract.md`: `TEMPLATE STATUS: Proposed` paragraph removed (mgmt5-023). `_templates/errors.md`: the status paragraph removed and the personal-data line added to the comment (mgmt5-024 B, X1); wording is the decision's, word for word. `_schemas/README.md`: the "No node or edge holds personal data ..." line added after the edge-type table (mgmt5-025, X1). Reason for acting on the template files: the decision is recorded in the domain map ("Does Standards approve ...", added by `mgmt-shared-operations`), and `tech5-052` allows the edit only after that record.
- `management/knowledge-catalog/capabilities/common-consensus-decision-making.md`, `contracts/common-consensus-decision-making.md`, `specifications/common-consensus-decision-making.feature` (slot, no owning agent): open question 12 or 13 now records the mgmt5-021 B answer for the Management Team's own hires. Two-boards wording in the process steps ("then the board of directors").
- `management/tools/permissions.yaml` (`own-deadlock-handling/hand-over-matter-to-board`) and `management/tools/access-capabilities.yaml` (`mgmt:access/own-deadlock-handling`): the described text said "to The Board"; now "the board of directors", matching the operation's `purpose`. (Hand edit of two description fields only; the generator keeps `described: true` text.)
- Other rows in the notes that name an exact Management file belong to a domain agent (stage 2 of the notes), not to the steward. Not touched.

### 3. Graph (`management/knowledge-graph/graph.yaml`)

- `mgmt:journey/management-member-complaint-investigation`: stage 2 `gap` removed; stages 4 and 5 gain `mgmt:role/outside-employee-relations-investigator`. The schema gives a stage no free-text field beside `gap`, so the engagement route (Employment & separation asks Procurement; findings to the deciding role only) is written into the journey `description` (mgmt5-017, mgmt5-018, R-02). Edges of that role confirmed as in the notes (mgmt5-019); none added.
- `mgmt:capability/team-spending-decisions`: `relates_to` `mgmt:subdomain/procurement` replaced by `relates_to` `mgmt:subdomain/payables`, role "payment of the team's own purchases made within its limits ..." (X13, mgmt5-005). The target is the subdomain, as the old edge was.
- `mgmt:capability/treasury-controls-administration`: `owned_by` moved from `mgmt:role/treasurer` to `mgmt:role/financial-controller`; the Financial controller's old `relates_to` edge to it removed; new `relates_to` from `mgmt:role/treasurer` ("Contributes: schedules the payment runs ...") (R-02, mgmt5-059).
- `mgmt:capability/break-glass-access-custody` `relates_to` `mgmt:subdomain/employment-separation` (leaver notice; mgmt5-009).
- `mgmt:capability/workplace-technology-planning` `relates_to` `tech:subdomain/reusable-frameworks-components` (corporate adoption; mgmt5-040).
- `mgmt:capability/funding-envelope-accounting` `relates_to` `mgmt:subdomain/product-portfolio-management`: the existing edge's role text widened with "source of the venture envelope set at authorization" (mgmt5-001). I widened the existing edge and did not add a second edge of the same type, because no source names a new one.
- Descriptions reworded for mgmt5-004 (only the portfolio envelope and Product Team ventures have envelopes): `mgmt:capability/funding-envelope-accounting`, `mgmt:journey/portfolio-capital-allocation`. `mgmt:capability/capital-allocation` already read correctly. `mgmt:capability/team-purchase-payment`: "every team", not "Product Teams" (mgmt5-005).
- Four new Document nodes with `documented_by` edges (ends taken from each contract's `graph_nodes`): `mgmt:contract/enterprise-risk-to-pt-project-management-team-risk-report`, `mgmt:contract/enterprise-risk-to-tech-project-management-team-risk-report`, `mgmt:contract/product-portfolio-management-to-accounting-financial-reporting-venture-envelope`, `mgmt:contract/workplace-technology-support-to-reusable-frameworks-components-corporate-adoption`.
- `documented_by` from `mgmt:subdomain/team-budget` to `bss:contract/service-usage-demand-reporting-to-mgmt-team-budget-usage-reports` and from `mgmt:subdomain/shared-services-management` to `tech:contract/ci-cd-practices-pipeline-tooling-to-shared-services-management-late-tooling-notice` (bss5-028 and its Technical counterpart; the only two missing out of all other-team cross-domain contracts that name a Management subdomain).
- `mgmt:role/management-membership-steward` `relates_to` `bss:capability/team-usage-reporting` (R-01; bss5-070 asks each team's steward for its own role's edge).
- `validate_graphs.py`: 0 errors, 0 warnings.

### 4. Domain map and glossary

- `management/domain-models/domain-map.md`:
  - Row "Consensus decisions & escalation": X10 wording (the board's answer binds except on a hiring decision, where it is input and the team must still reach consensus); "how weighty it is" replaced by "there is no weight test" (P-10, mgmt5-079); "never to The Board itself" now "the board of directors".
  - Decisions rows on the Management Team's own deadlocks and on escalation: two-boards wording, and a correction note on the weight test.
  - Open question 1: closed for the hiring case (mgmt5-021 B), C27 (mgmt5-022) and the stall notice (mgmt5-006 A).
  - Open question 5: stale "Tabled" replaced by what P-12, P-42 and P-33 settled; only the percentage stays open (mgmt5-054).
  - Open question 11, L5: closed by R-14 (mgmt5-055).
  - New open question 15: C20 parked under Finance & Investor Relations (mgmt5-083, mgmt5-066).
- `management/knowledge-catalog/glossary.md`: "Deadlock (Management Team)" now carries the C-01 definition (bss5-060); "Consensus (Management Team)" drops "the weight of the matter" (P-10).
- Remaining uses of "The Board" in `domain-map.md` are decision citations or describe the agent teams (the user).

### 5. W rows with no owning agent

- **mgmt5-086, steward check:** grep for human-team steps "to The Board" in `management/knowledge-catalog`, `tools`, `domain-map.md`, `context-map.md`. The context map's 12 "The Board" hits are all in tables (cartographer's; not edited). Hits fixed: those named in sections 2 and 4. Hits left that are decision citations or agent-team text: `decisions-steward-survey.md` (dated records, kept), `board-reporting.md` line 87 (a "Superseded ... by The Board's E-0 to E-3" citation).
- **mgmt5-083:** done (open questions 5, 11 L5, new 15). Governance agreement: the notes of `mgmt-strategy-governance` and `mgmt-team-management` both list this as the steward's.
- **mgmt5-082:** glossary "Carrying out of an outcome" **not changed**. It covers the CEO's or the CTO's decision on the Management Team's own hire, which `mgmt-strategy-governance` records as "direction" (CLAUDE.md; mgmt5-021 wording). The board's answer on a hiring decision is "input" and was changed in `board-reporting` and in this step.
- **pt5-036:** the Product Team graph holds no `documented_by` edge from a `pt:subdomain/...` to `mgmt:subdomain/governance`. All 16 of its `documented_by` edges to the Management graph point to `mgmt:contract/...` nodes, and each of those nodes exists.
- **Stray files:** none in the Management catalog, tools or knowledge-graph folders (search for `*.tmp*`, `*unused*`, `*.bak`, `*.orig`, `*~`).
- **`generate_agents.py`:** run once after the domain-map edit; `--check` passes. It rewrote `.claude/agents/mgmt-team-management.md` and `.claude/agents/pt-management.md` (the second from another team's change that was already in its map).

## Not applied

| Item | Reason |
| --- | --- |
| Retire `mgmt.undecided.mandatory-change-method-and-tooling-route` | Still cited in the `mandatory-cross-team-change-coordination` contract (error row) and two operations of its tool design. mgmt5-026 settles the route but names no replacement code. I added the "route is settled" note to its row. A source must name the replacement, or the three citations must be dropped, before it can be retired. |
| Stage 2 text of the complaint journey as its own field | The graph stage has no field for it; written into the journey description. |
| `mgmt:capability/team-purchase-payment` as the target of the Team spending decisions edge | The note allows either; I kept the subdomain, like the old edge. |
| mgmt5-001 new typed edge funding-envelope to product portfolio | No source names an edge type; the existing edge was widened. |
| Retest of competency question at line 3055 (`no-consensus-after-direction`, widened) | The steward cannot judge the answer; the code was widened, not retired. |
| Rows addressed to a domain agent (contract open questions, tool-design `consumes` entries, Product Team and Technical files, Business Support glossary, context-map rows) | Not the steward's. Left to those agents or the cartographer. |
| `hiring decisions ... "to The Board"` in the generated Product Team and Business Support agent text | Not Management files; the Product Team and Business Support stewards own them. |

## Still open

1. `validate_tools.py` reports an error on `mgmt:operation/break-glass-access-custody/reassign-emergency-access-custody`: "reassign" is not one of the allowed verbs (approve, decline, dispose, hand-over, issue, propose, publish, record, request, withdraw). It is `mgmt-shared-operations`' operation (mgmt5-009). A rename to an allowed verb is theirs to propose. The other tool error (`bss:operation/quote-comparison/publish-quote-comparison-template`, unattended AI command) is Business Support's.
2. Main session: `generate_tools.py` must still run for the new permissions (`issue-stall-notice`, `record-venture-envelope`, `record-reserved-matter-referral`, `record-referred-trade-matter`, `reassign-emergency-access-custody` and others named in the notes). Then `mgmt:access/treasury-controls-administration`'s roles follow the new owner (Financial controller; R-02); `generate_capability_maps.py` and `generate_catalog_index.py` for the new contracts and the changed edges.
3. The two new Product Team and Technical team-report contract nodes carry `documented_by` edges from `pt:subdomain/project-management` and `tech:subdomain/project-management` in the Management graph (as for the Business Support one). If the Product or Technical steward adds the same edges in their own graphs, the validator may count a duplicate.
4. mgmt5-021 B uses the wording "after the board's direction" while K-03 makes the board's answer on a hiring decision "input". I kept each source's own words; the Management agents should confirm one word (mgmt5-082).
5. The competency-question grades of the Management questions that cite the widened codes are the domain agents'. mgmt5-063 to mgmt5-065 and mgmt5-061, mgmt5-062 stay parked (E-03); mgmt5-066 waits on E-04's retry.
6. The Standards proposal files in `technical/domain-models/standards-proposals/` may now be marked `approved`: the decision is recorded in the Management domain map and the three template and schema edits are made. Marking them is `tech-architecture-standards`' step (tech5-052).
