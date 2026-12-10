---
id: mgmt:catalog/capability/risk-insight-sharing
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/risk-insight-sharing]
sources:
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 6)
  - ontologies/management/domain-models/domain-map.md (Risk & Compliance, Enterprise risk; Organizational well-being)
  - ontologies/management/domain-models/context-map.md (rows into Enterprise risk; All domains to Risk & Compliance; design rules)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml (candidate capability, role and mode; none agreed)
  - mgmt:catalog/contract/enterprise-risk-register
  - mgmt:catalog/contract/risk-appetite-reporting
---

# Risk insight sharing

Shares what the enterprise risk picture shows back with the domains and teams that reported into it, so they can act on risks that reach them from elsewhere.

## Where it sits

Enterprise risk subdomain, Risk & Compliance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The graph names two destinations: Product portfolio management (risk insight relevant to products and Product Teams) and Business Support's Security policy & risk (enterprise risk context for security risk). Every context-map row between Enterprise risk and a reporting domain or team runs into Enterprise risk; none carries insight back out.

## Roles

Candidates from the graph; none is agreed.

- Accountable: Enterprise risk officer (`mgmt:role/enterprise-risk-officer`).
- Contributing: none recorded. Which role receives insight in each reporting domain or team is not recorded.

## How it is done

Candidate. Mode: AI-autonomous. Provider: in-house. Reason given in the graph: routing relevant parts of the risk picture to the teams affected can run within set limits and be reviewed afterwards. The limits are not set.

## Starts when

The enterprise risk position for a period has been reported (`mgmt:journey/enterprise-risk-reporting-cycle`, stage 6, after stage 5), or a risk treatment has been followed up (`mgmt:journey/risk-treatment`, stage 6).

## Ends when

The reporting domains and teams have the insight that concerns them (`mgmt:journey/enterprise-risk-reporting-cycle`, outcome), and the Enterprise risk officer has reviewed what was shared.

## Exceptions

Settled by a recorded statement:

- Nothing about one person is shared: people risk is held in aggregate only (domain map, Organizational well-being; context map, section 2, "HR sends aggregates only").
- Sharing insight directs nobody: the receiving domain or team decides what it does (graph description, "so they can act"; context-map design rule that an interface to a Product Team is a service or a published constraint, never a routine approval gate).
- Sharing changes nothing in the register and is not the risk appetite reporting, which goes to Governance (risk appetite reporting contract).

Not settled; each is an open question:

- No context-map row carries risk insight out of Enterprise risk to any domain or team.
- The limits the sharing runs within are not set.
- Whether a risk one team reported may be shown to another team, and in what form.

## Rules it depends on

No catalog rule governs this capability yet. It rests on:

- Context map, section 2, "All domains to Risk & Compliance: ACL in Risk & Compliance": other domains never have to adopt the risk taxonomy.
- Domain map, Organizational well-being: people risk in aggregate, never individual data.
- Context-map design rules (`CLAUDE.md`): Product Teams are customers; between domains only agreed messages cross.

## Used by

- `mgmt:journey/enterprise-risk-reporting-cycle`, stage 6, "Return of risk insight to the reporting domains and teams".
- `mgmt:journey/risk-treatment`, stage 6.

## Specification

[`../specifications/risk-insight-sharing.feature`](../specifications/risk-insight-sharing.feature)

## Contract

[`../contracts/risk-insight-sharing.md`](../contracts/risk-insight-sharing.md) (draft)

## Open questions

1. *Decided 7 December 2026 (steward survey Risk & Compliance 6; Management domain map, Decisions from review):* risk insight goes back to every reporter, Product Teams included, over agreed context-map rows. The Management context map now carries "risk insight back" on the rows with Organizational well-being, Product portfolio management, Capital planning, the Product Teams, the Business Support Team and the Technical Team, and on each team's own report row, the Management Team's from its Project management included (second confirmation cycle, Q-083, 10 December 2026); the separate delivery-risk rows are removed (Q-078) and `mgmt.undecided.risk-insight-link-not-agreed` is no longer raised here (Q-047). Still open: the rows from Procurement, Standards and Accounting & financial reporting do not name "risk insight back".
2. The limits the AI works within ("within set limits", graph mode reason): none is set.
3. Whether a risk reported by one domain or team may be shown to another, and how far it is generalised first; whether a named customer or supplier may appear (the register entry's open question 7).
4. Which role in each domain or team receives the insight; for a Product Team this is an open role question.
5. Whether insight goes only to those that reported, or also to a domain or team a risk reaches that did not report.
6. Whether insight is given in the recipient's own terms or in the enterprise risk taxonomy (which other domains never have to adopt, and which is not defined).
7. What the Enterprise risk officer's review afterwards tests, and what happens to insight the review finds wrong after it has been shared.
8. How often insight is shared, and whether an urgent risk is shared outside the reporting period (an emergency is `mgmt:capability/emergency-declaration-and-coordination`, not this).
