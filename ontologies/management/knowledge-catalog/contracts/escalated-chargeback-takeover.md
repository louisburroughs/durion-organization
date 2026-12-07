---
id: mgmt:catalog/contract/escalated-chargeback-takeover
status: draft
steward: TBD
version: 0.1.0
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
---

# Escalated chargeback takeover: capability contract

Promises Revenue collection & billing operations and the Product Teams that a card chargeback or payment dispute which the third-party billing provider has handed back to Durion is recorded as a claim through Lawsuit and claim intake on the hand-back alone, with its evidence and history, and is handled from then on as a claim; that the Disputes and claims coordinator may only send the file back for correction; that the books change at the claim's outcome; and that a chargeback not handed back is never taken over (steward survey, Product Team, Go-to-Market 17). Written for `pt:journey/customer-dispute-referral`, stage 2. It states no law. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The handed-back chargeback | That the third-party billing provider has handed a chargeback or payment dispute back to Durion, with the evidence gathered and its history | Revenue collection & billing operations (context-map row "Chargebacks the billing provider hands back"; `mgmt:capability/payment-dispute-handling`) | yes: may identify the cardholder or the customer's people; held in Revenue collection & billing operations, then in Disputes & claims | always |
| The history of the customer's account | What the account relationship shows about the disputed payment | Customer success & accounts (Product Team; graph). Open: no context-map row (entry, open question 4) | Open: may identify the customer's people | Open |
| Advice on whether and how the payment dispute stands as a legal claim | A legal reading | Regulatory & compliance advisory (Business Support; context-map row "Legal advice and case support on disputes and litigation") | no | when advice is needed |
| The acceptance of the takeover | That the accountable role holder has accepted, or not, the prepared claim file | Disputes and claims coordinator | no | before the chargeback stands as a claim |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The prepared claim file, for acceptance | The evidence and history assembled; never the claim as taken over | Disputes and claims coordinator | yes, as the input |
| The taken-over claim | That the chargeback stands as a legal claim in Disputes & claims, with its evidence and history, and is handled from then on as a claim | Held in Disputes & claims; used by Defence direction and Dispute settlement and resolution (same subdomain). Open: whether through Lawsuit and claim intake's claim record (entry, open question 1) | yes, as the input |
| The return of a prepared file not accepted | That the file does not stand and why | Open: what not accepting means (entry, open question 2) | no |
| The reversed revenue and the costs of the claim | What the books must show | Accounting & financial reporting (graph). Open: no context-map row (entry, open question 4) | no |

## Preconditions

1. The third-party billing provider has handed the chargeback back to Durion, and Revenue collection & billing operations has handed it to Disputes & claims with the evidence gathered (`mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims`, point 4; context-map row; scenario "A chargeback the billing provider hands back is taken over as a legal claim", Given).
2. For the chargeback to stand as a claim: the Disputes and claims coordinator has accepted the takeover (scenario "Nothing stands as a claim before the coordinator accepts the takeover"; graph mode reason).
3. For reading a taken-over claim: the takeover has been accepted.

## Guarantees

1. A chargeback that the billing provider has handed back, and that Revenue collection & billing operations has handed over, stands as a legal claim in Disputes & claims with its evidence and history once the coordinator has accepted it, and is handled from then on as a claim ("A chargeback the billing provider hands back is taken over as a legal claim").
2. Nothing stands as a claim before the coordinator accepts the takeover; an AI agent assembles the claim file and accepts nothing ("Nothing stands as a claim before the coordinator accepts the takeover"; graph mode reason, a candidate).
3. A chargeback the billing provider has not handed back is not taken over and stays with Revenue collection & billing operations ("A chargeback the billing provider has not handed back is not taken over"; policy, point 4).
4. A card chargeback reaches Disputes & claims only by this takeover, never through a Product Team's dispute referral ("A card chargeback reaches Disputes & claims only by takeover, not by a team's dispute referral"; `pt:catalog/contract/customer-dispute-referral`, guarantee 3).
5. Business Support advises on the taken-over claim and supports it; the claim is still handled in Disputes & claims ("Business Support advises on the taken-over claim and does not run it"; policy, point 2).
6. Taking over decides nothing about the claim's merits, settles nothing and enters nothing in the books; the defence, the end of the claim and the recording of the reversed revenue and costs sit in Defence direction, Dispute settlement and resolution and Accounting & financial reporting (graph description and relates_to; `mgmt:journey/escalated-chargeback`, stages 4 and 5). No scenario: it follows from where those responsibilities sit.
7. Nothing is invented where the claim record's route, the meaning of not accepting, the hand-over's content or a link with no context-map row is not recorded: the work stops on the open question (entry, open questions 1 to 4).

## Error behaviour

