---
id: mgmt:catalog/contract/dispute-settlement-and-resolution
status: draft
steward: TBD
version: 0.1.0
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
---

# Dispute settlement and resolution: capability contract

Promises the corporation that a dispute ends in a recorded settlement, judgment or withdrawal; that a settlement or a withdrawal by the corporation binds it only on a person's decision; that the legal judgement in a settlement is outside counsel's; and that what the corporation owes or is owed is passed to Enterprise risk for insurance recovery and the risk register. Who decides to settle was decided on 7 December 2026 (steward survey Risk & Compliance 13); how a settlement within limits is signed and how it is paid are open here. It states no law. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The claim record | Who claims what against whom, and where its handling stands | Disputes & claims (`mgmt:capability/lawsuit-and-claim-intake`) | yes where the other party is a person; held in Disputes & claims | always |
| The matter, for its end | That the case has reached a settlement, a judgment or a withdrawal that would end it | Disputes & claims (`mgmt:capability/defence-direction`, Outputs); in other journeys, Claim pursuit | as the claim record | always |
| Counsel's advice on the end | Outside counsel's advice on the terms of a settlement, or on a judgment | External legal counsel (external party, through Disputes & claims' anti-corruption layer), as recorded with the case (`mgmt:capability/defence-direction`) | Open: depends on the case | for a settlement |
| The decision to settle or withdraw | That a person has decided the corporation settles on these terms, or withdraws | Open: who decides (entry, open question 1) | no | for a settlement or the corporation's withdrawal |
| The insurer's position | Whether the insurer accepts the claim and what it covers or asks for | Enterprise risk (`mgmt:capability/insurance-programme-management`, Outputs); same domain | no | Open: whether the insurer must agree (entry, open question 5) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Options for the end, weighed | A draft that weighs settling, withdrawing or continuing, prepared with AI help; never a decision | Disputes and claims coordinator; Open: who decides | as the claim record |
| The outcome of the dispute | How the dispute ended (settlement, judgment or withdrawal), when, and what the corporation owes or is owed under it | Held in Disputes & claims, with the claim record | yes where the other party is a person |
| What is owed or owed to the corporation, for insurance and risk | The amounts and obligations the outcome creates, for recovery of what the insurance covers and the update of the risk register | Enterprise risk (`mgmt:capability/insurance-programme-management`, `mgmt:capability/enterprise-risk-register`); same domain | no |
| The settlement or award, for the books | That an amount is owed or due under the outcome | Accounting & financial reporting (`mgmt:capability/provision-and-liability-accounting`). Open: no context-map row | no |
| What the corporation must pay | The amount owed under a settlement or judgment, for payment | Open: no capability names the payment and no context-map row carries it (journey gap, stage 8) | Open: yes where the payee is a person |
| The outcome, for board reporting | That a dispute has ended and how | Governance (`mgmt:capability/board-reporting`). Open: no context-map row | no |

## Preconditions

1. A claim is recorded in Disputes & claims (`mgmt:catalog/contract/lawsuit-and-claim-intake`, guarantee 1; scenario "A judgment or the other party's withdrawal is recorded as the end of the dispute", first Given).
2. The case has reached a settlement, a judgment or a withdrawal that would end it, and has been passed on (`mgmt:catalog/contract/defence-direction`, guarantee 4; same scenario, second Given).
3. For a settlement or a withdrawal by the corporation: a person has decided it ("A settlement or the corporation's withdrawal does not bind the corporation without a person's decision"). Who that person is, is open.

## Guarantees

1. The end of a dispute, and what the corporation owes or is owed under it, is recorded with the claim ("A judgment or the other party's withdrawal is recorded as the end of the dispute").
2. Nothing is agreed with the other party, and the corporation is not bound, on a settlement or withdrawal no person has decided; AI only weighs options and prepares the hand-off ("A settlement or the corporation's withdrawal does not bind the corporation without a person's decision"; graph mode reason, candidate).
3. The legal judgement in a settlement is outside counsel's advice, recorded with the claim; Disputes & claims works with it and gives none of its own ("The legal judgement in a settlement comes from outside counsel"; policy, point 6).
4. Once the end is recorded, Enterprise risk is told what the corporation owes or is owed, for insurance recovery and the risk register ("What the insurance may cover and the change in risk are passed to Enterprise risk").
5. Nothing is paid and nothing is entered in the books here; the outcome is passed on for that. No scenario; it follows from the graph description ("passes ... to the functions that carry it out").

## Error behaviour

All codes are *new* unless marked, proposed in this run's notes and not yet in the Management Team's [`errors.md`](errors.md). No scenario covers the `undecided` ones; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Something is asked of a claim that is not recorded | `mgmt.not-found.claim-not-found` (new with `mgmt:catalog/contract/lawsuit-and-claim-intake`) | Nothing is recorded | Checks which claim is meant, or has it taken in |
| An end is to be recorded and the case has not reached a settlement, a judgment or a withdrawal | `mgmt.not-ready.dispute-end-not-reached` | Nothing is recorded as an end | Goes on with Defence direction |
| A settlement or the corporation's withdrawal is asked for as agreed, and no person has decided it (an AI agent, or a draft alone) | `mgmt.not-permitted.settlement-without-a-persons-decision` | Nothing is agreed; the corporation is not bound (guarantee 2) | Takes the weighed options to the person who decides |
| A settlement is to be agreed with no outside counsel's advice on its terms recorded | `mgmt.not-ready.counsel-advice-on-settlement-not-recorded` | Nothing is agreed (guarantee 3) | Has counsel's advice obtained through Defence direction |
| An outcome is asked about and none is recorded | `mgmt.not-found.dispute-outcome-not-recorded` | The absence is not a statement that the dispute goes on or has ended | Checks the claim in Disputes & claims |
| It must be known who decides to settle or withdraw, or at what level the board is involved | `mgmt.undecided.settlement-decision-authority` (new with `mgmt:catalog/contract/defence-direction`) | Nothing is agreed on an assumption | Stops and raises the open question (entry, open question 1) |
| It must be known whether the settlement is signed in Governance against a delegated limit, and which limit | `mgmt.undecided.settlement-signature-route` | Nothing is signed on an assumption | Stops and raises the open question (entry, open question 2) |
| What the corporation owes under a settlement or judgment is to be paid | `mgmt.undecided.settlement-payment-not-defined` | Nothing is passed for payment over an assumed link | Stops and raises the open question (entry, open question 3) |
| The settlement or award is to reach Accounting & financial reporting and no agreed link carries it | `mgmt.undecided.claim-exposure-handover-to-accounting-not-agreed` (new with `mgmt:catalog/contract/lawsuit-and-claim-intake`) | Nothing is passed over an assumed link | Stops and raises the open question (entry, open question 4) |
| The outcome is to reach Governance for board reporting and no agreed link carries it | `mgmt.undecided.dispute-outcome-to-governance-not-agreed` | Nothing is passed over an assumed link | Stops and raises the open question (entry, open question 4) |
| It must be known whether the insurer must agree to the settlement | `mgmt.undecided.insurer-control-of-defence` (new with `mgmt:catalog/contract/insurance-programme-management`) | Nothing is agreed on an assumption | Stops and raises the open question (entry, open question 5) |
| A judgment is to be appealed | `mgmt.undecided.judgment-appeal-decision` | Nothing is decided on an assumption | Stops and raises the open question (entry, open question 6) |
| The hold is to be released because the dispute has ended | `mgmt.undecided.legal-hold-release-not-defined` (new with `mgmt:catalog/contract/lawsuit-and-claim-intake`) | The hold stays in place | Stops and raises the open question (entry, open question 7) |
| A step depends on a US state or a Canadian province and the places involved are not listed | `mgmt.undecided.jurisdictions-not-listed` (existing) | No state or province is assumed | Stops and raises the open question |

## Rules enforced

- `mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims`: guarantee 1 (points 1 and 3), guarantee 3 (point 6).
- Guarantee 2 rests on the graph's mode and mode reason (candidate), not on a catalog rule.
- `mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance` is not enforced: whether it applies to a settlement is open (`mgmt.undecided.settlement-signature-route`).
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

No edge to Above-limit contract signature (`mgmt:capability/above-limit-contract-signature`), which shares stage 7: whether a settlement is signed there is open (open question 2).

## Links

- Capability entry: [`../capabilities/dispute-settlement-and-resolution.md`](../capabilities/dispute-settlement-and-resolution.md)
- Specification: [`../specifications/dispute-settlement-and-resolution.feature`](../specifications/dispute-settlement-and-resolution.feature)
- Rules: [`../policies/disputes-and-claims-handled-in-disputes-claims.md`](../policies/disputes-and-claims-handled-in-disputes-claims.md)
- Decisions: Management domain map, Decisions from review, "Who owns disputes and litigation ...?" and "Does the Management Team get its legal advice in-house or from an outside expert service?"
- Cross-domain contracts it relies on: none. Every hand-over outside Risk & Compliance (Governance, Accounting & financial reporting, Payables) has no context-map row.

## Open questions

1. Who decides to settle or withdraw and the board's part (entry, open question 1).
2. Whether a settlement is signed in Governance against a delegated limit (entry, open question 2).
3. Who pays a settlement or judgment (entry, open question 3).
4. No context-map rows to Accounting & financial reporting or to Governance (entry, open question 4).
5. The insurer's say in a settlement (entry, open question 5).
6. Appeal of a judgment (entry, open question 6).
7. Release of the legal hold (entry, open question 7). No operation asks for a release.
8. Guarantee 5 has no scenario; guarantee 2 rests on a candidate mode.
