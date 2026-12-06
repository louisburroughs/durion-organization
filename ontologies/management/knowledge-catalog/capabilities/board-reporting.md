---
id: mgmt:catalog/capability/board-reporting
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/board-reporting]
sources:
  - ontologies/management/domain-models/domain-map.md (Strategy & Governance, Governance; Team Management, Team budget & profit-share allocation; Decisions from review on the board, the outside auditor, the C-level roles, the Management Team's profit rules and the corporation's own capital spending)
  - ontologies/management/domain-models/context-map.md (section 1, Enterprise risk to Governance; section 3, External parties: Board of directors & advisors, External auditors)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml (candidate capability, roles and journeys; none agreed)
  - mgmt:catalog/capability/capital-allocation
  - mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support
  - mgmt:catalog/policy/portfolio-capital-apart-from-corporate-own-spending
---

# Board reporting

Reports to the board of directors and advisors, including the corporate measures and audit and control findings, and brings back their oversight and approvals.

## Where it sits

Governance subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The domain map lists board reporting among what sits in Governance, and the context map connects the Board of directors & advisors, as an external party, to Governance ("Oversight, approvals, board reporting", two-way).

## Roles

Candidates from the graph; none is agreed.

- Accountable: Corporate secretary (`mgmt:role/corporate-secretary`).
- Contributing: Chief executive officer (presentation of strategy and corporate measures to the board); Chief technology officer (technology reporting to the board).
- In the journeys that use it: the Board member (`mgmt:role/board-member`) takes part in the board's oversight and in the decisions reserved to the board as a group; the Outside auditor reports findings to the board. In `mgmt:journey/portfolio-capital-allocation`, stage 5, the roles named are the Management Team consensus facilitator and the Corporate secretary.

## How it is done

Candidate. Mode: AI-led and human-approved, with a human-only secondary mode. Provider: in-house. Reason given in the graph: AI can assemble the board pack from measures and findings; a role holder approves it and deals with the board in person.

## Starts when

A board meeting is due, or a matter needs board approval between meetings (trigger of the candidate journey `mgmt:journey/board-reporting-cycle`). In `mgmt:journey/portfolio-capital-allocation` it is used at stage 5, "Approval of the allocation", after the capital allocation and the funding envelopes are drafted (stage 4). Whether the allocation is a matter for the board at all is not decided; see open question 1.

## Ends when

The board has received its reporting, and its oversight and approvals have been brought back to where the matter put to it sits. Minuting the meeting and recording resolutions follow in Corporate records keeping, and passing decisions on to the teams concerned follows in other capabilities (`mgmt:journey/board-reporting-cycle`, stages 5 and 6).

## What it draws on

From the graph and the context map:

- Corporate performance measures, from Strategy (graph: "source of the corporate performance measures").
- Risk appetite reporting, from Enterprise risk (context map: "Governance sets and checks risk appetite").
- Audit and control findings, from Compliance (graph: "source of audit and control findings"), and the findings of the outside auditor, who reports to the board (domain map, Decisions from review; context map, External auditors and Governance).

## Exceptions

Settled by a recorded decision or a map (each is a matter the board decides or approves, so each reaches the board through this capability or beside it; see open question 3):

- The Management Team's profit rules: the Management Team sets the profit rules it is paid under, and the board approves ([policy](../policies/profit-participation-rules-set-by-management-applied-by-business-support.md), point 3).
- The Management Team's share of corporate profits is allocated to whatever the team decides, with the board's approval (domain map, Team budget & profit-share allocation).
- The corporation's own capital spending: routine spending is decided inside the Management Team; larger items go to the board (domain map, Decisions from review, "Where does approval of the corporation's own capital spending sit?").
- The C-level roles are set by the board (Decisions from review, "Who sets the C-level roles?").
- A complaint about a C-level executive goes to the board, which manages an external investigator and decides the outcome (Decisions from review). Such a complaint is personal data.
- The outside auditor reports to the board (Decisions from review, "Is there an independent audit of Durion's books and controls?").

Settled by the capability's candidate mode:

- A board pack that AI has assembled is not passed to the board until a role holder has approved it, and dealing with the board is done by a person.

Not settled; each is an open question:

- Whether the capital allocation is approved by the board, by the Management Team's consensus or by the CEO.
- The board does not approve a matter put to it, or does not decide.
- A matter needs the board between meetings.
- Reporting or findings for a cycle are missing when the pack is due.

## Rules it depends on

No catalog policy or invariant has board reporting as its subject. It rests on:

