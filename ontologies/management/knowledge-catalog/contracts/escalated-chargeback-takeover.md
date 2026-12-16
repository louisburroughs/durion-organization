---
id: mgmt:catalog/contract/escalated-chargeback-takeover
status: accepted
steward: mgmt:role/disputes-and-claims-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/escalated-chargeback-takeover
graph_nodes: [mgmt:capability/escalated-chargeback-takeover]
sources:
  - mgmt:catalog/capability/escalated-chargeback-takeover
  - mgmt:catalog/specification/escalated-chargeback-takeover
  - mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims
  - mgmt:catalog/contract/lawsuit-and-claim-intake
  - mgmt:catalog/contract/dispute-settlement-and-resolution
  - pt:catalog/contract/customer-dispute-referral
  - bss:catalog/contract/regulatory-compliance-advisory-to-disputes-claims-legal-advice-and-case-support
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 17)
---

# Escalated chargeback takeover: capability contract

Promises Revenue collection & billing operations and the Product Teams that a card chargeback or payment dispute which the third-party billing provider has handed back to Durion is recorded as a claim through Lawsuit and claim intake on the hand-back alone, with its evidence and history, and is handled from then on as a claim; that the Disputes and claims lead may only send the file back for correction; that the books change at the claim's outcome; and that a chargeback not handed back is never taken over (steward survey, Product Team, Go-to-Market 17). Written for `pt:journey/customer-dispute-referral`, stage 2. It states no law. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The handed-back chargeback | That the third-party billing provider has handed a chargeback or payment dispute back to Durion, with the evidence gathered and its history | Revenue collection & billing operations (context-map row "Chargebacks the billing provider hands back"; `mgmt:capability/payment-dispute-handling`) | yes: may identify the cardholder or the customer's people; held in Revenue collection & billing operations, then in Disputes & claims | always |
| *Proposed.* The history of the customer's account | What the account relationship shows about the disputed payment | Customer success & accounts (Product Team; graph). Open: no context-map row (entry, open question 4) | Open: may identify the customer's people | Open |
| Advice on whether and how the payment dispute stands as a legal claim | A legal reading | Regulatory & compliance advisory (Business Support; context-map row "Legal advice and case support on disputes and litigation") | no | when advice is needed |
| A correction of the file | That the Disputes and claims lead has sent the claim file back for correction, and why | Disputes and claims lead | no | only when the file needs correcting |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The claim file | The evidence and history assembled with the hand-back | Disputes and claims lead, who may send it back for correction | yes, as the input |
| The taken-over claim | That the chargeback is recorded as a claim in Disputes & claims on the hand-back alone, with its evidence and history, and is handled from then on as a claim | Recorded through Lawsuit and claim intake (`mgmt:capability/lawsuit-and-claim-intake`; steward survey, Product Team, Go-to-Market 17); used by Defence direction and Dispute settlement and resolution (same subdomain) | yes, as the input |
| The file sent back for correction | That the file needs correcting, and why; the claim stays recorded | *Proposed:* Open: who corrects it (entry, open question 2) | no |
| The reversed revenue and the costs of the claim | What the books must show, at the claim's outcome | Accounting & financial reporting (graph; steward survey, Product Team, Go-to-Market 17). Open: no context-map row (entry, open question 4) | no |

## Preconditions

1. The third-party billing provider has handed the chargeback back to Durion, and Revenue collection & billing operations has handed it to Disputes & claims with the evidence gathered (`mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims`, point 4; context-map row; scenario "A chargeback the billing provider hands back is recorded as a claim on the hand-back alone", Given).
2. For the reversed revenue and costs to reach the books: the claim has reached its outcome (steward survey, Product Team, Go-to-Market 17).
3. For reading a taken-over claim: the hand-back has been recorded as a claim.

## Guarantees

