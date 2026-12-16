---
id: mgmt:catalog/contract/defence-direction
status: accepted
steward: mgmt:role/disputes-and-claims-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/defence-direction
graph_nodes: [mgmt:capability/defence-direction]
sources:
  - mgmt:catalog/capability/defence-direction
  - mgmt:catalog/specification/defence-direction
  - mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims
  - mgmt:catalog/contract/lawsuit-and-claim-intake
  - mgmt:catalog/contract/outside-counsel-instruction
  - mgmt:catalog/contract/insurance-programme-management
  - bss:catalog/contract/regulatory-compliance-advisory-to-disputes-claims-legal-advice-and-case-support
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 13)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 14)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 15)
---

# Defence direction: capability contract

Promises the corporation that the defence of a claim against it is conducted by outside counsel on direction given in Disputes & claims by a role holder, that what counsel advises and does is recorded with the claim, that Business Support supports and does not direct, and that nothing is agreed with the other party here. It states no law. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The claim record | Who claims what against whom, and where its handling stands | Disputes & claims (`mgmt:capability/lawsuit-and-claim-intake`) | yes where the other party is a person; held in Disputes & claims | always |
| That outside counsel is instructed | Which counsel acts for the corporation in the claim | Disputes & claims (`mgmt:capability/outside-counsel-instruction`) | no: the firm, not a person | always in this journey. *Proposed:* Open: elsewhere (entry, open question 7) |
| The decision on how the case is run | The direction the accountable role holder gives | Disputes and claims lead (`mgmt:role/disputes-and-claims-coordinator`) | no | before any direction is handed over |
| Counsel's advice and report | Advice, representation and what has happened in the case | External legal counsel (external party, through Disputes & claims' anti-corruption layer; context map) | Open: depends on the case | as the case runs |
| Legal advice and case support | Contract history and earlier advice the case needs; once counsel is instructed the case analysis is counsel's (steward survey Risk & Compliance 15) | Business Support Team (context-map row "Legal advice and case support on disputes and litigation"; `bss:capability/dispute-case-support`) | Open | when asked for |
| *Proposed.* The records the case needs | Company records under the legal hold, as produced | Records management & retention (Business Support; `bss:capability/records-production`). Open: no context-map row | Open: depends on the records | when the case calls for them |
| *Proposed.* The insurer's position | Whether the insurer accepts the claim and what it covers or asks for | Enterprise risk (`mgmt:capability/insurance-programme-management`, Outputs); same domain | no | when the claim is insured |
| The consent check for an insured claim | What the policy's consent terms require of the defence | Enterprise risk (`mgmt:capability/insurance-programme-management`, guarantee 8; steward survey Risk & Compliance 14) | no | when the claim is insured, before a direction the terms cover |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The direction to counsel | How the corporation wants the case run | External legal counsel (external party, through the anti-corruption layer) | Open: depends on the case |
| The record of the case | The directions given, counsel's advice and reports, and where the case stands | Held in Disputes & claims, with the claim record | yes where the other party is a person |
| The request for case support | What Business Support's Legal domain is asked to supply | Business Support Team (context-map row) | Open |
| *Proposed.* The request for records | Which records the case needs | Records management & retention (Business Support). Open: no context-map row | Open |
| *Proposed.* Provisions and costs arising from the case | That the exposure or the costs have changed | Accounting & financial reporting (`mgmt:capability/provision-and-liability-accounting`). Open: no context-map row | no |
| The matter, for its end | That the case has reached a settlement, a judgment or a withdrawal that would end it | Disputes & claims (`mgmt:capability/dispute-settlement-and-resolution`) | as the claim record |

## Preconditions

1. A claim against the corporation is recorded in Disputes & claims (`mgmt:catalog/contract/lawsuit-and-claim-intake`, guarantee 1; scenario "Outside counsel conducts the defence on the direction given in Disputes & claims", first Given).
2. Outside counsel has been instructed for the claim (`mgmt:capability/outside-counsel-instruction`; same scenario, second Given).

