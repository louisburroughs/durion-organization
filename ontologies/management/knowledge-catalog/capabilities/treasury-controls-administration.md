---
id: mgmt:catalog/capability/treasury-controls-administration
status: accepted
steward: mgmt:role/financial-controller
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/treasury-controls-administration]
sources:
  - ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Capital planning; Governance; Decisions from review, "Who keeps the corporation's own records and the list of who may bind it", "Who owns employee expenses, company cards and financial fraud?")
  - ontologies/management/domain-models/context-map.md (section 1, Governance to Capital planning, Capital planning to Payables, Compliance to Accounting & financial reporting; section 3, Banks & lenders)
  - ontologies/management/domain-models/journey-map.md (Raising capital from new investors, stage 7)
  - ontologies/management/knowledge-catalog/glossary.md (Bank controls, Bank mandate, Signing authority, Payment run)
  - mgmt:catalog/policy/signing-authority-kept-in-governance
  - mgmt:catalog/contract/governance-to-capital-planning-signing-authority-and-the-bank-mandate
  - mgmt:catalog/contract/payment-run-planning
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 4)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 15)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 14)
---

# Treasury controls administration

Maintains the corporation's treasury procedures, bank accounts and payment-release controls, operating them under the list of signatories and the bank mandate kept in Governance. It releases each approved payment run under the bank mandate, by a role separate from the ones that schedule the run and pay from it (Finance & Investor Relations 4, 7 December 2026).

## Where it sits

Capital planning subdomain, Finance & Investor Relations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The list of who may sign for or bind the company, including the bank mandate, is kept in Governance ([Signing authority register](signing-authority-register.md)); here the bank controls are operated under that authority. Scheduling and approving a payment run is a capability of its own ([Payment run planning](payment-run-planning.md)); executing supplier payments sits in Payables and payroll payments in Payroll & benefits.

## Roles

- Accountable: Financial controller (`mgmt:role/financial-controller`), who also owns releasing a payment run (The Board, R-02, fifth open register, 11 December 2026, draft; mgmt5-059). Before that answer the graph named the Treasurer.
- Contributing: Treasurer (`mgmt:role/treasurer`), who schedules the runs (R-02); Payables specialist (operation of supplier payment release under the controls). The Financial controller's earlier contribution (alignment of payment-release controls with the fraud controls) is now part of its accountability.
- Release of an approved payment run: Financial controller, provided the holder has no payables or scheduling duty (The Board, R-13, confirmed as K-10 on 10 December 2026, replacing Finance & Investor Relations 4 and 9 on the release; open question 2).
- In `mgmt:journey/capital-raise`, stage 7 names the Treasurer and the Financial controller.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: bank accounts and release controls must be changed by authorised people so that control stays separate; AI helps with procedures and checks.

## Starts when

Not recorded as a single trigger: the capability is standing work. From the sources it is called on when the signing authority or the bank mandate changes in Governance (cross-domain contract, "That the authority has changed"), and when a bank account or a release control is to be opened, changed or closed.

In `mgmt:journey/capital-raise`, stage 7 ("Receipt and recording of the capital"), it is used when capital from new investors is to be received into the corporation's bank accounts.

## Ends when

For a change: the bank account or release control is as an authorised person changed it, under the authority Governance records. In the journey: the capital has been received into a bank account operated under the bank mandate, and can be recorded in the books (same stage, [Team and consolidated bookkeeping](team-and-consolidated-bookkeeping.md)).

## Exceptions

Settled by a map, a decision or a catalog entry:

- Capital planning keeps no list of its own of who may bind the company and does not change the authority ([signing authority policy](../policies/signing-authority-kept-in-governance.md), points 1 and 2).
- A change of authority that is not yet in Governance's list is not acted on (cross-domain contract, error behaviour).
- AI help with procedures and checks changes no bank account and no release control (candidate mode).

Not settled; each is an open question:

- Whether the bank mandate needs two authorizations for a release (Governance holds the mandate). The release itself sits here, by a separate role (Finance & Investor Relations 4).
- A removal of authority that should take effect at the bank before the change is approved.
- The bank does not put a change into effect.
- Capital expected from an investor does not arrive, arrives in part, or cannot be matched to an investor.
- A control fails or is found to have been bypassed.

