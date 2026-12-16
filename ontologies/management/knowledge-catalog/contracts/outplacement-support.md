---
id: mgmt:catalog/contract/outplacement-support
status: accepted
steward: mgmt:role/employment-and-separation-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/outplacement-support
graph_nodes: [mgmt:capability/outplacement-support]
sources:
  - mgmt:catalog/capability/outplacement-support
  - mgmt:catalog/specification/outplacement-support
  - mgmt:catalog/invariant/only-management-ends-employment
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 4)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 18)
---

# Outplacement support: capability contract

Promises anyone Durion separates that help to find the next work is offered, with an outside provider engaged in advance, under an arrangement a role holder has approved for that departure, and promises the Management Team that the arrangement contracts nobody and decides nothing about the separation (steward survey Human Resources 4 and 18).

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The departing employee | The person's identity and that the departure is established | Employment & separation (in a collective separation: termination decision and execution); held there | yes | always |
| The contracted outplacement provider | That a provider, chosen in Organizational well-being, is under contract, engaged in advance, and what the contract covers (steward survey Human Resources 18) | Procurement, which holds the contract. *Proposed:* Open: no context-map row links Procurement and Employment & separation | no | always |
| *Proposed.* Whether the person takes up the help | The departing employee's own choice | The departing employee. Open: how it is asked (entry, open question 3) | yes | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The proposed arrangement, and the approved one | For one departure: that help is arranged, and with what scope. *Proposed:* Open: the scope (entry, open question 1) | Employment and separation officer; held in Employment & separation | yes |
| The departing employee, handed over to the provider | The person's identity. *Proposed:* Open: which further facts (entry, open question 3) | External party: outplacement provider. *Proposed:* Open: not in the context map | yes |
| What comes back from the provider | *Proposed:* That the help has started, or could not be given. Open: anything further (entry, open question 4) | Employment & separation | yes |
| *Proposed.* That a person is in transition support | A fact about the departure | Organizational well-being (graph edge) | yes |

## Preconditions

1. The person's departure is established; in a collective separation, a decision to terminate is recorded for the person (`mgmt:capability/termination-decision`, contract guarantee 4; "Help to find the next work is arranged for a departing employee").
2. An outplacement provider, chosen in Organizational well-being, has been contracted through Procurement in advance (graph edge to Procurement; "The outplacement provider is chosen and engaged in advance"; steward survey Human Resources 18).

## Guarantees

1. *Proposed.* An arrangement takes effect only when the accountable role has approved it for that departure; until then nobody is handed over to the provider ("An arrangement takes effect only when a role holder has approved it"; graph mode reason, candidate).
2. The help is given by an outside provider chosen in Organizational well-being and contracted, in advance, through Procurement; this capability chooses and contracts no provider ("The outplacement provider is chosen and engaged in advance").
3. The arrangement ends nobody's employment and changes no termination decision ("Arranging help decides nothing about the separation").
4. What comes back from the provider is recorded in Employment & separation ("Help to find the next work is arranged for a departing employee").
5. *Proposed.* A departing employee's identity leaves Human Resources only to the contracted provider and only under an approved arrangement (entry, Rules it depends on; no scenario; how "personal data stays inside this domain" fits an outside provider is open).
6. Anyone Durion separates is offered outplacement, not only people separated in a collective measure ("Outplacement is offered to anyone Durion separates"; steward survey Human Resources 4).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Help is asked for a person whose departure is not established | `mgmt.not-ready.departure-not-established` | No arrangement is proposed | Waits for the departure to be established |
| No outplacement provider is contracted (providers are engaged in advance, so this is a failure of that arrangement) | `mgmt.not-ready.no-outplacement-provider-contracted` | Nobody is handed over (guarantee 2) | Tells Organizational well-being, which chooses a provider for Procurement to contract. Open: what the person is told meanwhile |
| *Proposed.* A hand-over is asked for and the arrangement is not approved | `mgmt.not-ready.outplacement-arrangement-not-approved` | Nobody is handed over (guarantee 1) | Takes the arrangement to approval |
| *Proposed.* The approver declines the proposed arrangement | `mgmt.declined.outplacement-arrangement-not-approved` | The arrangement does not stand | Changes the proposal and proposes again |
| *Proposed.* The provider does not deliver the help, or is late | `mgmt.provider-unavailable.outplacement-support-not-delivered` | Nothing is recorded as help given. Open: what then happens | Asks the provider again; who takes it up when that fails is open |
| *Proposed.* The departing employee does not take up the help | `mgmt.withdrawn.outplacement-not-taken-up` | Nobody is handed over against their choice. Open: whether the offer stays open | Open |
| *Proposed.* Whether a person who resigns or retires is offered the help, or with what scope, for how long or at whose cost, is asked | `mgmt.undecided.outplacement-eligibility-and-scope` | Nothing is assumed beyond guarantee 6 | Stops and raises the open question (entry, open questions 1 and 5) |
| *Proposed.* Which facts about the person may be handed to the provider, and on what basis, is asked | `mgmt.undecided.personal-data-to-outplacement-provider` | Nothing beyond the person's identity is handed over | Stops and raises the open question (entry, open question 3) |

## Rules enforced

- `mgmt:catalog/invariant/only-management-ends-employment`: guarantee 3.
- Buying for the corporation sits in Procurement (Management domain map; no catalog rule from this side): precondition 2 and guarantee 2.
- "Personal data stays inside this domain" (Management domain map; no catalog entry): guarantee 5, as far as it can be read for an outside provider.
- No external constraint is enforced: no law on outplacement or on passing a departing employee's data to a provider is in the RAG.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Outplacement support | requires | Corporate purchasing (`mgmt:capability/corporate-purchasing`) | Precondition 2 holds only because a provider has been contracted in Procurement (graph edge "contracting of any outside outplacement provider"; `mgmt:journey/collective-separation`, stage 7) |
| Outplacement support | parallel_with | Well-being programmes (`mgmt:capability/well-being-programmes`) | Same stage of the journey; graph edge to Organizational well-being, "support for the people affected during the transition" |
| Outplacement support | precedes | Offboarding (`mgmt:capability/offboarding`) | Order of the journey only (stages 7 and 8) |

The edge from termination execution to this capability is in that contract.

## Links

- Capability entry: [`../capabilities/outplacement-support.md`](../capabilities/outplacement-support.md)
- Specification: [`../specifications/outplacement-support.feature`](../specifications/outplacement-support.feature)
- Rules: [`../invariants/only-management-ends-employment.md`](../invariants/only-management-ends-employment.md)
- Decisions: Management domain map, Decisions from review: "Who owns people strategy, workforce planning, collective redundancy and outplacement?"; "How is a capability's degree of automation recorded?"
- Cross-domain contracts it relies on: none. No context-map row links Employment & separation with Procurement or with an outplacement provider, so none could be written.

## Open questions

1. Two hand-overs cross a boundary with no context-map row: the request to Procurement and the contracted provider back; the departing employee to an outside outplacement provider and what comes back. Reported, not invented.
2. Precondition 1 says "established" because the sources do not say which departures qualify (entry, open question 1).
3. That what comes back is recorded is decided (guarantee 4); what the provider reports back is not recorded (entry, open question 4).
4. Whether the precondition on a contracted provider means a standing contract or one made for each measure: not recorded; it is Procurement's side (`mgmt-shared-operations`).
5. The hand-over to Organizational well-being stays inside Human Resources; what it carries is open (entry, open question 7).
