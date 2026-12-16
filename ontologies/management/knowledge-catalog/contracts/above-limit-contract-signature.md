---
id: mgmt:catalog/contract/above-limit-contract-signature
status: accepted
steward: mgmt:role/chief-executive-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/above-limit-contract-signature
graph_nodes: [mgmt:capability/above-limit-contract-signature]
sources:
  - mgmt:catalog/capability/above-limit-contract-signature
  - mgmt:catalog/specification/above-limit-contract-signature
  - mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance
  - mgmt:catalog/policy/product-level-and-company-level-moves
  - mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team
  - mgmt:catalog/contract/product-sale-and-spin-off
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 5)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 9)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance other 16)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (C-01, C-02, P-41)
---

# Above-limit contract signature: capability contract

Promises a team whose contract exceeds its delegated signature limit that the contract ends in one of two ways only: signed for the corporation by a person who may bind it, or returned with reasons. Promises the corporation that nothing binds it on a review alone. It states no law: the RAG holds no source on who may bind the corporation or on the approvals a sale needs. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The contract for signature | The contract as prepared and negotiated | Contract support (Business Support Team; context-map row "Contracts above delegated limits, for signature"); a Product Team (context-map row, "contracts above delegated limits ... in") | *Proposed:* Open: a contract may name people (entry, open question 7) | always |
| That the contract exceeds the team's delegated signature limit, or is a corporate contract with no team limit | A fact about the contract and the limit (Strategy & Governance 5) | The team that brings it, or Contract support; the Management Team for a corporate contract. The limit is set in Governance. The limits have draft values (P-31, P-62); the upper dollar cap's figure is open until the first operating budget (P-02, P-03) | no | always |
| The board's resolution, and any required vote, certified | That the board has resolved on the transaction and that a required vote has been certified by the Corporate secretary role (Strategy & Governance 9, 8) | Board reporting (Governance); Shareholder vote administration | no | for a company-level transaction or a product sale or spin-off |
| Who may sign for or bind the company | The list of signatories | Governance (`mgmt:capability/signing-authority-register`); held there | yes | always |
| *Proposed.* The review of technical commitments | Whether the technical commitments in the contract can be met | Chief technology officer (graph, contributing role) | no | when the contract carries technical commitments. Open: who says that it does |
| That the sale or spin-off is decided | A fact about the decision | Product portfolio management ([Product sale and spin-off](product-sale-and-spin-off.md)) | no | in `mgmt:journey/product-sale-or-spin-off` |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The review of the contract | The issues flagged; a draft, never a decision | Chief executive officer; the signatory | Open (as the contract) |
| The signed contract | That the corporation is bound, and by whose signature | The team that brought it; Contract support (Business Support Team); in the sale journey, Product portfolio management | yes: who signed |
| The return with reasons | That the contract is not signed, and why | The team that brought it; Contract support (Business Support Team) | no |
| *Proposed.* The record of the signature decision | Signed or returned, and when | Governance (Corporate secretary, `mgmt:role/corporate-secretary`). Open: where a signed contract is registered (entry, open question 6) | yes: who signed |

## Preconditions

1. The contract exceeds the delegated signature limit of the team that brings it, or is a corporate contract with no team limit, or is a customer contract with non-standard terms (P-62, C-01), or involves no purchase (C-02) (`mgmt:capability/delegated-limit-setting`; policy, points 1 to 3; "A corporate contract with no team limit is signed here"; Strategy & Governance 5). The limits have draft values only (P-31, P-03), not yet published.
2. The contract has been prepared and passed on for signature (context-map rows; "A contract above a team's delegated signature limit is signed for the corporation").
3. For signature: the person who signs is on the list of who may sign for or bind the company (`mgmt:capability/signing-authority-register`; "Nobody signs who is not on the list of who may sign for the company").
4. For signature: a person has decided to sign; a review is not a decision ("The review of a contract signs nothing").
5. For a company-level transaction or a product sale or spin-off: the board has resolved on it and any required vote has been certified ("A transaction is not signed without the board's resolution"; Strategy & Governance 9).

## Guarantees

