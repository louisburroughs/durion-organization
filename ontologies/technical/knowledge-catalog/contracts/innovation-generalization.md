---
id: tech:catalog/contract/innovation-generalization
status: accepted
steward: tech:role/innovation-generalizer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/innovation-generalization
graph_nodes: [tech:capability/innovation-generalization]
sources:
  - tech:catalog/capability/innovation-generalization
  - tech:catalog/specification/innovation-generalization
  - tech:catalog/contract/product-team-innovation-intake
  - tech:catalog/contract/cross-context-validation
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-079)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-044)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-042)
---

# Innovation generalization: capability contract

Promises Cross-context validation, and through it every team that may later reuse an innovation, that a generalized innovation exists only once the Innovation generalizer has approved a general form as keeping the original meaning; and promises the origin Product Team that generalizing offers nothing for reuse, changes nothing in its product and assigns no intellectual property. Written for `pt:journey/local-innovation-sharing`, stage 6, a stage that no longer exists (that journey ends at stage 5); its home journey is `tech:journey/innovation-generalization-and-validation`, stage 1. The names "draft generalization" and "generalized innovation", and the grouping of inputs and outputs, are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The received innovation | An innovation recorded as received, with its origin team and in that team's own terms | Technology research & experiments (Product Team innovation intake, guarantees 1 and 5; row "promising results"); Technology researcher | no. Open: whether the material names the member who made the discovery (entry, Personal data) | always |
| *Proposed.* Experiment results and lessons | What an investigation of the innovation showed | Technology researcher (graph `relates_to`, "Experiment results and lessons handed over for generalization"). Open: whether a Technical Team experiment is needed in this journey (entry, open question 1) | no | Open |
| *Proposed.* The result of the local trial | What the origin team's own small-scale trial showed | Local innovation (Product Team), through the shared innovation. Open: whether it counts as a result that holds up (entry, open question 1) | no | Open |
| The approval | Approved or declined, as keeping the original meaning | Innovation generalizer (`tech:role/innovation-generalizer`) | no | before any general form stands |
| The origin team's advice on meaning | The origin team's answer to the Innovation generalizer's meaning query, recorded as advice | Product Team innovation intake (`tech:capability/product-team-innovation-intake`), which carries the query to Local innovation and the answer back (open register 2, tech2-044) | no | when the origin team answers; the approval does not wait for it |
| A portability pattern to generalize | A pattern drawn from one team's transfer, to be generalized out of that team's terms | Portability pattern capture (`tech:capability/portability-pattern-capture`), same domain; existing edge `portability-pattern-capture` `requires` this capability (open register 2, tech2-042) | no | when a pattern is to be offered for the pattern catalog |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The draft generalization, awaiting approval | The innovation restated in general terms | Innovation generalizer | no |
| The meaning query | The Innovation generalizer's question to the origin team about what its innovation means | Product Team innovation intake, which sends it to Local innovation (open register 2, tech2-044). Not sent to the origin team by this capability | no |
| The generalized portability pattern | A portability pattern restated beyond one team's terms | Portability pattern capture, same domain (open register 2, tech2-042) | no |
| The generalized innovation | The approved general form, naming its origin team | Cross-context validation, same subdomain; Innovation disseminator, for reading | no |
| *Proposed.* That the draft generalization was declined | That the draft stands for nothing | Innovation generalizer; whoever prepared it | no |
| The outcome of generalization and validation | That the innovation was generalized and validated, or not | Product Team innovation intake (`tech:capability/product-team-innovation-intake`), which sends the reply to the origin team and the credit back to Local innovation, used at stage 5 of `tech:journey/innovation-generalization-and-validation` (open register, tech-079 and pt-075). Not sent by this capability | no |

## Preconditions

1. The innovation is recorded as received in Technology research & experiments, with its origin team and in its own terms (`tech:catalog/contract/product-team-innovation-intake`, guarantees 1 and 2; specification, first scenario, Given).
2. The innovation has been put forward for generalization as a result that holds up (row "promising results", "Only results that hold up are generalized"; `tech:journey/innovation-intake-and-experiment`, outcome). Open: what counts in this journey, where no Technical Team experiment is a stage (entry, open question 1).
3. For a general form to stand: a draft generalization has been prepared (graph mode reason; first and second scenarios).
4. *Proposed.* For a general form to stand: the Innovation generalizer has approved it as keeping the original meaning (graph mode reason; first and second scenarios).

