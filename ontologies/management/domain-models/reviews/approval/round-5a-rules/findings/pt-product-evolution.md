# pt-product-evolution: round 5a findings

## Stewards

| Rule id | Steward role |
| --- | --- |
| pt:catalog/policy/team-manages-its-own-key-person-dependency | pt:role/continuity-steward |

## Findings

| Rule id | Kind (1-6) | Source | Proposal |
| --- | --- | --- | --- |
| pt:catalog/policy/team-manages-its-own-key-person-dependency | 5 | `ontologies/product-team/domain-models/decisions-steward-survey.md`, row pt-030 (edge `pt:capability/key-dependency-tracking` precedes `pt:capability/team-risk-reporting`; a Product succession & continuity to Project management row for the residual key-person dependency, aggregate, no personal data), and row P-32 (each team's quarterly risk report holds "key-person risk in aggregate"); the row is drawn in `ontologies/product-team/domain-models/context-map.md` (Product succession & continuity to Project management, "Open register decision pt-030"). | Proposal: the third open point is settled. Remove from "What this entry does not say": Old: "Whether, and in what form, a team reports its key-person dependency to the Management Team as risk. The graph names Enterprise risk as the \"destination of the product's continuity risk\"; no context-map row carries it." Add to "Where it comes from": New: "- The residual key-person dependency goes, as an aggregate with no personal data, into the team's own risk report (Product Team decisions-steward-survey.md, rows pt-030 and P-32; context-map row Product succession & continuity to Project management)." |
| pt:catalog/policy/team-manages-its-own-key-person-dependency | 2 | Row pt-030 above | Proposal: consider adding `pt:capability/team-risk-reporting` to `graph_nodes` only if the round treats the aggregate hand-over as governed by this rule; otherwise leave as is. The rule's statement (each team manages its own; no central view) governs only `pt:capability/key-dependency-tracking`, so I do not require the change. |

No other findings: I consent to the rest.
