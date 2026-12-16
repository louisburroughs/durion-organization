---
id: tech:catalog/contract/technology-transfer-support
status: accepted
steward: tech:role/portability-method-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/technology-transfer-support
graph_nodes: [tech:capability/technology-transfer-support]
sources:
  - tech:catalog/capability/technology-transfer-support
  - tech:catalog/specification/technology-transfer-support
  - tech:catalog/contract/technology-portability-migration-methods-to-product-engineering-technology-transfer-support
  - tech:catalog/contract/cross-team-migration-method
  - mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management
  - mgmt:catalog/contract/mandatory-cross-team-change-coordination
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 4)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 8)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 9)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 12)
---

# Technology transfer support: capability contract

Promises a Product Team moving its own application to another technology, or applying the method for a declared mandatory change, guidance from a person holding the Portability method steward role when it asks; and promises that the team keeps the work and the choices, and that support approves, requires, runs and tracks nothing. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The team's request for help | That a Product Team asks for help with its transfer or with applying the method | Product engineering, Product Team (row "technology transfer support"; cross-domain contract) | no | always |
| The team's decision to transfer | That the team has decided, by its own consensus, to move its application to another technology | Product engineering, Product Team (`tech:journey/product-technology-transfer-support`, stage 1) | no | for a team's own transfer |
| The method supplied for the change | The method for a declared mandatory change | Cross-team migration method, same subdomain (`tech:catalog/contract/cross-team-migration-method`, guarantee 1) | no | for a mandatory change |
| A migration method | A drafted or decided migration method that may fit the transfer | Migration method development, same subdomain (`tech:journey/product-technology-transfer-support`, stage 2) | no | for a team's own transfer, when one exists |
| *Proposed.* Migration guidance on a model change | Guidance when a model a team depends on changes or ends | Model provider watcher (`tech:role/model-provider-watcher`), contributing role in the graph. Open: whether it is part of the model change notice (entry, open question 6) | no | when given |
| *Proposed.* What the team reports back | What the team's transfer taught | Product Team. Open: the row is two-way but what flows back is not recorded (entry, open question 2) | no | Open |
| A request for help with the ontology check | That the team, running its own ontology check after its transfer has been released, asks for tooling or help | Product engineering, Product Team (row "technology transfer support"; steward survey decisions, Experimentation & Innovation 9 and Knowledge Engineering 12) | no | when the team asks, after the transfer's release |
| A change that failed because of Technical Team tooling | That the team's change failed because of tooling the Technical Team supplied, and that the team has reported the tooling fault to the subdomain that supplied it | Product engineering, Product Team (steward survey decision, Experimentation & Innovation 4) | no | when it happens |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Transfer guidance | The Portability method steward's guidance for the team's own transfer: the matched method, analysis and examples | Product engineering, Product Team (cross-domain contract) | no |
| *Proposed.* The record of support | The support given, with the team and the method, and what the team reported back | Held in Technology portability & migration methods; for Portability pattern capture, same subdomain | no |

## Preconditions

1. A Product Team has asked for help ("A Product Team applying the method for a mandatory change is supported on its request"; `tech:journey/product-technology-transfer-support`, trigger).
2. For help during a transfer: the team has decided to transfer, or a mandatory change has been declared and its method supplied ("Help during a transfer follows the team's own decision to transfer"; Cross-team migration method contract, guarantees 1 and 2).
3. *Proposed.* For guidance to reach the team: a person holding the Portability method steward role has given it ("Analysis prepared with AI is not guidance until the Portability method steward gives it"; graph mode reason).
4. *Proposed.* For the record of support to be read: support has been recorded (guarantee 2).

## Guarantees

1. A Product Team that asks for help with its transfer, *Proposed:* or with applying the method for a declared mandatory change, is given guidance by the Portability method steward for its own work ("A Product Team applying the method for a mandatory change is supported on its request"; row "technology transfer support").
2. *Proposed.* The support given is recorded with the team and the method ("A Product Team applying the method ...", second Then). What the team reports back is added only once what flows back is agreed (entry, open question 2).
3. *Proposed.* Analysis or examples an AI agent prepared reach the team only as guidance the Portability method steward has given ("Analysis prepared with AI is not guidance until the Portability method steward gives it"). Rests on the graph's candidate mode.
4. The team does the work of its transfer in its own product; support does no work in any product, runs nothing in production and tracks no change to its date ("The team carries out its own transfer"; graph description; Technical domain map, purpose and Decisions from review; Management policy, points 1 to 3).
5. Support approves, requires and stops nothing the team chooses, and records no recommendation ("Support approves, requires and stops nothing"; context-map design rules; `tech:catalog/policy/one-register-of-recommendations-and-adoptions`). For a mandatory change the method is offered: support helps a team that applies it and a team that makes the change its own way, and only the change by the fixed date binds (steward survey decision, Experimentation & Innovation 8).
6. Whether a transfer kept the product's ontology is checked by the Product Team against its catalog and graph from before the transfer, once the transfer has been released, with ontology coverage and consistency after the release; support supplies tooling and helps on request and gives no verdict of its own ("The Product Team runs the ontology check after its transfer"; steward survey decisions, Experimentation & Innovation 9 and Knowledge Engineering 12).
7. A team whose change failed because of Technical Team tooling gets help with its change here; the tooling fault itself is handled by the subdomain that supplied the tooling, and support corrects no tooling ("A change that failed because of tooling is helped here; the fault goes to the supplier"; steward survey decision, Experimentation & Innovation 4).

Not promised, because nothing recorded supports it: support for teams other than Product Teams (entry, open question 1); help that rescues a team that will miss the fixed date (entry, open question 3).

