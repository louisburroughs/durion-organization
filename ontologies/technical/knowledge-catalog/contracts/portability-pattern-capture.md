---
id: tech:catalog/contract/portability-pattern-capture
status: accepted
steward: tech:role/portability-method-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/portability-pattern-capture
graph_nodes: [tech:capability/portability-pattern-capture]
sources:
  - tech:catalog/capability/portability-pattern-capture
  - tech:catalog/specification/portability-pattern-capture
  - tech:catalog/contract/technology-portability-migration-methods-to-reference-architectures-patterns-portability-patterns
  - tech:catalog/contract/technology-transfer-experiments
  - tech:catalog/contract/technology-transfer-support
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 9)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 10)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-053)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-054)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-041)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-042)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-83, tech3-066)
  - ontologies/management/domain-models/reviews/open-register-4/README.md (tech4-034)
---

# Portability pattern capture: capability contract

Promises Reference architectures & patterns that a portability pattern reaches it only once the Portability method steward has approved it, with the transfer records it draws on; and promises every team that capturing a pattern changes no reference architecture, proposes no standard, recommends nothing and requires nothing. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A judged trial | A trial transfer with the Portability method steward's judgement | Technology transfer experiments, same subdomain (`tech:catalog/contract/technology-transfer-experiments`, output "The judged trial") | no | at least one transfer record of either kind |
| The record of support | The support given to a team's transfer, with the team and the method | Technology transfer support, same subdomain (`tech:catalog/contract/technology-transfer-support`, output "The record of support") | no | at least one transfer record of either kind |
| The method the transfers used | The migration method or the method for a mandatory change | Same subdomain (Migration method development; Cross-team migration method) | no | when the pattern concerns a method |
| Ontology check results | Whether an ontology survived a transfer, read only; this capability runs no check of its own | Ontology consistency checking and Ontology coverage measurement, Ontology quality & validation tooling, Knowledge Engineering, which run the check where a catalog exists (open register 2, FINAL-SET tech2-041). *Proposed:* Open: no context-map row (entry, open question 4) | no | for a pattern to be shown as preserving the ontology |
| The steward's approval | The Portability method steward's approval or refusal of a drafted pattern | Portability method steward (`tech:role/portability-method-steward`) | no | for a pattern to be available |
| The generalized pattern | The pattern generalized beyond the team whose transfer it came from | Innovation generalization (`tech:capability/innovation-generalization`), Generalization & validation, same domain (steward survey decision, Experimentation & Innovation 10; open register 2, FINAL-SET tech2-042) | no | for the pattern to be offered for the pattern catalog |
| Use in a product | That the pattern has been used in at least one product | The adopting team's own record of the shipped component, read in the one register in Reusable frameworks & components (`tech:capability/innovation-adoption-register`); optionally also a shared architecture decision record of the Product Team (open register, tech-054) | no | for the pattern to be offered for the pattern catalog |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* A drafted pattern, awaiting approval | A pattern drafted with AI from transfer records | Portability method steward | no |
| An approved portability pattern | A lesson of technology transfers, approved by the Portability method steward, *Proposed:* with the transfer records it draws on | Reference architectures & patterns, Architecture & Standards (cross-domain contract) | no |

## Preconditions

1. At least one transfer record exists: a judged trial or a record of support ("No pattern is drafted without transfer records"; graph mode reason, "from transfer records").
2. *Proposed.* For a pattern to be available to Reference architectures & patterns: the Portability method steward has approved it ("A drafted pattern is available to nobody until it is approved"; graph mode reason).
3. *Proposed.* For a pattern to be read: it has been approved (guarantee 1).
4. For a pattern to be offered for the pattern catalog: it has been generalized beyond one team and used in at least one product ("A pattern from one team's transfer is not offered for the catalog until generalized and used"; steward survey decision, Experimentation & Innovation 10).

## Guarantees

1. *Proposed.* An approved portability pattern is available to Reference architectures & patterns with the transfer records it draws on ("An approved portability pattern is available to Reference architectures & patterns"; context-map row "portability patterns").
2. *Proposed.* No drafted pattern is available to anyone before the Portability method steward approves it, and a declined draft never becomes a pattern ("A drafted pattern is available to nobody until it is approved"; "A declined draft does not become a pattern"). Rests on the graph's candidate mode.
3. Capturing a pattern changes no reference architecture, proposes no standard, requires nothing of any team and records no recommendation ("A portability pattern changes no reference architecture and binds no team"; Technical domain map, purpose and Decisions from review "Who approves technical standards?"; `tech:catalog/policy/one-register-of-recommendations-and-adoptions`).

