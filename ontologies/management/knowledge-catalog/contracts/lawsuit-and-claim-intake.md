---
id: mgmt:catalog/contract/lawsuit-and-claim-intake
status: accepted
steward: mgmt:role/disputes-and-claims-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/lawsuit-and-claim-intake
graph_nodes: [mgmt:capability/lawsuit-and-claim-intake]
sources:
  - mgmt:catalog/capability/lawsuit-and-claim-intake
  - mgmt:catalog/specification/lawsuit-and-claim-intake
  - mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims
  - bss:catalog/policy/who-may-request-a-legal-hold
  - bss:catalog/contract/legal-hold-handling
  - mgmt:catalog/contract/corporate-records-keeping
  - mgmt:catalog/contract/procurement-to-disputes-claims-contract-facts-for-a-vendor-claim
  - mgmt:catalog/contract/accounting-financial-reporting-to-disputes-claims-fraud-finding-that-caused-a-loss
  - bss:catalog/contract/regulatory-compliance-advisory-to-disputes-claims-legal-advice-and-case-support
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 15)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 7)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 13)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 17)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (R-01, mgmt4-073)
---

# Lawsuit and claim intake: capability contract

Promises the corporation that every lawsuit, claim or legal demand by or against it that reaches Disputes & claims is recorded there, that the legal hold it needs is requested directly from Records management & retention, and that Enterprise risk is told, each only once a role holder has confirmed it. It states no law. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A lawsuit or claim served on the corporation | The item and the fact of its receipt | Governance (`mgmt:capability/corporate-records-keeping`, Outputs; the registered agent and official mail), on the row Governance to Disputes & claims: served legal papers received through the registered agent, passed on the day received (third open register, mgmt3-043) | yes where the other party is a person: that party's identity; held in Disputes & claims | for a claim that is served |
| A claim referred or raised inside Durion | A failure by a supplier or another party; a chargeback the billing provider has handed back | Procurement (row "Procurement to Disputes & claims", below); Revenue collection & billing operations (context-map row "Chargebacks the billing provider hands back") | Open: yes where the other party is a person | for such a claim |
| The contract facts for a vendor claim | When a vendor issue with a corporate or shared vendor becomes a claim: the contract, its terms and the record of the issue | Procurement, handed over by the Corporate buyer (`hand-over-contract-facts` in `mgmt:capability/shared-vendor-contract-ownership` and `mgmt:capability/corporate-vendor-management`), on the row Procurement to Disputes & claims, "Contract facts for a vendor claim" (The Board, second confirmation cycle, C-19, 10 December 2026). Procurement decides nothing about the claim | no, unless a vendor is one person (open) | for a claim against a corporate or shared vendor |
| A customer dispute that has become a claim | That a customer disagreement has become a dispute or claim | Product Team, Customer success & accounts, straight to Disputes & claims (steward survey Risk & Compliance 15), on the row "Product Teams, Disputes & claims, A customer dispute that has become a claim" | Open: yes where the customer is a person | for such a claim |
| A claim by an employee or former employee | That an employee or former employee has brought a claim | Employment & separation (Human Resources), straight to Disputes & claims (steward survey Risk & Compliance 15), on the row Employment & separation to Disputes & claims | yes: held in Disputes & claims | for such a claim |
| A fraud finding that caused a loss | That a party owes the corporation for a loss found in an investigation | Accounting & financial reporting, straight to Disputes & claims (steward survey Risk & Compliance 15), on the row Accounting & financial reporting to Disputes & claims | Open | for such a claim |
| A contract-obligation question that has become a dispute | The whole matter: the question, the contract and what Contract support has advised so far | Business Support, Contract support (Legal domain), passed whole to Disputes & claims (steward survey, Business Support, Legal 7). Contract support continues only as dispute case support. On the row "An obligation question that became a dispute, passed whole" | Open: yes where the other party is a person | for such a dispute |
| A financing that has become a dispute | That a financing has become a dispute, handed over | New investor relations; Capital planning; Existing investor relations (context-map rows "A financing that has become a dispute, handed over"; open point 5, 9 December 2026) | *Proposed:* Open | for such a dispute |
| A first legal reading of the claim | What the claim is in law, as first read | Regulatory & compliance advisory (Business Support; `bss:capability/dispute-case-support`; context-map row "Legal advice and case support on disputes and litigation") | no | beside intake; intake does not wait for it (steward survey Risk & Compliance 15) |
| The confirmation of the claim record | That the accountable role holder has confirmed, or not accepted, the prepared record | Disputes and claims lead | no | before a claim is recorded |
| The confirmation of the legal hold request | That the accountable role holder has confirmed the prepared request | Disputes and claims lead | no | before a hold is requested |
| The Compliance officer's judgement on implication | Whether Accounting & financial reporting may be implicated, which Disputes & claims asks for before the hold is requested and which is recorded in the hold request; if it cannot be ruled out the Records manager places the hold, otherwise the Financial controller approves and places it (fourth open register, R-01, mgmt4-073; R-27) | Compliance officer (Compliance; same domain) | no | for a hold on finance records |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The prepared claim record, for confirmation | The claim as drafted; never the claim as recorded | Disputes and claims lead | yes where the other party is a person |
| The claim record | Who claims what against whom, how it arrived and when, and where its handling stands | Held in Disputes & claims; used by `mgmt:capability/outside-counsel-instruction`, `mgmt:capability/defence-direction` and `mgmt:capability/dispute-settlement-and-resolution` | yes where the other party is a person |
| The legal hold request | That the claim needs records preserved, and which | Records management & retention (Business Support; context-map row "Legal hold requests") | Open: yes where it names a person whose records are to be preserved |
| Notice of the claim to Enterprise risk | That a claim exists and what is at stake, for the insurers and the risk register | Enterprise risk (`mgmt:capability/insurance-programme-management`, `mgmt:capability/enterprise-risk-register`); same domain | no: the exposure, not the person |
| *Proposed.* The claim, as an obligation that may need a provision | That a claim may give rise to a provision | Accounting & financial reporting (`mgmt:capability/provision-and-liability-accounting`, Inputs). Open: no context-map row | no |

