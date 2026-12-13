---
id: mgmt:catalog/contract/hiring-procedures
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: mgmt:capability/hiring-procedures
graph_nodes: [mgmt:capability/hiring-procedures]
sources:
  - mgmt:catalog/capability/hiring-procedures
  - mgmt:catalog/specification/hiring-procedures
  - mgmt:catalog/policy/hiring-within-corporate-procedures
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
---

# Hiring procedures: capability contract

Promises every team that the corporate hiring procedures it must hire within are published and current, and that they never choose the person. In `pt:journey/member-hiring` (stage 3) the capability is used, not started: the team reads what is published.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Employment rules | The rules that make hiring lawful, with their jurisdiction | Compliance (context map: "Employment rules", "Hiring must be lawful") | no | when a rule changes |
| A lesson from a hire, or a team's request | What prompted a revision | Any team. Open: no capability collects it (entry, open question 5) | no | when a revision is asked for |
| A team's membership need | That a team has agreed by consensus it needs a new member | Membership & hiring (Product Team) | no | when the procedures are used to open a vacancy |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The published hiring procedures | The corporate procedures a team hires within. Their content is Open (entry, open question 1) | Every team's Membership & hiring | no |
| The published conditions of employment, carried with the procedures | See [conditions of employment publication](conditions-of-employment-publication.md) | Every team's Membership & hiring | no |
| The current procedures, for training and screening criteria | Same procedures | People Enablement (Business Support). Open: no context-map row or agreed message carries them (entry, open question 6) | no |

## Preconditions

1. For use in a vacancy: the hiring procedures are published for every team (specification, "A team opens a vacancy within the published hiring procedures"). Made true by this capability.
2. For use in a vacancy: the team has agreed by consensus that it needs a new member (same scenario; `pt:catalog/invariant/consensus-not-voting`).
3. For a revision: Open. Which role approves the procedures is a candidate only (entry, open question 2).

## Guarantees

1. A vacancy is opened within the published hiring procedures and is for a role in the published role and pay frameworks ("A team opens a vacancy within the published hiring procedures").
2. The procedures never name or choose the person; the selection stays the team's own decision ("The procedures leave the choice of person to the team").
3. A change in employment rules published by Compliance is reflected in the published procedures, and every team hires within the revised procedures from then on ("Employment rules reach the procedures through Compliance").
4. After a revision, the training and screening teams receive match the published procedures, and the hiring decision still stays with the team ("Business Support equips teams from the current procedures").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| No hiring procedures are published yet (operating model, "To define") | `mgmt.undecided.hiring-procedures-not-defined` | Open: what a team does meanwhile is not recorded | Stops and raises the open question (Product Team domain map, open question 3) |
| A team's hire does not fit the procedures | `mgmt.undecided.hire-outside-procedures-budget-or-rate` | Open: the handling is not recorded | Stops and raises the open question |

## Rules enforced

- `mgmt:catalog/policy/hiring-within-corporate-procedures`: preconditions 1 and guarantees 1 to 3 (a published constraint; the team decides).
- `mgmt:catalog/policy/published-roles-and-base-pay`: guarantee 1 (the vacancy is for a published role).
- `pt:catalog/policy/team-selects-its-own-members` and `pt:catalog/invariant/consensus-not-voting`: guarantee 2 and precondition 2.
- `bss:catalog/policy/screening-is-advisory`: guarantee 4.

## Related capabilities

| Capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Member selection and hiring (`pt:capability/member-selection-and-hiring`) | requires | Hiring procedures | Selection starts from a vacancy opened within the published procedures (Product Team entry, "Starts when"; journey stages 3 and 5) |
| Hiring and interviewing training and materials (`bss:capability/hiring-and-interviewing-training`) | requires | Hiring procedures | Training matches the published procedures (scenario "Business Support equips teams from the current procedures") |
| Preliminary candidate screening (`bss:capability/preliminary-candidate-screening`) | requires (proposal, not decided) | Hiring procedures | Screening criteria match the published procedures (same scenario). Not held in the graph: Business Support's contract reports only that hiring procedures `precedes` screening, and the graph holds that |
| Hiring procedures | parallel_with | Role and pay frameworks (`mgmt:capability/role-and-pay-frameworks`) | Both are published for stage 3; neither is produced from the other |

## Links

- Capability entry: [`../capabilities/hiring-procedures.md`](../capabilities/hiring-procedures.md)
- Specification: [`../specifications/hiring-procedures.feature`](../specifications/hiring-procedures.feature)
- Rules: [`../policies/hiring-within-corporate-procedures.md`](../policies/hiring-within-corporate-procedures.md), [`../policies/published-roles-and-base-pay.md`](../policies/published-roles-and-base-pay.md), [`../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md`](../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md)
- Decisions: Management domain map, Decisions from review, "Does new-hire intake approve the hire a team has selected?" (4 December 2026)
- Cross-domain contracts it relies on: [`talent-acquisition-to-membership-hiring-procedures-and-hires`](talent-acquisition-to-membership-hiring-procedures-and-hires.md)

## Open questions

1. The content of the procedures is not defined, so no guarantee says what a procedure requires (entry, open question 1).
2. Where the procedures are published is not recorded; the intranet is recorded for roles and base pay only (entry, open question 3).
3. No context-map row carries the hiring procedures to Business Support: the Management row to Business Support names "Role and pay frameworks" only. Guarantee 4 rests on the specification scenario alone.
4. Whether the conditions of employment are part of the procedures or a separate published list (conditions entry, open question 2); no edge between the two capabilities is reported until that is settled.
