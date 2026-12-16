---
id: mgmt:catalog/contract/company-card-administration
status: accepted
steward: mgmt:role/payables-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/company-card-administration
graph_nodes: [mgmt:capability/company-card-administration]
sources:
  - mgmt:catalog/capability/company-card-administration
  - mgmt:catalog/specification/company-card-administration
  - mgmt:catalog/policy/spend-reported-back-to-each-team
  - mgmt:catalog/policy/books-kept-per-team-and-consolidated
  - mgmt:catalog/policy/signing-authority-kept-in-governance
  - mgmt:catalog/contract/team-and-consolidated-bookkeeping
  - mgmt:catalog/contract/team-spend-reporting
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 8)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 9)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 12)
---

# Company card administration: capability contract

Promises the corporation that a company card is issued only after a role holder's approval and that a leaver's card is withdrawn, and promises each team that spend on a card is settled, reconciled and recorded in the books of the team it belongs to. It approves no team's spending and changes no team's budget. Written for `bss:journey/operating-budget-cycle`, stage 3. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| *Proposed.* The wish for a card | That a card is asked for an employee, and the team its spend belongs to. An input fact. Open: who asks, and whether the team confirms (entry, open question 2) | Open | yes (the employee's identity; held in Payables) | for an issue |
| *Proposed.* Card limits and who may hold a card | Open: not recorded (entry, open question 1) | Open | no | for an issue |
| The approval or the decline of an issue or a withdrawal | The role holder's decision | Payables specialist | yes (it is about an employee) | always, before a card is issued or withdrawn |
| The leaver signal | That a card holder is leaving (graph: "signal of a leaver whose card must be withdrawn"). *Proposed:* Open: no context-map row carries it (entry, open question 3) | Employment & separation (Human Resources); held there | yes | for a leaver's withdrawal |
| The bank controls the card programme runs under | The controls in force (graph, the Treasurer's contribution) | Capital planning (same domain) | yes (who may operate an account) | always |
| Spend made on a card | What was spent on a card, and the card issuer's statement of it | The card issuer (external party, through an anti-corruption layer; context map: Banks & lenders and Payables, "Payments") | yes | for settlement and reconciliation |
| The team's accounts in the books | That the team has its own accounts | Accounting & financial reporting (same domain) | no | for settlement and reconciliation |
| The cards that pay a retired product's vendors | At a product's end: the cards to withdraw, with the vendors each pays (Finance & Investor Relations 8) | Product retirement execution, Product succession & continuity (Product Team), on the context-map row Product Teams – Payables ("Final invoices of ended vendors, and the cards that pay them") | yes (the card holder) | at a product's end |
| A fraud control's hold, and its release | That spend on a card, or a card, is held by a financial fraud control, and its release by a role other than the requester (Finance & Investor Relations 9) | Accounting & financial reporting (financial fraud controls; same domain) | yes (the card holder) | when a control holds |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A proposed issue or withdrawal, for approval | The card to be issued or withdrawn | Payables specialist | yes |
| The card issued | That an employee holds a company card | The card issuer (external party); the employee; Payables | yes |
| The card withdrawn | That the card can no longer be used | The card issuer (external party); Payables. *Proposed:* Open: whether Employment & separation is told | yes |
| Card spend, for recording by team | Settled and reconciled spend, and the team it belongs to (graph: "destination of card spend for recording by team") | Accounting & financial reporting (same domain) | *Proposed:* Open: whether it names the card holder; flagged yes until decided |
| *Proposed.* Spend held unreconciled | Spend that cannot be matched to a team or to evidence. *Proposed:* shape only (entry, open question 5) | Payables specialist | yes |

## Preconditions

1. For an issue: a card has been asked for an employee ("A company card is issued once a role holder has approved it", first Given).
2. For an issue or a withdrawal: the role holder has approved it (same scenario, second Given; "No card is issued without a role holder's approval").
3. For a leaver's withdrawal: Employment & separation has given the leaver signal ("A leaver's card is withdrawn", second Given). *Proposed:* Open: no row carries it.
4. For settlement and reconciliation: spend has been made on a card for a team that has its accounts in the books ("Spend on a card is settled, reconciled and recorded in the books of the team it belongs to", Given; made true for the accounts by `mgmt:capability/team-and-consolidated-bookkeeping`).
5. The card programme runs under the bank controls Capital planning operates (graph edge; `mgmt:capability/treasury-controls-administration`).
6. For a withdrawal at a product's end: product retirement execution has handed over the cards that pay the vendors it ends (Finance & Investor Relations 8).

## Guarantees

1. A company card is issued to an employee once a role holder has approved the issue ("A company card is issued once a role holder has approved it").
2. *Proposed.* No card is issued without a role holder's approval; a proposed issue issues nothing by itself ("No card is issued without a role holder's approval"; rests on the capability's candidate mode).
3. A leaver's card is withdrawn and can no longer be used ("A leaver's card is withdrawn").
4. Spend on a card is settled, reconciled and passed on for recording, and is in the books of the team it belongs to ("Spend on a card is settled, reconciled and recorded in the books of the team it belongs to").
5. Nothing here approves or refuses what a team spends from its budget, or changes the budget (books policy, point 5; no scenario).
6. Each card records the vendors it pays, so that the cards paying a retired product's vendors can be found and withdrawn ("Each card records the vendors it pays"; Finance & Investor Relations 8).
7. Card spend a financial fraud control holds is neither settled nor recorded as cleared until a role other than the requester releases it; a hold never rejects the spend (Finance & Investor Relations 9).

## Error behaviour

No scenario covers the `undecided` and `provider-unavailable` ones.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A card is to be issued and the issue is not approved | `mgmt.not-ready.card-issue-not-approved` | No card is issued (guarantee 2) | Takes the proposed issue to approval |
| The role holder declines an issue | `mgmt.declined.card-issue-not-approved` | No card is issued | *Proposed:* Open: whether the request may be made again |
| *Proposed.* It must be known who may hold a card, with what limit, or whether the team confirms | `mgmt.undecided.card-eligibility-and-limits-not-defined` | Nothing is assumed; no limit is set by guess | Stops and raises the open question (entry, open questions 1 and 2) |
| *Proposed.* A card is asked for, withdrawn or reconciled and no such card exists | `mgmt.not-found.company-card-not-found` | Nothing is changed | Checks which card is meant |
| A leaver's card is to be withdrawn and no leaver signal has been given | `mgmt.not-ready.no-leaver-signal` | The card stays as it is until a role holder withdraws it on another ground | Waits for the signal, or withdraws on the role holder's approval |
| *Proposed.* When the leaver signal is given, or what it carries, must be known | `mgmt.undecided.leaver-signal-not-defined` | Nothing is assumed | Stops and raises the open question (entry, open question 3) |
| *Proposed.* It must be settled whether a leaver's withdrawal waits for approval | `mgmt.undecided.card-withdrawal-approval-for-a-leaver` | Open | Stops and raises the open question (entry, open question 4) |
| *Proposed.* The card issuer has not confirmed an issue or a withdrawal | `mgmt.provider-unavailable.card-issuer-not-confirmed` | The card is not treated as issued or as withdrawn | Asks the issuer again; Open: what holds meanwhile for a leaver |
| *Proposed.* Spend cannot be matched to a team or to evidence, or the card is lost, stolen or misused | `mgmt.undecided.card-spend-not-reconciled` | The spend is not recorded to a guessed team (guarantee 4) | Stops and raises the open question (entry, open questions 5 and 6) |
| *Proposed.* Card spend is to be settled while a fraud control holds it | Code to be added (see the knock-on notes for this domain) | The spend stays held; it is not rejected (guarantee 7) | Waits for a role other than the requester to release it |
| The team has no accounts in the books | `mgmt.not-ready.team-accounts-not-opened` | The spend is not recorded to a guessed team | Has the accounts opened, then starts again |
| *Proposed.* The card issuer is to be paid and how is not recorded | `mgmt.undecided.card-issuer-settlement-route` | No cash is moved on an assumed authority | Stops and raises the open question (entry, open question 7) |

## Rules enforced

- `mgmt:catalog/policy/spend-reported-back-to-each-team`: point 1 (company cards sit in Payables); guarantee 4 makes the later report possible.
- `mgmt:catalog/policy/books-kept-per-team-and-consolidated`: precondition 4, guarantees 4 and 5.
- `mgmt:catalog/policy/signing-authority-kept-in-governance`: precondition 5 (the bank controls are operated in Capital planning).
- Precondition 2 and guarantee 1 rest on the decided scenario "A company card is issued once a role holder has approved it"; guarantee 2 rests on a @proposed scenario and the candidate mode.

## Related capabilities

Edges to other capabilities of the journey *Setting and managing the team's operating budget* (`bss:journey/operating-budget-cycle`).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Company card administration | triggers | Team and consolidated bookkeeping (`mgmt:capability/team-and-consolidated-bookkeeping`) | Settled and reconciled card spend is passed on for recording by team (graph edge; context map: "Every payment is recorded"); stage 3 to stage 4 |
| Company card administration | requires | Financial fraud controls (`mgmt:capability/financial-fraud-controls`) | A held payment or claim is released by a role other than the requester (steward survey Finance & Investor Relations 9) |
| Company card administration | requires | Product retirement execution (`pt:capability/product-retirement-execution`) | At a product's end, product retirement execution hands the paying cards to this capability (steward survey Finance & Investor Relations 8); not a stage of this journey |
| Team spend reporting (`mgmt:capability/team-spend-reporting`) | requires | Company card administration | Its precondition 2 (the spend that belongs to the team is recorded in its books) names this capability's description as what produces the card spend; stage 4 |

The edges with Team purchase payment and Employee expense reimbursement (`parallel_with`) are in those capabilities' contracts. No edge is reported to Operating budget management (`bss:capability/operating-budget-management`, stage 3): the Business Support Team confirms its own card spend against its budget (Team Management 12), but which capability passes the confirmation to Payables is for `bss-team-management` to name, and whether a team confirms a card itself is open.

## Links

- Capability entry: [`../capabilities/company-card-administration.md`](../capabilities/company-card-administration.md)
- Specification: [`../specifications/company-card-administration.feature`](../specifications/company-card-administration.feature)
- Rules: [`../policies/spend-reported-back-to-each-team.md`](../policies/spend-reported-back-to-each-team.md), [`../policies/books-kept-per-team-and-consolidated.md`](../policies/books-kept-per-team-and-consolidated.md), [`../policies/signing-authority-kept-in-governance.md`](../policies/signing-authority-kept-in-governance.md)
- Decisions: Management domain map, Decisions from review, "Who owns employee expenses, company cards and financial fraud?"
- Cross-domain contracts it relies on: none. The leaver signal from Employment & separation has no context-map row. The spend reported back to a team is carried by [`payables-to-team-budget-pl-spend-against-budget`](payables-to-team-budget-pl-spend-against-budget.md) (Product Teams) through Team spend reporting.

## Open questions

1. Who may hold a card, with what limit and on whose request (entry, open questions 1 and 2). The first two input rows are Open.
2. Precondition 3 has no row that carries the leaver signal to Payables (entry, open question 3).
3. Whether a leaver's withdrawal waits for approval (entry, open question 4). Guarantee 3 does not say when.
4. Reconciliation: what spend is matched against, and what follows when it cannot be (entry, open question 5). "Spend held unreconciled" is *Proposed* shape.
5. How the card issuer is paid (entry, open question 7).
6. Whether the record passed to the books names the card holder; the cell is flagged until decided.
