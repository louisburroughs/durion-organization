---
id: mgmt:catalog/policy/spend-reported-back-to-each-team
status: accepted
steward: mgmt:role/payables-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [mgmt:capability/team-spend-reporting, mgmt:subdomain/payables]
rule_kind: application-policy
sources:
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 17)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 5)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 6)
---

# Spend is reported back to each team against its budget

Employee expenses and company cards are handled centrally, and what is spent through them is reported back to the team it belongs to.

1. **Where it sits.** Employee expenses and company cards sit in Payables (Finance & Investor Relations, Management Team).[^1]
2. **Reported back.** Finance reports the spend back to the teams against their budgets.[^2]
3. **To every team.** The report goes out to Product Teams, to the Business Support Team and to the Technical Team.[^3] The Management Team's own budget is a destination in the knowledge graph; no context-map row carries it (see Open questions).
4. **A service, not a gate.** For a Product Team the report is a service: an interface to a Product Team is never a routine approval gate.[^4] The report does not approve, refuse or change a team's budget.
5. **One report, three kinds of spend.** Payables sends one spend report holding supplier spend, expenses and card spend.[^5]
6. **To the team, which shares it with its advisor.** The report goes to the team only. The team shares it with Business Support's Financial Advisory when it requests advice; there is no standing feed to Financial Advisory.[^5]
7. **Minimum personal data.** The report passes on only aggregates or the minimum needed; Finance records carry no more personal data than a payment or a fraud finding needs.[^6]

## Classification

`application-policy`: a choice recorded by decision, which a later decision could change.

## Open questions

- *Settled (conflict 6):* a team registers its agreed budget once in Accounting & financial reporting; the report reads it there and Payables holds no register. Still open: the gap in `pt:journey/operating-budget-setting`, stage 6, which is the Product Team's to restate.
- How often the spend is reported, and for which period. Not recorded.
- No context-map row carries the report from Payables to the Management Team's own Team budget & profit-share allocation subdomain, which is in another domain of the same team.

[^1]: `ontologies/management/domain-models/domain-map.md`, Decisions from review, "Who owns employee expenses, company cards and financial fraud?"; Finance & Investor Relations, Payables row.
[^2]: Same file, same decision ("Finance reports the spend back to the teams against their budgets"); Payables row ("with the spend reported back to each team against its budget").
[^3]: `ontologies/management/domain-models/context-map.md`, team interfaces: Payables rows for Product Teams, the Business Support Team and the Technical Team, "Expense and company-card spend reported against the team's budget", "Out to the team".
[^4]: `CLAUDE.md`, context-map design rules ("Product Teams are customers. Interfaces to them are services or published constraints with help to meet them, never routine approval gates").
[^5]: `ontologies/management/domain-models/decisions-steward-survey.md`, Finance & Investor Relations 1 (7 December 2026). Reworded by conflict 5 (`conflicts/OUTCOME.md`, confirmed 9 December 2026): to the team, which shares it with its advisor; no standing row to Financial Advisory is drawn. The context-map rows still name "expense and company-card spend".
[^6]: `ontologies/management/domain-models/decisions-steward-survey.md`, Finance & Investor Relations other 17 (7 December 2026).
