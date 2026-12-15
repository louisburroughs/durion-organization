---
id: mgmt:catalog/capability/due-diligence-support
status: accepted
steward: mgmt:role/investor-relations-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/due-diligence-support]
sources:
  - ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, New investor relations; Governance, the disclosure policy; Decisions from review, who owns restructuring, mergers, acquisitions and exit)
  - ontologies/management/domain-models/context-map.md (section 1, links of New investor relations; section 2, Finance & Investor Relations and the disclosure gate; section 3, Prospective investors)
  - ontologies/management/domain-models/journey-map.md (Company-level restructuring, merger, acquisition or exit; Raising capital from new investors)
  - ontologies/management/knowledge-catalog/glossary.md (Disclosure gate)
  - mgmt:catalog/capability/corporate-restructuring-and-transactions
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (mgmt3-055)
---

# Due diligence support

Answers prospective investors' due diligence requests with information cleared for release. It also answers, through Strategy, a counterparty's diligence on Durion in a company-level transaction or product sale, and gives Strategy the financial side of diligence Durion performs on a counterparty (third open register, mgmt3-055).

## Where it sits

New investor relations subdomain, Finance & Investor Relations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) What may leave the company is defined in Governance (the disclosure policy) and checked at the disclosure gate in Governance and Compliance; here the request is answered within it. Negotiating terms is a capability of its own (`mgmt:capability/term-sheet-negotiation`).

## Roles

- Accountable: Investor relations officer (`mgmt:role/investor-relations-officer`).
- Contributing: Financial controller (financial statements and accounting records for the data room); Treasurer (cash, funding and credit facility information).
- In `mgmt:journey/company-restructuring-or-transaction`, stage 3 also names the Corporate secretary and Business Support's Contract counsel; the lead of the transaction is the Chief executive officer ([Corporate restructuring and transactions](corporate-restructuring-and-transactions.md)).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI can find and draft the answers; a role holder must approve each release because disclosure is confidential and binding.

## Starts when

A prospective investor makes a due diligence request (Management context map, external parties: "Prospective investors, New investor relations: pitches, due diligence, term sheets").

In `mgmt:journey/company-restructuring-or-transaction`, stage 3 ("Due diligence"), it starts when the other party to a company-level transaction asks for information about Durion, after the review of the capital position and funding (stage 2). Such a request reaches this capability through Strategy, behind whose anti-corruption layer the counterparty stays (third open register, mgmt3-055). It also starts when Strategy asks for support with diligence Durion performs on a counterparty (Q-088).

## Ends when

The request is answered with information cleared for release, or the request is withdrawn or cannot be answered within the disclosure policy. In the journey, the answers are in hand before the matter goes to the board (stage 4).

## Exceptions

Settled by a map or a catalog entry:

- Information not approved under the disclosure policy does not leave the company; internal plans and the portfolio model are never exposed directly (Management context map, section 2, "ACL: disclosure gate").
- Diligence Durion performs on a target, as acquirer: *settled* (Strategy & Governance 9): counterparty diligence is led from Strategy with this capability's support. `mgmt.undecided.acquirer-due-diligence` is retired (open register 2, Confirmation 16). What the support consists of is *settled* (second confirmation cycle, Q-088, 10 December 2026): the financial side only. In, from Strategy: the request (the counterparty, the transaction or product sale, the financial questions, and when); back to Strategy: financial diligence findings on the counterparty, on Management row 167 made two-way.
- The other party's diligence on Durion in a merger, acquisition, exit or product sale: *settled* (third open register, mgmt3-055, 10 December 2026): both directions sit in this one capability. The counterparty's request comes through Strategy and the cleared answer goes back to Strategy, under the same disclosure gate and approval as an investor's; the counterparty is never dealt with directly. Sanctions and export screening of a counterparty stays in Compliance (a note, not a condition).

Not settled; each is an open question:

- The request asks for personal data, for example about employees (Open questions 4).
- The information asked for is not held, or the subdomain that holds it has not supplied it.
- What the disclosure policy allows a prospective investor to see, and on what undertaking of confidence (Open questions 2 and 3).
- The prospective investor withdraws.

## Rules it depends on

- "Only information approved under the disclosure policy leaves the company. Internal plans and the portfolio model are never exposed directly" (Management context map, section 2). Recorded on the map; no catalog entry: the disclosure policy sits in Governance (`mgmt:capability/disclosure-policy`), whose entry is being written in the same journey.
- "Anything leaving the company passes the disclosure gate in Governance and Compliance" (Management context map, section 3; Management glossary, "Disclosure gate").
- "Securities and offering rules" (context map, Compliance to New investor relations: "Raising capital is regulated"). Which rules bear on what a prospective investor is given is not in the RAG (run notes, evidence needed).
- [Product-level moves sit in Product portfolio management, company-level ones in Strategy](../policies/product-level-and-company-level-moves.md) (Management Team, draft): this capability supports a transaction and does not lead or decide it.
- "Personal data stays inside this domain" (Management domain map, Human Resources). Recorded there; no catalog entry. Its reach over a due diligence request is open.

## Used by

- `mgmt:journey/company-restructuring-or-transaction`, stage 3, "Due diligence".
- Also, per the graph, not examined for this entry: `mgmt:journey/capital-raise` (stage 4, "Due diligence by prospective investors") and `mgmt:journey/outbound-disclosure-check` (stage 1).

## Specification

[`../specifications/due-diligence-support.feature`](../specifications/due-diligence-support.feature)

## Contract

[`../contracts/due-diligence-support.md`](../contracts/due-diligence-support.md) (draft). No cross-domain contract was written: the answer goes to an external party, and the links by which information reaches New investor relations are inside the domain or have no context-map row (Open questions 5).

## Personal data

The prospective investor may be a person, and the people who act for an investor are persons: their identity is held in New investor relations and flagged in the contract. Whether an answer may contain personal data about employees, customers or shareholders is open (Open questions 4).

## Evidence

No outside evidence is in the RAG for this capability. Nothing in this entry states a legal rule. See the run notes, evidence needed.

## Open questions

1. **The other party's diligence in a company-level transaction: settled** (third open register, mgmt3-055, 10 December 2026): both directions, one capability, the counterparty behind Strategy's anti-corruption layer. `mgmt.undecided.due-diligence-for-transaction-counterparty` is no longer raised. Still open: row 167 must be widened to carry a counterparty's request on Durion and the cleared answer back.
2. What the disclosure policy allows a prospective investor or a counterparty to see. The policy is not in the catalog; no row carries it from Governance to New investor relations (the row is to Existing investor relations).
3. Whether an undertaking of confidence must be in place before anything is released, and who signs it. The graph says disclosure is "confidential and binding"; no source says how.
4. Whether personal data may be released in an answer, and under which safeguard. For Human Resources (employee data) and Business Support's Data Management & Security to say.
5. No context-map row carries to New investor relations the financial statements and accounting records (Accounting & financial reporting; inside the domain, so no contract is needed), the corporate records (Governance; `mgmt:journey/capital-raise`, stage 4, uses Corporate records keeping), or the request of the transaction's lead (Strategy).
6. Whether what was released, to whom and when is kept on record, and where. The context map says "One investor record from first contact to reporting"; what the record holds is not stated.
7. Whether one approval of a release covers a set of answers or each answer needs its own (the graph says "each release").
8. Outside law that may bind what is given to a prospective investor or a counterparty (US federal securities law and the states involved, Delaware for the entity; then Canada) has no source in the RAG.
