---
status: draft
---

# Stage 2: product-team knowledge-steward (open points)

Notes files read: every `apply/*.md` (11 files). Source line added to each entry changed: `ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point <n>)`. No generator run.

| Notes file | Conflict (point) | Section | Row (short) | Applied / already done / not applied: reason |
|---|---|---|---|---|
| pt-go-to-market.md | P3 | Changed (5 rows) | billing-service-configuration, subscription-order-handling entries, contract, two specifications | already done (own agent's pass) |
| pt-go-to-market.md | P3 | Graph changes needed | None | nothing to apply |
| pt-go-to-market.md | P3 | Error codes needed | None | nothing to apply |
| pt-go-to-market.md | P3 | Domain map | None; Product Team map already carries the decision | nothing to apply |
| pt-go-to-market.md | P3 | Other domains' files | mgmt-shared-operations billing-service-configuration (Management file) | not applied: not in the Product Team folder |
| pt-go-to-market.md | P3 | Open points | no cap figure or team pricing limit defined | left open, as the decision says |
| pt-finance.md | P2 | Changed (6 rows) | outside-service-contracting (entry, specification, contract, tool design), team-vendor-exit-planning (entry, specification) | already done (own agent's pass) |
| pt-finance.md | P2 | Graph changes needed | None | nothing to apply |
| pt-finance.md | P2 | Error codes needed | None | nothing to apply |
| pt-finance.md | P2 | Domain map | None | nothing to apply |
| pt-finance.md | P2 | Context-map links implied | Purchasing & outside services to Enterprise risk, team's own risk report | not applied here: context-map-cartographer's row |
| pt-finance.md | P2 | Open points | the team's own risk report has no capability or context-map row | left open; nothing invented |
| bss-procurement-advisory.md | P2 | Other domains' files | pt-finance: Team vendor management and Team vendor exit planning entries state the team makes and keeps its own result, optional guidance, risk report to Enterprise risk | Applied: exit planning already done; `capabilities/team-vendor-management.md` got a new Exceptions bullet and the source line |
| mgmt-finance-investor-relations.md | 3 | Other domains' files | pt-go-to-market: price and plan limits stay with the Product Team's side | already done: nothing in the Product Team files sets them; no change needed |
| mgmt-shared-operations.md | 2 | Other domains' files | no team-side file is the agent's | nothing to apply |
| bss-legal.md, mgmt-risk-compliance.md, mgmt-human-resources.md, tech-*.md | P1, P2, P4, P5 | all sections | no graph, error-code, domain-map or other-domain row for the Product Team's graph, errors file, domain map or files | nothing to apply |

## Files changed in this stage

- `/home/user/durion-organization/ontologies/product-team/knowledge-catalog/capabilities/team-vendor-management.md` (source line; Exceptions bullet)

## Check errors left in the Product Team's files

None. `validate_graphs.py`: 0 errors, 0 warnings. `validate_catalog.py`: 0 errors. `validate_tools.py`: 0 errors; its warnings (TODO descriptions in `pt` permissions and access capabilities, unconsumed or unemitted events) predate this stage.
