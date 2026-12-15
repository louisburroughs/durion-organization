---
id: mgmt:catalog/capability/financing-counsel-instruction
status: accepted
steward: mgmt:role/treasurer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/financing-counsel-instruction]
sources:
  - ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Capital planning, New investor relations, Existing investor relations; open question 11)
  - ontologies/management/domain-models/context-map.md (section 3, External legal counsel; Procurement, Suppliers)
  - ontologies/management/domain-models/journey-map.md (mgmt:journey/capital-raise, stage 5; mgmt:journey/credit-facility-lifecycle, arrangement with the lender)
  - ontologies/management/knowledge-graph/graph.yaml (candidate capabilities)
  - mgmt:catalog/capability/outside-counsel-instruction
  - mgmt:catalog/capability/corporate-purchasing
  - mgmt:catalog/capability/term-sheet-negotiation
  - mgmt:catalog/capability/offering-filings
  - mgmt:catalog/capability/credit-facility-management
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 2)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 26)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 5)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-056)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-057)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-119)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-120)
  - ontologies/management/domain-models/reviews/open-register/CONFIRMATIONS.md (point 22)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-03, R-14, R-19)
---

# Financing counsel instruction

Instructs, and oversees the work of, the outside lawyers who prepare and advise on a financing: financing documents, term sheets, credit facility documents and offering filings.

## Where it sits

Capital planning subdomain, Finance & Investor Relations domain, Management Team (open register item mgmt-056, confirmed 9 December 2026). (A subdomain says where the responsibility lives; it does not act.) Which Finance & Investor Relations subdomain instructs a given engagement is decided by the matter and recorded on the engagement: New investor relations for a raise from new investors, Capital planning for a credit facility or other planned capital with no investor audience, Existing investor relations for matters with existing shareholders (open point 5, 9 December 2026). External legal counsel is an external party that connects to the instructing subdomain through an anti-corruption layer, two-way; the engagement itself stays on Procurement's Suppliers row. `mgmt:capability/outside-counsel-instruction` is not widened and stays for disputes and government inquiries (Risk & Compliance 14).

## Roles

Candidates; none is agreed. **The role that instructs financing counsel is answered by kind of financing** (The Board, R-14, third open register item mgmt3-091, 10 December 2026; recommended option):

- Accountable: Treasurer (`mgmt:role/treasurer`).
- The Investor relations officer (`mgmt:role/investor-relations-officer`) instructs for a raise from new investors and for matters with existing shareholders.
- The Treasurer (`mgmt:role/treasurer`) instructs for a credit facility or other planned capital.
- In the graph the Treasurer is accountable and the Investor relations officer contributes, instructing for raises from new investors and shareholder matters (R-14).
- The Corporate buyer handles the engagement as a purchase in Corporate purchasing; it is not a contributor to this capability in the graph.
- **Outside financing counsel** (The Board, R-19, item mgmt3-096; recommended option): a new candidate role, held by an outside firm engaged through Corporate purchasing (`mgmt:role/outside-financing-counsel`, contributing in the graph); it receives the instruction and acts for the corporation, and instructs nobody.
- The CEO signs financing documents, as the board authorises (The Board, R-03, item bss3-071). This is the financing documents, not the engagement with the firm (open question 2). The Board confirmed on 10 December 2026 (K-12) that R-03 and Finance & Investor Relations 2 read together: the CEO signs as the board authorises, as the signatory on Governance's list, with outside counsel's support.
- Legal advises on request through Business Support's Regulatory advisor (`bss:role/regulatory-advisor`) and does not instruct (open register items mgmt-057, bss-119 and bss-120).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: in-house. A person chooses, instructs and oversees financing counsel; AI helps compare firms, draft instructions and follow the work. Counsel's own work is outside.

## Starts when

A financing needs outside counsel: a raise has reached its term sheet (`mgmt:journey/capital-raise`, stage 5), a credit facility is to be arranged (`mgmt:journey/credit-facility-lifecycle`, "Arrangement with the lender"), or an offering filing is to be prepared.

## Ends when

Financing counsel is instructed for the matter, the instructing subdomain is named and recorded on the engagement, and the engagement has been handed to Corporate purchasing in Procurement as a purchase; oversight goes on while counsel acts.

## Exceptions

Settled by recorded decisions:

- Governance never instructs financing counsel. Governance's "advice and drafting for company-level transactions and product sales" excludes financings. The board's resolution and certified vote for a financing stay in Governance (open register item mgmt-057).
- Contract support does not draft financing documents; financing counsel drafts them (open register item bss-119). Legal's part is limited to explaining Durion-side constraints on request, through the existing row to Finance & Investor Relations (open register item bss-120).
- Financing counsel is engaged through Corporate purchasing; Procurement does not choose the legal strategy or see privileged content; the vendor checks apply in proportion and an urgent engagement is not gated (conflict 26).
- A financing that becomes a dispute is handed to Disputes & claims; one that becomes a regulator inquiry is led by Compliance, with the instructing subdomain supplying facts and records (conflict 26). Disputes & claims does not reinstruct financing counsel unless the dispute takes the matter over.

Not settled; each is an open question:

- Who signs the engagement with the firm, and against which delegated limit.
- What choosing a firm tests, including a conflict of interest on the firm's side.
- Who approves counsel's bill for payment, and how the reviewed bill reaches Payables.

## Rules it depends on

- [Buying for the corporation sits in Procurement and is paid through Payables](../policies/corporate-buying-sits-in-procurement.md) (Management Team, draft).
- No external constraint is linked. No rule on engaging lawyers or on securities or credit law is in the RAG, and none is stated here.

## Used by

- `mgmt:journey/capital-raise`, stages 5 and 6.
- `mgmt:journey/credit-facility-lifecycle`, stage 3, "Arrangement with the lender".

## Specification

[`../specifications/financing-counsel-instruction.feature`](../specifications/financing-counsel-instruction.feature)

## Contract

[`../contracts/financing-counsel-instruction.md`](../contracts/financing-counsel-instruction.md) (draft)

## Open questions

1. **Which role instructs: answered** (The Board, R-14, 10 December 2026): the Investor relations officer for raises from new investors and shareholder matters, the Treasurer for a credit facility or other planned capital. Still open: the graph's `owned_by` edge names the Treasurer for every kind.
2. Who signs the engagement and the delegated limit (shared with `mgmt:capability/corporate-purchasing`).
3. What choosing a firm tests.
4. Who approves counsel's bill and the route to Payables.
5. Whether the two-way link to External legal counsel from each instructing subdomain is carried in the contract of this capability or by the context map alone (the rows are the cartographer's).
6. Outside evidence is missing: no law on engaging counsel or on securities or credit documents is in the RAG.
