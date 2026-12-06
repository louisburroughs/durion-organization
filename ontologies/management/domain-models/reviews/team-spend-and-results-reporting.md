---
id: mgmt:domain-model/review/team-spend-and-results-reporting
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Reporting spend and results to each team against its budget

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/team-spend-and-results-reporting` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-team-management-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-team-management-1` | What counts as a variance of the Technical Team's spending from its budget (measure, threshold, who is told and when)? Without it no scenario can say when an adjustment of plans is put to the team. | The specification's outcome for tech:capability/budget-tracking (scenario 'An adjustment of plans is put to the team, not made by the tracking'), and the same for the three other teams' tracking capabilities in stage 4. |
| `tech-team-management-1` | tech:journey/external-training-and-certification stage 4, 'Confirmation of budget and payment', uses tech:capability/budget-tracking; the contract says the tracking confirms and approves nothing. Should that stage use another capability (for example a team spending decision the Technical Team has no capability for)? | A journey's stages (tech:journey/external-training-and-certification, stage 4). |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-team-management-1` | tech:subdomain/team-budget-profit-share-allocation | tech:subdomain/consensus-decisions-escalation | A proposed adjustment of plans after a variance. Same domain (Team Management), where subdomains may share a model; listed only because the Technical context map records no links inside Team Management yet. |
| `tech-team-management-1` | tech:subdomain/team-budget-profit-share-allocation | tech:subdomain/project-management | The variance, for the adjustment of work plans. Same domain; same remark. |

## Evidence still needed

None reported.

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-team-management-1` | Already reported elsewhere, not resolved: mgmt:journey/team-spend-and-results-reporting stage 1 compiles supplier spend, while the Management decision of record and the context-map rows (including the Technical Team's) name expense and company-card spend only (mgmt:catalog/policy/spend-reported-back-to-each-team, open questions). |
| `tech-team-management-1` | Reading differs between teams: mgmt:capability/budget-spend-tracking's mode reason puts adjusting plans in work planning, outside the tracking; the Technical Team's (and Business Support's) mode reason keeps adjusting plans in the tracking with members' approval. Each team's own capability, so not a contradiction of ownership; the four stage-4 capabilities may want one reading. Files: ontologies/management/knowledge-catalog/capabilities/budget-spend-tracking.md, ontologies/technical/knowledge-catalog/capabilities/budget-tracking.md. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-team-management-1` | No cross-domain contract exists for the Technical context-map row 'Expense and company-card spend reported against the team's budget' (Payables into Team budget & profit-share allocation). Payables exposes it, so mgmt-finance-investor-relations writes it; until then the tool design has no event. | ontologies/management/domain-models/domain-map.md |
| `tech-team-management-1` | Whether spend of a period that is not closed is tracked, and the schedule and period of the spend report (reused mgmt.undecided.spend-reporting-period). | ontologies/management/domain-models/domain-map.md |
| `tech-team-management-1` | What 'results' the Technical Team receives in mgmt:journey/team-spend-and-results-reporting beside its spend; it has no product revenue, and how its funding becomes a budget or is followed against an envelope is not recorded. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | The graph relates tech:capability/budget-tracking to Payables only, while the other three teams' tracking capabilities also relate to Accounting & financial reporting ('source of the team's actuals'); whether the Technical Team compares anything beyond the spend report is not recorded. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | Edges outside this journey not reported: tech:capability/budget-tracking requires tech:capability/operating-budget-planning (precondition 1), and precedes or triggers consensus-decision-making and team-work-planning in tech:journey/budget-tracking-and-adjustment (stage 3). To be reported when that journey is run. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | The contract's Rules enforced cites mgmt:catalog/policy/spend-reported-back-to-each-team and pt:catalog/invariant/consensus-not-voting; the graph needs governed_by edges from tech:capability/budget-tracking to mgmt:policy/spend-reported-back-to-each-team and pt:invariant/consensus-not-voting, or validate_catalog.py fails. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | The contract reuses two Management error codes (mgmt.not-found.spend-report-not-issued, mgmt.undecided.spend-reporting-period) because the condition arises in Payables' report; confirm reuse across teams is acceptable. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | What an AI agent may draft under the secondary mode (AI-led and human-approved) for an adjustment of plans; no approval block is put on the proposal because the approval is the members' consensus. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | Role question: who holds the Team budget steward role. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