- [Profit participation rules are set by the Management Team and applied by Business Support](../policies/profit-participation-rules-set-by-management-applied-by-business-support.md) (Management Team, draft), point 3: the board's approval of the Management Team's own rules.
- [Portfolio capital is planned apart from the corporation's own capital spending](../policies/portfolio-capital-apart-from-corporate-own-spending.md) (Management Team, draft): a matter of the corporation's own capital spending and a matter of the portfolio's capital come from two different places.
- "Anything leaving the company passes the disclosure gate in Governance and Compliance" (Management context map, External parties). Recorded on the map; the disclosure policy is not in the catalog. Whether a board pack counts as leaving the company is open question 6.
- "Every external interface goes through an anti-corruption layer" (same place): the board is shown as an external party.
- The decisions from review listed under Exceptions. No catalog entry lists the matters reserved to the board; a rule that does so cannot be written from the sources, which name single matters only (open question 2).

## Used by

- `mgmt:journey/portfolio-capital-allocation`, stage 5, "Approval of the allocation" (with Consensus decision-making; the stage carries a gap).
- `mgmt:journey/board-reporting-cycle`, stages 2, 3 and 4 (its home journey).
- Also, in the Management journey map, not taken through phase 5: the corporate strategy cycle, a business-model revision, a company-level restructuring or transaction, setting a C-level role, the outside audit, the portfolio review, the sale or spin-off of a product, risk appetite reporting, control findings, the outcome of a government inquiry, a settlement or judgment, a capital raise, a shareholder vote, approval of the financial statements, the Management Team's profit share and profit participation rules, borrowing, the corporation's own capital spending, and the routing of a report about a C-level executive.

## Specification

[`../specifications/board-reporting.feature`](../specifications/board-reporting.feature)

## Contract

[`../contracts/board-reporting.md`](../contracts/board-reporting.md) (draft)

## Personal data

None in the capital allocation journey: the allocation, the funding envelopes and the corporate measures name no person. In other journeys a matter for the board can be personal data (a complaint about a C-level executive, a C-level role and its holder). Such facts are named by kind only and are held in Governance; nothing of the kind is recorded in this repository.

## Evidence

No outside evidence is in the RAG for this capability, and the corporate documents are not in the RAG. Nothing in this entry states a legal rule. The points still needed are in open question 8.

## Open questions

1. **Whether the capital allocation goes to the board.** The domain map does not say whether the allocation is a Management Team consensus decision, a CEO decision or a board decision (gap in `mgmt:journey/portfolio-capital-allocation`, stage 5; capital allocation entry, open question 1). For the steward: it decides whether board reporting is in stage 5 at all, and the outcome of the allocation's specification.
2. **Which matters need the board's approval.** Only partly decided (larger items of the corporation's own capital spending, the Management Team's profit rules and its profit share, the C-level roles, the outcome of a complaint about a C-level executive); there is no consolidated list (gap in `mgmt:journey/board-reporting-cycle`, stage 2). Other journeys record their own gap for strategy, a business-model change, company-level transactions, a product sale, the financial statements, a capital raise and borrowing.
3. **How a matter reaches the board.** The context map connects the board to Governance and, separately, straight to Team budget & profit-share allocation ("Larger items of the corporation's own capital spending, for approval"). Whether every matter passes through board reporting in Governance, or some go to the board directly, is not recorded. No context-map row carries a matter for approval from any subdomain to Governance, or the board's decision back.
4. What follows when the board does not approve a matter, or does not decide it: what the subdomain whose matter it is may then do is not recorded.
5. How a matter is put to the board between meetings.
6. Whether the board pack passes the disclosure gate before it goes to the board (the board is drawn as an external party; `mgmt:journey/board-reporting-cycle`, stage 3, uses the Disclosure policy capability), and what the gate tests.
7. Advisors: the context map names "Board of directors & advisors" as one party. Whether advisors receive the same reporting as directors, and whether they take part in approvals, is not recorded.
8. Outside evidence is missing (US first, Delaware for the entity; then Canada, which matters only if a Canadian entity is formed): which decisions Delaware corporate law and the corporation's certificate of incorporation and bylaws reserve to the board or to shareholders; what the board must be given and what must be minuted; whether investor agreements give investors or their board nominees approval or information rights. None of these documents is in the RAG.
9. How often the board meets and what a reporting cycle is are not recorded.
10. The board member role's description lists the decisions reserved to the board "as a group". How the board itself decides (vote, consent) is the board's matter under the corporate documents and is not modelled.
11. Whether the audit and control findings from Compliance and the outside auditor's findings are one input or two, and whether the outside auditor reports to the board directly or through the board pack.