All codes are *new*, proposed in this run's notes, except where marked existing.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A chargeback is brought for takeover and the billing provider has not handed it back | `mgmt.declined.chargeback-not-handed-back` (existing) | It is not taken over (guarantee 3) | Keeps it in Revenue collection & billing operations |
| A handed-back chargeback arrives without the evidence gathered | `mgmt.not-ready.chargeback-handover-without-evidence` | No claim file is assembled; nothing stands as a claim | Asks Revenue collection & billing operations for the evidence gathered |
| The claim is asked for, or relied on, before the coordinator has accepted the takeover | `mgmt.not-ready.chargeback-takeover-not-accepted` | Nothing stands as a claim (guarantee 2) | Takes the claim file to the Disputes and claims coordinator |
| The coordinator does not accept the prepared claim file | `mgmt.declined.chargeback-claim-file-not-accepted` | The file does not stand; nothing stands as a claim | Corrects the file and proposes it again. Whether a refusal beyond that is possible is open (entry, open question 2) |
| An AI agent, or no person, is to accept a takeover | `mgmt.not-permitted.chargeback-takeover-only-by-a-person` | Nothing is accepted (guarantee 2) | Brings the claim file to the Disputes and claims coordinator |
| Something is asked of a taken-over claim that does not exist | `mgmt.not-found.claim-not-found` (existing) | Nothing is returned or changed | Checks which claim is meant |
| It must be known whether the claim is recorded through Lawsuit and claim intake | `mgmt.undecided.chargeback-claim-record-route` | The claim file is kept as accepted; no claim record is assumed | Stops and raises the open question (entry, open question 1) |
| The customer's account history is to come from a Product Team and no agreed link carries it | `mgmt.undecided.customer-account-history-link-not-agreed` | Nothing is passed over an assumed link | Stops and raises the open question (entry, open question 4) |
| The reversed revenue and the costs of the claim are to reach Accounting & financial reporting and no agreed link carries them | `mgmt.undecided.claim-exposure-handover-to-accounting-not-agreed` (existing) | Nothing is passed over an assumed link | Stops and raises the open question (entry, open question 4) |
| What must be done depends on a US state or a Canadian province and the places involved are not listed | `mgmt.undecided.jurisdictions-not-listed` (existing) | No state or province is assumed | Stops and raises the open question (entry, open question 7) |

## Rules enforced

- `mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims`: guarantees 1 and 3 (point 4), guarantee 5 (point 2), and where the claim is handled (points 1 and 3).
- Guarantee 2 rests on the graph's candidate mode, not on a catalog rule. Guarantee 4 rests on the same decision as point 4, stated from the Product Team's side in `pt:catalog/contract/customer-dispute-referral`.
- No external constraint is enforced: no law or card network rule on chargebacks is in the RAG.

## Related capabilities

Edges inside `pt:journey/customer-dispute-referral`, only where the sources show them.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Escalated chargeback takeover | requires | Payment dispute handling (`mgmt:capability/payment-dispute-handling`) | Precondition 1 holds only because Revenue collection & billing operations, in that capability, handed the chargeback over with the evidence gathered (context-map row; graph relates_to; both in stage 2) |
| Escalated chargeback takeover | precedes | Dispute settlement and resolution (`mgmt:capability/dispute-settlement-and-resolution`) | Stage 2 before stage 5. Not `requires`: that contract's precondition 1 rests on a claim recorded by Lawsuit and claim intake, and whether a taken-over chargeback is recorded there is open (entry, open question 1) |

Not reported as edges: Customer dispute referral (Product Team) and Lawsuit and claim intake are the other route, for a dispute that is not a card chargeback; the two routes are alternatives, not ordered (guarantee 4). The legal hold capabilities of stage 4 are not ordered after this one: nothing says when a hold is requested for a taken-over chargeback (entry, open question 5).

## Links

- Capability entry: [`../capabilities/escalated-chargeback-takeover.md`](../capabilities/escalated-chargeback-takeover.md)
- Specification: [`../specifications/escalated-chargeback-takeover.feature`](../specifications/escalated-chargeback-takeover.feature)
- Rules: [`../policies/disputes-and-claims-handled-in-disputes-claims.md`](../policies/disputes-and-claims-handled-in-disputes-claims.md)
- Decisions: Management domain map, Decisions from review, "Where do card chargebacks end and disputes begin ...?" and "When does a card chargeback become a legal claim?"
- Cross-domain contracts it relies on: [`regulatory-compliance-advisory-to-disputes-claims-legal-advice-and-case-support`](../../../business-support/knowledge-catalog/contracts/regulatory-compliance-advisory-to-disputes-claims-legal-advice-and-case-support.md) (Business Support; advice in). The row "Revenue collection & billing operations to Disputes & claims" has no contract yet; it belongs on the Revenue collection & billing operations side.

## Open questions

1. Whether a taken-over chargeback is recorded through Lawsuit and claim intake, or this capability makes the claim record (entry, open question 1).
2. What not accepting a takeover means (entry, open question 2).
3. What the hand-over must hold and who in a Product Team supplies the evidence (entry, open question 3).
4. No context-map rows for the account history, the continuing relationship or the books (entry, open question 4).
5. When a legal hold is requested for a taken-over chargeback (entry, open question 5).
6. Personal data in the claim (entry, open question 6).
7. Law, card network and consumer protection rules (entry, open question 7).
8. Guarantee 6 has no scenario; guarantee 2 rests on a candidate mode.