## Preconditions

1. A lawsuit, claim or legal demand by or against the corporation has reached Disputes & claims (entry, "Starts when"; scenario "A lawsuit or claim against the corporation is recorded once the role holder confirms it").
2. For a chargeback: the third-party billing provider has handed it back to Durion (scenario "A card chargeback is taken in only once the billing provider has handed it back"; policy, point 4).
3. To request a legal hold: the claim is recorded (scenario "A legal hold is requested directly from Records management & retention", Given).

## Guarantees

1. A claim that reaches Disputes & claims is recorded there once the accountable role holder has confirmed the prepared record, and its handling starts ("A lawsuit or claim against the corporation is recorded once the role holder confirms it").
2. Nothing is recorded as a claim, and no legal hold request leaves Disputes & claims, until the role holder has confirmed it ("Nothing is recorded or requested until the role holder has confirmed it"). One exception is decided: a chargeback the billing provider has handed back is recorded as a claim on the hand-back alone, and the lead may only send its file back for correction (`mgmt:catalog/contract/escalated-chargeback-takeover`, guarantees 1 and 2; steward survey, Product Team, Go-to-Market 17).
3. The legal hold a claim needs is requested directly from Records management & retention; what the hold covers is set there ("A legal hold is requested directly from Records management & retention"; `bss:catalog/contract/legal-hold-handling`, guarantee 1).
4. A claim is taken in whoever the other party is, and whether it is by or against the corporation ("A claim is taken in whoever the other party is"; policy, point 3).
5. A card chargeback the billing provider has not handed back is not taken in as a claim and stays in Revenue collection & billing operations ("A card chargeback is taken in only once the billing provider has handed it back").
6. Enterprise risk is told of every claim recorded (first scenario, second Then; graph, contributing role).
7. Intake decides nothing about the claim: it is not a view on liability, a direction of the defence or an agreement to anything. No scenario; it follows from the graph description.
8. Intake runs beside Business Support's first legal reading and does not wait for it ("Intake runs beside Legal's first reading"; steward survey Risk & Compliance 15).
9. A claim from Customer success & accounts, Employment & separation or Accounting & financial reporting comes straight to Disputes & claims and is taken in like any other ("A claim by an employee comes straight from Employment & separation"; steward survey Risk & Compliance 15).
10. A contract-obligation question that has become a dispute is taken in whole from Contract support, which keeps no part of it except dispute case support; it is taken in like any other claim ("A contract-obligation question that has become a dispute is taken in whole"; steward survey, Business Support, Legal 7).
11. Disputes & claims asks Records management & retention to lift only a hold Disputes & claims itself requested, through its own capabilities; a hold placed at another requester's request (Compliance, Legal) is never lifted at Disputes & claims' request (steward survey, Business Support, Data Management & Security 13). When a hold of its own is released is still open (open question 4). No scenario of its own.

