---
id: mgmt:catalog/capability/company-card-administration
status: accepted
steward: mgmt:role/payables-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/company-card-administration]
sources:
  - ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Payables; Decisions from review, "Who owns employee expenses, company cards and financial fraud?", "Who keeps the corporation's own records and the list of who may bind it")
  - ontologies/management/domain-models/context-map.md (section 1, Governance to Capital planning, Payables to Accounting & financial reporting; section 3, Banks & lenders and Payables, Payables rows for each team)
  - ontologies/business-support/domain-models/journey-map.md (Setting and managing the team's operating budget, stage 3)
  - ontologies/management/knowledge-catalog/glossary.md (Bank controls)
  - mgmt:catalog/policy/spend-reported-back-to-each-team
  - mgmt:catalog/policy/books-kept-per-team-and-consolidated
  - mgmt:catalog/policy/signing-authority-kept-in-governance
  - mgmt:catalog/contract/team-spend-reporting
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 8)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 9)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 12)
---

# Company card administration

Issues company cards, controls and withdraws them, and settles and reconciles the spend made on them.

## Where it sits

Payables subdomain, Finance & Investor Relations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Company cards sit in Payables by decision ("issuing and controlling company cards"). The bank controls the card programme runs under are operated in Capital planning; card spend is recorded by team in Accounting & financial reporting; the signal that a card holder is leaving comes from Employment & separation (graph). The spend is reported back to each team by a capability of its own ([Team spend reporting](team-spend-reporting.md)).

## Roles

- Accountable: Payables specialist (`mgmt:role/payables-specialist`).
- Contributing: Treasurer (bank controls the card programme runs under).
- In `bss:journey/operating-budget-cycle`, stage 3 names the Business Support budget steward and the Payables specialist.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved, with a deterministic secondary mode. Provider: in-house. Reason given in the graph: issuing and withdrawing a card needs a role holder's approval; limits, settlement and reconciliation run by rule.

## Starts when

A card is asked for an employee, a card holder leaves or a card must otherwise be withdrawn, or spend made on a card is to be settled and reconciled. In `bss:journey/operating-budget-cycle`, stage 3 ("Spending within the budget"), it is used when Business Support Team members spend from the team's operating budget on company cards.

## Ends when

For an issue: the card is issued to the employee after a role holder's approval, or the request is declined. For a withdrawal: the card can no longer be used. For spend: the spend on the card is settled, reconciled and passed on for recording in the books of the team it belongs to.

## Exceptions

Settled by a map, a decision or the graph:

- No card is issued without a role holder's approval (graph, mode reason; candidate).
- A leaver's card must be withdrawn (graph edge from Employment & separation: "signal of a leaver whose card must be withdrawn").
- Card spend is recorded by team (graph edge; context map: "Every payment is recorded").

Not settled; each is an open question:

- Who may hold a card, with what limit, and who asks for one.
- Whether the card holder's team confirms the request (spend is confirmed by the Business Support Team against its budget: Team Management 12).
- Spend that cannot be matched to a team, has no evidence, or is outside whatever rules apply.
- A card lost, stolen or misused, and how that reaches the fraud controls.
- The leaver signal does not arrive, or arrives late.
- How the card issuer is paid.

## Rules it depends on

- [Spend is reported back to each team against its budget](../policies/spend-reported-back-to-each-team.md) (Management Team, draft): point 1, company cards sit in Payables.
- [The Management Team keeps the books, per team and consolidated](../policies/books-kept-per-team-and-consolidated.md) (Management Team, draft): point 3, every payment is recorded.
- [The list of who may bind the company is kept in Governance; the bank controls are operated in Capital planning](../policies/signing-authority-kept-in-governance.md) (Management Team, draft): the card programme runs under those bank controls (graph edge).
- "Finance operates the fraud controls under Compliance's strategy" (context map, Compliance to Accounting & financial reporting): bears on misuse of a card; no link from Payables is recorded.
- Card limits and who may hold a card are recorded nowhere (Open questions 1). No rule is stated here.

## Used by

- `bss:journey/operating-budget-cycle`, stage 3, "Spending within the budget".
- Also, per the graphs, journeys of the Management and Product Teams; not examined for this entry.

## Specification

[`../specifications/company-card-administration.feature`](../specifications/company-card-administration.feature)

## Contract

[`../contracts/company-card-administration.md`](../contracts/company-card-administration.md) (draft). No cross-domain contract was written: the links to Capital planning and Accounting & financial reporting are inside the domain; the card issuer is an external party; and no context-map row carries the leaver signal from Employment & separation to Payables, or a card request from a team to Payables (Open questions 2 and 3). The spend reported back to the teams is carried by the spend reporting contracts.

## Personal data

A company card is held by a named employee, and the spend on it shows where and when that employee spent: both are personal data, held in Payables and by the card issuer, and flagged in the contract. The leaver signal is about a person and is held in Employment & separation.

## Evidence

No outside evidence is in the RAG for this capability. Nothing in this entry states a legal rule or a card scheme's requirement. See the run notes, evidence needed.

## Open questions

1. **Who may hold a card, with what limit, and who decides.** The graph says limits "run by rule"; no rule is recorded. Whether a limit is tied to the team's budget or to the delegated limits Governance sets is not stated.
2. **Who asks for a card, and whether the card holder's team confirms it.** The spend is charged to the team's budget, which the team owns; no context-map row carries a request from a team to Payables. Card *spend* is settled for the Business Support Team: it confirms its own card spend against its operating budget, as a Product Team does, and Payables pays (Business Support decision Team Management 12). Who asks for a card, and whether the team confirms the card itself, stay open.
3. The leaver signal: no context-map row carries it from Employment & separation to Payables. The existing codes `mgmt.undecided.leaver-signal-not-defined` and `mgmt.not-ready.no-leaver-signal` (written for workplace technology) are reused.
4. Whether withdrawing a leaver's card waits for a role holder's approval (the graph's mode reason says withdrawing needs approval; a leaver's card "must be withdrawn").
5. How spend on a card is matched to a team and to evidence, and what follows when it cannot be.
6. How a lost, stolen or misused card reaches the fraud controls in Accounting & financial reporting and Enterprise risk.
7. How the card issuer is paid (in a payment run, or by the bank directly), and under whose release.
8. Whether card spend and expense claims are handled as one process.
9. Outside rules (card scheme and issuer terms; US federal tax treatment of card spend; then Canada) have no source in the RAG.
10. **Settled (Finance & Investor Relations 8, 7 December 2026):** each card records the vendors it pays; at a product's end, product retirement execution in the Product Team hands over the cards that pay the vendors it ends, and they are withdrawn here. No context-map row carries the hand-over yet.
11. **Settled (Finance & Investor Relations 9):** a financial fraud control may hold card spend but never reject it, and a role other than the requester releases it. How a lost or stolen card reaches the controls (question 6) is still open.
