---
id: mgmt:catalog/capability/investor-reporting
status: accepted
steward: mgmt:role/investor-relations-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/investor-reporting]
sources:
  - ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Existing investor relations; Governance, the disclosure policy)
  - ontologies/management/domain-models/context-map.md (section 1, links into Existing investor relations; section 2, Finance & Investor Relations and the disclosure gate; section 3, Existing investors & shareholders)
  - ontologies/management/domain-models/journey-map.md (Company-level restructuring, merger, acquisition or exit; Reporting to investors and shareholders; Holding a shareholder or investor vote)
  - ontologies/management/knowledge-catalog/glossary.md (Use of capital; Disclosure gate; Closed period)
  - mgmt:catalog/capability/funding-envelope-accounting
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys)
---

# Investor reporting

Reports to investors and shareholders on use of capital, portfolio progress and financial statements under the disclosure policy.

## Where it sits

Existing investor relations subdomain, Finance & Investor Relations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The figures come from Capital planning and Accounting & financial reporting in the same domain; portfolio progress comes from Product portfolio management; what may be said is set by the disclosure policy in Governance. Disclosures to securities regulators are a capability of their own (`mgmt:capability/periodic-regulatory-disclosure`).

## Roles

- Accountable: Investor relations officer (`mgmt:role/investor-relations-officer`).
- Contributing: Financial controller (financial statements and use of capital against funding envelopes); Treasurer (use of capital and returns from capital planning); Chief executive officer (presentation of portfolio progress to investors and shareholders).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI drafts reports from the books and portfolio data; a role holder approves each one under the disclosure policy.

## Starts when

A reporting date under the disclosure policy or investor agreements arrives (trigger of the candidate journey `mgmt:journey/investor-reporting-cycle`). Which dates is not recorded.

In `mgmt:journey/company-restructuring-or-transaction`, stage 5 ("Shareholder vote where required"), it is used beside Shareholder vote administration. The journey does not say what is reported there; the candidate journey `mgmt:journey/shareholder-vote` has it report the outcome of the vote to investors at its stage 5, after the outcome is recorded. See Open questions 1.

## Ends when

Investors and shareholders have received a report cleared under the disclosure policy (outcome of `mgmt:journey/investor-reporting-cycle`).

## Exceptions

Settled by a map or a catalog entry:

- Information not approved under the disclosure policy is not reported; internal plans and the portfolio model are never exposed directly (Management context map, section 2).
- Investor relations reads the capital plan and does not change it (context map, section 2: "Investor relations reads the capital plan, but only disclosed figures leave the domain").

Not settled; each is an open question:

- What investors are told about a company-level transaction, and when, given that it is negotiated in confidence (Open questions 1).
- The use of capital, portfolio progress or the financial statements for the report have not been supplied.
- Figures are for a period that is not closed (Open questions 4).
- What a report must contain and when it is due under investor agreements (Open questions 3).
- An investor asks for more than the report gives.

## Rules it depends on

- "Reporting to investors and shareholders under the disclosure policy" (Management domain map, Existing investor relations); "Disclosure policy: controls what may be said to investors" (context map, Governance to Existing investor relations). No catalog entry: the disclosure policy sits in Governance (`mgmt:capability/disclosure-policy`).
- "Only information approved under the disclosure policy leaves the company. Internal plans and the portfolio model are never exposed directly" (context map, section 2, "ACL: disclosure gate"); "Anything leaving the company passes the disclosure gate in Governance and Compliance" (section 3; Management glossary, "Disclosure gate").
- [Portfolio capital is planned apart from the corporation's own capital spending](../policies/portfolio-capital-apart-from-corporate-own-spending.md) (Management Team, draft): the use of capital reported is that of the funding envelopes.
- No policy of its own was written: the rule it rests on belongs to Governance.

## Used by

- `mgmt:journey/company-restructuring-or-transaction`, stage 5, "Shareholder vote where required".
- Also, per the graph, not examined in full: `mgmt:journey/investor-reporting-cycle` (stages 3 and 5; the home journey), `mgmt:journey/shareholder-vote` (5), `mgmt:journey/capital-raise` (8), `mgmt:journey/annual-financial-statements-and-audit` (5), `mgmt:journey/outbound-disclosure-check` (1), `mgmt:journey/portfolio-review-cycle` (6), `mgmt:journey/board-membership-change` (5).

## Specification

[`../specifications/investor-reporting.feature`](../specifications/investor-reporting.feature)

## Contract

[`../contracts/investor-reporting.md`](../contracts/investor-reporting.md) (draft). No cross-domain contract was written: the rows that cross a domain boundary into Existing investor relations ("Portfolio progress" from Product portfolio management, "Disclosure policy" from Governance) are owned by the other side, and the report goes to an external party.

## Personal data

A report is about the company, not about persons. The investors and shareholders it goes to may be persons; their identity and holdings are held in Existing investor relations and flagged in the contract. Whether a report may name a person (an executive, a board member) is not recorded.

## Evidence

No outside evidence is in the RAG for this capability. Nothing in this entry states a legal rule. See the run notes, evidence needed.

## Open questions

1. **What is reported to investors in a company-level transaction, and when.** The journey uses this capability at the vote stage only; the transaction entry records that negotiation is in confidence and that the disclosure policy is not recorded (its open question 8). The specification covers the report of a vote's outcome and nothing else about a transaction.
2. No context-map row carries a company-level transaction from Strategy to Existing investor relations, or the recorded outcome of a vote from Governance (Corporate records keeping) back to Existing investor relations.
3. What a report must contain, how often and by which date: "a reporting date under the disclosure policy or investor agreements" is the only source, and neither is in the catalog or the RAG.
4. Whether figures of a period that is not closed may be reported, and how they are marked.
5. Which subdomain gives the use of capital: the context-map row runs from Capital planning; the graph also names Accounting & financial reporting (funding envelope entry, open question 4). Both are inside the domain.
6. How the report passes the disclosure gate: by which link it reaches Governance and Compliance, and what the gate tests (the same gap as for the board pack and the covenant report).
7. Whether every investor receives the same report, or classes of investors receive different ones under their agreements.
8. Outside law that may bind what shareholders and investors must be told (Delaware for the entity, US federal securities law, the states involved; then Canada) has no source in the RAG.
