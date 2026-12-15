---
id: mgmt:catalog/policy/consensus-unless-on-the-executive-decision-list
status: accepted
steward: mgmt:role/corporate-secretary
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [mgmt:capability/executive-decision-list, mgmt:subdomain/governance, mgmt:subdomain/consensus-decisions-escalation]
rule_kind: application-policy
sources:
  - ontologies/management/domain-models/domain-map.md
---

# The Management Team decides by consensus unless a decision is on the executive decision list

1. **Consensus stays the rule.** The Management Team makes its own collective decisions by consensus. The CEO and the CTO hold named authority in specific areas only.[^1]
2. **Governance keeps the list.** The decisions that belong to the CEO or the CTO are kept on a list in Governance; a decision not on the list stays a consensus decision.[^1]
3. **Entry named so far.** The outcome of a complaint about a Management Team member below C-level is decided by the CEO and the CTO jointly, with an executive who is a party stepping aside.[^2] Every other entry names one executive, and the board approves a change to the list.[^5] A termination is also decided outside Management Team consensus, by the CEO and the CTO together by consensus (Human Resources 1); whether it is an entry of the list is not recorded. A C-level executive's termination goes to the board (Human Resources 1).[^6]
4. **A complaint about a C-level executive is not on the list.** Its outcome is decided by the board.[^2]
5. **Who the C-level executives are.** To start, a CEO and a CTO; the board sets the C-level roles.[^3]
6. **A deadlock is not a listed decision.** When the team cannot reach consensus, Business Support coaches it through first; only if that does not resolve it does the CEO or the CTO decide. That route is the team's own deadlock handling, not an entry on the list.[^4]

## Classification

`application-policy`: a choice Durion has made about how authority is held inside the Management Team, recorded in the Management domain map's Decisions from review. It states no law. What Delaware law (US, for the entity) or the corporate documents reserve to officers or to the board is not in the RAG and is not stated here.

## Open questions

- Which other decisions belong to the CEO or the CTO is tabled (Management domain map, open question 6).

[^1]: `ontologies/management/domain-models/domain-map.md`, Decisions from review, "How do the executives fit a Management Team that decides by consensus?".
[^2]: Same file, Decisions from review, "Who decides the outcome of a complaint about a Management Team member?".
[^3]: Same file, Decisions from review, "Which roles are C-level executives?" and "Who sets the C-level roles?".
[^4]: Same file, Decisions from review, "How are the Management Team's own deadlocks resolved?".
[^5]: `ontologies/management/domain-models/decisions-steward-survey.md`, Team Management 12.
[^6]: `ontologies/management/domain-models/domain-map.md`, Decisions from review, "Who decides a termination?" (steward survey Human Resources 1).
