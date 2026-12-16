---
id: mgmt:catalog/contract/dispute-settlement-and-resolution
status: accepted
steward: mgmt:role/disputes-and-claims-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/dispute-settlement-and-resolution
graph_nodes: [mgmt:capability/dispute-settlement-and-resolution]
sources:
  - mgmt:catalog/capability/dispute-settlement-and-resolution
  - mgmt:catalog/specification/dispute-settlement-and-resolution
  - mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims
  - mgmt:catalog/contract/lawsuit-and-claim-intake
  - mgmt:catalog/contract/defence-direction
  - mgmt:catalog/contract/insurance-programme-management
  - mgmt:catalog/contract/above-limit-contract-signature
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 13)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 14)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-041)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance other 16)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (16)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-24, mgmt3-068; R-18, mgmt3-095)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-01, mgmt4-061)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-01, mgmt5-041)
---

# Dispute settlement and resolution: capability contract

Promises the corporation that a dispute ends in a recorded settlement, judgment or withdrawal; that a settlement or a withdrawal by the corporation binds it only on a person's decision; that the legal judgement in a settlement is outside counsel's; and that what the corporation owes or is owed is passed to Enterprise risk for insurance recovery and the risk register. Who decides to settle was decided on 7 December 2026 (steward survey Risk & Compliance 13); how a settlement within limits is signed is open here, and what the corporation owes is paid through Payables as a payment due (steward survey Risk & Compliance other 16). It states no law. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The claim record | Who claims what against whom, and where its handling stands | Disputes & claims (`mgmt:capability/lawsuit-and-claim-intake`) | yes where the other party is a person; held in Disputes & claims | always |
| The matter, for its end | That the case has reached a settlement, a judgment or a withdrawal that would end it | Disputes & claims (`mgmt:capability/defence-direction`, Outputs); in other journeys, Claim pursuit | as the claim record | always |
| Counsel's advice on the end | Outside counsel's advice on the terms of a settlement, or on a judgment | External legal counsel (external party, through Disputes & claims' anti-corruption layer), as recorded with the case (`mgmt:capability/defence-direction`) | Open: depends on the case | for a settlement |
| The decision to settle or withdraw | That a person has decided the corporation settles on these terms, withdraws, or agrees a penalty with an agency | Within delegated limits, the Disputes and claims lead (`mgmt:role/disputes-and-claims-coordinator`, R-18); above a limit, the CEO, once Governance has added it to its list of CEO decisions; for a material matter, the board (steward survey Risk & Compliance 13). The limits are set as shares of the annual operating budget (P-01); their dollar values are not yet set | no | for a settlement, the corporation's withdrawal or an agency penalty |
| The insurer's position | Whether the insurer accepts the claim and what it covers or asks for | Enterprise risk (`mgmt:capability/insurance-programme-management`, Outputs); same domain | no | when the claim is insured |
| The consent check for an insured claim | What the policy's consent terms require of the settlement | Enterprise risk (`mgmt:capability/insurance-programme-management`, guarantee 8; steward survey Risk & Compliance 14) | no | before a settlement of an insured claim is agreed |
| A service credit decision | That Customer success & accounts has decided a service credit forming part of the settlement, within the team pricing limit | Product Team, Customer success & accounts (steward survey Risk & Compliance 13), on the row Product Teams and Disputes & claims (two-way) | no | when a settlement includes a service credit to a customer |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Options for the end, weighed | A draft that weighs settling, withdrawing or continuing, prepared with AI help; never a decision | The person who decides: the Disputes and claims lead within the delegated limit, the CEO above it, the board for a material matter (guarantee 6) | as the claim record |
| The outcome of the dispute | How the dispute ended (settlement, judgment or withdrawal), when, and what the corporation owes or is owed under it | Held in Disputes & claims, with the claim record | yes where the other party is a person |
| What is owed or owed to the corporation, for insurance and risk | The amounts and obligations the outcome creates, for recovery of what the insurance covers and the update of the risk register | Enterprise risk (`mgmt:capability/insurance-programme-management`, `mgmt:capability/enterprise-risk-register`); same domain | no |
| *Proposed.* The settlement or award, for the books | That an amount is owed or due under the outcome | Accounting & financial reporting (`mgmt:capability/provision-and-liability-accounting`). Open: no context-map row | no |
| What the corporation must pay | The amount owed under a settlement or judgment, as a payment due | Payables, which pays it as a payment due (steward survey Risk & Compliance other 16, same as Finance & Investor Relations 4); recoveries and write-offs are recorded in Accounting & financial reporting. It travels on the row Disputes & claims to Payables, "A settlement, judgment or penalty the corporation owes, as a payment due" | Open: yes where the payee is a person |
| *Proposed.* The outcome, for board reporting | That a dispute has ended and how | Governance (`mgmt:capability/board-reporting`). Open: no context-map row | no |
| A settlement above a limit, for the CEO's decision and signature | The proposed settlement and why it is above the limit | Governance (`mgmt:capability/above-limit-contract-signature`; steward survey Risk & Compliance 13), on the row Disputes & claims to Governance | Open: as the claim record |
| A material matter, for the board | That the matter is material and the decision falls to the board, and which test it meets: above the board's material figure (5% of the annual operating budget, fourth open register P-01), admits wrongdoing publicly, a criminal or regulator action, restricts a product, or involves a founder or a board member (third open register, P-24) | Governance, for the board (steward survey Risk & Compliance 13), on the row Disputes & claims to Governance | no |
| A request for a service credit decision | That a settlement would include a service credit to a customer | Product Team, Customer success & accounts (steward survey Risk & Compliance 13), on the row Product Teams and Disputes & claims (two-way) | Open: as the claim record |

## Preconditions

1. A claim is recorded in Disputes & claims (`mgmt:catalog/contract/lawsuit-and-claim-intake`, guarantee 1; scenario "A judgment or the other party's withdrawal is recorded as the end of the dispute", first Given).
2. The case has reached a settlement, a judgment or a withdrawal that would end it, and has been passed on (`mgmt:catalog/contract/defence-direction`, guarantee 4; same scenario, second Given).
3. For a settlement or a withdrawal by the corporation: a person has decided it ("A settlement or the corporation's withdrawal does not bind the corporation without a person's decision"): within delegated limits in Disputes & claims, above a limit the CEO, for a material matter the board (steward survey Risk & Compliance 13).
4. For a settlement of an insured claim: the policy's consent terms have been checked through Insurance programme management (steward survey Risk & Compliance 14).
5. For a settlement that includes a service credit to a customer: Customer success & accounts has decided the credit within the team pricing limit (steward survey Risk & Compliance 13).

## Guarantees

1. The end of a dispute, and what the corporation owes or is owed under it, is recorded with the claim ("A judgment or the other party's withdrawal is recorded as the end of the dispute").
2. Nothing is agreed with the other party, and the corporation is not bound, on a settlement or withdrawal no person has decided; AI only weighs options and prepares the hand-off ("A settlement or the corporation's withdrawal does not bind the corporation without a person's decision"; graph mode reason, candidate).
3. The legal judgement in a settlement is outside counsel's advice, recorded with the claim; Disputes & claims works with it and gives none of its own ("The legal judgement in a settlement comes from outside counsel"; policy, point 6).
4. Once the end is recorded, Enterprise risk is told what the corporation owes or is owed, for insurance recovery and the risk register ("What the insurance may cover and the change in risk are passed to Enterprise risk").
5. Nothing is paid and nothing is entered in the books here; the outcome is passed on for that. No scenario; it follows from the graph description ("passes ... to the functions that carry it out").
6. A decision to pursue, settle or withdraw, or to agree a penalty with an agency, is taken in Disputes & claims only within delegated limits; above a limit it goes to the CEO, once Governance has added it to its list of CEO decisions, and the settlement is signed in Governance; a material matter goes to the board ("A settlement within delegated limits is decided in Disputes & claims"; "A settlement above a limit goes to the CEO and is signed in Governance"; steward survey Risk & Compliance 13). Inside the delegated limit the Disputes and claims lead decides (the relabelled `mgmt:role/disputes-and-claims-coordinator`, third open register R-18). A matter is material, and goes to the board, if it is above the board's material figure, admits wrongdoing publicly, is a criminal or regulator action, restricts a product, or involves a founder or a board member; the CEO decides everything between the delegated limit and that line (third open register, P-24, mgmt3-068; policy content The Board set, draft). The figures are set as shares of the annual operating budget (fourth open register, P-01, mgmt4-061; draft): the lead may settle a claim or agree a penalty up to 1% of the annual operating budget per matter; a matter above 5% of that budget is material and goes to the board; the CEO decides in between. The dollar figures are fixed when the first operating budget is approved, and until then they have no value. Where a claim is insured, the lead also needs the insurer's consent if the policy requires it (guarantee 8). *Figures not checked:* they are the agent's Proposals, which The Board accepted; none is checked against a Durion number ("A material matter is decided by the board", "A matter meeting a test of materiality goes to the board whatever its amount").
7. A service credit to a customer in a settlement is decided by the Product Team's Customer success & accounts within the team pricing limit, not here ("A service credit in a settlement is decided by Customer success & accounts"; steward survey Risk & Compliance 13).
8. A settlement of an insured claim is agreed only after the policy's consent terms have been checked through Insurance programme management, and follows them (steward survey Risk & Compliance 14; `mgmt:catalog/contract/insurance-programme-management`, guarantee 8). No scenario here.

## Error behaviour

All codes are *new* unless marked, proposed in this run's notes and not yet in the Management Team's [`errors.md`](errors.md). No scenario covers the `undecided` ones; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Something is asked of a claim that is not recorded | `mgmt.not-found.claim-not-found` (new with `mgmt:catalog/contract/lawsuit-and-claim-intake`) | Nothing is recorded | Checks which claim is meant, or has it taken in |
| An end is to be recorded and the case has not reached a settlement, a judgment or a withdrawal | `mgmt.not-ready.dispute-end-not-reached` | Nothing is recorded as an end | Goes on with Defence direction |
| A settlement or the corporation's withdrawal is asked for as agreed, and no person has decided it (an AI agent, or a draft alone) | `mgmt.not-permitted.settlement-without-a-persons-decision` | Nothing is agreed; the corporation is not bound (guarantee 2) | Takes the weighed options to the person who decides |
| A settlement is to be agreed with no outside counsel's advice on its terms recorded | `mgmt.not-ready.counsel-advice-on-settlement-not-recorded` | Nothing is agreed (guarantee 3) | Has counsel's advice obtained through Defence direction |
| *Proposed.* An outcome is asked about and none is recorded | `mgmt.not-found.dispute-outcome-not-recorded` | The absence is not a statement that the dispute goes on or has ended | Checks the claim in Disputes & claims |
| *Proposed.* The dollar value of the delegated limit (1% of the annual operating budget) or of the material line (5%) is needed and has no value because the first operating budget is not yet approved, or the CEO's decision on it is not yet on Governance's list (who decides is decided, P-24; the shares are set, fourth open register P-01; narrowed again, see apply-4 notes) | `mgmt.undecided.settlement-decision-authority` (existing; meaning narrowed) | Nothing is agreed on an assumption (guarantee 6) | Stops and raises the open question (entry, open question 1) |
| *Proposed.* It must be known how a settlement within delegated limits is signed (above a limit it is signed in Governance, guarantee 6) | `mgmt.undecided.settlement-signature-route` | Nothing is signed on an assumption | Stops and raises the open question (entry, open question 2) |
| *Proposed.* The settlement or award is to reach Accounting & financial reporting and no agreed link carries it | `mgmt.undecided.claim-exposure-handover-to-accounting-not-agreed` (new with `mgmt:catalog/contract/lawsuit-and-claim-intake`) | Nothing is passed over an assumed link | Stops and raises the open question (entry, open question 4) |
| *Proposed.* The outcome is to reach Governance for board reporting and no agreed link carries it | `mgmt.undecided.dispute-outcome-to-governance-not-agreed` | Nothing is passed over an assumed link | Stops and raises the open question (entry, open question 4) |
| *Proposed.* The policy's consent terms for an insured claim are not recorded, so they cannot be checked (precondition 4) | `mgmt.undecided.insurer-control-of-defence` (new with `mgmt:catalog/contract/insurance-programme-management`) | Nothing is agreed on an assumption | Stops and raises the open question (entry, open question 5) |
| *Proposed.* A judgment is to be appealed | `mgmt.undecided.judgment-appeal-decision` | Nothing is decided on an assumption | Stops and raises the open question (entry, open question 6) |
| *Proposed.* The hold is to be released because the dispute has ended | `mgmt.undecided.legal-hold-release-not-defined` (new with `mgmt:catalog/contract/lawsuit-and-claim-intake`) | The hold stays in place | Stops and raises the open question (entry, open question 7) |
| *Proposed.* A step depends on a US state or a Canadian province and the places involved are not listed | `mgmt.undecided.jurisdictions-not-listed` (existing) | No state or province is assumed | Stops and raises the open question |

## Rules enforced

- `mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims`: guarantee 1 (points 1 and 3), guarantee 3 (point 6).
- Guarantee 2 rests on the graph's mode and mode reason (candidate), not on a catalog rule.
- `mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance` is not linked as a rule here: a settlement above a limit is signed in Governance by the steward survey decision (Risk & Compliance 13; guarantee 6), and whether the policy's text covers settlements is for its owner (`mgmt-strategy-governance`).
- No external constraint is enforced: no law on settlements, judgments or appeals is in the RAG.

## Related capabilities

Edges inside `mgmt:journey/lawsuit-defence`, and only what the sources show.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Dispute settlement and resolution | requires | Lawsuit and claim intake (`mgmt:capability/lawsuit-and-claim-intake`) | Precondition 1 holds only because intake recorded the claim |
| Defence direction (`mgmt:capability/defence-direction`) | precedes | Dispute settlement and resolution | The matter is passed on for its end (precondition 2). Reported once, in that contract. Not `requires`: in other journeys the matter comes from Claim pursuit |
| Dispute settlement and resolution | triggers | Enterprise risk register (`mgmt:capability/enterprise-risk-register`) | The outcome passed to Enterprise risk updates the register (guarantee 4; graph role "update of the risk register") |
| Dispute settlement and resolution | precedes | Provision and liability accounting (`mgmt:capability/provision-and-liability-accounting`) | Order only: stage 7 before stage 8; no context-map row carries the settlement or award |
| Dispute settlement and resolution | precedes | Supplier payment (`mgmt:capability/supplier-payment`) | Order only: stage 8 names supplier payment as the nearest fit for paying a settlement (journey gap) |
| Dispute settlement and resolution | precedes | Board reporting (`mgmt:capability/board-reporting`) | Order only: stage 7 before stage 8; no context-map row carries the outcome to Governance |
| Dispute settlement and resolution | triggers | Above-limit contract signature (`mgmt:capability/above-limit-contract-signature`) | A settlement above a delegated limit is signed in Governance (steward survey Risk & Compliance 13; graph edge); both share stage 7 |
| Dispute settlement and resolution | requires | Insurance programme management (`mgmt:capability/insurance-programme-management`) | Where a claim is insured, settlement follows the policy's consent terms, checked through Insurance programme management (steward survey Risk & Compliance 14) |

## Links

- Capability entry: [`../capabilities/dispute-settlement-and-resolution.md`](../capabilities/dispute-settlement-and-resolution.md)
- Specification: [`../specifications/dispute-settlement-and-resolution.feature`](../specifications/dispute-settlement-and-resolution.feature)
- Rules: [`../policies/disputes-and-claims-handled-in-disputes-claims.md`](../policies/disputes-and-claims-handled-in-disputes-claims.md)
- Decisions: Management domain map, Decisions from review, "Who owns disputes and litigation ...?" and "Does the Management Team get its legal advice in-house or from an outside expert service?"
- Cross-domain contracts it relies on: none written. The rows Disputes & claims to Governance (above-limit and material matters), Disputes & claims to Payables (payment due) and Product Teams and Disputes & claims (service credit) exist; Accounting & financial reporting and board reporting of the outcome have no row.

## Open questions

1. *Decided (steward survey Risk & Compliance 13):* Disputes & claims within delegated limits, the CEO above a limit once Governance lists it, the board for a material matter (guarantee 6). *Decided (third open register, P-24 and R-18):* the Disputes and claims lead decides inside the limit; the five tests of a material matter (guarantee 6). *Decided 11 December 2026 (fourth open register, P-01, mgmt4-061):* the lead's limit is 1% of the annual operating budget per matter and the material line 5%; the dollar figures are fixed when the first operating budget is approved (entry, open question 1). *Decided 11 December 2026 (fifth open register, P-01, mgmt5-041):* the dollar values are recalculated at each yearly budget approval and recorded in the policy.
2. *Decided above a limit (steward survey Risk & Compliance 13):* signed in Governance. How a settlement within limits is signed is not stated (entry, open question 2).
3. *Settled (steward survey Risk & Compliance other 16, same as Finance & Investor Relations 4; confirmations of 10 December 2026, point 16):* a settlement or judgment the corporation owes is paid through Payables as a payment due, and recoveries and write-offs are recorded in Accounting & financial reporting; `mgmt.undecided.settlement-payment-not-defined` is no longer raised here. Still open: which Payables capability takes the payment due (the `precedes` edge to `mgmt:capability/supplier-payment` rests on the journey gap only).
4. No context-map row to Accounting & financial reporting, or to Governance for board reporting of the outcome (entry, open question 4).
5. *Decided in principle (steward survey Risk & Compliance 14):* an insured claim's settlement follows the policy's consent terms, checked through Insurance programme management (precondition 4, guarantee 8); the terms are not recorded (entry, open question 5).
6. Appeal of a judgment (entry, open question 6).
7. Release of the legal hold (entry, open question 7). No operation asks for a release.
8. Guarantee 5 has no scenario; guarantee 2 rests on a candidate mode.
9. The hand-overs to Governance (above-limit decision, material matters) and to Customer success & accounts (service credit) now have the operations `hand-over-above-limit-settlement` and `request-service-credit-decision` and the codes `mgmt.not-ready.settlement-awaits-ceo-decision` and `mgmt.not-ready.service-credit-not-decided` (open register, mgmt-041). The limits and the line for a material matter remain policy content (mgmt-102).
