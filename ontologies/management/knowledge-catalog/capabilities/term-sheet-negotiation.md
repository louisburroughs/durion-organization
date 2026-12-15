---
id: mgmt:catalog/capability/term-sheet-negotiation
status: accepted
steward: mgmt:role/investor-relations-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/term-sheet-negotiation]
sources:
  - ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, New investor relations; Governance; Decisions from review, "Who keeps the corporation's own records and the list of who may bind it", "Does the Management Team get its legal advice in-house or from an outside expert service?")
  - ontologies/management/domain-models/context-map.md (section 1, Capital planning to New investor relations; section 3, Prospective investors)
  - ontologies/management/domain-models/journey-map.md (Raising capital from new investors, stage 5 and its gap)
  - ontologies/management/knowledge-catalog/glossary.md (Prospective investor, Signing authority)
  - mgmt:catalog/policy/signing-authority-kept-in-governance
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 2)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 14)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 15)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 26)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 5)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L5)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-056)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-057)
---

# Term sheet negotiation

Negotiates and agrees term sheets with prospective investors. The terms of a raise are agreed by the Management Team's consensus and then approved by the board through Board reporting; a signatory on Governance's list signs, and outside legal counsel supports the documents (Finance & Investor Relations 2, 7 December 2026). An investor counts as committed once the financing documents are signed (Finance & Investor Relations 15).

## Where it sits

New investor relations subdomain, Finance & Investor Relations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The capital plan the terms are assessed against sits in Capital planning. The list of who may sign for or bind the company sits in Governance. Filing the offering and handing committed investors over is a capability of its own ([Offering filings](offering-filings.md)).

## Roles

