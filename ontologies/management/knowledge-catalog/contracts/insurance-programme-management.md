---
id: mgmt:catalog/contract/insurance-programme-management
status: accepted
steward: mgmt:role/enterprise-risk-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/insurance-programme-management
graph_nodes: [mgmt:capability/insurance-programme-management]
sources:
  - mgmt:catalog/capability/insurance-programme-management
  - mgmt:catalog/specification/insurance-programme-management
  - mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims
  - mgmt:catalog/contract/lawsuit-and-claim-intake
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 3)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 14)
---

# Insurance programme management: capability contract

Promises Disputes & claims and the corporation that a claim made against the corporation is notified to the insurer by a role holder's decision, that the notification and the insurer's answer are recorded in Enterprise risk and made known to Disputes & claims, and that the defence is not directed from here. Written for one journey: defending a lawsuit or claim (`mgmt:journey/lawsuit-defence`, stage 4); placing and renewing cover and risk surveys are named and left open. It states no law and no term of any insurance policy. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Notice of the claim to Enterprise risk | That a claim exists and what is at stake | Disputes & claims (`mgmt:capability/lawsuit-and-claim-intake`, Outputs); same domain | no: the exposure, not the person | to notify an insurer of a claim |
| Notice of a loss that may be insured | That a loss has occurred, from any incident or team, that may be covered by insurance (first-party losses and losses from incidents below emergency level included) | Any domain or team; a declared emergency (`mgmt:capability/emergency-declaration-and-coordination`, guarantee 4). Steward survey Risk & Compliance 3; no context-map row yet from the other teams | no: the loss, not the person | to notify an insurer of a loss |
| The policy's consent terms | What the policy requires before counsel is instructed or a settlement agreed on an insured claim | Enterprise risk (the policy as arranged with insurers); the terms themselves are not recorded | no | when a claim is insured |
| The coverage in force | Which cover the corporation holds, with which insurers, for which kinds of loss | Enterprise risk (this capability; arranged with insurers, external party). Open: who may bind cover | no | always |
| The decision that the insurer is notified | That the accountable role holder has decided the notification is made | Enterprise risk officer | no | before a notification |
| The insurer's answer | What the insurer says on the claim: whether it accepts it, what it covers, what it asks for | Insurers (external party, through Enterprise risk's anti-corruption layer). *Proposed:* Open: whether through a broker | *Proposed:* Open | after a notification |
| *Proposed.* What the insurer needs about the claim | Facts about the claim the insurer asks for | Disputes & claims (the claim record). Open: what may be passed when the other party is a person (entry, open question 6) | Open: yes where the other party is a person; the claim record is held in Disputes & claims | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The notification of the claim | That a claim has been made against the corporation, for the cover it falls under | Insurers (external party, through Enterprise risk's anti-corruption layer). *Proposed:* Open: whether through a broker | *Proposed:* Open, as the input |
| The record of the insurance claim | That the insurer was notified and when, what it answered, and where the insurance claim stands | Held in Enterprise risk | no |
| The insurer's position, for the defence | Whether the insurer accepts the claim and what it covers or asks for | Disputes and claims lead (Disputes & claims; same domain) | no |
| *Proposed.* The coverage in force | As the input | Enterprise risk (`mgmt:capability/enterprise-risk-register`, `mgmt:capability/risk-assessment-and-treatment`) | no |
| The consent check for an insured claim | What the policy's consent terms require of counsel and of a settlement on this claim | Disputes and claims lead (Disputes & claims; same domain), for `mgmt:capability/outside-counsel-instruction` and `mgmt:capability/dispute-settlement-and-resolution` | no |
| The conditions insurers require of hires | Insurers' conditions for conditions of employment | Talent acquisition (context-map row "Enterprise risk to Talent acquisition"; `enterprise-risk-to-talent-acquisition-conditions-required`), each with its source, by `hand-over-condition-required`; the conditions the risk position requires go on the same event from `mgmt:capability/risk-assessment-and-treatment` (second confirmation cycle, Q-031) | no |

## Preconditions

1. A claim against the corporation is recorded in Disputes & claims, and Enterprise risk has been told of it (`mgmt:catalog/contract/lawsuit-and-claim-intake`, guarantee 6; scenario "The insurer is notified of a claim made against the corporation"); or a loss that may be insured has been made known to Enterprise risk from any incident or team (steward survey Risk & Compliance 3; scenario "A loss that may be insured is taken in from any team or incident").
2. For the insurer's answer: the insurer has been notified of the claim (scenario "What the insurer answers is recorded and made known to Disputes & claims", Given).

## Guarantees

1. The insurer is notified of a claim only by the accountable role holder's decision, and every notification handed over is recorded in Enterprise risk ("The insurer is notified of a claim made against the corporation").
2. What the insurer answers is recorded with the insurance claim and made known to the Disputes and claims lead ("What the insurer answers is recorded and made known to Disputes & claims").
3. The insurance claim is handled in Enterprise risk; the defence is not directed, and nothing is settled, from here ("The insurance claim runs alongside the defence, which stays directed in Disputes & claims"; policy, point 1).
4. *Proposed.* A notification that could not be handed over is not recorded as made ("A notification is not recorded as made when it could not be handed over").
5. *Proposed.* No statement is made here that a claim is or is not covered except as the insurer's answer records it. No scenario; it follows from the provider being outside (graph).
6. This capability is the corporation's single insurer-facing capability: every notice of a loss that may be insured, from any incident or team and not only from a declared emergency or a claim, is taken in here, and nothing else in the corporation notifies an insurer ("A loss that may be insured is taken in from any team or incident"; steward survey Risk & Compliance 3).
7. Insurers' conditions for hires are passed to Talent acquisition from here, each with its source and none without it; the conditions the risk position requires are passed by Risk assessment and treatment itself, on the same event ("Insurers' conditions for hires reach Talent acquisition from Insurance programme management"; steward survey Risk & Compliance 3; second confirmation cycle, Q-031 and C-06 item 4, 10 December 2026).
8. Where a claim is insured, the policy's consent terms on counsel and settlement are checked here and made known to the Disputes and claims lead before counsel is instructed or a settlement agreed; the defence is still directed in Disputes & claims ("Counsel and settlement on an insured claim are checked against the policy's consent terms"; steward survey Risk & Compliance 14).

## Error behaviour

All codes are *new* unless marked, proposed in this run's notes and not yet in the Management Team's [`errors.md`](errors.md). No scenario covers the `undecided` ones; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A notification is asked for and no claim or loss has been made known to Enterprise risk | `mgmt.not-ready.claim-or-loss-not-made-known` | Nothing is notified (precondition 1) | Has the claim taken in (Disputes & claims) or the loss reported |
| A notification is asked for as made and the role holder has not decided it | `mgmt.not-ready.insurer-notification-not-decided` | Nothing is handed over (guarantee 1) | Takes it to the Enterprise risk officer |
| Something is asked of an insurance claim that is not recorded | `mgmt.not-found.insurance-claim-not-found` | Nothing is changed | Checks which claim is meant |
| No cover is recorded for the kind of loss | `mgmt.not-found.insurance-cover-not-recorded` | The absence is not a statement that the loss is uninsured | Asks the Enterprise risk officer |
| *Proposed.* The notification cannot be handed over, or the insurer or broker does not answer | `mgmt.provider-unavailable.insurer-or-broker-not-reached` | The notification is not recorded as made (guarantee 4) | Tries again; tells Disputes & claims that no answer has come |
| The defence is to be directed, or a settlement agreed, from here | `mgmt.not-permitted.defence-not-directed-from-enterprise-risk` | Nothing is directed or agreed (guarantee 3) | Takes it to Disputes & claims |
| *Proposed.* The policy's consent terms on counsel or settlement for an insured claim are not recorded, so they cannot be checked (guarantee 8) | `mgmt.undecided.insurer-control-of-defence` | Nothing is assumed | Stops and raises the open question (entry, open question 1) |
| *Proposed.* It must be known when the insurer must be notified, or what follows a late notification | `mgmt.undecided.insurer-notification-timing` | Nothing is assumed | Stops and raises the open question (entry, open question 3) |
| *Proposed.* The insurer declines the claim, reserves its position, or the claim is not covered | `mgmt.undecided.claim-not-covered-or-declined` | The answer is recorded and made known (guarantee 2); nothing else follows | Stops and raises the open question (entry, open question 4) |
| *Proposed.* Cover is to be bound, changed or renewed | `mgmt.undecided.insurance-cover-binding-authority` | No cover is bound here | Stops and raises the open question (entry, open question 2) |
| *Proposed.* Facts about a person are to reach the insurer | `mgmt.undecided.personal-data-to-insurer` | Open | Stops and raises the open question (entry, open question 6) |
| *Proposed.* The claim is a workers' compensation claim | `mgmt.undecided.workers-compensation-claim` (existing) | Open | Stops and raises the open question |
| An insurer's condition for hires is to be passed to Talent acquisition without its source | `mgmt.not-ready.condition-source-missing` (existing) | Nothing is passed on (guarantee 7) | Records the cover the condition comes from and hands it over again |

## Rules enforced

- `mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims`: guarantee 3 and its `not-permitted` error (point 1).
- Guarantee 1 rests on the decided scenario "The insurer is notified of a claim made against the corporation", not on a catalog rule.
- No external constraint is enforced: no law on insurance or on notifying an insurer is in the RAG, and no policy term is recorded.

## Related capabilities

Edges inside `mgmt:journey/lawsuit-defence`, and only what the sources show.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Lawsuit and claim intake (`mgmt:capability/lawsuit-and-claim-intake`) | triggers | Insurance programme management | Enterprise risk is told of the claim so that insurers are notified (precondition 1). Reported once, in that contract |
| Insurance programme management | parallel_with | Enterprise risk register (`mgmt:capability/enterprise-risk-register`) | Both are used at stage 4; no source orders them |
| Insurance programme management | parallel_with | Provision and liability accounting (`mgmt:capability/provision-and-liability-accounting`) | Both are used at stage 4; no source orders them |
| Insurance programme management | parallel_with | Defence direction (`mgmt:capability/defence-direction`) | The insurance claim runs alongside the defence (graph edges; guarantee 3) |
| Outside counsel instruction (`mgmt:capability/outside-counsel-instruction`) | requires | Insurance programme management | Where a claim is insured, counsel follows the policy's consent terms, checked here (steward survey Risk & Compliance 14). Replaces the earlier order-only `precedes`. Reported in that contract |
| Dispute settlement and resolution (`mgmt:capability/dispute-settlement-and-resolution`) | requires | Insurance programme management | Where a claim is insured, settlement follows the policy's consent terms, checked here (steward survey Risk & Compliance 14). Reported in that contract |
| Insurance programme management | precedes | Conditions of employment publication (`mgmt:capability/conditions-of-employment-publication`) | Condition: only where an insurer or the risk position requires a condition of employment. An insurer's condition is published before a hire is approved (third open register, mgmt3-027 and mgmt3-064 A). The `relates_to` edge stays. Edge for the steward |

## Links

- Capability entry: [`../capabilities/insurance-programme-management.md`](../capabilities/insurance-programme-management.md)
- Specification: [`../specifications/insurance-programme-management.feature`](../specifications/insurance-programme-management.feature)
- Rules: [`../policies/disputes-and-claims-handled-in-disputes-claims.md`](../policies/disputes-and-claims-handled-in-disputes-claims.md)
- Decisions: Management domain map, "Responsibilities confirmed in review" (Insurance: Enterprise risk); Decisions from review, "How do insurers' requirements reach the published conditions of employment?"
- Cross-domain contracts it relies on: none in this journey. [`enterprise-risk-to-talent-acquisition-conditions-required`](enterprise-risk-to-talent-acquisition-conditions-required.md) carries the conditions insurers require (guarantee 7; this capability is its source for insurers' conditions, Q-031); this journey does not use it. Insurers are an external party, not a domain.

## Open questions

1. *Decided in principle (steward survey Risk & Compliance 14):* counsel and settlement on an insured claim follow the policy's consent terms, checked here (guarantee 8). The terms themselves depend on policy wording, which is not recorded (entry, open question 1).
2. The notice of a loss from another team (steward survey Risk & Compliance 3) now crosses the teams' rows "Notice of a loss that may be insured" (Management context map, Product Teams, Business Support Team and Technical Team tables). Insurers' conditions reach Talent acquisition through the command `hand-over-condition-required` (confirmed by The Board, second confirmation cycle, C-06 item 4, Q-031, 10 December 2026), on `enterprise-risk-to-talent-acquisition-conditions-required`.
3. Who may bind cover (entry, open question 2). No operation binds, changes or renews cover; the coverage in force is recorded as arranged.
4. When and how an insurer must be notified (entry, open question 3).
5. A claim that is not covered or is declined (entry, open question 4).
6. Whether a broker stands between Enterprise risk and the insurer, and how it is engaged and paid (entry, open question 5).
7. Personal data in what reaches the insurer (entry, open question 6).
8. The contract covers claims in one journey only; placing and renewing cover and risk surveys have no scenarios here.
9. Guarantee 5 has no scenario; guarantee 4 rests on a @proposed scenario.