## Guarantees

1. An approved draft stands as a generalized innovation, stated in general terms and naming its origin team, and is available for cross-context validation ("An approved general form becomes a generalized innovation").
2. *Proposed.* A draft that the Innovation generalizer has not approved, or has declined, makes nothing a generalized innovation, and nothing passes to Cross-context validation on it ("A draft generalization is not a generalization until the Innovation generalizer approves it").
3. A generalized innovation is offered to no team for reuse; only a validated innovation passes to Packaging & dissemination ("A generalized innovation is offered to no team until it is validated"; rows "validated innovations"; Technical context map, section 2).
4. Generalizing approves, changes and stops nothing in the origin team's use of the innovation in its own product, and runs nothing in production ("Generalizing changes nothing in the origin team's product and assigns no intellectual property"; context-map design rules; `tech:catalog/policy/tools-development-sandboxes-are-non-production`, point 1).
5. Generalizing assigns no intellectual property (same scenario; `mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team`).
6. Before approving a draft, the Innovation generalizer may ask the origin team about its meaning, only through Product Team innovation intake; the answer is recorded as advice, the approval does not wait for it, and "The origin team's advice does not bind it to adopt the generalized result (FINAL-SET pt-076: an offer, not an obligation)" ("The origin team's answer on meaning is advice and the approval does not wait"; open register 2, tech2-044).

Not promised, because nothing recorded supports it: that a received innovation is generalized, or when; generalizing with no Technical Team experiment (entry, open question 1); that the origin team answers a meaning query, or agrees with the draft (its answer is advice, guarantee 6); any order with the recording of intellectual property (open question 3); the masking method for personal data in the material (open question 4); a change to a shared semantic model (open question 6).

## Error behaviour

