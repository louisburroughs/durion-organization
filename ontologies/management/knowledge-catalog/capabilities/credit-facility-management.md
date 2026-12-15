---
id: mgmt:catalog/capability/credit-facility-management
status: accepted
steward: mgmt:role/treasurer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/credit-facility-management]
sources:
  - ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Capital planning; Decisions from review, "Who keeps the corporation's own records and the list of who may bind it")
  - ontologies/management/domain-models/context-map.md (section 1, Governance to Capital planning; section 2, Finance & Investor Relations to investors and regulators; section 3, external parties, Banks & lenders)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys)
  - mgmt:catalog/capability/cash-flow-and-treasury-management
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 2)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 26)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 5)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L5)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-056)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-059)
---

# Credit facility management

Arranges and maintains credit facilities with banks and lenders, including covenant reporting. In the journey *Allocating capital and funding envelopes across the product portfolio* it supplies one thing: the credit facilities in place and the borrowing capacity available under them, as a funding source for the forecast (stage 2). This entry also records what the maps settle about arranging a facility and reporting on its covenants. Borrowing is agreed by the Management Team's consensus and then approved by the board through Board reporting; a signatory on Governance's list signs and outside legal counsel supports the documents (Finance & Investor Relations 2, 7 December 2026).

## Where it sits

Capital planning subdomain, Finance & Investor Relations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The domain map gives Capital planning "credit facilities". Banks and lenders are an external party that connects to Capital planning, two-way, for "Credit facilities, covenants, covenant reporting" (Management context map, section 3).

## Roles

- Accountable: Treasurer (`mgmt:role/treasurer`).
- Contributing: Financial controller (`mgmt:role/financial-controller`): financial figures for covenant reporting.
- In the journey *Arranging and maintaining a credit facility* the journey map also names the Corporate secretary (signing authority register) at the arrangement stage, who is not a contributor to this capability in the graph. The arrangement stage uses the Treasurer, the Corporate buyer and Business Support's Regulatory advisor, and no longer Contract counsel (open register item mgmt-059).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted, with an AI-led and human-approved part. Provider: in-house. Reason given in the graph: arranging facilities rests on trust with lenders and needs a person; AI can draft covenant reports for approval.

## Starts when

In this journey: a forecast of available cash and funding sources is being made (stage 2) and the facilities in place are a funding source for it. In its own journey: the cash plan shows a need for borrowing capacity (trigger of `mgmt:journey/credit-facility-lifecycle`, candidate), a covenant report falls due, or a facility comes up for renewal or is no longer needed.

## Ends when

In this journey: the credit facilities in place, and the borrowing capacity available under each, are known in Durion's own terms and available to the forecast. In its own journey: a facility is in place, its covenants are reported and it is renewed or closed when no longer needed (outcome of `mgmt:journey/credit-facility-lifecycle`, candidate).

## Exceptions

Settled by a recorded decision or a map:

- A lender's terms (its covenant terms, its wording for a facility) are translated at the edge: a facility is kept in Durion's own terms and the lender's model never becomes a Management Team term (Management context map, section 3, "Every external interface goes through an anti-corruption layer").
- A facility agreement is signed by someone who is not on Governance's list of who may bind the corporation: the facility is not recorded as in place. Governance keeps that list, the signatories and the bank mandate (Management domain map, Decisions from review).
- A covenant report has been drafted and no role holder has approved it: it does not go to the lender (graph, mode reason; a candidate).
- A covenant report is to leave the company: it passes the disclosure gate in Governance and Compliance like anything else that leaves (Management context map, section 3). How that gate works for a lender is not recorded; see Open questions.
- There is no facility in place: the borrowing capacity available is none, and that is the answer the forecast gets.
- Borrowing the Management Team has not agreed by consensus, or the board has not approved through Board reporting: the facility is not recorded as in place (Finance & Investor Relations 2).

Not settled; each is an open question:

- The board refuses borrowing: what follows is not recorded.
- A covenant is at risk or is not met.
- The financial figures for a covenant report are from a period that is not closed.
- A facility's covenants limit what the capital allocation may do (capital allocation entry, open question 9).

## Rules it depends on

