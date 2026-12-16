---
id: mgmt:catalog/contract/credit-facility-management
status: accepted
steward: mgmt:role/treasurer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/credit-facility-management
graph_nodes: [mgmt:capability/credit-facility-management]
sources:
  - mgmt:catalog/capability/credit-facility-management
  - mgmt:catalog/specification/credit-facility-management
  - mgmt:catalog/contract/cash-flow-and-treasury-management
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 2)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 5)
---

# Credit facility management: capability contract

Promises Capital planning that the credit facilities in place, and the borrowing capacity available under each, are known in Durion's own terms as a funding source; that a facility counts as in place only when the Management Team has agreed the borrowing by consensus, the board has approved it and it is signed under the authority Governance records; and that a covenant report reaches a lender only after a role holder has approved it and it has passed the disclosure gate. It approves no borrowing itself.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The facility a lender has agreed, with its covenants | The lender's terms, translated at the edge into Durion's own (context map, section 3) | External party: banks and lenders | no | when a facility is recorded, renewed or closed |
| That the facility agreement is signed under authority | That the signer is on the list of who may bind the corporation (context map: "Signing authority and the bank mandate") | Governance | no (the fact is yes or no; the signer's name stays in Governance) | when a facility is recorded as in place |
| The Management Team's agreement to borrow | That the Management Team has agreed the borrowing by consensus (Finance & Investor Relations 2) | Consensus decisions & escalation (Team Management) | no | when a facility is recorded as in place |
| The board's approval to borrow | That the board approved it, brought back through Board reporting (Finance & Investor Relations 2) | Governance (Board reporting) | no | when a facility is recorded as in place |
| Legal support of the facility documents | That outside legal counsel has supported the documents (Finance & Investor Relations 2) | External party: outside legal counsel, engaged through Corporate purchasing and instructed by Capital planning for a facility with no investor audience (point 5) | no | when a facility is arranged |
| The financial figures for covenant reporting | Figures from the books (graph, role edge of the Financial controller). *Proposed:* Open: whether an open period's figures may be used | Accounting & financial reporting (same domain) | no | when a covenant report is drafted |
| The approval of a drafted covenant report | A role holder's decision | Treasurer (`mgmt:role/treasurer`). *Proposed:* Open: who may approve (entry, open question 6) | no | before a report is issued |
| That the report has passed the disclosure gate | *Proposed:* Open: how the gate works for a lender (entry, open question 3) | Governance and Compliance (context map, section 3). *Proposed:* No context-map row carries it | no | before a report is issued |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The credit facilities in place and the borrowing capacity available under each | A funding source, in Durion's own terms (`mgmt:journey/portfolio-capital-allocation`, stage 2) | Capital planning (held there; used with the cash forecast) | no |
| The covenant report | The report a facility requires, from the figures supplied | External party: banks and lenders (context map: "covenant reporting") | no |
| That a facility is renewed or closed | A change to a facility in place | Capital planning (held there) | no |

## Preconditions

1. For a facility to be recorded as in place: its agreement is signed by someone on Governance's list of who may bind the corporation (Management domain map, Decisions from review; specification, "A facility counts as in place only when signed under the authority Governance records").
2. For a covenant report: a facility is in place and the financial figures for it have been supplied (graph, Financial controller's role edge; specification, "A covenant report goes to the lender only after a role holder approves it").
3. For a report to be issued: a role holder has approved it and it has passed the disclosure gate in Governance and Compliance (specification, "An approved covenant report leaves the company through the disclosure gate").
4. For a facility to be recorded as in place: the Management Team has agreed the borrowing by consensus and the board has approved it through Board reporting (Finance & Investor Relations 2; specification, "Borrowing is agreed by the Management Team and approved by the board").

## Guarantees

1. The credit facilities in place and the borrowing capacity available under each are known and available to Capital planning as a funding source ("The facilities in place are known as a funding source").
2. Where no facility is in place, the borrowing capacity given is none; none is assumed ("No facility in place means no borrowing capacity").
3. A facility is recorded as in place only when its agreement is signed under the authority Governance records ("A facility counts as in place only when signed under the authority Governance records").
4. A facility and its covenants are held in Durion's own terms; the lender's terms are translated at the edge and never become Management Team terms ("The facilities in place are known as a funding source"; "An approved covenant report leaves the company through the disclosure gate").
5. *Proposed.* A drafted covenant report does not go to a lender until a role holder has approved it ("A covenant report goes to the lender only after a role holder approves it"; rests on the capability's candidate mode).
6. A covenant report that is issued has passed the disclosure gate in Governance and Compliance ("An approved covenant report leaves the company through the disclosure gate").
7. Nothing in this contract approves borrowing; a facility is recorded as in place only on the Management Team's consensus and the board's approval ("Borrowing is agreed by the Management Team and approved by the board"; "Borrowing the board has not approved is not recorded as in place").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A named facility is asked for and none is recorded | `mgmt.not-found.credit-facility-not-recorded` | Nothing is returned as a facility; the capacity given is none (guarantee 2) | Checks whether a facility was ever arranged |
| A facility is to be recorded as in place and its agreement is not signed under the authority Governance records | `mgmt.not-permitted.facility-signatory-not-authorized` | The facility is not recorded as in place (guarantee 3) | Has the agreement signed by someone on Governance's list |
| A facility is to be recorded as in place and the board has not decided the borrowing | `mgmt.not-ready.board-decision-not-given` | The facility is not recorded as in place (guarantee 7) | Waits for the board's decision through Board reporting |
| The board did not approve the borrowing | `mgmt.declined.board-approval-not-given` | The facility is not recorded as in place (guarantee 7) | *Proposed:* Open: what follows a refusal is not recorded |
| *Proposed.* A facility is to be put to the board and the Management Team has not agreed the borrowing by consensus | Code to be added (see the knock-on notes for this domain) | Nothing is put to the board and the facility is not recorded as in place | Takes it to the Management Team's consensus |
| A covenant report is to be drafted and the financial figures have not been supplied | `mgmt.not-ready.covenant-figures-missing` | No report is drafted | Obtains the figures from Accounting & financial reporting |
| *Proposed.* A covenant report is to be issued and no role holder has approved it | `mgmt.not-ready.covenant-report-not-approved` | The report does not go to the lender (guarantee 5) | Takes the draft to approval |
| A covenant report is to be issued and it has not passed the disclosure gate | `mgmt.not-ready.disclosure-gate-not-passed` | The report does not leave the company (guarantee 6) | Takes it through the disclosure gate |
| *Proposed.* How the disclosure gate works for a covenant report is needed and not recorded | `mgmt.undecided.disclosure-gate-for-lender-reporting` | The report does not leave the company | Stops and raises the open question (entry, open question 3) |
| *Proposed.* A covenant is at risk or is not met | `mgmt.undecided.covenant-at-risk-or-not-met` | The figures stand as supplied; nothing else follows, because no rule says what does | Stops and raises the open question (entry, open question 4) |
| *Proposed.* The figures for a covenant report are for a period that is not closed | `mgmt.undecided.open-period-covenant-figures` | Open | Stops and raises the open question (entry, open question 5) |
| *Proposed.* How the borrowing capacity enters the forecast of available cash and funding sources is needed and not defined | `mgmt.undecided.cash-forecast-content-not-defined` | Nothing is assumed | Stops and raises the open question (entry, open question 2) |

## Rules enforced

- Management context map, section 3, external parties (anti-corruption layer; disclosure gate; no catalog entry): guarantees 4 and 6, precondition 3.
- Management domain map, Decisions from review, "Who keeps the corporation's own records and the list of who may bind it" (no catalog entry): precondition 1 and guarantee 3.
- The capability's candidate mode (graph: "AI can draft covenant reports for approval"): guarantee 5. A candidate, not a rule.

## Related capabilities

Edges to other capabilities of the journey *Allocating capital and funding envelopes across the product portfolio*.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Cash flow and treasury management (`mgmt:capability/cash-flow-and-treasury-management`) | requires | Credit facility management | The forecast tracks facility headroom (Finance & Investor Relations 4). Replaces the earlier `parallel_with`; now in the graph |
| Credit facility management | precedes | Capital allocation (`mgmt:capability/capital-allocation`) | Order only: stage 2 comes before stage 4 in the journey map. Capital allocation's precondition 3 names the forecast, not the facilities |
| Credit facility management | requires | Board reporting (`mgmt:capability/board-reporting`) | Precondition 4 (Finance & Investor Relations 2). Now in the graph |
| Credit facility management | requires | Consensus decision-making (`mgmt:capability/consensus-decision-making`) | Precondition 4 (Finance & Investor Relations 2). Now in the graph |

## Links

- Capability entry: [`../capabilities/credit-facility-management.md`](../capabilities/credit-facility-management.md)
- Specification: [`../specifications/credit-facility-management.feature`](../specifications/credit-facility-management.feature)
- Rules: none in the catalog; the map statements and the decision above.
- Decisions: Management domain map, Decisions from review, "Who keeps the corporation's own records and the list of who may bind it".
- Cross-domain contracts it relies on: none written. The link Governance to Capital planning ("Signing authority and the bank mandate") has no contract; it is Governance's to write. The interface with banks and lenders is an external one, not a link between domains.

## Open questions

1. Who may approve borrowing is settled (Finance & Investor Relations 2). The row Capital planning – Governance carries the borrowing terms for board approval after consensus; what follows a refusal is not recorded.
2. How the disclosure gate applies to a covenant report, and by what link the report reaches it (entry, open question 3). Precondition 3 states the map's rule; nothing says how it is met.
3. What follows a covenant at risk or not met, and whether it is financial exposure for Enterprise risk (entry, open question 4).
4. The figures from Accounting & financial reporting and the output to the forecast stay inside Finance & Investor Relations, which may share a model; no cross-domain contract is needed for them.
5. Outside legal counsel supports the facility documents (Finance & Investor Relations 2); counsel is engaged through Corporate purchasing and instructed by Capital planning for a facility with no investor audience, and Legal advises and does not instruct (point 5; entry, open question 7).