`tech.not-found.received-innovation-not-found`, `tech.undecided.innovation-material-data-rules-not-stated` and `tech.withdrawn.innovation-withdrawn-by-origin-team` exist (raised by Product Team innovation intake); the other codes are new and are reported in the run notes for `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* Generalization is asked for an innovation that is not recorded as received | `tech.not-found.received-innovation-not-found` | Nothing is drafted (precondition 1) | Has the receipt recorded through Product Team innovation intake first |
| *Proposed.* Generalization is asked for a received innovation that has not been put forward as a result that holds up | `tech.not-ready.innovation-not-put-forward-for-generalization` | Nothing is drafted (precondition 2) | Has the innovation investigated, or put forward, first |
| *Proposed.* It is needed whether the origin team's own trial is enough to put an innovation forward, with no Technical Team experiment | `tech.undecided.promising-result-criterion-not-defined` | Nothing is drafted or refused on an assumption | Stops and raises the open question (entry, open question 1) |
| *Proposed.* A draft generalization is to be approved or declined and none has been prepared | `tech.not-ready.generalization-not-drafted` | Nothing is approved (precondition 3) | Has the draft prepared first |
| *Proposed.* The Innovation generalizer declines the draft as not keeping the original meaning | `tech.declined.generalization-not-accepted` | No generalized innovation stands; nothing passes on (guarantee 2) | Redrafts and proposes it again |
| *Proposed.* A generalized innovation is asked for and none has been approved for the innovation | `tech.not-found.generalized-innovation-not-found` | Nothing is returned; no draft is returned in its place | Checks whether the innovation has been generalized |
| Generalization is asked to offer the innovation for reuse, validate or package it, approve or stop anything in the origin team's product, run it in production, or assign intellectual property | `tech.declined.outside-innovation-generalization` | Nothing is offered, validated, packaged, approved, stopped, run or assigned (guarantees 3 to 5) | Goes to Cross-context validation and Packaging & dissemination for reuse; to the Management Team for an assignment of intellectual property |
| *Proposed.* It is needed whether the innovation must be recorded as Durion intellectual property before it is generalized | `tech.undecided.ip-recording-before-generalization` | Nothing is drafted or refused on that ground on an assumption | Stops and raises the open question (entry, open question 3) |
| *Proposed.* The material holds customer data or personal data | `tech.undecided.innovation-material-data-rules-not-stated` | Nothing of that data is carried into a draft | Stops and raises the open question (entry, open question 4) |
| *Proposed.* The origin team withdraws what it shared | `tech.withdrawn.innovation-withdrawn-by-origin-team` | Open; guarantees 3 to 5 still hold | Stops work on the innovation and raises the open question (entry, open question 5) |

## Rules enforced

- [tech:catalog/policy/tools-development-sandboxes-are-non-production](../policies/tools-development-sandboxes-are-non-production.md) (point 1): guarantee 4, `tech.declined.outside-innovation-generalization`.
- [mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team](../../../management/knowledge-catalog/policies/ip-assignment-reserved-to-the-management-team.md): guarantee 5, the same error.
- "Generalize at the boundary" (Technical context map, design principle 3; no catalog entry): preconditions 1 and 4, guarantee 3.
- "Product Teams are customers ... never routine approval gates" (context-map design rules; no catalog entry): guarantee 4.
- The capability's candidate mode (graph: "a role holder checks each result keeps the original meaning"): preconditions 3 and 4, guarantees 1 and 2. A candidate, not a rule.

## Related capabilities

Edges to other capabilities of `pt:journey/local-innovation-sharing` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Innovation generalization | requires | Product Team innovation intake (`tech:capability/product-team-innovation-intake`) | Precondition 1 holds only because intake recorded the innovation as received (its guarantees 1 and 5); stage 5 before stage 6 |
| Innovation generalization | precedes | Reuse readiness assessment (`tech:capability/reuse-readiness-assessment`) | Order only: stage 1 before stage 4 of `tech:journey/innovation-generalization-and-validation`; both at stage 6 here. Not `requires`: validation stands between them, and it is not a stage of this journey |
| Innovation generalization | precedes | Innovation packaging (`tech:capability/innovation-packaging`) | Order only: packaging takes a validated innovation (its precondition 1) and validation tests a generalized one; both at stage 6 here. Not `requires`, for the same reason |

## Links

- Capability entry: [`../capabilities/innovation-generalization.md`](../capabilities/innovation-generalization.md)
- Specification: [`../specifications/innovation-generalization.feature`](../specifications/innovation-generalization.feature)
- Rules: [`../policies/tools-development-sandboxes-are-non-production.md`](../policies/tools-development-sandboxes-are-non-production.md); [`ip-assignment-reserved-to-the-management-team`](../../../management/knowledge-catalog/policies/ip-assignment-reserved-to-the-management-team.md)
- Decisions: Technical domain map, purpose ("Practices and tooling, not execution"; "Demonstrate, don't police"); scope decision "Production operations".
- Cross-domain contracts it relies on: none directly. The innovation crosses from the Product Team on `pt:catalog/contract/local-innovation-to-technology-research-experiments-innovations-discovered-locally`, into Technology research & experiments; from there to this subdomain it stays inside the domain (shared kernel).

## Open questions

1. Whether a received innovation may be generalized with no Technical Team experiment in this journey, and what makes a result promising (entry, open question 1): precondition 2 cannot be checked against a stated criterion.
2. The reply to the origin team is settled (open register, tech-079 and pt-075): it is sent by Product Team innovation intake, not by this capability, and the fourth output is closed. Closed (open register 2, tech2-044, Board choice C): before approving a draft, the Innovation generalizer asks the origin team about its meaning through Product Team innovation intake; the answer is advice and the approval does not wait (guarantee 6). The origin team's advice does not bind it to adopt the generalized result (FINAL-SET pt-076: an offer, not an obligation). `tech.undecided.meaning-check-with-origin-team-route` is no longer used here and is retired. Who answers for the origin team is a role question (`pt:role/innovation-liaison` is a candidate only).
3. Whether generalizing waits for the recording of intellectual property (entry, open question 3).
4. *Settled* (The Board, P-78 and K-21; C-05, tech4-090): no customer or personal data enters a tools-development sandbox, and personal data in product material is masked first. Still open: the masking method (entry, open question 4).
5. What follows a withdrawal by the origin team (entry, open question 5).
6. Where the innovation arrives in the Technical Team (entry, open question 7): this contract takes it from Technology research & experiments, as both context maps do.
7. Preconditions 3 and 4 and guarantees 1 and 2 rest on the graph's candidate mode, not on a recorded decision.
