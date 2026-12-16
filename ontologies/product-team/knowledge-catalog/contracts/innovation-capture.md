---
id: pt:catalog/contract/innovation-capture
status: accepted
steward: pt:role/innovation-liaison
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/innovation-capture
graph_nodes: [pt:capability/innovation-capture]
sources:
  - pt:catalog/capability/innovation-capture
  - pt:catalog/specification/innovation-capture
  - pt:catalog/contract/innovation-sharing
  - pt:catalog/contract/new-product-idea-referral
  - mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 10)
---

# Innovation capture: capability contract

Promises the rest of Local innovation that a discovery made in the team is held as an innovation, in the team's own terms, as soon as it is noticed; and promises the team that capture does nothing else: it shares nothing, passes nothing on and assigns no intellectual property. It sits in **Local innovation** (Product Team, Product Evolution). `tech:journey/innovation-intake-and-experiment` uses it at stage 1; the capability's other journeys are listed in the entry. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Discoveries | Something new discovered while the team builds its product | Product engineering (context-map row "discoveries"; Product Development, a different domain; no cross-domain contract yet) | *Proposed:* Open: whether the discovering member is named (open question 2) | always, *Proposed:* unless a member records the innovation |
| *Proposed.* What a member noticed | An innovation a member noticed that was not logged from the team's work | A member (graph secondary mode: "members add what only they notice"); the Innovation liaison or the Product engineer as candidate roles | Open, as above | when a member records it |
| *Proposed.* The review afterwards | Whether the Innovation liaison finds the record to be an innovation, recorded rightly | Innovation liaison (candidate role) | no | after the record is made. Open: what follows when it is found wrong (open question 1) |
| That the product is being retired | The Management Team's retirement decision, which calls for the harvest | Product succession & continuity (`pt:capability/product-retirement-execution`; Product Evolution 10) | no | at a retirement |
| The reusable knowledge | At a retirement: the product's ontology and the team's lessons | The team's product ontology (Product Ontology domain) and the team's members | *Proposed:* no | at a retirement |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The innovation | An innovation discovered in the team, in the team's own terms, held in Local innovation (glossary, "Innovation") | Local innovation (same subdomain): Local innovation trials, Innovation sharing, New product idea referral | *Proposed:* no (open question 2) |
| The harvest | At a retirement: the innovations held and the reusable knowledge (the ontology, lessons), gathered for Innovation sharing before records are disposed of and the product is switched off | Local innovation (same subdomain): Innovation sharing (Product Evolution 10) | *Proposed:* no |

No input or output is personal data as the sources describe them. That a record names no person and no customer is *Proposed* and has not been reviewed by Data Management & Security.

## Preconditions

1. Something new has been discovered in the team, while it builds its product (scenario "A discovery made while building is recorded as an innovation", Given; context-map row "discoveries"), *Proposed:* or a member has noticed it (scenario "A member records an innovation that only they noticed", Given; graph secondary mode).

## Guarantees

1. A captured discovery is held in Local innovation as an innovation, in the team's own terms, where Local innovation trials, Innovation sharing and New product idea referral can take it up ("A discovery made while building is recorded as an innovation"; "A member records an innovation that only they noticed"; domain map, Local innovation; `pt:catalog/contract/innovation-sharing`, precondition 1; `pt:catalog/contract/new-product-idea-referral`, precondition 1).
2. *Proposed.* Recording does not wait for a person; the Innovation liaison can review each record afterwards ("Recording does not wait for the Innovation liaison's review"; graph mode, AI-autonomous, and its reason).
3. Capture hands nothing to the Technical Team and passes nothing on as a new product idea ("Capturing an innovation shares and passes on nothing"; `pt:catalog/contract/innovation-sharing`, guarantee 2; `pt:catalog/contract/new-product-idea-referral`, guarantee 2).
4. Capture records and assigns no intellectual property ("Capturing an innovation assigns no intellectual property"; `mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team`, points 3 and 4).
5. At a retirement, capture gathers the innovations held and the product's reusable knowledge (its ontology, lessons) for Innovation sharing, before records are disposed of and the product is switched off ("At a retirement, capture gathers innovations and reusable knowledge"; Product Evolution 10).

It promises nothing about whether the innovation is trialled, shared or referred, nor about telling Intellectual property support (open question 3).