## Error behaviour

Codes marked (existing) are in a team's `contracts/errors.md`; the others are new and are reported in the run notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Help during a transfer is asked for and the team has not decided to transfer and no mandatory change has been declared | `tech.not-ready.team-has-not-decided-to-transfer` | No method is matched to a transfer for the team | Decides by its own consensus, then asks again |
| Help with a mandatory change is asked for and no method has been supplied for it | `tech.not-found.migration-method-not-found` (existing) | Nothing is matched to the change | Waits for the method from Cross-team migration method |
| *Proposed.* Guidance is to reach the team and the Portability method steward has not given it | `tech.not-ready.transfer-guidance-not-given` | Nothing reaches the team (guarantee 3) | Puts the analysis to the Portability method steward |
| *Proposed.* Support is asked about and none is recorded for the team or method meant | `tech.not-found.transfer-support-not-found` | Nothing changes | Checks which team or method is meant |
| Support is asked to do the transfer or the change in a product, or the Technical Team to run or track a mandatory change | `tech.declined.running-or-tracking-a-mandatory-change` (existing) | Nothing is done in the product (guarantee 4) | The team does its own work; Shared services management tracks a mandatory change |
| Support is asked to approve, require or stop a team's transfer or its plan, or to record a recommendation | `tech.declined.outside-technology-transfer-support` | Nothing is approved, required, stopped or recorded as a recommendation (guarantee 5) | The team decides; the register records recommendations; only the standards path binds |
| *Proposed.* Help is asked by a team that is not a Product Team, for which no context-map row carries it | `tech.undecided.transfer-support-for-a-team-without-a-row` | Nothing crosses on an assumed link | Stops and raises the open question (entry, open question 1) |
| *Proposed.* It is needed whether a mandatory change, and so the support, reaches Business Support or the Technical Team | `mgmt.undecided.mandatory-change-team-scope` (existing, Management) | Support is given to Product Teams only | Stops and raises the open question (entry, open question 1) |
| *Proposed.* A team will miss, or has missed, the fixed date and it is needed what follows | `mgmt.undecided.missed-fixed-date-handling` (existing, Management) | Support continues as asked; nothing else is assumed | Stops and raises the open question (entry, open question 3) |
| Support is asked to give the verdict on whether a team's transfer kept its ontology, or to correct the tooling that caused a team's failed change | `tech.declined.outside-technology-transfer-support` (existing) | No verdict is given and no tooling is corrected here (guarantees 6 and 7) | The Product Team runs its own ontology check; the subdomain that supplied the tooling handles the fault |

## Rules enforced

- `mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management`: points 1 to 3 in guarantee 4 and `tech.declined.running-or-tracking-a-mandatory-change`.
- `tech:catalog/policy/one-register-of-recommendations-and-adoptions`: guarantee 5.
- Context-map design rules (`CLAUDE.md`; no catalog entry): Product Teams are customers and interfaces to them are never routine approval gates; guarantee 5 and `tech.declined.outside-technology-transfer-support`.

## Related capabilities

Edges to other capabilities of `tech:journey/mandatory-change-method-supply` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/technology-transfer-support` | requires | `tech:capability/cross-team-migration-method` | For a mandatory change, precondition 2 holds only because Cross-team migration method supplied the method (its guarantee 1); stage 5, then stage 7 |
| `tech:capability/technology-transfer-support` | parallel_with | `tech:capability/adoption-support` | Both in stage 7, "Support to teams applying the method" |
| `pt:capability/mandatory-change-planning` | precedes | `tech:capability/technology-transfer-support` | Journey order (stage 6, then stage 7). Not `requires`: support answers the team's request, not its plan |
| `tech:capability/technology-transfer-support` | parallel_with | `pt:capability/feature-implementation` | Support is given during the team's own work ("Support during the transfer", `tech:journey/product-technology-transfer-support`, stages 3 and 4; this journey, stages 6 and 7) |
| `tech:capability/technology-transfer-support` | precedes | `tech:capability/portability-pattern-capture` | Journey order (stage 7, then stage 9); the record of support is one of the transfer records patterns are drawn from. Not `requires`: judged trials are another source |

## Links

- Capability entry: [`../capabilities/technology-transfer-support.md`](../capabilities/technology-transfer-support.md)
- Specification: [`../specifications/technology-transfer-support.feature`](../specifications/technology-transfer-support.feature)
- Rules: [`mandatory-cross-team-change-declared-in-shared-services-management`](../../../management/knowledge-catalog/policies/mandatory-cross-team-change-declared-in-shared-services-management.md); [`one-register-of-recommendations-and-adoptions`](../policies/one-register-of-recommendations-and-adoptions.md)
- Decisions: Technical domain map, purpose and Decisions from review "Does the Technical Team run a mandatory cross-team change ...?" and "Which Technical Team subdomain supplies the method and tooling ...?"
- Cross-domain contracts it relies on: [`technology-portability-migration-methods-to-product-engineering-technology-transfer-support`](technology-portability-migration-methods-to-product-engineering-technology-transfer-support.md) (draft, written in this run).

## Open questions

1. Support for teams other than Product Teams (entry, open question 1).
2. What flows back on the two-way row (entry, open question 2): the sixth input is open, and guarantee 2 records only the support given.
3. Help for a team that is stuck or will miss the date (entry, open question 3).
4. Settled (Experimentation & Innovation 8): the method is offered (guarantee 5).
5. Advice before a team's decision (entry, open question 5); and migration guidance on a model change (entry, open question 6).
6. Guarantee 3 rests on the graph's candidate mode; guarantees 1 (for a team applying the method) and 2 on a @proposed scenario.
