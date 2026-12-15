---
id: mgmt:catalog/capability/board-reporting
status: accepted
steward: mgmt:role/corporate-secretary
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/board-reporting]
sources:
  - ontologies/management/domain-models/domain-map.md (Strategy & Governance, Governance; Team Management, Team budget & profit-share allocation; Decisions from review on the board, the outside auditor, the C-level roles, the Management Team's profit rules and the corporation's own capital spending)
  - "ontologies/management/domain-models/context-map.md (section 1, Enterprise risk to Governance; section 3, External parties: Board of directors & advisors, External auditors)"
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys)
  - mgmt:catalog/capability/capital-allocation
  - mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support
  - mgmt:catalog/policy/portfolio-capital-apart-from-corporate-own-spending
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 8)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 2)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 9)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-087)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-011)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-031)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-042)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-043)
---

# Board reporting

Reports to the board of directors and advisors, including the corporate measures and audit and control findings, and brings back their oversight and approvals.

## Where it sits

Governance subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The domain map lists board reporting among what sits in Governance, and the context map connects the Board of directors & advisors, as an external party, to Governance ("Oversight, approvals, board reporting", two-way).

## Roles

- Accountable: Corporate secretary (`mgmt:role/corporate-secretary`).
- Contributing: Chief executive officer (presentation of strategy and corporate measures to the board); Chief technology officer (technology reporting to the board); Board member (`mgmt:role/board-member`; receipt of the board reporting, and oversight and approvals by the board as a group); Outside auditor (`mgmt:role/outside-auditor`; audit findings for the board).
- In `mgmt:journey/portfolio-capital-allocation`, stage 5, the roles named are the Management Team consensus facilitator and the Corporate secretary.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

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
- From Compliance, notice that an outside fraud investigation is open and, at its close, its result (mgmt2-031); from Enterprise risk, the result of the review of an emergency's binding decisions (mgmt2-042); and the notice of a shared emergency part the CEO and the CTO cannot agree (mgmt-087, mgmt2-043).

## Exceptions

Settled by a recorded decision or a map (each is a matter the board decides or approves, so each reaches the board through this capability or beside it; see open question 3):

- The Management Team's profit rules: the Management Team sets the profit rules it is paid under, and the board approves ([policy](../policies/profit-participation-rules-set-by-management-applied-by-business-support.md), point 3).
- The Management Team's share of corporate profits is allocated to whatever the team decides, with the board's approval (domain map, Team budget & profit-share allocation).
- The corporation's own capital spending: routine spending is decided inside the Management Team; larger items go to the board (domain map, Decisions from review, "Where does approval of the corporation's own capital spending sit?").
- The C-level roles are set by the board (Decisions from review, "Who sets the C-level roles?"). A founder is not hired: when a founder leaves, the board appoints the successor CEO or CTO, and the appointment sits in Governance; the Management Team's hiring journey assists and gives the board its view, which reaches the board as a matter put to it (open register 2, mgmt2-011, Board answer 1). Confirmed by The Board on 10 December 2026 (Confirmation 1): the Management Team states the need, describes the role, and screens and proposes candidates, giving its view by consensus; the hand-over to the board is the proposal of candidates with that view, which reaches the board through Board reporting; the board chooses and appoints (Governance records the appointment); the appointee then joins through the usual new-hire intake (`mgmt:capability/new-hire-intake`). To be checked against the founding documents once they are in the RAG.
- A complaint about a C-level executive goes to the board, which manages an external investigator and decides the outcome (Decisions from review). Such a complaint is personal data.
- The outside auditor reports to the board (Decisions from review, "Is there an independent audit of Durion's books and controls?"); the board appoints the auditor (steward survey decisions, Strategy & Governance 1 and 8).
- The board's reserved set (Strategy & Governance 1; Finance & Investor Relations 2): only these matters are put to the board for approval, each after the Management Team's consensus; see open question 2. A recorded decision on a larger capital item reaches Procurement before Corporate purchasing buys (Shared Operations 9).

Settled by the open registers (9 and 10 December 2026):

