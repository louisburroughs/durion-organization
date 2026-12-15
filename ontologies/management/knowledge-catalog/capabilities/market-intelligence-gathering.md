---
id: mgmt:catalog/capability/market-intelligence-gathering
status: accepted
steward: mgmt:role/chief-executive-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/market-intelligence-gathering]
sources:
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 2)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 12)
  - ontologies/management/domain-models/domain-map.md (Strategy & Governance, Strategy; open question 3)
  - "ontologies/management/domain-models/context-map.md (section 3, External parties: Large clients & key accounts, Industry analysts & associations; Business Support Team and Strategy; design rules on external parties and the disclosure gate)"
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys)
  - mgmt:catalog/capability/strategic-theme-setting
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
---

# Market intelligence gathering

Collects and interprets market intelligence from industry analysts, associations and key accounts to inform strategy.

## Where it sits

Strategy subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The domain map has corporate strategy "informed by investors, strategic partners, key accounts and market intelligence".

## Roles

- Accountable: Chief executive officer (`mgmt:role/chief-executive-officer`).
- Contributing: Chief technology officer (interpretation of technology market trends); Portfolio steward (market signals relevant to the products and new ventures).
- In the journey, the Analytics methods steward (Business Support Team) supplies the methods.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-autonomous, with an AI-assisted secondary mode. Provider: in-house. Reason given in the graph: AI can collect and summarize public market sources continuously with later review; key-account conversations still need a person.

## Starts when

Not recorded as an event. The graph's mode reason has public sources collected "continuously"; in `mgmt:journey/corporate-strategy-cycle` it is stage 1, when the strategy is due for renewal or a material change calls it into question.

## Ends when

The market intelligence, collected and interpreted, is at hand in Strategy to inform the corporate themes and goals ([Strategic theme setting](strategic-theme-setting.md), input "Market intelligence" and "Strategic account input").

## Exceptions

Settled by the maps:

- Industry analysts and associations and large clients and key accounts are external parties; each connects through an anti-corruption layer, and their input comes "into the team" only (context map, External parties).
- Anything leaving the company passes the disclosure gate, and internal plans and the portfolio model are never exposed directly; gathering gives no exception.
- Market intelligence informs strategy and does not set it: the choice of themes and goals remains the Management Team's ([Strategic theme setting](strategic-theme-setting.md), guarantee 4 of its contract).
- Strategic account input reaches Strategy through the Product Team that holds the customer relationship (Strategy & Governance 2); no context-map row carries it yet.

Not settled; each is an open question:

- Which sources are gathered, how often, and what counts as a material change in the market.
- An outside source is unavailable, or its material may not be kept or passed on under its licence.

## Rules it depends on

- [What leaves the company passes the disclosure gate](../policies/disclosure-gate-for-what-leaves-the-company.md) (Management Team, draft), points 2 and 4.
- "External parties always connect through an anti-corruption layer" (context-map design rule; no catalog entry).
- "Don't commit material you aren't licensed to store" (repository convention for RAG documents; no catalog entry). Whether it reaches market material kept outside the repository is open.

## Used by

- `mgmt:journey/corporate-strategy-cycle`, stage 1, "Gathering of market intelligence".
- Also, in the graphs, not taken through phase 5 here: `bss:journey/management-team-method-support` (stage 4, Use by the Management Team) and `pt:journey/product-positioning` (stage 1, Study of the market and competitors).

## Specification

[`../specifications/market-intelligence-gathering.feature`](../specifications/market-intelligence-gathering.feature)

## Contract

[`../contracts/market-intelligence-gathering.md`](../contracts/market-intelligence-gathering.md) (draft)

## Open questions

1. Settled (Marketing & Analytics Enablement 12): Strategy uses Business Support's research methods in gathering.
2. Which sources, how often, and what makes a change "material" enough to call the strategy into question; nothing is recorded.
3. Settled (Strategy & Governance 2): key-account input reaches Strategy through the Product Team that holds the customer relationship; no context-map row carries it yet. Needs agreement from `pt-go-to-market` and `pt-customer-experience`.
4. Whether strategic account input can name a customer or a person at a customer, and where such a record is held.
5. A Product Team journey (`pt:journey/product-positioning`, stage 1) uses this capability, but no context-map row carries market intelligence from Strategy to a Product Team.
6. Where this capability ends and the candidate capabilities Industry and analyst relations (keeping the relationships) and Company benchmarking (comparison with other companies) begin.
7. Who reviews what AI collects, and when (the mode's "later review"); the accountable role is a candidate.
8. Licence terms of analyst and association material: what may be kept, summarized and passed to other teams.