- "Every external interface goes through an anti-corruption layer ... Anything leaving the company passes the disclosure gate in Governance and Compliance" (Management context map, section 3). Recorded on the map; no catalog entry.
- "Capital planning operates the bank controls under the authority Governance records" (Management context map, Governance to Capital planning, "Signing authority and the bank mandate"; Management domain map, Decisions from review). Recorded; no catalog entry.
- "Funding gaps and commitments are risk" (Management context map, Capital planning to Enterprise risk). A facility is a commitment; whether this capability reports on that link is open ([financial exposure contract](../contracts/capital-planning-to-enterprise-risk-financial-exposure.md), open question 2).
- "Only disclosed figures leave the domain" (Management context map, section 2, Finance & Investor Relations).
- [Obligations are published once, for every domain](../policies/obligations-published-once-for-every-domain.md) (Management Team, draft): any legal obligation that bears on borrowing would reach this capability that way. None is published.

## Used by

- `mgmt:journey/portfolio-capital-allocation`, stage 2, "Forecast of available cash and funding sources" (the journey this entry was written for).
- Also, in the Management graph: `mgmt:journey/credit-facility-lifecycle` (stage 3, arrangement with the lender; stage 4, covenant reporting; stage 5, renewal or closure), its home journey; `mgmt:journey/cash-and-payment-run-cycle` (stage 6, escalation of a forecast shortfall).

## Specification

[`../specifications/credit-facility-management.feature`](../specifications/credit-facility-management.feature)

## Contract

[`../contracts/credit-facility-management.md`](../contracts/credit-facility-management.md) (draft)

## Personal data

None in what this entry covers. A facility is the corporation's. The name of a person who signs for the corporation is held in Governance's records, not here.

## Evidence

No outside evidence is in the RAG for this capability, and no facility agreement or corporate document is in it. Nothing in this entry states a legal rule. Points still needed are in Open question 8.

## Open questions

1. **Who may approve borrowing: settled.** Management Team consensus, then the board through Board reporting (Finance & Investor Relations 2). Stage 2 of `mgmt:journey/credit-facility-lifecycle` still needs the consensus and board stages.
2. How the borrowing capacity of a facility enters the forecast of available cash and funding sources (cash flow and treasury management entry, open question 3).
3. How the disclosure gate in Governance and Compliance applies to a covenant report: who passes it, and whether each report is passed or a standing arrangement covers reports a facility agreement requires. No context-map row runs from Capital planning to Governance or Compliance for it.
4. What happens when a covenant is at risk or is not met, and whether that is reported to Enterprise risk as financial exposure.
5. Whether covenant figures may come from a period that is not closed.
6. Who approves a covenant report: the graph names only the accountable role. A role question (Management domain map, open questions).
7. **Legal support: settled.** Outside legal counsel supports the facility documents, not Business Support's Contract counsel (Finance & Investor Relations 2). How counsel is instructed is settled by conflict 26 (confirmed 9 December 2026): through Corporate purchasing (Procurement), instructed by Capital planning for a credit facility with no investor audience (point 5, confirmed 9 December 2026: one instructing subdomain is named and recorded for each engagement, Finance & Investor Relations decides which applies, and Legal advises and does not instruct), with checks in proportion and urgent engagements not gated; Risk & Compliance's route for disputes and inquiries is unchanged. **Leftover L5 (confirmed 9 December 2026):** the context map draws a two-way link through the anti-corruption layer from Capital planning to External legal counsel (instruction from the named instructing subdomain; advice, drafts and filings back); the engagement stays on Procurement's Suppliers row. **Decided (open register items mgmt-056 and mgmt-059, confirmed 9 December 2026):** `mgmt:capability/outside-counsel-instruction` is not widened; Capital planning instructs through the new capability `mgmt:capability/financing-counsel-instruction`; and the journey's stage "Arrangement with the lender" uses the Treasurer, the Corporate buyer and Business Support's Regulatory advisor (advising on request) in place of Contract counsel. **Which role instructs: answered** (The Board, R-14, third open register, 10 December 2026): for a credit facility or other planned capital, the Treasurer. The firm holds the role Outside financing counsel (`mgmt:role/outside-financing-counsel`, R-19).
8. Outside evidence is missing (US first, Delaware for the entity, federal law and the states involved; then Canada): whether the corporation's governing documents or Delaware corporate law reserve approval of borrowing to the board; what lending, security-interest or disclosure law requires of a borrower and its covenant reports; what an investor agreement says about taking on debt. None is in the RAG, and nothing here states it.
