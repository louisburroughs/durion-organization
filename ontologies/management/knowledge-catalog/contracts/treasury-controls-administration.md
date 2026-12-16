---
id: mgmt:catalog/contract/treasury-controls-administration
status: accepted
steward: mgmt:role/financial-controller
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/treasury-controls-administration
graph_nodes: [mgmt:capability/treasury-controls-administration]
sources:
  - mgmt:catalog/capability/treasury-controls-administration
  - mgmt:catalog/specification/treasury-controls-administration
  - mgmt:catalog/policy/signing-authority-kept-in-governance
  - mgmt:catalog/contract/governance-to-capital-planning-signing-authority-and-the-bank-mandate
  - mgmt:catalog/contract/signing-authority-register
  - mgmt:catalog/contract/payment-run-planning
  - mgmt:catalog/contract/team-and-consolidated-bookkeeping
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 4)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 15)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 14)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-040)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (R-02)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-13, K-10)
---

# Treasury controls administration: capability contract

Promises the corporation that its bank accounts and payment-release controls are operated only under the signing authority and the bank mandate Governance records, that they are changed only by authorised people, that an approved payment run is released under the mandate by a role separate from the ones that schedule and pay it (Finance & Investor Relations 4), and that capital from a raise is received into an account operated under the mandate. It keeps no list of who may bind the company, schedules no payment run and executes no payment. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Signing authority and the bank mandate | Who may sign for or bind the company in bank accounts and payment release (cross-domain contract, Exposed) | Governance; held there | yes (it names people) | always |
| That the authority has changed | That an entry was added, changed or removed in Governance's list | Governance | yes | when the authority changes |
| The answer to a check | Whether a person may act for the company in a matter (yes / no) | Governance (signing authority register) | yes | before a change is made |
| The change to be made | Which treasury procedure, bank account or release control is to be opened, changed or closed. *Proposed:* Open: what the procedures and controls are (entry, open question 1) | Financial controller | no | when a change is made |
| The alignment with the fraud controls | What the fraud controls need of the payment-release controls (part of the Financial controller's accountability: entry, Roles) | Accounting & financial reporting (same domain); Financial controller | no | when a release control is changed |
| The capital to be received | That committed investors are to pay in capital. *Proposed:* Open: how it is made known (entry, open question 6) | New investor relations (same domain) | yes (the investor's identity; held in New investor relations) | in `mgmt:journey/capital-raise`, stage 7 |
| The bank's confirmation | That the bank has put a change into effect, or that funds have arrived | Banks & lenders (external party, through an anti-corruption layer) | *Proposed:* Open | when a change is made or capital is received |
| The approved payment run, for release | A run payment run planning has scheduled and a role holder approved within the cash plan (Finance & Investor Relations 4), a payroll's approved funding included (Human Resources 14) | Capital planning (payment run planning; same subdomain) | as the payments due | when a run is to be released |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* A prepared change, for an authorised person | A change to a procedure, account or control, prepared | Financial controller | no |
| The bank controls as changed | The accounts and release controls in force | Capital planning; Payables (same domain), which pays supplier payments and the payroll under them (Human Resources 14) | yes (who may operate an account) |
| The instruction to the bank | The change the bank is to make | Banks & lenders (external party). *Proposed:* Open: who tells the bank of a change of authority (entry, open question 3) | yes |
| The receipt of capital | That capital from a raise has been received into the corporation's bank account | Accounting & financial reporting (same domain), for recording; New investor relations, which hands the investor to Existing investor relations only after it (Finance & Investor Relations 15). *Proposed:* Open: Governance (entry, open question 6) | yes (the investor's identity) |
| The released payment run | That a run is released under the bank mandate (Finance & Investor Relations 4) | Payables (same domain), which pays from it; Capital planning | as the payments due |

## Preconditions

1. The signing authority and the bank mandate are in the list Governance keeps and have been made known to Capital planning (cross-domain contract; made true by `mgmt:capability/signing-authority-register`; "The bank controls are operated under the authority Governance records", Given).
2. For a change: the person who makes it is shown by the list as able to act for the company in that matter (same scenario).
3. For carrying a change of authority into the bank controls: the change is in Governance's list ("A change of authority that is not in Governance's list is not acted on").
4. For receipt of capital: investors have committed capital that is to be paid in ("Capital from a raise is received into a bank account operated under the bank mandate", Given). An investor is committed once the financing documents are signed (Finance & Investor Relations 15). *Proposed:* Open: how that is made known.
5. For releasing a payment run: payment run planning has scheduled it and a role holder has approved it within the cash plan, and the person releasing is shown by the bank mandate as able to release and did not schedule the run and does not pay from it; the release sits with the Financial controller (R-13, K-10) ("An approved payment run is released by a separate role under the bank mandate"; Finance & Investor Relations 4).

## Guarantees

1. A bank account or a payment-release control is opened, changed or closed only by a person the list Governance keeps shows may act for the company in that matter ("The bank controls are operated under the authority Governance records").
2. A change of authority in Governance's list is carried into the bank controls, and no list of who may bind the company is kept in Capital planning ("A change of authority in Governance is carried into the bank controls"; signing authority policy, point 2).
3. A change of authority that is not in Governance's list is not acted on ("A change of authority that is not in Governance's list is not acted on").
4. *Proposed.* Preparing a change, with or without AI, changes no bank account and no release control ("Help from AI changes no bank account and no release control"; rests on the capability's candidate mode).
5. Capital from a raise is received into a bank account of the corporation operated under the bank mandate, and the receipt is available to Accounting & financial reporting for recording ("Capital from a raise is received into a bank account operated under the bank mandate").
6. Nothing in this contract schedules or approves a payment run or executes a payment (entry, Where it sits).
7. An approved payment run is released only under the bank mandate, by a role holder who neither scheduled it nor pays from it ("An approved payment run is released by a separate role under the bank mandate"; "A run is not released by the role that scheduled or pays it"). A payroll's approved funding is released the same way, and Payables pays it (Human Resources 14).

## Error behaviour

Codes marked *new* are proposed in this run's notes and are not in `errors.md` yet. No scenario covers the `undecided` and `provider-unavailable` ones.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A bank control is to be operated and nothing records who may act for the company in that matter | `mgmt.undecided.signing-authority-not-defined` | No bank control is operated on an assumed authority (guarantee 1) | Stops and raises the open question with Governance |
| The person who would make the change is not on the list for that matter | `mgmt.not-permitted.signatory-not-on-signing-list` | Nothing is changed | Has a person the list shows make the change |
| The bank controls are to follow a change of authority that is not yet in Governance's list | `mgmt.not-ready.signing-authority-change-not-approved` | The controls stay as the recorded authority has them (guarantee 3). *Proposed:* Open: whether that holds for a removal | Waits for the change to be in the list |
| *Proposed.* A change is asked for to a bank account or control that does not exist | `mgmt.not-found.bank-account-or-control-not-found` (*new*) | Nothing is changed | Checks which account or control is meant |
| *Proposed.* What a treasury procedure or a release control requires must be known and is not recorded | `mgmt.undecided.treasury-procedures-not-defined` (*new*) | Nothing is assumed about the number of authorizations or any amount | Stops and raises the open question (entry, open question 1) |
| A run is to be released and it has not been approved within the cash plan | `mgmt.not-ready.payment-run-not-approved` | Nothing is released (guarantee 7) | Takes the run to payment run planning |
| The person releasing scheduled the run or pays from it | `mgmt.not-permitted.release-by-scheduler-or-payer` | Nothing is released (guarantee 7) | Has a role holder who did neither release it |
| *Proposed.* Whether the bank mandate needs two authorizations for a release must be known and the mandate in Governance's list does not say | `mgmt.undecided.signing-authority-not-defined` | No cash is moved on an assumed mandate | Stops and raises the question with Governance, which keeps the mandate the board approves (Strategy & Governance 1) |
| *Proposed.* The bank has not confirmed that a change is in effect | `mgmt.provider-unavailable.bank-change-not-confirmed` (*new*) | The change is not treated as in force. Open: what holds meanwhile | Asks the bank again; Open |
| *Proposed.* Capital expected does not arrive, arrives in part, or cannot be matched to an investor | `mgmt.undecided.capital-receipt-not-matched` | Nothing is given as received that the bank has not confirmed; an investor whose capital falls short stays with New investor relations (Finance & Investor Relations 15) | For a shortfall, New investor relations keeps the investor; for a receipt that cannot be matched, stops and raises the open question (entry, open question 6) |
| *Proposed.* The controls or their test results are asked for by Compliance | `mgmt.undecided.treasury-controls-link-not-recorded` (*new*) | Nothing crosses on an unrecorded link | Stops and raises the open question (entry, open question 5). A payroll release is no longer such a case (Human Resources 14) |

## Rules enforced

- `mgmt:catalog/policy/signing-authority-kept-in-governance`: preconditions 1 to 3, guarantees 1 to 3.
- The capability's candidate mode (graph): guarantee 4. A candidate, not a rule.
- Management context map, Capital planning to Payables, "Payments are made within the cash plan" (no catalog entry): bears on release (precondition 5, guarantee 7; Finance & Investor Relations 4; R-13, K-10).

## Related capabilities

Edges to other capabilities of the journey *Raising capital from new investors* (`mgmt:journey/capital-raise`).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Treasury controls administration | precedes | Team and consolidated bookkeeping (`mgmt:capability/team-and-consolidated-bookkeeping`) | Both are in stage 7, "Receipt and recording of the capital": the receipt comes before its recording. The bookkeeping contract's inputs do not name capital received, so no `requires` is reported |
| Treasury controls administration | precedes | Corporate records keeping (`mgmt:capability/corporate-records-keeping`) | Order only: stage 7 before stage 8 |
| Treasury controls administration | requires | Payment run planning (`mgmt:capability/payment-run-planning`) | This capability releases a run that payment run planning has scheduled (steward survey Finance & Investor Relations 4); not a stage of this journey |

Edges of the journey *Managing cash and releasing payment runs* (`mgmt:journey/cash-and-payment-run-cycle`): Treasury controls administration `requires` Payment run planning (`mgmt:capability/payment-run-planning`; precondition 5); Supplier payment (`mgmt:capability/supplier-payment`) `requires` Treasury controls administration (a payment is made from a released run).

The edge from Offering filings (`precedes`) is in that capability's contract. No edge is reported to Cash flow and treasury management (stage 1): no source says the receipt of the capital waits on the cash forecast.

## Links

- Capability entry: [`../capabilities/treasury-controls-administration.md`](../capabilities/treasury-controls-administration.md)
- Specification: [`../specifications/treasury-controls-administration.feature`](../specifications/treasury-controls-administration.feature)
- Rules: [`../policies/signing-authority-kept-in-governance.md`](../policies/signing-authority-kept-in-governance.md)
- Decisions: Management domain map, Decisions from review, "Who keeps the corporation's own records and the list of who may bind it (directors and officers, minutes and resolutions, registered agent and official mail, signatories and the bank mandate)?"
- Cross-domain contracts it relies on: [`governance-to-capital-planning-signing-authority-and-the-bank-mandate`](governance-to-capital-planning-signing-authority-and-the-bank-mandate.md) (owned by Governance).

## Open questions

1. What the procedures and release controls are (entry, open question 1). The contract names kinds of change only.
2. Settled: payment run planning schedules and approves, this contract releases, Payables pays, each by a separate role (Finance & Investor Relations 4). Whether the mandate needs two authorizations is Governance's to record, in the mandate the board approves (Strategy & Governance 1); until it is, the release stops on `mgmt.undecided.signing-authority-not-defined`. `mgmt.undecided.cash-movement-authority-not-defined` is retired (open register 2, Confirmation 16).
3. Who tells the bank, and what Governance is told back (entry, open question 3).
4. Payroll release is settled (Human Resources 14): it is released here like any approved run and Payables pays. The testing of the controls still has no context-map row (entry, open question 5).
5. Guarantee 5's "available for recording" has no agreed message: the bookkeeping contract does not take capital received as an input (entry, open question 6). Both ends are in one domain, so no cross-domain contract is needed, but the bookkeeping contract would need the input.
6. Precondition 4 has no source that says who makes it true.