- Accountable: Investor relations officer (`mgmt:role/investor-relations-officer`).
- Contributing: Chief executive officer (representation of the company in negotiation with prospective investors); Treasurer (assessment of terms against the capital plan).
- In `mgmt:journey/capital-raise`, stage 5 names the Investor relations officer, the Chief executive officer, the Corporate buyer (`mgmt:role/corporate-buyer`, for the counsel's engagement), the Treasurer, the Management consensus facilitator, the Board member and the Corporate secretary, and Business Support's Regulatory advisor (`bss:role/regulatory-advisor`), who advises on request, replacing Contract counsel (leftover L5, confirmed 9 December 2026). Outside legal counsel supports the financing documents (Finance & Investor Relations 2). The stage's gap reads "Legal advises on request through bss:role/regulatory-advisor. Signature authority for financing documents is not recorded." (open register item mgmt-058, confirmed 9 December 2026; Legal does not instruct counsel). Legal does not draft financing documents; financing counsel drafts them (open register item bss-119).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: negotiating and agreeing terms commits the company and rests on personal trust; AI models terms and compares options.

## Starts when

A prospective investor is ready to discuss terms. In `mgmt:journey/capital-raise` that is stage 5, after due diligence (stage 4).

## Ends when

A term sheet is agreed with the prospective investor, or the negotiation ends without one. In the journey, an agreed term sheet is followed by the offering filing (stage 6); no capital is received by agreeing (stage 7).

## Exceptions

Settled by a map or a catalog entry:

- Modelling terms and comparing options agrees nothing: a person negotiates and agrees (candidate mode).
- The list of who may bind the company is kept in Governance; New investor relations keeps no list of its own ([signing authority policy](../policies/signing-authority-kept-in-governance.md)).
- Terms the Management Team has not agreed by consensus, or the board has not approved through Board reporting, are not agreed (Finance & Investor Relations 2).
- Outside legal counsel supports the term sheet and financing documents (Finance & Investor Relations 2).
- A term sheet going to a prospective investor passes the compliance gate first: every outward raise document does (Finance & Investor Relations 14).
- An investor counts as committed once the financing documents are signed (Finance & Investor Relations 15).

Not settled; each is an open question:

- What the board's authorisation for the CEO to sign financing documents must state (the CEO signs as the board authorises: R-03, K-12).
- The terms on offer do not fit the capital plan.
- The board refuses the terms.
- The prospective investor withdraws, or the company ends the negotiation.
- What a term sheet binds the company to. No source in the RAG; no rule is stated here.

## Rules it depends on

- [The list of who may bind the company is kept in Governance](../policies/signing-authority-kept-in-governance.md) (Management Team, draft).
- [What leaves the company passes the disclosure gate](../policies/disclosure-gate-for-what-leaves-the-company.md) (Management Team, draft): bears on what is given to the prospective investor during negotiation.
- "Raises are sized to the plan" (context map, Capital planning to New investor relations). Recorded on the map; no catalog entry.
- "Where the substance of a Management capability is legal advice or legal judgement, outside legal counsel provides it" (domain map, Decisions from review), confirmed for financing documents by Finance & Investor Relations 2. The graph records this capability as in-house, which still holds: counsel supports, New investor relations negotiates.

## Used by

- `mgmt:journey/capital-raise`, stage 5, "Negotiation of the term sheet".
- No other journey uses it in the graph.

## Specification

[`../specifications/term-sheet-negotiation.feature`](../specifications/term-sheet-negotiation.feature)

## Contract

[`../contracts/term-sheet-negotiation.md`](../contracts/term-sheet-negotiation.md) (draft). No cross-domain contract was written: the term sheet is agreed with an external party; the capital plan arrives inside the domain; and the link Governance to Capital planning ("Signing authority and the bank mandate") does not reach New investor relations (Open questions 1).

## Personal data

A prospective investor may be a person, and the people who act for one are persons: their identity is held in New investor relations and flagged in the contract. The person who signs for the company is named in Governance's list, not here.

## Evidence

No outside evidence is in the RAG for this capability. Nothing in this entry states a legal rule. See the run notes, evidence needed.

## Open questions

1. **Who may agree and sign a term sheet for the company: partly settled.** A signatory on Governance's list signs (Finance & Investor Relations 2), but nothing records who is on the list for financing documents, and no context-map row carries signing authority to New investor relations. The contract stops on `mgmt.undecided.signing-authority-not-defined`.
2. **Legal support of the financing documents: settled.** Outside legal counsel supports them (Finance & Investor Relations 2). The route is settled by conflict 26 (confirmed 9 December 2026): counsel is engaged through Corporate purchasing (Procurement), instructed by New investor relations for a raise from new investors (point 5, confirmed 9 December 2026: one instructing subdomain is named and recorded for each engagement, Finance & Investor Relations decides which applies, and Legal advises and does not instruct), with checks in proportion and urgent engagements not gated; `bss-legal` supports the terms. **Leftover L5 (confirmed 9 December 2026):** the context map draws a two-way link through the anti-corruption layer from New investor relations, Capital planning and Existing investor relations to External legal counsel (instruction on a financing from the one named instructing subdomain; advice, drafts and filings back); the engagement stays on Procurement's Suppliers row. Stage 5 uses the Investor relations officer, the Chief executive officer and the Corporate buyer, and Contract counsel is replaced by the Regulatory advisor, advising on request. **Decided (open register items mgmt-056 and mgmt-057, confirmed 9 December 2026):** `mgmt:capability/outside-counsel-instruction` is not widened; the instructing is done in the new capability `mgmt:capability/financing-counsel-instruction` in Capital planning (candidate), and Governance's row for "advice and drafting for company-level transactions and product sales" excludes financings, which the one named Finance & Investor Relations subdomain instructs. The board's resolution and certified vote for a financing stay in Governance. **Which role instructs counsel: answered** (The Board, R-14, third open register, 10 December 2026): for a raise from new investors, the Investor relations officer. The CEO signs the financing documents, as the board authorises (R-03); The Board confirmed on 10 December 2026 (K-12) that this reads together with Finance & Investor Relations 2: the CEO signs as the board authorises, as the signatory on Governance's list, with outside counsel's support.
3. **Approval of the terms: settled.** Management Team consensus, then the board through Board reporting (Finance & Investor Relations 2). Whether the decision to raise (journey stage 2) is approved the same way is for Strategy & Governance to confirm; what follows a board refusal is not recorded.
4. What happens when the terms on offer do not fit the capital plan: whether the plan is changed, the terms refused, or the matter taken elsewhere.
5. Whether a term sheet may be agreed with several prospective investors in one raise, and how they relate.
6. What a term sheet binds the company to, and which securities rules bear on it (US federal and Delaware first, the states involved, then Canada). No source in the RAG.
7. What is kept of the negotiation in the investor record.