1. A contract above a team's delegated signature limit that is passed on for signature ends signed for the corporation by an authorized signatory, or returned to the team with reasons ("A contract above a team's delegated signature limit is signed for the corporation"; "A contract that is not signed is returned to the team with reasons").
2. A contract is signed only by a person on the list of who may sign for or bind the company ("Nobody signs who is not on the list of who may sign for the company").
3. Nothing is signed, and the corporation is not bound, on the review alone ("The review of a contract signs nothing"; decided scenario).
4. A returned contract binds nobody and carries its reasons ("A contract that is not signed is returned to the team with reasons").
5. The signature of a sale's transaction contracts does not by itself pass the product's intellectual property; that still needs an approved assignment ("The transaction contracts of a product sale are signed by someone who may bind the company"; `mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team`).
6. The signature moves no ownership of the contract: what Durion owes a customer after signature stays with the Product Team (policy, point 5). No scenario.
7. A company-level transaction or a product sale or spin-off is not signed without the board's resolution and any required vote, certified; a failed vote or signature ends it as abandoned, with reasons in the corporate records ("A transaction is not signed without the board's resolution"; "A failed vote ends the transaction as abandoned").
8. A customer contract is not measured here by value: the delegated signature limit applies to purchases only (K-17). Signature routing checks that the team's own approval is on record, and a customer contract with terms outside the published standard terms comes to the Management Team whatever its value (P-62; The Board, C-01, 11 December 2026). Inside the team, a customer contract is approved by its terms, not its value (P-41). No scenario yet.
9. A partner or other contract that involves no purchase (for example an NDA, a research agreement or a settlement) comes to the Management Team for signature, because no recorded limit covers a contract with no value; this holds until a rule says otherwise (The Board, C-02, 11 December 2026). No delegated authority for named standard forms is recorded. No scenario yet.

## Error behaviour

Codes with the prefix `mgmt` are defined in the Management Team's [`errors.md`](errors.md); `bss.undecided.delegated-limit-values`, `mgmt.undecided.transaction-signatory-not-named`, `mgmt.not-ready.board-decision-not-given`, `mgmt.not-ready.vote-outcome-not-certified`, `mgmt.withdrawn.product-sale-abandoned` and `mgmt.withdrawn.corporate-transaction-abandoned` exist, the others are new with this contract. `mgmt.undecided.board-approval-before-signature` is no longer used (Strategy & Governance 9).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A contract cannot be tested against the delegated signature limit because the upper dollar cap has no figure | `bss.undecided.delegated-limit-values` | Nothing is assumed about the limit | Stops and raises the open question |
| The contract is within the team's delegated signature limit | `mgmt.declined.contract-within-delegated-limit` | Nothing is signed here | The team signs under its delegation |
| The contract has not been prepared and passed on for signature | `mgmt.not-ready.contract-not-passed-on-for-signature` | Nothing is reviewed or signed | Has the contract prepared and routed (Contract support) |
| A person who is not on the list of who may sign for or bind the company is to sign | `mgmt.not-permitted.signatory-not-on-signing-list` | The contract is not signed (guarantee 2) | Takes it to a listed signatory |
| The contract is asked for as signed, or is to be signed, with no person's decision (an AI agent, or the review alone) | `mgmt.not-permitted.signature-without-a-persons-decision` | The corporation is not bound (guarantee 3) | Takes the review to the signatory |
| The signatory decides not to sign | `mgmt.declined.contract-returned-with-reasons` | The contract is returned with reasons and binds nobody (guarantee 4) | *Proposed:* Open: what the team may then do (entry, Exceptions) |
| *Proposed.* A signature decision is asked about and none is recorded for the contract | `mgmt.not-found.signature-decision-not-found` | Nothing is returned | Checks whether the contract was passed on |
| *Proposed.* No rule says who on the list signs this kind of contract | `mgmt.undecided.above-limit-signatory-not-named` | Nothing is signed | Stops and raises the open question (entry, open question 2). For a sale's transaction contracts the existing `mgmt.undecided.transaction-signatory-not-named` names the same gap |
| *Proposed.* It must be known what the review tests, or whether risk or trade-compliance input other than the vendor-choice checks is a condition of signature | `mgmt.undecided.above-limit-review-criteria` | Nothing is assumed | Stops and raises the open question (entry, open question 4) |
| A transaction's contracts are to be signed and the board has not resolved on it | `mgmt.not-ready.board-decision-not-given` | Nothing is signed (precondition 5) | Waits for the board's resolution (Board reporting) |
| A transaction's contracts are to be signed and a required vote has not been certified | `mgmt.not-ready.vote-outcome-not-certified` | Nothing is signed (precondition 5) | Waits for the certified outcome |
| The vote fails or the signature does not take place on a product sale or spin-off | `mgmt.withdrawn.product-sale-abandoned` | The sale ends as abandoned, with reasons in the corporate records (guarantee 7) | The prepared items are withdrawn |
| The vote fails or the signature does not take place on a company-level transaction | `mgmt.withdrawn.corporate-transaction-abandoned` | The transaction ends as abandoned, with reasons in the corporate records (guarantee 7) | The prepared items are withdrawn |
| *Proposed.* The other party withdraws before signature | `mgmt.withdrawn.counterparty-withdrew-before-signature` | Nothing is signed. Open: what else follows | Open |

