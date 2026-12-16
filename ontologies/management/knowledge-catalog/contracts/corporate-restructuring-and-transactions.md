---
id: mgmt:catalog/contract/corporate-restructuring-and-transactions
status: accepted
steward: mgmt:role/chief-executive-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/corporate-restructuring-and-transactions
graph_nodes: [mgmt:capability/corporate-restructuring-and-transactions]
sources:
  - mgmt:catalog/capability/corporate-restructuring-and-transactions
  - mgmt:catalog/specification/corporate-restructuring-and-transactions
  - mgmt:catalog/policy/product-level-and-company-level-moves
  - mgmt:catalog/invariant/only-management-ends-employment
  - mgmt:catalog/contract/collective-separation-measures
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 9)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-057)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-119)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (16)
---

# Corporate restructuring and transactions: capability contract

Promises the Management Team that a company-level restructuring, merger, acquisition or exit is planned and led in Strategy, ends recorded as completed or as abandoned with reasons, and is never handled as the sale of a product. Promises Human Resources that the restructuring ends nobody's employment and that the signal of it names no person. It states no law: the RAG holds no source on the approval of a company-level transaction.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The ground for the move | A need to restructure; or an approach or opportunity for a merger, acquisition or exit | Strategy; *Proposed:* external party (Open: no context-map row names a counterparty to a transaction) | no | always (one of them) |
| Decision rights and approvals | What authority Governance grants (context-map row): the Management Team plans and proposes by consensus, and a company-level transaction is in the board's reserved set (Strategy & Governance 1 and 9; open register mgmt-088) | Governance | no | always |
| *Proposed.* The capital position and funding for a transaction | A view of capital. Open: no context-map row carries it | Capital planning | no | Open |
| The decision on the restructuring or transaction | The board's resolution, on the Management Team's consensus proposal, and any required vote, certified (Strategy & Governance 1, 9) | Governance (Board reporting; Shareholder vote administration) | no | always, before anything is recorded as decided |
| Counterparty diligence | The findings of diligence on the counterparty | Due diligence support (`mgmt:capability/due-diligence-support`; Strategy & Governance 9) | *Proposed:* Open | for a merger, acquisition or exit |
| Outside counsel's advice and drafts | Whether a vote is needed; the drafted transaction contracts (Strategy & Governance 9) | Governance, from outside counsel (an external party through an anti-corruption layer). This covers company-level transactions and product sales only; a financing is not instructed by Governance but by the one named Finance & Investor Relations subdomain, and Business Support's Contract support does not draft financing documents (open register mgmt-057, bss-119). The board's resolution and certified vote for a financing stay in Governance | no | for a transaction |
| The signed transaction documents | That the corporation is bound. *Proposed:* Open: who may sign (entry, open question 2) | Governance | no | before completion of a transaction |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The plan of the restructuring or transaction | Analysis and documents; a draft, never a decision | The Management Team's consensus; Governance, for submission to the board (Strategy & Governance 1) | no |
| Prepared notices | Notices to employees, investors and others, prepared during negotiation and released only after signing (Strategy & Governance 9) | Corporate communications; Internal corporate announcements; Existing investor relations | no |
| The decision on the restructuring or transaction | Which restructuring or transaction, as decided | Strategy (its record); Governance (corporate records) | no |
| The signal of the change that causes departures | Which restructuring or transaction; no named person | Employment & separation. *Proposed:* Open: no context-map row | no |
| That the restructuring or transaction is completed, or abandoned with the reasons | A fact about the move | Strategy; Governance (corporate records); Product portfolio management (product-level consequences). *Proposed:* Open: whether investors are told through Existing investor relations, and by what message | no |

## Preconditions

