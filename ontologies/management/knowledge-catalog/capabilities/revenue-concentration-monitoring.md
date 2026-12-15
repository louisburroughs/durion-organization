---
id: mgmt:catalog/capability/revenue-concentration-monitoring
status: accepted
steward: mgmt:role/enterprise-risk-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/revenue-concentration-monitoring]
sources:
  - ontologies/management/domain-models/context-map.md (External parties, Large clients & key accounts to Enterprise risk)
  - ontologies/management/domain-models/domain-map.md (Risk & Compliance, Enterprise risk)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml (capability from a proposal, role and mode)
---

# Revenue concentration monitoring

Watches the exposure created by dependence on large clients and key accounts and feeds it into the enterprise risk picture.

The graph marks this capability as a proposal (`basis: proposal`). It rests on the context-map row "Large clients & key accounts to Enterprise risk: Revenue concentration risk".

## Where it sits

Enterprise risk subdomain, Risk & Compliance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The customer relationship and the customer contract stay with the Product Team that holds them; the revenue records stay in Finance & Investor Relations.

## Roles

- Accountable: Enterprise risk officer (`mgmt:role/enterprise-risk-officer`).
- Contributing: none recorded in the graph.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: deterministic. Provider: in-house. Reason given in the graph: concentration is a calculation on revenue data against set thresholds; a role owns the thresholds and the rules.

## Starts when

Open. No trigger of its own is recorded. It is used when risk is collected for a period: `mgmt:journey/enterprise-risk-reporting-cycle`, stage 1 (a reporting period for enterprise risk opens), and `mgmt:journey/portfolio-review-cycle`, stage 2 (a portfolio review is due, or the strategy changes).

## Ends when

The exposure from dependence on large clients and key accounts is measured and has been fed into the enterprise risk picture, that is, the enterprise risk register.

## Exceptions

None is settled by a recorded decision; each is an open question.

- No thresholds are set: what counts as a large client or key account, and what level of dependence is an exposure, are not recorded.
- The revenue data is not available: no source says where revenue by customer comes from or which link carries it.
- The exposure is above a threshold: what follows beyond the entry in the register is the risk's assessment and treatment, not this capability's.

## Rules it depends on

No catalog rule governs this capability yet. It rests on:

- Context map, section 3, External parties: "Large clients & key accounts, Enterprise risk, Revenue concentration risk, Into the team"; every external interface goes through an anti-corruption layer, so a client's own terms never become Management Team terms.
- [Books kept per team and consolidated](../policies/books-kept-per-team-and-consolidated.md) (Management Team, draft): the revenue the measure would rest on is recorded in the books. Whether the books or the billing records are the source is open.

## Used by

- `mgmt:journey/portfolio-review-cycle`, stage 2, "Collection of risk signals".
- `mgmt:journey/enterprise-risk-reporting-cycle`, stage 1, "Collection of risk reports from domains and teams".

## Specification

[`../specifications/revenue-concentration-monitoring.feature`](../specifications/revenue-concentration-monitoring.feature)

## Contract

[`../contracts/revenue-concentration-monitoring.md`](../contracts/revenue-concentration-monitoring.md) (draft)

## Open questions

1. The thresholds and the rules: what counts as a large client or key account, how dependence is measured (per product, per team, for the corporation), and at what level it is an exposure. The graph says a role owns them; none is recorded.
2. Where the revenue data comes from. The graph gives this capability no edge to Revenue collection & billing operations or to Accounting & financial reporting, and no context-map row carries revenue by customer to Enterprise risk. Needs agreement from `mgmt-finance-investor-relations`.
3. Whether the measure names a customer. A customer may be a person; whether a named account is personal data here, and who may read the measure, are not recorded. Needs agreement from `bss-data-management-security`.
4. What the context-map row means by "Into the team" from an external party: nothing is recorded as coming from a client directly, and this entry reads the row as the exposure the dependence creates.
5. How often the measure is made, and whether a change in a key account (a loss, a non-renewal) starts one. Customer contracts and renewals sit with the Product Team (`pt-go-to-market`).
6. Whether the exposure reaches the portfolio review directly or only through the register: the row Enterprise risk to Product portfolio management carries the register summary; whether the exposure goes beyond that summary is open.
7. Whether this proposal capability is confirmed.