## Rules enforced

- `mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance`: preconditions 1 and 3; guarantees 1, 2 and 6; the errors for a contract within the limit and for a signatory not on the list.
- `mgmt:catalog/policy/product-level-and-company-level-moves`, point 5: precondition 3 in the sale journey.
- `mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team`: guarantee 5.
- Guarantee 3 rests on the decided scenario "The review of a contract signs nothing".
- No external constraint is enforced: no law on signing authority or on approval of a sale is in the RAG.

## Related capabilities

Edges inside `mgmt:journey/product-sale-or-spin-off`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Product sale and spin-off (`mgmt:capability/product-sale-and-spin-off`) | requires | Above-limit contract signature | The closing is recorded only when the transaction contracts are signed by someone who may bind the company (that contract's precondition 5) |
| Contract drafting (`bss:capability/contract-drafting`) | precedes | Above-limit contract signature | The transaction contracts are drafted in stage 3 and signed in stage 4. Not `requires`: in other journeys the contract reaches signature from a Product Team or by Business Support's signature routing |
| Above-limit contract signature | precedes | Product handover (`pt:capability/product-handover`) | Signature is stage 4 and the transfer of the product stage 5; no source makes the hand-over a precondition's product |
| Corporate communications (`mgmt:capability/corporate-communications`) | requires | Above-limit contract signature | Signature is stage 4 and the announcement stage 7. Nothing is announced before signature, so notices are sent only after signing (Strategy & Governance 9; the graph's edge). Retyped from "precedes" (contract-tables review, 13 December 2026) |
| Above-limit contract signature | requires | Board reporting (`mgmt:capability/board-reporting`) | Precondition 5: the board's resolution comes before a transaction is signed (Strategy & Governance 9) |

Outside this journey:

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Above-limit contract signature | precedes | Outside service contracting (`pt:capability/outside-service-contracting`) | The signature result (signed, or returned with reasons) goes to Outside service contracting (Product Team decisions-steward-survey, Finance 12; the Product Team graph's edge) |

## Links

- Capability entry: [`../capabilities/above-limit-contract-signature.md`](../capabilities/above-limit-contract-signature.md)
- Specification: [`../specifications/above-limit-contract-signature.feature`](../specifications/above-limit-contract-signature.feature)
- Rules: [`../policies/contracts-above-delegated-limits-signed-in-governance.md`](../policies/contracts-above-delegated-limits-signed-in-governance.md), [`../policies/product-level-and-company-level-moves.md`](../policies/product-level-and-company-level-moves.md), [`../policies/ip-assignment-reserved-to-the-management-team.md`](../policies/ip-assignment-reserved-to-the-management-team.md)
- Decisions: Management domain map, Decisions from review: "Who keeps the corporation's own records and the list of who may bind it ...?"; "Who owns what Durion owes a customer after a contract is signed ...?"; "Is there a separate delegated limit for service credits and refunds?"
- Cross-domain contracts it relies on: none exists. Two context-map rows carry contracts in for signature (Business Support Team, "Contracts above delegated limits, for signature"; Product Teams, the two-way Governance row); neither has a contract yet, and none was written here (open question 1).

## Open questions

1. The two context-map rows that bring a contract to Governance have no cross-domain contract. The row from Business Support exposes Contract support's prepared contract, so its contract falls to the side that owns what is exposed; the Product Team row mixes limits, contracts and escalated deadlocks in one row. Needs agreement from `bss-legal` and `pt-go-to-market`.
2. Settled on 7 December 2026 (Strategy & Governance 9): the board's resolution, and any required vote, certified, come before signature. Which votes Delaware (US) law or the corporate documents require is evidence still to gather.
3. Who signs which contract (entry, open question 2); the limits' values (entry, open question 1); what the review tests (entry, open question 4).
4. No context-map row carries the signed transaction contracts from Governance to Product portfolio management; both sit in Strategy & Governance, which shares one model, so none is needed between them. The signed contract's way back to a Product Team rides the two-way Governance row.
5. Guarantee 6 has no scenario.