1. A chargeback that the billing provider has handed back, and that Revenue collection & billing operations has handed over, is recorded as a claim through Lawsuit and claim intake on the hand-back alone, with its evidence and history, and is handled from then on as a claim; no acceptance by a role holder is needed ("A chargeback the billing provider hands back is recorded as a claim on the hand-back alone"; steward survey, Product Team, Go-to-Market 17).
2. The Disputes and claims lead may only send the claim file back for correction; the lead cannot refuse the takeover, and the claim stays recorded while the file is corrected ("The lead may only send the file back for correction"; same decision).
3. A chargeback the billing provider has not handed back is not taken over and stays with Revenue collection & billing operations ("A chargeback the billing provider has not handed back is not taken over"; policy, point 4).
4. A card chargeback reaches Disputes & claims only by this takeover, never through a Product Team's dispute referral ("A card chargeback reaches Disputes & claims only by takeover, not by a team's dispute referral"; `pt:catalog/contract/customer-dispute-referral`, guarantee 3).
5. Business Support advises on the taken-over claim and supports it; the claim is still handled in Disputes & claims ("Business Support advises on the taken-over claim and does not run it"; policy, point 2).
6. Taking over decides nothing about the claim's merits, settles nothing and enters nothing in the books; the defence, the end of the claim and the recording of the reversed revenue and costs sit in Defence direction, Dispute settlement and resolution and Accounting & financial reporting, and the books change only at the claim's outcome (graph description and relates_to; `mgmt:journey/escalated-chargeback`, stages 4 and 5; steward survey, Product Team, Go-to-Market 17). No scenario: it follows from where those responsibilities sit.
7. *Proposed.* Nothing is invented where who corrects a file sent back, the hand-over's content or a link with no context-map row is not recorded: the work stops on the open question (entry, open questions 2 to 4).

## Error behaviour

All codes are *new*, proposed in this run's notes, except where marked existing.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A chargeback is brought for takeover and the billing provider has not handed it back | `mgmt.declined.chargeback-not-handed-back` (existing) | It is not taken over (guarantee 3) | Keeps it in Revenue collection & billing operations |
| A handed-back chargeback arrives without the evidence gathered | `mgmt.not-ready.chargeback-handover-without-evidence` | No claim file is assembled; nothing stands as a claim | Asks Revenue collection & billing operations for the evidence gathered |
| The lead sends the claim file back for correction | `mgmt.declined.chargeback-claim-file-not-accepted` (meaning to be narrowed: sent back for correction) | The claim stays recorded; the file is corrected (guarantee 2) | Corrects the file and hands it back. Who corrects it is open (entry, open question 2) |
| *Proposed.* An AI agent, or no person, is to send a file back for correction | `mgmt.not-permitted.chargeback-takeover-only-by-a-person` | Nothing is sent back | Brings the claim file to the Disputes and claims lead |
| Something is asked of a taken-over claim that does not exist | `mgmt.not-found.claim-not-found` (existing) | Nothing is returned or changed | Checks which claim is meant |
| *Proposed.* The customer's account history is to come from a Product Team and no agreed link carries it | `mgmt.undecided.customer-account-history-link-not-agreed` | Nothing is passed over an assumed link | Stops and raises the open question (entry, open question 4) |
| *Proposed.* The reversed revenue and the costs of the claim are to reach Accounting & financial reporting and no agreed link carries them | `mgmt.undecided.claim-exposure-handover-to-accounting-not-agreed` (existing) | Nothing is passed over an assumed link | Stops and raises the open question (entry, open question 4) |
| *Proposed.* What must be done depends on a US state or a Canadian province and the places involved are not listed | `mgmt.undecided.jurisdictions-not-listed` (existing) | No state or province is assumed | Stops and raises the open question (entry, open question 7) |

## Rules enforced

