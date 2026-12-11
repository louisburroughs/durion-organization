---
id: mgmt:catalog/capability/dispute-settlement-and-resolution
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/dispute-settlement-and-resolution]
sources:
  - ontologies/management/domain-models/domain-map.md (Risk & Compliance, Disputes & claims; Decisions from review, who owns disputes and litigation; legal advice from a third-party expert service)
  - ontologies/management/domain-models/context-map.md (section 3, External legal counsel and Disputes & claims; no row from Disputes & claims to Governance, Accounting & financial reporting or Payables)
  - ontologies/management/domain-models/journey-map.md (mgmt:journey/lawsuit-defence, stages 6 to 8; mgmt:journey/insurance-claim, stage 4)
  - ontologies/management/knowledge-graph/graph.yaml (candidate capability, roles and journeys; none agreed)
  - mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims
  - mgmt:catalog/contract/defence-direction
  - mgmt:catalog/contract/above-limit-contract-signature
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 13)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 14)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-24, mgmt3-068; R-18, mgmt3-095)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-01, mgmt4-061)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-01, mgmt5-041)
---

# Dispute settlement and resolution

Brings a dispute to its end, by settlement, judgment or withdrawal, and passes what the corporation owes or is owed to the functions that carry it out.

## Where it sits

Disputes & claims subdomain, Risk & Compliance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The graph relates it to Governance ("signature of a settlement above delegated limits; destination of outcomes for board reporting"), to Accounting & financial reporting ("recording of the settlement or award in the books") and to Enterprise risk ("recovery of what the insurance covers; update of the risk register"). Enterprise risk is in the same domain; no context-map row carries anything from Disputes & claims to Governance, Accounting & financial reporting or Payables.

## Roles

Candidates from the graph; none is agreed.

- Accountable: Disputes and claims coordinator (`mgmt:role/disputes-and-claims-coordinator`). *Decided 10 December 2026 (third open register, R-18, mgmt3-095):* the role is relabelled "Disputes and claims lead" (id kept) and decides within delegated limits; the graph label is changed by the steward.
- Contributing: Enterprise risk officer (`mgmt:role/enterprise-risk-officer`), "insurance recovery and update of the risk register".
- The journey names the Chief executive officer (`mgmt:role/chief-executive-officer`) at stage 7, beside Above-limit contract signature; what the CEO decides there is not recorded (open question 1).

## How it is done

Candidate. Mode: human-only, with AI-assisted as a secondary mode. Provider: in-house. Reason given in the graph: agreeing to settle or withdraw binds the corporation and needs an accountable person; AI only helps weigh options and hand off. The capability's basis in the graph is `proposal`, not the domain map.

## Starts when

The defence of a claim reaches a settlement, a judgment or a withdrawal that would end it, and the matter is passed on from Defence direction (`mgmt:catalog/contract/defence-direction`, guarantee 4; `mgmt:journey/lawsuit-defence`, stage 7). In other journeys it starts from Claim pursuit or from a customer dispute or chargeback taken over as a claim (graph).

## Ends when

The end of the dispute is recorded with the claim, and what the corporation owes or is owed has been passed on to be carried out: to Enterprise risk for insurance recovery and the risk register (same domain); to the books and for payment over links that are not yet agreed (journey, stage 8).

## Exceptions

Settled by the sources:

- A settlement or a withdrawal by the corporation binds it only on a person's decision; AI helps weigh options and hand off, and agrees nothing (graph, mode reason; candidate).
- The legal judgement in a settlement comes from outside counsel; a Management role works with it ([policy](../policies/disputes-and-claims-handled-in-disputes-claims.md), point 6).
- The dispute is ended in Disputes & claims; Business Support's Legal domain supports and does not settle (policy, points 1 and 2).
- A judgment, or a withdrawal by the other party, ends the dispute without a Durion decision; it is recorded.
- Who decides to pursue, settle or withdraw, or to agree an agency penalty (third open register, P-24, mgmt3-068; policy content The Board set, draft; structure now, figures later): the Disputes and claims lead decides inside a delegated limit. The matter goes to the board if it is above the board's material figure, admits wrongdoing publicly, is a criminal or regulator action, restricts a product, or involves a founder or a board member. The CEO decides in between.
- The figures, as shares of the annual operating budget (fourth open register, P-01, mgmt4-061; policy content The Board set, draft): the lead may settle a claim or agree a penalty up to 1% of the annual operating budget per matter; a matter above 5% of that budget is material and goes to the board; the CEO decides in between. Where a claim is insured, the lead also needs the insurer's consent if the policy requires it. *Figures not checked:* they are the agent's Proposals, none checked against a Durion number.