## Rules it depends on

- [The list of who may bind the company is kept in Governance; the bank controls are operated in Capital planning](../policies/signing-authority-kept-in-governance.md) (Management Team, draft). The graph records that this capability is governed by it.
- "Payments are made within the cash plan" (Management context map, Capital planning to Payables). Recorded on the map; no catalog entry.
- "Finance operates the fraud controls under Compliance's strategy" (context map, Compliance to Accounting & financial reporting). It bears on the payment-release controls through the Financial controller's contribution; the fraud controls themselves sit in Accounting & financial reporting.
- What the treasury procedures say is not recorded anywhere (Open questions 1). No rule is stated here.

## Used by

- `mgmt:journey/capital-raise`, stage 7, "Receipt and recording of the capital".
- Also, per the graph, other journeys of the Management Team; not examined for this entry.

## Specification

[`../specifications/treasury-controls-administration.feature`](../specifications/treasury-controls-administration.feature)

## Contract

[`../contracts/treasury-controls-administration.md`](../contracts/treasury-controls-administration.md) (draft). It relies on the cross-domain contract [`governance-to-capital-planning-signing-authority-and-the-bank-mandate`](../contracts/governance-to-capital-planning-signing-authority-and-the-bank-mandate.md), which Governance owns. No cross-domain contract was written here: the link to Payables is inside the domain, banks are an external party, and no context-map row links Capital planning to Payroll & benefits or to Compliance for these controls (Open questions 4 and 5).

## Personal data

The signing authority and the bank mandate name people; they are held in Governance and flagged in the contract. A bank's own record of who may operate an account also names people; it is held by the bank and in Capital planning. Capital received identifies an investor, who may be a person; the investor record is held in New investor relations.

## Evidence

No outside evidence is in the RAG for this capability. Nothing in this entry states a legal rule or a bank's requirement. See the run notes, evidence needed.

## Open questions

1. What the treasury procedures and the payment-release controls are (for example how many people must authorize a release, and up to what amount). Nothing is recorded; the delegated limits are not yet defined.
2. **Release: settled.** This capability releases an approved run under the bank mandate, by a role separate from scheduling (payment run planning) and paying (Payables) (Finance & Investor Relations 4). **The releasing role** (The Board, R-13, third open register, 10 December 2026): the Financial controller (`mgmt:role/financial-controller`) releases an approved payment run, provided the holder has no payables or scheduling duty. This is The Board's own choice. The Board confirmed on 10 December 2026 (K-10) that R-13 replaces Finance & Investor Relations 4 and 9 on releasing the payment run, and that the bank mandate stays as set. The role itself is a candidate and not agreed. **Owner of the access capability** (The Board, R-02, fifth open register, 11 December 2026): the Financial controller owns `mgmt:access/treasury-controls-administration`; the Treasurer contributes. In the role map, Treasury controls administration moves to the Financial controller's accountable list and the Treasurer's to contributes; the generated access file follows the graph.
3. Who tells the bank of a change of authority, and whether Governance is told when the bank has put it into effect (cross-domain contract, open questions 2 and 3).
4. **Payroll release: settled** (Human Resources 14). Capital planning approves the payroll funding and releases it here under the bank mandate, in a role separate from scheduling and paying; Payroll & benefits runs the payroll and Payables pays. No context-map row yet links Capital planning and Payroll & benefits.
5. Compliance tests the controls (graph edge); no context-map row carries the controls or the test results between Capital planning and Compliance.
6. How receipt of capital from a raise is confirmed, matched to an investor and made known to Accounting & financial reporting and Governance. The journey places receipt here; Cash flow and treasury management tracks receipts (Finance & Investor Relations 4), so whether stage 7 of `mgmt:journey/capital-raise` should also use it is open. New investor relations is told: it hands an investor to Existing investor relations only after the capital is received, and keeps one whose capital falls short (Finance & Investor Relations 15). The bookkeeping contract's inputs name revenue, payments and payroll costs, not capital received.
7. Whether a removal of authority takes effect for the bank controls before it is approved (cross-domain contract, open question 5).
8. What a bank requires before it accepts a change to an account or a mandate (US; the banks are not named). No source in the RAG.