- `mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims`: guarantees 1 and 3 (point 4), guarantee 5 (point 2), and where the claim is handled (points 1 and 3).
- Guarantees 1 and 2 rest on the steward survey decision (Product Team, Go-to-Market 17), not on a catalog rule. Guarantee 4 rests on the same decision as point 4, stated from the Product Team's side in `pt:catalog/contract/customer-dispute-referral`.
- No external constraint is enforced: no law or card network rule on chargebacks is in the RAG.

## Related capabilities

Edges inside `pt:journey/customer-dispute-referral`, only where the sources show them.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Payment dispute handling (`mgmt:capability/payment-dispute-handling`) | triggers | Escalated chargeback takeover | The provider's hand-back, passed on by Revenue collection & billing operations with the evidence gathered, starts the takeover (precondition 1; context-map row Revenue collection & billing operations to Disputes & claims; domain map Decisions from review, "When does a card chargeback become a legal claim?"; graph edge and that contract). Replaces an earlier `requires` |
| Escalated chargeback takeover | triggers | Lawsuit and claim intake (`mgmt:capability/lawsuit-and-claim-intake`) | The hand-back is recorded as a claim there on the hand-back alone (guarantee 1; steward survey, Product Team, Go-to-Market 17) |
| Escalated chargeback takeover | precedes | Dispute settlement and resolution (`mgmt:capability/dispute-settlement-and-resolution`) | Stage 2 before stage 5. That contract's precondition 1 rests on a claim recorded by Lawsuit and claim intake, which now records the taken-over chargeback |

Not reported as edges: Customer dispute referral (Product Team) and Lawsuit and claim intake are the other route, for a dispute that is not a card chargeback; the two routes are alternatives, not ordered (guarantee 4). The legal hold capabilities of stage 4 are not ordered after this one: nothing says when a hold is requested for a taken-over chargeback (entry, open question 5).

## Links

- Capability entry: [`../capabilities/escalated-chargeback-takeover.md`](../capabilities/escalated-chargeback-takeover.md)
- Specification: [`../specifications/escalated-chargeback-takeover.feature`](../specifications/escalated-chargeback-takeover.feature)
- Rules: [`../policies/disputes-and-claims-handled-in-disputes-claims.md`](../policies/disputes-and-claims-handled-in-disputes-claims.md)
- Decisions: Management domain map, Decisions from review, "Where do card chargebacks end and disputes begin ...?" and "When does a card chargeback become a legal claim?"
- Cross-domain contracts it relies on: [`regulatory-compliance-advisory-to-disputes-claims-legal-advice-and-case-support`](../../../business-support/knowledge-catalog/contracts/regulatory-compliance-advisory-to-disputes-claims-legal-advice-and-case-support.md) (Business Support; advice in). The row "Revenue collection & billing operations to Disputes & claims" is carried by [`revenue-collection-billing-operations-to-disputes-claims-chargebacks-the-billing-provider-hands-back`](revenue-collection-billing-operations-to-disputes-claims-chargebacks-the-billing-provider-hands-back.md).

## Open questions

1. *Decided (steward survey, Product Team, Go-to-Market 17):* a taken-over chargeback is recorded through Lawsuit and claim intake, on the hand-back alone. The graph's candidate mode (AI-led and human-approved) still asks for a role holder's approval before effect, which the decision does not; the mode is for the graph to settle.
2. *Decided in part (same decision):* the lead may only send the file back for correction. Who corrects it is not stated.
3. What the hand-over must hold and who in a Product Team supplies the evidence (entry, open question 3).
4. No context-map rows for the account history, the continuing relationship or the books (entry, open question 4).
5. When a legal hold is requested for a taken-over chargeback (entry, open question 5).
6. Personal data in the claim (entry, open question 6).
7. Law, card network and consumer protection rules (entry, open question 7).
8. Guarantee 6 has no scenario.
9. `mgmt.not-ready.chargeback-takeover-not-accepted` and `mgmt.undecided.chargeback-claim-record-route` are no longer raised here (listed for retirement in the steward-survey knock-on notes for this domain).