- **A shared emergency decision the CEO and the CTO cannot agree in time** goes to the board, and the board is told at once through this capability, outside the board-pack cycle (open register mgmt-087; the operation `issue-shared-emergency-notice`, open register 2, mgmt2-043).
- **An outside investigation of a suspected fraud implicating anyone in Accounting & financial reporting**: Governance is told whenever one is open (Confirmations 4 and 20 of the second open register, 10 December 2026) and, when it closes, its result (the established loss and the control failures found) goes to the board through the board pack. Governance reports it and acts on none of it (open register 2, mgmt2-031, mgmt2-032).
- **The later review of an emergency's binding decisions** sits in Enterprise risk; its result comes to Governance over row 42 and reaches the board through the board pack (open register 2, mgmt2-042). Who reviews is a role question.

Settled by the capability's candidate mode:

- A board pack that AI has assembled is not passed to the board until a role holder has approved it, and dealing with the board is done by a person.

Settled in the second confirmation cycle (10 December 2026):

- Superseded on 10 December 2026 by The Board's E-0 to E-3: a team never sends a dispute to the board. A team's escalated matter reaches the board only when the Management Team cannot reach consensus on it; the referral is made and recorded on the Management side, and putting it to the board is Governance's step, through the board pack. It is put for the board's answer, not as a reserved-set approval. (Before, a team that still could not agree after an escalation's outcome sent the matter to Governance with each member's position, Q-087.)
- The board's answer comes back through Governance: board reporting brings it in and `escalated-deadlock-resolution` returns it to the team on the row that carried the matter out (Q-086 option B). It binds the team (C-02), except on a hiring decision, where it is input and the team must still reach consensus (K-03, K-04; C-32's "direction" read as input, mgmt4-014; mgmt5-082).
- Board reporting passes a board appointee to new-hire intake only for a successor CEO or CTO appointed by the board (Q-018). The board sets the successor's base pay at appointment, on a proposal benchmarked to the South Carolina market, and the Corporate secretary records it (The Board, R-33).
- What goes to the board as larger spending: anything outside the board-approved annual budget, any single commitment above 5% of the annual operating budget, and any commitment longer than 12 months (The Board, P-39). The Management Team's share of corporate profits: a percentage of distributable profit, proposed yearly by the Management Team and set by the board (P-42, R-23).

Not settled; each is an open question:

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

1. *Settled* (Finance & Investor Relations 2): capital allocation, borrowing and capital-raise terms are agreed by the Management Team's consensus and then approved by the board through Board reporting.
2. *Settled* (Strategy & Governance 1): the board approves a reserved set: signatories and the bank mandate, company-level transactions, a product sale or spin-off, appointing the outside auditor, rules defining reserved authority, the risk appetite, the profit rules the Management Team is paid under, larger capital spending, the C-level roles and changes to its own membership, with capital allocation, borrowing and capital-raise terms added by Finance & Investor Relations 2. The set holds the board approvals recorded so far and any a later recorded decision adds. Everything else (strategy, the business model, measures, partnerships) is decided by the Management Team's consensus and the board oversees it. Whether the financial statements need the board's approval is not in the set and stays with its own journey.
3. **How a matter reaches the board.** The context map connects the board to Governance and, separately, straight to Team budget & profit-share allocation ("Larger items of the corporation's own capital spending, for approval"). Whether every matter passes through board reporting in Governance, or some go to the board directly, is not recorded. No context-map row carries a matter for approval from any subdomain to Governance, or the board's decision back.
4. What follows when the board does not approve a matter, or does not decide it: what the subdomain whose matter it is may then do is not recorded.
5. How a matter is put to the board between meetings.
6. Whether the board pack passes the disclosure gate before it goes to the board (the board is drawn as an external party; `mgmt:journey/board-reporting-cycle`, stage 3, uses the Disclosure policy capability), and what the gate tests.
7. Advisors: the context map names "Board of directors & advisors" as one party. Whether advisors receive the same reporting as directors, and whether they take part in approvals, is not recorded.
8. Outside evidence is missing (US first, Delaware for the entity; then Canada, which matters only if a Canadian entity is formed): which decisions Delaware corporate law and the corporation's certificate of incorporation and bylaws reserve to the board or to shareholders; what the board must be given and what must be minuted; whether investor agreements give investors or their board nominees approval or information rights. None of these documents is in the RAG.
9. How often the board meets and what a reporting cycle is are not recorded.
10. The board member role's description lists the decisions reserved to the board "as a group". How the board itself decides (vote, consent) is the board's matter under the corporate documents and is not modelled.
11. Whether the audit and control findings from Compliance and the outside auditor's findings are one input or two, and whether the outside auditor reports to the board directly or through the board pack.
