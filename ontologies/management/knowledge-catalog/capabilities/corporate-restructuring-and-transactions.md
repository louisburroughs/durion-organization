---
id: mgmt:catalog/capability/corporate-restructuring-and-transactions
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/corporate-restructuring-and-transactions]
sources:
  - ontologies/management/domain-models/domain-map.md (Strategy; Governance; Decisions from review, who owns restructuring, mergers, acquisitions and exit)
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
---

# Corporate restructuring and transactions

Plans and leads company-level restructuring, mergers, acquisitions and exit.

## Where it sits

Strategy subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) A move that concerns one product only (selling or spinning it off) sits in Product portfolio management; see [Product sale and spin-off](product-sale-and-spin-off.md).

## Roles

Candidates from the graph; none is agreed.

- Accountable: Chief executive officer (`mgmt:role/chief-executive-officer`).
- Contributing: Corporate secretary (board submission and corporate records of the transaction); Portfolio steward (product-level consequences of the transaction); Chief technology officer (technical due diligence); Board member (board consideration of company-level restructuring, mergers, acquisitions and exit).
- In the candidate journey `mgmt:journey/company-restructuring-or-transaction`: the Treasurer, the Investor relations officer, Business Support's Contract counsel, the People and pay framework steward, the Employment and separation officer, the Brand communications steward and the Governance rules steward take part in later stages.

## How it is done

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: leading a merger, acquisition or exit needs accountable people negotiating in confidence, working with outside advisers; AI supports analysis and documents.

## Starts when

A restructuring is needed, or an approach or opportunity for a merger, acquisition or exit arises (trigger of the candidate journey `mgmt:journey/company-restructuring-or-transaction`).

## Ends when

The transaction or restructuring is completed and recorded, or abandoned with the reasons recorded (outcome of the candidate journey).

## Exceptions

Settled by a recorded decision:

- The move concerns one product only: it is not handled here but in Product portfolio management ([policy](../policies/product-level-and-company-level-moves.md)).
- A termination is asked of the restructuring itself: it ends nobody's employment; collective measures sit in Employment & separation ([invariant](../invariants/only-management-ends-employment.md); policy, point 4).

Not settled; each is an open question:

- Which company-level transactions need the board's approval or a shareholder vote (journey gaps: Delaware (US) law and the corporate documents are not in the RAG).
- Diligence Durion performs on a target as acquirer: no capability covers it (journey gap).
- Nobody is named who may sign the transaction for the corporation.
- The people of an acquired company: how they become employees and team members is not modelled.

## Rules it depends on

- [Product-level moves sit in Product portfolio management, company-level ones in Strategy](../policies/product-level-and-company-level-moves.md) (Management Team, draft).
- [Only the Management Team ends employment](../invariants/only-management-ends-employment.md) (Management Team, draft).
- [Advance notice of a collective separation (US federal; Canada federal)](../policies/advance-notice-of-a-collective-separation.md) (Management Team, draft): applied in Collective separation measures, not here.
- "Strategy is set within the authority governance grants" (Management context map, Governance to Strategy, "Decision rights, approvals"). Recorded there; the content of the decision rights is not.
- "Never for named people ... no personal data flows back" (Management context map, section 2, Strategy & Governance to Human Resources). Recorded there; no catalog entry.

## Used by

- `mgmt:journey/collective-separation`, stage 1, "Signal of the change that causes the departures".
- `mgmt:journey/company-restructuring-or-transaction`, stage 1 (and its later stages as the lead).
- `mgmt:journey/shareholder-vote`, stage 1.

## Specification

[`../specifications/corporate-restructuring-and-transactions.feature`](../specifications/corporate-restructuring-and-transactions.feature)

## Contract

[`../contracts/corporate-restructuring-and-transactions.md`](../contracts/corporate-restructuring-and-transactions.md) (draft)

## Open questions

1. Which company-level transactions need the board's approval or a shareholder vote, and how the decision is otherwise reached (the Management Team's consensus, or the CEO). Delaware (US) law and the corporate documents are not in the RAG; no rule is stated.
2. Who may sign the transaction for the corporation. Governance keeps the list of who may bind the company; no entry is recorded.
3. What "exit" covers (a sale of the company, a listing, a winding-up) is not defined in any source.
4. No context-map row carries the signal of a restructuring to Employment & separation, the capital position and funding from Capital planning, the reporting to investors and the organization of their votes with Existing investor relations, or Business Support's legal support for a transaction. The graph relates the capability to each.
5. Diligence performed by Durion as acquirer has no capability (journey gap).
6. Outside law that may bind a company-level transaction (US federal and the states involved, Delaware for the entity, then Canada) has no source in the RAG: see the run notes, evidence needed.
7. Where the line falls between a company-level move and a move of several products (policy, open questions).
8. Whether and when a transaction in negotiation may be made known inside the company: the graph says negotiation is in confidence; the disclosure policy (Governance) is not recorded.
