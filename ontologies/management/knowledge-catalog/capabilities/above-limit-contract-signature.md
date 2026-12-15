---
id: mgmt:catalog/capability/above-limit-contract-signature
status: accepted
steward: mgmt:role/chief-executive-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/above-limit-contract-signature]
sources:
  - ontologies/management/domain-models/domain-map.md (Governance; Decisions from review, "Who keeps the corporation's own records and the list of who may bind it ...?")
  - "ontologies/management/domain-models/context-map.md (section 3, Other Durion teams: Product Teams and Business Support Team rows for Governance)"
  - ontologies/management/domain-models/journey-map.md (mgmt:journey/product-sale-or-spin-off, stage 4; mgmt:journey/above-limit-contract-signature)
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys)
  - mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance
  - mgmt:catalog/contract/product-sale-and-spin-off
  - mgmt:rag/organizational-operating-model
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 5)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 9)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance other 16)
---

# Above-limit contract signature

Reviews and signs contracts that exceed a team's delegated signature limit.

## Where it sits

Governance subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The limit itself is set in the same subdomain (`mgmt:capability/delegated-limit-setting`), as is the list of who may sign for or bind the company (`mgmt:capability/signing-authority-register`). The contract stays the business of whoever prepared it: a Product Team's customer contract stays in Sales & customer contracts, and contracts are prepared, and passed on, in Business Support's Contract support.

## Roles

- Accountable: Chief executive officer (`mgmt:role/chief-executive-officer`).
- Contributing: Corporate secretary (`mgmt:role/corporate-secretary`; check of the signatory list and record of the signed contract); Chief technology officer (`mgmt:role/chief-technology-officer`; review of technical commitments in the contract).
- On the other side: Contract counsel and Delegated contract signatory (Business Support Team) prepare and route the contract.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI can review the contract against rules and flag issues; an authorized person must decide and sign each one.

## Starts when

A contract that exceeds a team's delegated signature limit, or a corporate contract with no team limit, is passed on for signature (context map: "Contracts above delegated limits, for signature"; Strategy & Governance 5). In `mgmt:journey/product-sale-or-spin-off`, stage 4: the transaction contracts of the sale or spin-off of a product have been drafted by outside counsel and negotiated (stage 3), and the board has resolved on it, with any required vote certified (Strategy & Governance 9).

## Ends when

The contract is signed for the corporation by an authorized signatory, or returned to the team with reasons (outcome of `mgmt:journey/above-limit-contract-signature`). In the sale journey, the signed transaction contracts are what the closing of the sale waits for ([Product sale and spin-off contract](../contracts/product-sale-and-spin-off.md), precondition 5).

## Exceptions

Settled by the sources:

- A contract within the team's delegated signature limit is not signed here: the team signs it under its delegation ([policy](../policies/contracts-above-delegated-limits-signed-in-governance.md), point 1).
- Nobody signs who is not on the list of who may sign for or bind the company (same policy, point 4).
- The AI review signs nothing and decides nothing: a person decides and signs each contract (graph, mode reason; candidate).
- A corporate contract the Management Team makes (a corporate purchase, a settlement) is signed here too, though it has no team limit to exceed (Strategy & Governance 5).
- A company-level transaction or a product sale or spin-off is signed only on the board's resolution and any required vote, certified (Strategy & Governance 9; the board's reserved set, Strategy & Governance 1). A failed vote or signature ends the transaction as abandoned, with reasons in the corporate records.
- Security, privacy and sanctions checks on a vendor are conditions of the vendor choice, made before the contract reaches signature; other risk findings are advice (Strategy & Governance other 16).

Not settled; each is an open question:

- The limits have draft values relative to each team's yearly budget (P-31, P-62); the upper dollar cap has no figure until the first operating budget is approved (P-02, P-03), so a contract cannot yet be tested against the cap.
- The signatory declines: the contract goes back with reasons; what the team may then do (change and bring it again, or drop it) is not recorded.
- Whether the review needs risk input above a further threshold (gap in `mgmt:journey/above-limit-contract-signature`, stage 4).
- The other party withdraws before signature.

## Rules it depends on

- [Contracts above a delegated signature limit are signed in Governance](../policies/contracts-above-delegated-limits-signed-in-governance.md) (Management Team, draft).
- [Product-level moves sit in Product portfolio management, company-level ones in Strategy](../policies/product-level-and-company-level-moves.md) (Management Team, draft), point 5: who binds the corporation.
- [Assigning intellectual property is reserved to the Management Team](../policies/ip-assignment-reserved-to-the-management-team.md) (Management Team, draft): in the sale journey the intellectual property passes on an approved assignment, not on the signature of the transaction contract alone.
- No external constraint is stated: the RAG holds no source on who may bind a Delaware (US) corporation, on board or shareholder approval of a sale, or on how a signature is validly given. See Open questions.

## Used by

- `mgmt:journey/product-sale-or-spin-off`, stage 4, "Board approval and signature".
- Also, in the graphs, not taken through phase 5: `mgmt:journey/above-limit-contract-signature` (stages 4 and 5), `mgmt:journey/company-restructuring-or-transaction` (7), `mgmt:journey/lawsuit-defence` (7), `mgmt:journey/corporate-purchase` (3), `mgmt:journey/shared-vendor-contracting` (4), `mgmt:journey/strategic-partnership-planning` (4), `mgmt:journey/ip-assignment-approval` (3); `bss:journey/contract-request-to-signature` (7), `bss:journey/contract-renewal-renegotiation-termination` (5), `bss:journey/contract-ending-on-product-retirement-or-sale` (5), `bss:journey/over-limit-purchase-advice` (3); `pt:journey/outside-service-contracting` (4), `pt:journey/lead-to-signed-contract` (5), `pt:journey/contract-amendment` (3), `pt:journey/above-limit-contract-signature` (3).

## Specification

[`../specifications/above-limit-contract-signature.feature`](../specifications/above-limit-contract-signature.feature)

## Contract

[`../contracts/above-limit-contract-signature.md`](../contracts/above-limit-contract-signature.md) (draft)

## Open questions

1. *Draft values set* (The Board, P-31, P-62): a purchase is measured by value (10% of the team's yearly budget) and term (12 months or less, standard terms); a customer contract by its total value over the committed term after discounts, and any non-standard term goes higher; a contract with no purchase comes to the Management Team for signature (C-01, C-02). Still open: the upper dollar cap's figure, set at the first operating budget (P-02, P-03).
2. Who signs which contract. The graph makes the Chief executive officer accountable and the journeys name "an authorized signatory"; the list of who may sign is kept in Governance and its content is not recorded. Whether the CEO signs every contract above a limit, or any listed signatory may, is a role question (Management domain map, open question 7).
3. Settled on 7 December 2026 (Strategy & Governance 9): the board's resolution, and any required vote, certified, come before signature. Which votes Delaware (US) law or the corporate documents require is still evidence to gather; outside counsel advises Governance on it.
4. What the review tests (the "rules" of the graph's mode reason are not recorded). Security, privacy and sanctions checks are conditions of the vendor choice, not of signature (Strategy & Governance other 16); whether any other risk or trade-compliance input is a condition of signature is not recorded.
5. Settled on 7 December 2026 (Strategy & Governance 5): above-limit signature also covers corporate contracts with no team limit.
6. Where a signed contract is registered. A Product Team's customer contracts have the team's own register; none is named for other contracts (journey gap), and the graph gives the Corporate secretary "record of the signed contract" without saying where.
7. Whether a contract may hold personal data (named signatories or contacts) and which subdomain then holds it.
8. Outside evidence is missing; see the notes of this run (`evidence_needed`). No law is stated here.
