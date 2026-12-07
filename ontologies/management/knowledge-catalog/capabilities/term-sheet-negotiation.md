---
id: mgmt:catalog/capability/term-sheet-negotiation
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/term-sheet-negotiation]
sources:
  - ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, New investor relations; Governance; Decisions from review, "Who keeps the corporation's own records and the list of who may bind it", "Does the Management Team get its legal advice in-house or from an outside expert service?")
  - ontologies/management/domain-models/context-map.md (section 1, Capital planning to New investor relations; section 3, Prospective investors)
  - ontologies/management/domain-models/journey-map.md (Raising capital from new investors, stage 5 and its gap)
  - ontologies/management/knowledge-catalog/glossary.md (Prospective investor, Signing authority)
  - mgmt:catalog/policy/signing-authority-kept-in-governance
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
  - ontologies/management/knowledge-graph/graph.yaml (candidate capability, roles and journeys; none agreed)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 2)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 14)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 15)
---

# Term sheet negotiation

Negotiates and agrees term sheets with prospective investors. The terms of a raise are agreed by the Management Team's consensus and then approved by the board through Board reporting; a signatory on Governance's list signs, and outside legal counsel supports the documents (Finance & Investor Relations 2, 7 December 2026). An investor counts as committed once the financing documents are signed (Finance & Investor Relations 15).

## Where it sits

New investor relations subdomain, Finance & Investor Relations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The capital plan the terms are assessed against sits in Capital planning. The list of who may sign for or bind the company sits in Governance. Filing the offering and handing committed investors over is a capability of its own ([Offering filings](offering-filings.md)).

## Roles

Candidates from the graph; none is agreed.

- Accountable: Investor relations officer (`mgmt:role/investor-relations-officer`).
- Contributing: Chief executive officer (representation of the company in negotiation with prospective investors); Treasurer (assessment of terms against the capital plan).
- In `mgmt:journey/capital-raise`, stage 5 also names Business Support's Contract counsel; by decision, outside legal counsel supports the financing documents instead (Finance & Investor Relations 2), so the stage's roles need correcting.

## How it is done

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: negotiating and agreeing terms commits the company and rests on personal trust; AI models terms and compares options.

## Starts when

A prospective investor is ready to discuss terms. In `mgmt:journey/capital-raise` that is stage 5, after due diligence (stage 4).

## Ends when

A term sheet is agreed with the prospective investor, or the negotiation ends without one. In the journey, an agreed term sheet is followed by the offering filing (stage 6); no capital is received by agreeing (stage 7).

## Exceptions

Settled by a map or a catalog entry:

- Modelling terms and comparing options agrees nothing: a person negotiates and agrees (candidate mode).
- The list of who may bind the company is kept in Governance; New investor relations keeps no list of its own ([signing authority policy](../policies/signing-authority-kept-in-governance.md)).

Not settled; each is an open question:

- Who may agree or sign a term sheet for the company: signature authority for financing documents is not recorded (journey gap, stage 5).
- Whether the board or the Management Team must approve the terms before they are agreed.
- The terms on offer do not fit the capital plan.
- Legal support of the financing documents: no capability covers it.
- The prospective investor withdraws, or the company ends the negotiation.
- What a term sheet binds the company to. No source in the RAG; no rule is stated here.

## Rules it depends on

- [The list of who may bind the company is kept in Governance](../policies/signing-authority-kept-in-governance.md) (Management Team, draft).
- [What leaves the company passes the disclosure gate](../policies/disclosure-gate-for-what-leaves-the-company.md) (Management Team, draft): bears on what is given to the prospective investor during negotiation.
- "Raises are sized to the plan" (context map, Capital planning to New investor relations). Recorded on the map; no catalog entry.
- "Where the substance of a Management capability is legal advice or legal judgement, outside legal counsel provides it" (domain map, Decisions from review). The graph records this capability as in-house; how legal advice on the terms is obtained is open (Open questions 2).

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

1. **Who may agree and sign a term sheet for the company.** The journey records it as a gap. The signing authority register holds the list, but nothing records who is on it for financing documents, and no context-map row carries signing authority to New investor relations. The contract stops on `mgmt.undecided.signing-authority-not-defined`.
2. **Legal support of the financing documents.** The journey names Business Support's Contract counsel, whose contract drafting is framed for product contracts; the decision on Management legal advice points to outside counsel; the graph has this capability in-house. Three sources, no answer. See the run notes, conflicts.
3. Whether the terms need approval by the board or by the Management Team's consensus before they are agreed, and whether that differs from the decision to raise (journey gap, stage 2).
4. What happens when the terms on offer do not fit the capital plan: whether the plan is changed, the terms refused, or the matter taken elsewhere.
5. Whether a term sheet may be agreed with several prospective investors in one raise, and how they relate.
6. What a term sheet binds the company to, and which securities rules bear on it (US federal and Delaware first, the states involved, then Canada). No source in the RAG.
7. What is kept of the negotiation in the investor record.