## Error behaviour

New codes are proposed in the notes for the team's `contracts/errors.md`. No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* An innovation is looked for and none is held in Local innovation | `pt.not-found.innovation-not-found` (existing) | Nothing is returned | Have the innovation captured first |
| Capture is asked to hand the innovation to the Technical Team or pass it on as a new product idea | `pt.not-permitted.innovation-capture-hands-nothing-over` | Nothing is handed over or passed on (guarantee 3) | Use Innovation sharing or New product idea referral |
| Capture is asked to record or assign intellectual property, or is treated as doing so | `pt.not-permitted.innovation-capture-assigns-no-intellectual-property` | No intellectual property is recorded or assigned (guarantee 4) | Take the recording to Intellectual property support (Business Support Team), where any assignment is prepared for the Management Team's approval |
| *Proposed.* The record would name the member who made the discovery or hold customer information, or it cannot be said what a record must hold | `pt.undecided.innovation-record-content-undefined` | Open: nothing is recorded that holds such a fact | Stop and raise the open question (open question 2) |
| *Proposed.* The review afterwards finds that a record is not an innovation, or is wrong | `pt.undecided.innovation-record-found-wrong-at-review` | Open: the record stands as made until it is decided what follows | Stop and raise the open question (open question 1) |
| *Proposed.* It must be said whether Intellectual property support is to be told of a captured innovation, and no rule says | `pt.undecided.innovation-ip-notice-route-undefined` | Open: nobody is told on an assumed rule | Stop and raise the open question (open question 3) |
| *Proposed.* A discovery comes from running the product or from the team's own model, which no context-map row brings into Local innovation | `pt.undecided.innovation-discovery-route-undefined` | Open: it is not recorded as arriving over the row "discoveries" | Stop and raise the open question (open question 5) |

## Rules enforced

- `mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team`: guarantee 4 and its `not-permitted` error.
- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: the record of an innovation is kept in Local innovation under the retention schedule; no period is set, so no guarantee states one.
- Guarantee 2 rests on the graph's candidate mode and its reason; no catalog rule states it.
- Guarantee 3 rests on the contracts of Innovation sharing and New product idea referral (both: nothing leaves before the Innovation liaison approves).

## Related capabilities

Edges to capabilities of `tech:journey/innovation-intake-and-experiment` only; all are in the graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Local innovation trials (`pt:capability/local-innovation-trials`) | requires | Innovation capture | A trial is of an innovation held in Local innovation (its precondition 1), which capture produced (guarantee 1) |
| Innovation sharing (`pt:capability/innovation-sharing`) | requires | Innovation capture | Sharing's precondition 1 (an innovation held in Local innovation) holds because capture produced it |
| Innovation capture | precedes | Innovation sharing (`pt:capability/innovation-sharing`) | Capture comes before sharing |

## Links

- Capability entry: [`../capabilities/innovation-capture.md`](../capabilities/innovation-capture.md)
- Specification: [`../specifications/innovation-capture.feature`](../specifications/innovation-capture.feature)
- Rules: [`ip-assignment-reserved-to-the-management-team`](../../../management/knowledge-catalog/policies/ip-assignment-reserved-to-the-management-team.md); [`retention-schedule-and-legal-holds-reach-everything`](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)
- Decisions: Product Team decisions from the steward survey, Product Evolution 10. Product Team domain map, Product Evolution row "Local innovation"; table "What the team decides, and what is reserved" (assigning IP is reserved outside the Product Team).
- Cross-domain contracts it relies on: none written. The row "Product engineering | Local innovation | discoveries" has no cross-domain contract; Product engineering owns what is exposed.

## Open questions

1. What follows when the review afterwards finds a record that is not an innovation or is wrong.
2. What a record must hold, and whether it may name the member who made the discovery or hold customer information. *Proposed:* it names no person and no customer.
3. Whether Intellectual property support must be told of a captured innovation that may be Durion IP, and by which route (no context-map row).
4. Whether the Innovation liaison alone reviews records afterwards, or the team does.
5. Discoveries made while running the product, and models the team originated, have no context-map row into Local innovation.
6. What AI may read of the team's work to notice innovations, and whether that reads anything about a member.
7. How long records of innovations are kept (the retention schedule reaches them; no period is set).