## Error behaviour

Codes with the prefix `mgmt` are defined in the Management Team's [`errors.md`](errors.md). Codes marked *new* are proposed in this run's notes and are not there yet. No scenario covers the `undecided` ones; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A claim is asked for as recorded, or a hold as requested, and the role holder has not confirmed it | `mgmt.not-ready.claim-intake-not-confirmed` (*new*) | No claim is recorded and no request has gone (guarantee 2) | Takes the prepared record or request to the Disputes and claims lead |
| The role holder does not accept the prepared claim record or hold request | `mgmt.declined.claim-intake-not-accepted` (*new*) | The prepared record or request does not stand | Changes it and proposes it again |
| Something is asked of a claim that is not recorded | `mgmt.not-found.claim-not-found` (*new*) | Nothing is changed | Checks which claim is meant, or has it taken in |
| A chargeback is brought as a claim and the billing provider has not handed it back | `mgmt.declined.chargeback-not-handed-back` (*new*) | It is not taken in (guarantee 5) | Keeps it in Revenue collection & billing operations |
| A notice that opens a government inquiry or audit is brought as a claim | `mgmt.declined.matter-is-a-government-inquiry` (*new*) | It is not taken in as a claim | Takes it to Compliance |
| *Proposed.* A vendor issue, or a finding that a supplier owes the corporation, is brought for intake and whether it has become a claim must be decided (the hand-over once it is one is decided, C-19) | `mgmt.undecided.vendor-issue-to-claim-handover` (existing; meaning narrowed by the third open register, mgmt3-044) | The facts are kept as given; nothing is recorded as a claim on an assumed point | Stops and raises the open question (entry, open question 8) |
| *Proposed.* The claim is by an employee or former employee and what passes back to Employment & separation, beyond the claim itself, is needed (the row from Employment & separation is decided; steward survey Risk & Compliance 15) | `mgmt.undecided.claim-by-employee-or-former-employee` (*new*) | The claim is recorded; nothing about the person passes back to Employment & separation on an assumption | Stops and raises the open question (entry, open question 2) |
| *Proposed.* The claim's exposure is to reach Accounting & financial reporting and no agreed link carries it | `mgmt.undecided.claim-exposure-handover-to-accounting-not-agreed` (*new*) | Nothing is passed over an assumed link | Stops and raises the open question (entry, open question 3) |
| *Proposed.* The hold is to be released because the claim has ended | `mgmt.undecided.legal-hold-release-not-defined` (*new*, shared with `mgmt:catalog/contract/government-inquiry-response`) | The hold stays in place | Stops and raises the open question (entry, open question 4) |
| *Proposed.* What must be done by when after service depends on a US state or a Canadian province and the places involved are not listed | `mgmt.undecided.jurisdictions-not-listed` | No state or province is assumed | Stops and raises the open question |