## Guarantees

1. Direction reaches outside counsel only by the accountable role holder's decision, and every direction handed over is recorded with the claim ("Outside counsel conducts the defence on the direction given in Disputes & claims"; policy, points 1 and 6).
2. What outside counsel advises and reports is recorded with the claim, for the role holder to work with ("What outside counsel advises and does comes back and is recorded"; policy, point 6).
3. How the case is run is decided in Disputes & claims; what Business Support supplies supports the case and directs nothing ("Business Support's Legal domain supports the case and does not direct it"; policy, point 2).
4. Nothing is agreed with the other party here: a settlement, a judgment or a withdrawal that would end the case is passed to dispute settlement and resolution ("Bringing the dispute to its end is passed to dispute settlement and resolution").
5. No legal judgement is given here in place of counsel's: the capability records and passes on counsel's advice and makes none of its own. No scenario; it follows from the policy, point 6, and the graph's provider.
6. Once counsel is instructed, the case rests on counsel's analysis; Business Support's Legal domain supplies history and earlier advice ("Once counsel is instructed the case rests on counsel's analysis"; steward survey Risk & Compliance 15).
7. For an insured claim, a direction the policy's consent terms cover is given only after they have been checked through Insurance programme management, and follows them (steward survey Risk & Compliance 14). No scenario here; scenarios are in Outside counsel instruction and Dispute settlement and resolution.
8. A decision to pursue, settle or withdraw is not taken here; it is passed on, and is decided in Disputes & claims within delegated limits, by the CEO above a limit, by the board for a material matter (steward survey Risk & Compliance 13; `mgmt:catalog/contract/dispute-settlement-and-resolution`, guarantee 6).

## Error behaviour

All codes are *new* unless marked, proposed in this run's notes and not yet in the Management Team's [`errors.md`](errors.md). No scenario covers the `undecided` ones; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Direction is asked for a claim that is not recorded | `mgmt.not-found.claim-not-found` (new with `mgmt:catalog/contract/lawsuit-and-claim-intake`) | Nothing is handed over | Has the claim taken in |
| Direction is to be handed over and no outside counsel is instructed for the claim | `mgmt.not-ready.outside-counsel-not-instructed` | Nothing is handed over (precondition 2) | Has counsel instructed (Outside counsel instruction) |
| Direction is to be handed over and the role holder has not decided it | `mgmt.not-ready.case-direction-not-decided` | Nothing reaches counsel (guarantee 1) | Takes it to the Disputes and claims lead (`mgmt:role/disputes-and-claims-coordinator`) |
| Someone outside Disputes & claims is to direct the defence | `mgmt.not-permitted.defence-directed-outside-disputes-claims` | No direction is handed over from elsewhere (guarantee 3) | Brings what they have to Disputes & claims |
| Something is to be agreed with the other party as part of directing the defence | `mgmt.declined.settlement-not-agreed-in-defence-direction` | Nothing is agreed (guarantee 4) | Takes it to dispute settlement and resolution |
| *Proposed.* Outside counsel does not act or does not report | `mgmt.provider-unavailable.outside-counsel-not-delivering` | The record shows what was handed over and that nothing has come back | Open: takes it up under the engagement (Outside counsel instruction) |
| *Proposed.* The dollar value of the delegated limit a decision is measured against is needed and not yet set (the limit is 1% of the annual operating budget per matter, fourth open register P-01; its dollar value is worked out at each yearly budget approval, the first at the first operating budget, fifth open register P-01) | `mgmt.undecided.settlement-decision-authority` | Nothing is assumed (guarantee 8) | Stops and raises the open question (entry, open question 1) |
| *Proposed.* The claim is insured and the policy's consent terms are not recorded, so they cannot be checked (guarantee 7) | `mgmt.undecided.insurer-control-of-defence` (new with `mgmt:catalog/contract/insurance-programme-management`) | Nothing is assumed | Stops and raises the open question (entry, open question 2) |
| *Proposed.* Records are needed for the case and no agreed link carries the request or the records | `mgmt.undecided.case-records-handover-not-agreed` | Nothing is taken over an assumed link | Stops and raises the open question (entry, open question 3) |
| *Proposed.* Provisions or costs are to reach Accounting & financial reporting and no agreed link carries them | `mgmt.undecided.claim-exposure-handover-to-accounting-not-agreed` (new with `mgmt:catalog/contract/lawsuit-and-claim-intake`) | Nothing is passed over an assumed link | Stops and raises the open question (entry, open question 4) |
| *Proposed.* A step in the case depends on a US state or a Canadian province and the places involved are not listed | `mgmt.undecided.jurisdictions-not-listed` (existing) | No state or province is assumed | Stops and raises the open question |