1. A ground for the move exists: a need to restructure, or an approach or opportunity for a merger, acquisition or exit (entry, Starts when).
2. The move concerns the company as a whole, not one product ("A company-level move is handled in Strategy").
3. For the decision to be recorded: the board has resolved on the move and any required vote has been certified ("A company-level transaction goes to the board"; Strategy & Governance 1 and 9).
4. For the signal to be given or completion recorded: the decision is recorded.
5. For the completion of a transaction to be recorded: the documents are signed by someone who may bind the company (Management domain map, Governance row). *Proposed:* Open: who.
6. For notices to be sent: the transaction is signed ("Nothing is announced before signature"; Strategy & Governance 9).

## Guarantees

1. A company-level restructuring, merger, acquisition or exit is planned and led in Strategy ("A company-level move is handled in Strategy").
2. A move that concerns one product only is not planned here; it goes to Product portfolio management ("A move of one product only is not handled as a company-level transaction").
3. *Proposed.* A plan, an analysis or a draft document is never shown as the decision (rests on the capability's candidate mode; no scenario).
4. The restructuring or transaction itself ends nobody's employment; collective measures are planned in Employment & separation ("A restructuring ends nobody's employment by itself").
5. The signal to Employment & separation says which restructuring or transaction and names no person ("The signal of the restructuring names no person").
6. The move ends recorded as completed, or as abandoned with the reasons ("An abandoned transaction is recorded with its reasons"). A failed vote or signature ends it as abandoned, with the reasons in the corporate records, and prepared items are withdrawn ("A failed vote ends the transaction as abandoned"; Strategy & Governance 9).
7. Diligence on the counterparty is led from Strategy using Due diligence support ("Counterparty diligence is led from Strategy").
8. Nothing is announced before signature: notices are prepared during negotiation and sent after signing ("Nothing is announced before signature").

## Error behaviour

`mgmt.undecided.corporate-transaction-approval`, `mgmt.undecided.acquirer-due-diligence` and `mgmt.undecided.strategy-decision-rights-not-defined` are no longer used (Strategy & Governance 1 and 9; open register mgmt-088), and are retired under Confirmation 16 of the second open register (10 December 2026). `mgmt.not-ready.transaction-not-signed-before-announcement` is new with the decisions of 7 December 2026.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A restructuring or transaction is asked about and Strategy's record holds none | `mgmt.not-found.corporate-transaction-not-found` | Nothing is returned | Checks whether a move was raised |
| The move concerns one product only | `mgmt.not-permitted.product-level-move-in-strategy` | Nothing is planned here (guarantee 2) | Takes it to Product portfolio management ([Product sale and spin-off](product-sale-and-spin-off.md)) |
| The signal or the completion is asked for and no decision is recorded | `mgmt.not-ready.corporate-transaction-not-decided` | Nothing is shown as decided (precondition 4) | Takes the plan to the decision |
| A termination is asked of the restructuring itself | `mgmt.not-permitted.termination-outside-termination-decision` | Nobody's employment is ended (guarantee 4) | Takes each case to the termination decision in Employment & separation |
| The counterparty withdraws, or the move is given up | `mgmt.withdrawn.corporate-transaction-abandoned` | It is recorded as abandoned with the reasons (guarantee 6) | Nothing further here; *Proposed:* whether a signal already given is withdrawn is Open |
| The decision is to be recorded and the board has not resolved on the move | `mgmt.not-ready.board-decision-not-given` | Nothing is recorded as decided (precondition 3) | Puts the move to the board through Board reporting |
| The decision is to be recorded and a required vote has not been certified | `mgmt.not-ready.vote-outcome-not-certified` | Nothing is recorded as decided (precondition 3) | Waits for the certified outcome |
| A notice is to be sent before the transaction is signed | `mgmt.not-ready.transaction-not-signed-before-announcement` | Nothing is sent (guarantee 8) | Holds the prepared notice until signature |
| *Proposed.* Nobody is named who may sign for the corporation | `mgmt.undecided.transaction-signatory-not-named` | Nothing is recorded as signed | Stops and raises the open question with Governance (entry, open question 2) |
| *Proposed.* The signal to Employment & separation is to be given and no agreed message carries it | `mgmt.undecided.departure-signal-not-agreed` | The signal names no person (guarantee 5) | Stops and raises the open question (entry, open question 4) |

## Rules enforced

- `mgmt:catalog/policy/product-level-and-company-level-moves`: precondition 2, guarantees 1, 2 and 4, and precondition 5 (who binds the corporation).
- `mgmt:catalog/invariant/only-management-ends-employment`: guarantee 4.
- Management context map, Governance to Strategy ("Strategy is set within the authority governance grants"; no catalog rule): the input "Decision rights and approvals".
- Management context map, section 2 (Strategy & Governance to Human Resources: never named people; no catalog rule): guarantee 5.
- No external constraint is enforced: no law on company-level transactions is in the RAG.

## Related capabilities

Edges inside `mgmt:journey/collective-separation`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Corporate restructuring and transactions | triggers | Collective separation measures (`mgmt:capability/collective-separation-measures`) | A company restructuring that means many people leave is one of the causes the measure is planned from (journey trigger and `hands_from`; that contract's precondition 1; graph edge to Employment & separation). Not `requires`: another cause can stand in its place |
| Internal corporate announcements (`mgmt:capability/internal-corporate-announcements`) | requires | Corporate restructuring and transactions | The change is signalled in stage 1 and communicated to the company in stage 4; nothing is announced before signature (Strategy & Governance 9; the graph's edge). Retyped from "precedes" (contract-tables review, 13 December 2026) |

Edges in `mgmt:journey/company-restructuring-or-transaction` (Strategy & Governance 9; the graph's edges):

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Corporate restructuring and transactions | requires | Due diligence support (`mgmt:capability/due-diligence-support`) | Counterparty diligence is led from Strategy with Due diligence support (Strategy & Governance 9) |
| Corporate restructuring and transactions | requires | Board reporting (`mgmt:capability/board-reporting`) | A company-level transaction is signed only on the board's resolution (Strategy & Governance 9) |

Above-limit contract signature `requires` Board reporting as well; that row is in the signature's contract.

No edge to Product sale and spin-off or Product succession and retirement inside this journey: the three are alternative sources of the same signal.

## Links

- Capability entry: [`../capabilities/corporate-restructuring-and-transactions.md`](../capabilities/corporate-restructuring-and-transactions.md)
- Specification: [`../specifications/corporate-restructuring-and-transactions.feature`](../specifications/corporate-restructuring-and-transactions.feature)
- Rules: [`../policies/product-level-and-company-level-moves.md`](../policies/product-level-and-company-level-moves.md), [`../invariants/only-management-ends-employment.md`](../invariants/only-management-ends-employment.md)
- Decisions: Management domain map, Decisions from review: "Who owns restructuring, mergers, acquisitions and exit?", "Who owns people strategy, workforce planning, collective redundancy and outplacement?", "Who keeps the corporation's own records and the list of who may bind it ...?"
- Cross-domain contracts it relies on: none. No context-map row carries the signal to Employment & separation, the capital position from Capital planning, the reporting and votes with Existing investor relations, or Business Support's legal support for a transaction, so none could be written. Governance and Product portfolio management are in the same domain and may share a model.

## Open questions

1. Settled on 7 December 2026 (Strategy & Governance 1 and 9): the board decides every company-level transaction. Which moves also need a shareholder vote is for outside counsel's advice; Delaware (US) law and the corporate documents are not in the RAG.
2. Four hand-overs cross a domain boundary with no context-map row (Links). Reported, not invented.
3. A counterparty to a transaction (a buyer, a target, a merger partner) is an external party no context map names.
4. Guarantee 3 rests on the candidate mode only.
5. Whether a signal already given to Employment & separation is withdrawn when the move is abandoned. Prepared items are withdrawn (Strategy & Governance 9); whether the signal counts as one is not recorded.
