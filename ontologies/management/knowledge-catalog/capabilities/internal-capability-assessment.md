---
id: mgmt:catalog/capability/internal-capability-assessment
status: accepted
steward: mgmt:role/chief-executive-officer
version: 1.0.1
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries); corrected in approval round 5c (B3)"
graph_nodes: [mgmt:capability/internal-capability-assessment]
sources:
  - ontologies/management/domain-models/domain-map.md (Strategy; Decisions from review, how a capability's degree of automation is recorded)
  - ontologies/management/domain-models/context-map.md (section 1, Governance to Strategy; section 2, Strategy & Governance to Human Resources, All domains to Risk & Compliance)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml (capability, basis proposal; roles)
---

# Internal capability assessment

Assesses the corporation's own operations, finances, risks and competencies as an input to strategy.

## Where it sits

Strategy subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The financial position it draws on is kept in Accounting & financial reporting, the enterprise risk picture in Enterprise risk, and the state of the products and Product Teams in Product portfolio management (graph edges). The assessment reads them; it does not keep them.

## Roles

- Accountable: Chief executive officer (`mgmt:role/chief-executive-officer`).
- Contributing: Chief technology officer (assessment of the corporation's technical competencies); Portfolio steward (state of the products and Product Teams).
- In the candidate journey `mgmt:journey/corporate-strategy-cycle`, stage 3, the Enterprise risk officer and the Financial controller also take part.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI can compile the assessment from operational, financial and risk data; a role holder approves it before strategy relies on it.

## Starts when

One of two things happens (triggers of the candidate journeys that use it):

- the strategy is due for renewal, or a material change in the market, investors or the product portfolio calls it into question (`mgmt:journey/corporate-strategy-cycle`);
- a restructuring is needed, or an approach or opportunity for a merger, acquisition or exit arises, and the opportunity is to be assessed against strategy (`mgmt:journey/company-restructuring-or-transaction`, stage 1).

## Ends when

The assessment is approved by the Management Team's consensus (mgmt-088) and is available as an input to strategy, or it is returned unapproved and nothing relies on it. It decides nothing: themes and goals are set in [Strategic theme setting](strategic-theme-setting.md), and a company-level move is planned and led in [Corporate restructuring and transactions](corporate-restructuring-and-transactions.md).

## Exceptions

Settled by a source:

- The assessment would name a person or carry a fact about an individual: it does not. No personal data flows back from Human Resources to Strategy & Governance, and Human Resources sends aggregates only (Management context map, section 2).

Not settled; each is an open question:

- A source (the financial position, the enterprise risk picture, the state of the products and Product Teams) is not available when the assessment is due.
- The assessment is made for a transaction that is being negotiated in confidence: who may read it is not recorded.
- The assessment is relied on and one of its sources then changes.

## Rules it depends on

No catalog policy or invariant exists for this capability. It rests on statements of the maps that have no catalog entry:

- "Strategy is set within the authority governance grants" (Management context map, section 1, Governance to Strategy). The content of the decision rights is not recorded.
- "Never for named people ... no personal data flows back" and "HR sends aggregates only" (Management context map, section 2).
- [Product-level moves sit in Product portfolio management, company-level ones in Strategy](../policies/product-level-and-company-level-moves.md) (Management Team, draft): the assessment for a company-level move is made in Strategy.

## Used by

- `mgmt:journey/corporate-strategy-cycle`, stage 3, "Assessment of the corporation's own capability and position".
- `mgmt:journey/company-restructuring-or-transaction`, stage 1, "Assessment of the opportunity against strategy".

## Specification

[`../specifications/internal-capability-assessment.feature`](../specifications/internal-capability-assessment.feature)

## Contract

[`../contracts/internal-capability-assessment.md`](../contracts/internal-capability-assessment.md) (draft)

## Open questions

1. What an assessment must cover and in what form: the graph names "operations, finances, risks and competencies" and no source says what each includes, over which period, or by what method.
2. Where "operations" and "competencies" come from. The graph names three sources (financial position, enterprise risk picture, state of the products and Product Teams) and the CTO's view of technical competencies; no source of the corporation's operations or of its non-technical competencies is named, and competencies of people sit in Human Resources, from which only aggregates may come.
3. No context-map row carries the financial position from Accounting & financial reporting to Strategy, or the enterprise risk picture from Enterprise risk to Strategy (the only row from Enterprise risk into this domain is "Risk appetite reporting", to Governance). The graph relates the capability to both.
4. Whether an assessment may be approved with a source missing.
5. Whether one standing assessment serves both journeys, or an assessment is made afresh for each strategy cycle and each transaction.
6. Who may read an assessment made for a transaction in negotiation (the graph says such negotiation is in confidence; the disclosure policy in Governance is not recorded).
7. *Settled* (open register mgmt-088): the approval is the Management Team's consensus decision; it is not on the executive decision list. The CEO is the accountable role (candidate) for preparing it.
8. Whether the assessment covers the Business Support and Technical Teams' capability: nothing records how it would reach Strategy.