Records management & retention raises its own codes on a legal hold request (Business Support Team's `errors.md`); they are not raised here. When a vendor issue becomes a claim, the Corporate buyer hands the contract facts over on the row Procurement to Disputes & claims (The Board, second confirmation cycle, C-19, 10 December 2026). `mgmt.undecided.vendor-issue-to-claim-handover` is raised here again, narrowed to the point that is still open, when a vendor issue or a finding that a supplier owes the corporation becomes a claim (third open register, mgmt3-044); it retires when that point is set. `mgmt.undecided.served-papers-handover-not-agreed` is no longer raised here and retires: the row Governance to Disputes & claims carries served legal papers received through the registered agent, passed on the day received (third open register, mgmt3-043).

## Rules enforced

- `mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims`: guarantees 1, 4 and 5 (points 1, 3 and 4), and guarantee 3 (point 5).
- `bss:catalog/policy/who-may-request-a-legal-hold`: guarantee 3 (Disputes & claims is a direct requester).
- `mgmt:catalog/policy/compliance-leads-every-government-inquiry`: the `declined` error for an inquiry.
- Guarantee 2 rests on the accepted entry, Exceptions, not on a catalog rule.
- No external constraint is enforced: no law on service, deadlines or preservation is in the RAG.

## Related capabilities

Edges inside `mgmt:journey/lawsuit-defence`, and only what the sources show.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Corporate records keeping (`mgmt:capability/corporate-records-keeping`) | triggers | Lawsuit and claim intake | A lawsuit or claim served on the corporation is forwarded on the day received (that contract, Outputs; graph edge), on the row Governance to Disputes & claims (third open register, mgmt3-043) |
| Lawsuit and claim intake | parallel_with | Dispute case support (`bss:capability/dispute-case-support`) | Both are used at stage 2; intake runs beside the first legal reading (guarantee 8; steward survey Risk & Compliance 15) |
| Lawsuit and claim intake | triggers | Legal hold handling (`bss:capability/legal-hold-handling`) | The legal hold request starts the hold (guarantee 3; that contract, precondition 1; context-map row) |
| Lawsuit and claim intake | triggers | Insurance programme management (`mgmt:capability/insurance-programme-management`) | Enterprise risk is told of the claim so that insurers are notified (guarantee 6; stage 4) |
| Lawsuit and claim intake | precedes | Enterprise risk register (`mgmt:capability/enterprise-risk-register`) | Order only: the exposure is recorded at stage 4 |
| Lawsuit and claim intake | precedes | Provision and liability accounting (`mgmt:capability/provision-and-liability-accounting`) | Order only: stage 4; no context-map row carries the claim to the books |

The `requires` edges from Outside counsel instruction, Defence direction and Dispute settlement and resolution to this capability are reported in their contracts.

## Links

- Capability entry: [`../capabilities/lawsuit-and-claim-intake.md`](../capabilities/lawsuit-and-claim-intake.md)
- Specification: [`../specifications/lawsuit-and-claim-intake.feature`](../specifications/lawsuit-and-claim-intake.feature)
- Rules: [`../policies/disputes-and-claims-handled-in-disputes-claims.md`](../policies/disputes-and-claims-handled-in-disputes-claims.md), [`who-may-request-a-legal-hold`](../../../business-support/knowledge-catalog/policies/who-may-request-a-legal-hold.md)
- Decisions: Management domain map, Decisions from review, "Who owns disputes and litigation ...?", "Where do card chargebacks end and disputes begin ...?", "When does a card chargeback become a legal claim?" and "Who may request a legal hold?"
- Cross-domain contracts it relies on: [`procurement-to-disputes-claims-contract-facts-for-a-vendor-claim`](procurement-to-disputes-claims-contract-facts-for-a-vendor-claim.md) (Procurement; C-19), [`accounting-financial-reporting-to-disputes-claims-fraud-finding-that-caused-a-loss`](accounting-financial-reporting-to-disputes-claims-fraud-finding-that-caused-a-loss.md) (Accounting & financial reporting) and [`regulatory-compliance-advisory-to-disputes-claims-legal-advice-and-case-support`](../../../business-support/knowledge-catalog/contracts/regulatory-compliance-advisory-to-disputes-claims-legal-advice-and-case-support.md) (Business Support; advice in). The row "Business Support Team, Disputes & claims, Legal hold requests" has no contract: which side writes it is open (`bss:catalog/contract/legal-hold-handling`, open question 7). The row "Revenue collection & billing operations to Disputes & claims" belongs with `mgmt:capability/escalated-chargeback-takeover`, which this journey does not use.

## Open questions

1. *Decided (third open register, mgmt3-043):* the row Governance to Disputes & claims carries served papers, passed on the day received; `mgmt.undecided.served-papers-handover-not-agreed` retires. No cross-domain contract is written for the row; it is Governance's to write, as the side that exposes the papers.
2. A claim by an employee or former employee (entry, open question 2). *Decided in part (steward survey Risk & Compliance 15):* it comes straight from Employment & separation; what passes back is not stated.
3. No context-map row for the claim's exposure to Accounting & financial reporting (entry, open question 3).
4. The release of the hold (entry, open question 4). No operation asks for a release.
5. What a legal hold request must hold, and which side writes the cross-domain contract for the row.
6. *Decided (steward survey Risk & Compliance 15):* intake runs beside the first legal reading and does not wait for it (guarantee 8).
7. Guarantee 7 has no scenario.
8. When a vendor issue, or a finding that a supplier owes the corporation, becomes a claim (policy point; third open register, mgmt3-044). The hand-over once it is one is decided (C-19).