Not settled; each is an open question:

- The dollar values of the 1% limit and the 5% material line: worked out at each yearly budget approval from that budget and recorded in the policy (fifth open register, P-01, mgmt5-041); the first values are set at the first operating budget, and until then they have no value.
- Whether a settlement is a contract that is tested against a delegated signature limit and signed in Governance, and which limit applies to a matter of the corporation's own (policy, open questions; the limits have no values).
- Who pays a settlement or a judgment: no capability names it (journey gap, stage 8).
- Whether the insurer must agree to a settlement (gap in `mgmt:journey/insurance-claim`, stage 3).
- Whether the corporation appeals a judgment, and who decides.
- When the legal hold is released once the dispute has ended.

## Rules it depends on

- [Disputes and claims of the corporation are handled in Disputes & claims](../policies/disputes-and-claims-handled-in-disputes-claims.md) (Management Team, draft).
- [Contracts above a delegated signature limit are signed in Governance](../policies/contracts-above-delegated-limits-signed-in-governance.md) and [The list of who may bind the company is kept in Governance](../policies/signing-authority-kept-in-governance.md) (Management Team, draft): they bear on who signs a settlement; whether they apply is open.
- No external constraint is linked. What makes a settlement binding, how a judgment is satisfied or appealed, and the court rules and deadlines that apply (US federal law and the law of each US state involved, Delaware for the entity; in Canada, federal and provincial law) are not in the RAG, and no law is stated here.

## Used by

- `mgmt:journey/lawsuit-defence`, stage 7, "Settlement, judgment or withdrawal".
- Also, in the graph, not taken through phase 5 for this capability: `mgmt:journey/insurance-claim` (stage 4), `mgmt:journey/customer-dispute-claim` (5), `mgmt:journey/escalated-chargeback` (5), `mgmt:journey/supplier-or-third-party-claim` (5), and two Product Team journeys (a customer dispute; an unresolved supplier claim).

## Specification

[`../specifications/dispute-settlement-and-resolution.feature`](../specifications/dispute-settlement-and-resolution.feature)

## Contract

[`../contracts/dispute-settlement-and-resolution.md`](../contracts/dispute-settlement-and-resolution.md) (draft)

## Open questions

1. *Decided 7 December 2026 (steward survey Risk & Compliance 13):* within delegated limits a Disputes and claims lead decides to pursue, settle, withdraw or agree an agency penalty; above a limit the CEO decides, once Governance lists it; the board decides material matters. *Decided 10 December 2026 (third open register):* the Disputes and claims lead is the relabelled Disputes and claims coordinator (R-18); what goes to the board and what the CEO decides follow the structure in Exceptions (P-24). *Decided 11 December 2026 (fourth open register, P-01, mgmt4-061):* the limit is 1% and the material line 5% of the annual operating budget. Still open: their dollar values, set at the first operating budget.
2. *Decided above a limit (steward survey Risk & Compliance 13):* the settlement is signed in Governance (Above-limit contract signature). Still open: how a settlement within limits is signed, and whether the policy on contracts above delegated limits is reworded to cover settlements (`mgmt-strategy-governance`).
3. *Decided 7 December 2026 (steward survey Risk & Compliance other 16, same as Finance & Investor Relations 4; carried through 10 December 2026, The Board's confirmations, point 16):* a settlement or judgment the corporation owes is paid through Payables as a payment due; recoveries and write-offs are recorded in Accounting & financial reporting. Still open: which Payables capability takes the payment due at stage 8, and the widening of the row Disputes & claims to Payables to carry it. Needs agreement from `mgmt-finance-investor-relations`.
4. No context-map row carries the settlement or award to Accounting & financial reporting, or the outcome to Governance for board reporting.
5. *Decided in principle (steward survey Risk & Compliance 14):* where a claim is insured, the settlement follows the policy's consent terms, checked through Insurance programme management. Still open: the terms themselves (no policy is recorded) and how what the insurance covers is recovered.
6. Appeal of a judgment: whether it is part of this capability or of Defence direction, and who decides.
7. Release of the legal hold once the dispute has ended (`mgmt:catalog/capability/lawsuit-and-claim-intake`, open question 4).
8. What AI may do under the secondary mode: weigh options and prepare the hand-off are named; the limits are not set.
9. A settlement that gives a customer a credit or refund (`mgmt:journey/customer-dispute-claim`, gap at stage 5). *Decided for a service credit (steward survey Risk & Compliance 13):* Customer success & accounts decides it within the team pricing limit. A refund is not covered.
10. Outside evidence is missing; see the notes of this run (`evidence_needed`). No law is stated here.