## Rules enforced

- `mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims`: guarantees 1 and 3 (points 1 and 2) and guarantees 2 and 5 (point 6).
- Guarantee 1 also rests on the graph's mode (candidate).
- No external constraint is enforced: no court rule, deadline or rule of privilege is in the RAG.

## Related capabilities

Edges inside `mgmt:journey/lawsuit-defence`, and only what the sources show.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Defence direction | requires | Lawsuit and claim intake (`mgmt:capability/lawsuit-and-claim-intake`) | Precondition 1 holds only because intake recorded the claim |
| Defence direction | requires | Outside counsel instruction (`mgmt:capability/outside-counsel-instruction`) | Precondition 2 holds only because counsel was instructed (stage 5 before stage 6) |
| Defence direction | parallel_with | Dispute case support (`bss:capability/dispute-case-support`) | Both are used at stage 6; Business Support supports the case as it runs (context-map row) |
| Defence direction | parallel_with | Records production (`bss:capability/records-production`) | Both are used at stage 6; no context-map row carries the request or the records |
| Defence direction | precedes | Dispute settlement and resolution (`mgmt:capability/dispute-settlement-and-resolution`) | The matter is passed on for its end (guarantee 4; stage 6 before stage 7) |

`Insurance programme management parallel_with Defence direction` is reported in that contract.

## Links

- Capability entry: [`../capabilities/defence-direction.md`](../capabilities/defence-direction.md)
- Specification: [`../specifications/defence-direction.feature`](../specifications/defence-direction.feature)
- Rules: [`../policies/disputes-and-claims-handled-in-disputes-claims.md`](../policies/disputes-and-claims-handled-in-disputes-claims.md)
- Decisions: Management domain map, Decisions from review, "Who owns disputes and litigation ...?", "Which Management subdomain holds disputes and litigation?" and "Does the Management Team get its legal advice in-house or from an outside expert service?"
- Cross-domain contracts it relies on: [`regulatory-compliance-advisory-to-disputes-claims-legal-advice-and-case-support`](../../../business-support/knowledge-catalog/contracts/regulatory-compliance-advisory-to-disputes-claims-legal-advice-and-case-support.md) (Business Support Team, draft), for the row "Business Support Team, Disputes & claims, Legal advice and case support on disputes and litigation"; Business Support owns what is exposed. External legal counsel is an external party, not a domain.

## Open questions

1. *Decided (steward survey Risk & Compliance 13):* who decides to settle and the board's part (guarantee 8). The limits are not set (entry, open question 1). The contract passes the matter on and decides nothing.
2. *Decided in principle (steward survey Risk & Compliance 14):* the defence of an insured claim follows the policy's consent terms (guarantee 7); the terms are not recorded (entry, open question 2).
3. No context-map row for records for the case (entry, open question 3). The request for records stays open.
4. No context-map row for provisions and costs (entry, open question 4).
5. Which Business Support subdomain supplies the contract history (entry, open question 5).
6. What follows when counsel does not deliver, or disagrees with the direction.
7. Privilege with AI assistance and with material from other subdomains (entry, open question 8).
8. Guarantee 5 has no scenario; guarantee 1 rests in part on a candidate mode.