4. A pattern is offered to Reference architectures & patterns for the pattern catalog only once generalized beyond one team and used in at least one product; until then it stays with this subdomain ("A pattern from one team's transfer is not offered for the catalog until generalized and used"; steward survey decision, Experimentation & Innovation 10).
5. A pattern whose transfer records were not checked by the decided ontology measure (a product's catalog and graph before the transfer) is offered only marked "ontology check missing" ("A pattern is marked when its ontology check is missing"; steward survey decisions, Experimentation & Innovation 9 and 10).
6. Where a pattern's transfers were checked against a product's catalog and graph, any loss the check found (something covered before and uncovered after, a new inconsistency, a scenario that passed before and now fails) is listed with the pattern as a gap, and the pattern is not shown as preserving the ontology; nothing is blocked, and the Portability method steward may still approve it with its gaps ("A loss in a pattern's transfers is listed as a gap and blocks nothing"; The Board, P-83, tech3-066, 10 December 2026; fourth open register, tech4-034).

Not promised, because nothing recorded supports it: that a pattern drawn from trials on a sample application preserves the ontology (it is marked "ontology check missing"); that lessons are captured at a closure of the change (entry, open question 3).

## Error behaviour

Codes marked (existing) are in a team's `contracts/errors.md`; the others are new and are reported in the run notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A pattern is asked for and there is no judged trial and no record of support to draw on | `tech.not-ready.no-transfer-records` | Nothing is drafted | Waits for a judged trial or a record of support |
| *Proposed.* A pattern is to be made available and the Portability method steward has not approved it | `tech.not-ready.portability-pattern-not-approved` | Nothing is available (guarantee 2) | Puts the draft to the Portability method steward |
| *Proposed.* The Portability method steward declines a drafted pattern | `tech.declined.portability-pattern-not-accepted` | No pattern is available from the draft (guarantee 2) | Redrafts from the records, or leaves it |
| *Proposed.* A pattern is asked for and none has been approved for the subject meant | `tech.not-found.portability-pattern-not-found` | Nothing changes | Checks which pattern is meant |
| A pattern is to be shown as preserving the ontology and its transfer records have no product catalog and graph from before the transfer to measure against (a sample application) | `tech.not-ready.ontology-check-missing` (existing) | Nothing is shown as preserving the ontology; the pattern is marked "ontology check missing" (guarantee 5; open register, tech-053) | Has the check run against a product's catalog and graph where one exists |
| *Proposed.* Ontology check results are to come from Ontology quality & validation tooling by a link no context-map row carries | `tech.undecided.migration-method-input-not-agreed` (existing) | Nothing crosses on an assumed link | Stops and raises the open question (entry, open question 4) |
| A pattern is to be offered for the pattern catalog and it has not been generalized beyond one team, or not used in a product | `tech.not-ready.portability-pattern-not-generalized` | Nothing is offered for the catalog; an approved pattern stays with this subdomain (guarantee 4) | Sends the pattern to Generalization & validation, or waits for its use in a product |
| Capture is asked to change a reference architecture, propose a standard, require a pattern of a team or record it as a recommendation | `tech.declined.outside-portability-pattern-capture` | Nothing is changed, proposed, required or recorded (guarantee 3) | Reference architectures & patterns decides its architectures; the standards path proposes; the register records recommendations |

## Rules enforced

- `tech:catalog/policy/one-register-of-recommendations-and-adoptions`: guarantee 3 and `tech.declined.outside-portability-pattern-capture`.
- "Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map; no Technical catalog entry): guarantee 3.

## Related capabilities

Edges to other capabilities of `tech:journey/mandatory-change-method-supply` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/technology-transfer-experiments` | precedes | `tech:capability/portability-pattern-capture` | Journey order (stage 3, then stage 9); judged trials are one source of transfer records. Not `requires`: either kind of record meets precondition 1 |
| `tech:capability/technology-transfer-support` | precedes | `tech:capability/portability-pattern-capture` | Journey order (stage 7, then stage 9); records of support are one source of transfer records. Not `requires`, as above |
| `tech:capability/portability-pattern-capture` | requires | `tech:capability/innovation-generalization` | A pattern is offered for the pattern catalog only once generalized beyond one team (precondition 4; steward survey decision, Experimentation & Innovation 10). In the graph; it is the edge by which Innovation generalization generalizes a pattern (open register 2, FINAL-SET tech2-042) |
| `mgmt:capability/mandatory-cross-team-change-coordination` | precedes | `tech:capability/portability-pattern-capture` | Journey order (stage 8, then stage 9; outcome "lessons are captured once the change closes"). Not `requires` or `triggers`: what closes a change is not recorded and no row tells this subdomain (entry, open question 3) |

## Links

- Capability entry: [`../capabilities/portability-pattern-capture.md`](../capabilities/portability-pattern-capture.md)
- Specification: [`../specifications/portability-pattern-capture.feature`](../specifications/portability-pattern-capture.feature)
- Rules: [`one-register-of-recommendations-and-adoptions`](../policies/one-register-of-recommendations-and-adoptions.md)
- Decisions: Technical domain map, purpose and Decisions from review "Who approves technical standards?"
- Cross-domain contracts it relies on: [`technology-portability-migration-methods-to-reference-architectures-patterns-portability-patterns`](technology-portability-migration-methods-to-reference-architectures-patterns-portability-patterns.md) (draft, written in this run).

## Open questions

1. Settled (open register, tech-053): a pattern on a sample application is marked "ontology check missing" (guarantee 5).
2. Settled (Experimentation & Innovation 10; guarantee 4; open register, tech-054: the record of use in a product is the adopting team's record read through the innovation adoption register). Settled (open register 2, FINAL-SET tech2-042): Innovation generalization generalizes a pattern, through the existing `requires` edge.
3. When a mandatory change closes (entry, open question 3).
4. Ontology check results (entry, open question 4): who runs the check is settled (Knowledge Engineering's Ontology consistency checking and Ontology coverage measurement; this capability only reads the result; open register 2, FINAL-SET tech2-041); the route that carries the result here, with no context-map row, stays open, and which role runs the check is a role question (parked).
5. What comes back from Reference architectures & patterns (entry, open question 5).
6. Guarantees 1 and 2 rest on the graph's candidate mode and @proposed scenarios; guarantee 3 on the domain map, a decided scenario and an accepted catalog rule.
