---
id: mgmt:catalog/contract/corporate-restructuring-and-transactions
status: draft
steward: TBD
version: 0.1.0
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
---

# Corporate restructuring and transactions: capability contract

Promises the Management Team that a company-level restructuring, merger, acquisition or exit is planned and led in Strategy, ends recorded as completed or as abandoned with reasons, and is never handled as the sale of a product. Promises Human Resources that the restructuring ends nobody's employment and that the signal of it names no person. It states no law: the RAG holds no source on the approval of a company-level transaction.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The ground for the move | A need to restructure; or an approach or opportunity for a merger, acquisition or exit | Strategy; external party (Open: no context-map row names a counterparty to a transaction) | no | always (one of them) |
| Decision rights and approvals | What authority Governance grants (context-map row). Open: their content | Governance | no | always |
| The capital position and funding for a transaction | A view of capital. Open: no context-map row carries it | Capital planning | no | Open |
| The decision on the restructuring or transaction | A decision. Open: by whom, and whether the board approves or shareholders vote (entry, open question 1) | Open | no | always, before anything is recorded as decided |
| The signed transaction documents | That the corporation is bound. Open: who may sign (entry, open question 2) | Governance | no | before completion of a transaction |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The plan of the restructuring or transaction | Analysis and documents; a draft, never a decision | Open: whoever decides; Governance, for submission to the board | no |
| The decision on the restructuring or transaction | Which restructuring or transaction, as decided | Strategy (its record); Governance (corporate records) | no |
| The signal of the change that causes departures | Which restructuring or transaction; no named person | Employment & separation. Open: no context-map row | no |
| That the restructuring or transaction is completed, or abandoned with the reasons | A fact about the move | Strategy; Governance (corporate records); Product portfolio management (product-level consequences). Open: whether investors are told through Existing investor relations, and by what message | no |

## Preconditions

1. A ground for the move exists: a need to restructure, or an approach or opportunity for a merger, acquisition or exit (entry, Starts when; rests on a candidate journey).
2. The move concerns the company as a whole, not one product ("A company-level move is handled in Strategy").
3. For the decision to be recorded: it has been taken by whoever holds the authority. Open: who (entry, open question 1).
4. For the signal to be given or completion recorded: the decision is recorded.
5. For the completion of a transaction to be recorded: the documents are signed by someone who may bind the company (Management domain map, Governance row). Open: who.

## Guarantees

1. A company-level restructuring, merger, acquisition or exit is planned and led in Strategy ("A company-level move is handled in Strategy").
2. A move that concerns one product only is not planned here; it goes to Product portfolio management ("A move of one product only is not handled as a company-level transaction").
3. A plan, an analysis or a draft document is never shown as the decision (rests on the capability's candidate mode; no scenario).
4. The restructuring or transaction itself ends nobody's employment; collective measures are planned in Employment & separation ("A restructuring ends nobody's employment by itself").
5. The signal to Employment & separation says which restructuring or transaction and names no person ("The signal of the restructuring names no person").
6. The move ends recorded as completed, or as abandoned with the reasons ("An abandoned transaction is recorded with its reasons"; rests on the outcome of a candidate journey).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A restructuring or transaction is asked about and Strategy's record holds none | `mgmt.not-found.corporate-transaction-not-found` | Nothing is returned | Checks whether a move was raised |
| The move concerns one product only | `mgmt.not-permitted.product-level-move-in-strategy` | Nothing is planned here (guarantee 2) | Takes it to Product portfolio management ([Product sale and spin-off](product-sale-and-spin-off.md)) |
| The signal or the completion is asked for and no decision is recorded | `mgmt.not-ready.corporate-transaction-not-decided` | Nothing is shown as decided (guarantee 3) | Takes the plan to the decision |
| A termination is asked of the restructuring itself | `mgmt.not-permitted.termination-outside-termination-decision` | Nobody's employment is ended (guarantee 4) | Takes each case to the termination decision in Employment & separation |
| The counterparty withdraws, or the move is given up | `mgmt.withdrawn.corporate-transaction-abandoned` | It is recorded as abandoned with the reasons (guarantee 6) | Nothing further here; whether a signal already given is withdrawn is Open |
| Whether the board must approve, or shareholders vote on, the move is asked; or who otherwise decides | `mgmt.undecided.corporate-transaction-approval` | Nothing is assumed | Stops and raises the open question (entry, open question 1) |
| Which decision rights Governance grants for the move is asked | `mgmt.undecided.strategy-decision-rights-not-defined` | Nothing is assumed | Stops and raises the open question |
| Nobody is named who may sign for the corporation | `mgmt.undecided.transaction-signatory-not-named` | Nothing is recorded as signed | Stops and raises the open question with Governance (entry, open question 2) |
| Diligence on a target, as acquirer, is asked for | `mgmt.undecided.acquirer-due-diligence` | Nothing is assumed; no capability covers it | Stops and raises the open question (entry, open question 5) |
| The signal to Employment & separation is to be given and no agreed message carries it | `mgmt.undecided.departure-signal-not-agreed` | The signal names no person (guarantee 5) | Stops and raises the open question (entry, open question 4) |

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
| Corporate restructuring and transactions | precedes | Internal corporate announcements (`mgmt:capability/internal-corporate-announcements`) | The change is signalled in stage 1 and communicated to the company in stage 4 |

No edge to Product sale and spin-off or Product succession and retirement inside this journey: the three are alternative sources of the same signal.

## Links

- Capability entry: [`../capabilities/corporate-restructuring-and-transactions.md`](../capabilities/corporate-restructuring-and-transactions.md)
- Specification: [`../specifications/corporate-restructuring-and-transactions.feature`](../specifications/corporate-restructuring-and-transactions.feature)
- Rules: [`../policies/product-level-and-company-level-moves.md`](../policies/product-level-and-company-level-moves.md), [`../invariants/only-management-ends-employment.md`](../invariants/only-management-ends-employment.md)
- Decisions: Management domain map, Decisions from review: "Who owns restructuring, mergers, acquisitions and exit?", "Who owns people strategy, workforce planning, collective redundancy and outplacement?", "Who keeps the corporation's own records and the list of who may bind it ...?"
- Cross-domain contracts it relies on: none. No context-map row carries the signal to Employment & separation, the capital position from Capital planning, the reporting and votes with Existing investor relations, or Business Support's legal support for a transaction, so none could be written. Governance and Product portfolio management are in the same domain and may share a model.

## Open questions

1. Who decides, and which moves need the board's approval or a shareholder vote (entry, open question 1): precondition 3 leaves it open.
2. Four hand-overs cross a domain boundary with no context-map row (Links). Reported, not invented.
3. A counterparty to a transaction (a buyer, a target, a merger partner) is an external party no context map names.
4. Guarantee 3 rests on the candidate mode only; guarantee 6 on the outcome of a candidate journey.
5. Whether a signal already given to Employment & separation is withdrawn when the move is abandoned.
