---
id: pt:catalog/contract/innovation-sharing
status: accepted
steward: pt:role/innovation-liaison
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/innovation-sharing
graph_nodes: [pt:capability/innovation-sharing]
sources:
  - pt:catalog/capability/innovation-sharing
  - pt:catalog/specification/innovation-sharing
  - pt:catalog/contract/local-innovation-to-technology-research-experiments-innovations-discovered-locally
  - mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/context-map.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 1)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 5)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 10)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 11)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 2)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 14)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-062)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-075)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-076)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-079)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-044)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-054)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-055)
---

# Innovation sharing: capability contract

Promises the Technical Team that an innovation it receives from a Product Team was handed over by decision of the team's accountable role, as the team knows it; and promises the Product Team that sharing hands an innovation over and does nothing else. It sits in **Local innovation** (Product Team, Product Evolution). `pt:journey/product-retirement` uses it at stage 8 and `pt:journey/local-innovation-sharing` at stage 5. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The innovation | An innovation discovered in the team and held in Local innovation | Local innovation (same subdomain; `pt:capability/innovation-capture`) | *Proposed:* no (the innovation is described; no person is named; open question 3) | always |
| The decision on the write-up | That the accountable role approves or declines handing the drafted write-up over | Innovation liaison (candidate role) | no | always, before anything is handed over |
| That the product is being retired | A fact about the product: the Management Team's retirement decision | Product succession & continuity (same domain; `pt:capability/product-retirement-execution`) | no | when the sharing is the harvest at a retirement, which comes before records are disposed of and the product is switched off (Product Evolution 10) |
| The reusable knowledge | At a retirement: the product's ontology and lessons, gathered with the innovations | Local innovation (`pt:capability/innovation-capture`; Product Evolution 10) | *Proposed:* no | when the sharing is the harvest at a retirement |
| The trial result | The Innovation liaison's judgement from a local trial, when one was run; a trial is optional (Experimentation & Innovation 14) | Local innovation (same subdomain; `pt:capability/local-innovation-trials`) | *Proposed:* no | when a trial was run |
| The adoption report | Whether the shared innovation was generalized and which teams adopted it, sent to the origin team as an agreed message on the existing "innovations discovered locally" link (Experimentation & Innovation 2) | Innovation adoption reporting, Technical Team (`tech:capability/innovation-adoption-register`) | no | after the hand-over; nothing here waits for it |
| The outcome and credit | The Technical Team's outcome of validating and generalizing the innovation, and the credit for the discovery | Technical Team, sent by `tech:capability/product-team-innovation-intake` at stage 5 of `tech:journey/innovation-generalization-and-validation` (Product Evolution 5; open register, pt-075 and tech-079); the context-map row from Technical generalization & validation to Local innovation carries it | no | after the hand-over; nothing here waits for it |
| The experiment's findings | The findings of a Technical Team experiment on the innovation | Technical Team, sent by `tech:capability/product-team-innovation-intake` (stage 6 of `tech:journey/innovation-intake-and-experiment`) on the same row from Generalization & validation to Local innovation (open register 2, tech2-044) | no | after the hand-over, when an experiment was run; nothing here waits for it |
| The meaning query | The Innovation generalizer's question to the origin team about what the innovation means, before it approves a generalized draft | Technical Team, through `tech:capability/product-team-innovation-intake`, on the same row (open register 2, tech2-044) | no | when the Technical Team asks; its approval does not wait for the answer |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The shared innovation | The approved write-up of the innovation, in the team's own terms, carrying the trial result when there is one (Experimentation & Innovation 14). *Proposed:* Open: what else it must contain (open question 3) | Technology research & experiments, Technical Team (both context maps: "innovations discovered locally"); the Technical Team's intake (`tech:capability/product-team-innovation-intake`) | *Proposed:* no |
| A write-up not handed over | That the accountable role declined the drafted write-up | Local innovation (stays where the innovation is held) | no |
| The harvested ontology | At a retirement, the product's ontology for reuse | Technical Team, through its innovation intake; and offered to the Shared semantic model registry (`tech:capability/semantic-model-registration`; Product Evolution 10) by the typed edge `innovation-sharing` triggers it, read as an offer and not an obligation (open register, pt-076); no context-map row names the registry for a harvest | no |
| That the harvest is done | That the harvest at a retirement has been handed over | Product succession & continuity (`pt:capability/product-retirement-execution`, precondition 5) | no |
| The origin team's answer on meaning | The origin team's answer to the meaning query, which the Technical Team records as advice (open register 2, tech2-044). *Proposed:* Which operation gives it, and who answers for the team, are open (open question 9) | Technical Team, `tech:capability/product-team-innovation-intake` | no |

No input or output is personal data as the sources describe them. That a write-up names no person and no customer is *Proposed* and has not been reviewed by Data Management & Security.

## Preconditions

1. An innovation is held in Local innovation (scenario "An innovation the Innovation liaison approves is handed to the Technical Team", first Given; domain map, Local innovation; `pt:capability/innovation-capture`).
2. Before anything is handed over: the Innovation liaison has approved the drafted write-up (same scenario, When; Product Evolution 1).

## Guarantees

1. A write-up the Innovation liaison approves puts the innovation with the Technical Team in Technology research & experiments, in the team's own terms, where it can be taken in to generalize and reuse ("An innovation the Innovation liaison approves is handed to the Technical Team"; "The harvest of a product being retired comes first and covers reusable knowledge"; both context maps; Technical context map, design rule 3).
2. Nothing is handed to the Technical Team until the Innovation liaison has approved the write-up ("A write-up that is not approved hands nothing over"). The approval is the Innovation liaison's alone; no consensus of the team is needed ("The Innovation liaison passes an innovation on without waiting for the team's consensus"; Product Evolution 1).
3. Sharing assigns no intellectual property ("Sharing an innovation assigns no intellectual property"; `mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team`).
4. Local innovation's part ends at the hand-over to `tech:journey/innovation-generalization-and-validation`; Local innovation keeps the record so that the outcome and credit reported back can be attached to it ("The hand-over ends Local innovation's part and the outcome comes back"; Product Evolution 5).
5. At a retirement, the harvest covers innovations and reusable knowledge (the ontology, lessons) and is handed over before records are disposed of and the product is switched off ("The harvest of a product being retired comes first and covers reusable knowledge"; Product Evolution 10). Where the team has lost most of its people, the remaining members speak for it; if none remain, the role in Product portfolio management that holds the rebuild does ("A team that has lost most of its people still has someone to speak for it in a harvest"; Product Evolution 11).
6. No trial is required before sharing; when a trial was run, the approved write-up carries its result ("A trial is optional and its result travels with the write-up"; Experimentation & Innovation 14).
7. The adoption report the Technical Team sends back is attached to the innovation's record in Local innovation, beside the outcome and credit ("The origin team receives the adoption report"; Experimentation & Innovation 2). The operation `record-innovation-outcome-and-adoption-report` records them (open register, pt-062).
8. The outcome of validating and generalizing the innovation and the credit for the discovery are sent to the origin team by `tech:capability/product-team-innovation-intake` alone, at stage 5 of `tech:journey/innovation-generalization-and-validation`; Local innovation's part ends at the hand-over, and stages 6 and 7 of `pt:journey/local-innovation-sharing` are removed (open register, pt-075 and tech-079).
9. The harvested ontology is offered to `tech:capability/semantic-model-registration` by the typed edge from this capability, with no new stage; the offer carries no obligation on either side (open register, pt-076). In the graph the edge `triggers` carries `props.note` ("An offer, not an obligation ...") and `props.basis` (pt-076); no new field, schema change or stage gap is added (open register 2, pt2-055).
10. The outcome of `pt:journey/local-innovation-sharing` is decided: "The innovation is recorded, tried and handed to the Technical Team, which reports the outcome and the credit back through its own journey" (open register 2, pt2-054). On the Technical side the report back is sent by `tech:capability/product-team-innovation-intake` at stage 5 of `tech:journey/innovation-generalization-and-validation`.
11. The experiment's findings, when the Technical Team runs an experiment, are sent to the origin team by `tech:capability/product-team-innovation-intake` on the row from Generalization & validation to Local innovation and are recorded against the innovation's record in Local innovation; nothing in the hand-over waits for them (open register 2, tech2-044).
12. The origin team's answer to a meaning query is advice: the Technical Team's approval of a generalized draft does not wait for it, and the origin team's advice does not bind it to adopt the generalized result (FINAL-SET pt-076: an offer, not an obligation; open register 2, tech2-044).
13. Sharing inside Durion does not wait for the innovation to be recorded as Durion IP: the recording runs alongside the sharing. Recording must come before any disclosure outside Durion (open source, a partner, a customer or a publication), and this capability discloses nothing outside Durion (third open register P-65, pt3-069, 10 December 2026; draft; the evidence behind it is not yet in the RAG, pt4-096). Scenario "Sharing inside Durion does not wait for the IP to be recorded, and nothing leaves Durion first" (fourth open register pt4-032).

It promises nothing about whether the Technical Team takes the innovation in or what it decides, nor about whether another team adopts the result; the report back of outcome and credit, and the adoption report, are the Technical Team's to give (Product Evolution 5; Experimentation & Innovation 2).

## Error behaviour

New codes are proposed in the notes for the team's `contracts/errors.md`. No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* Sharing is asked for and no innovation is held in Local innovation for it | `pt.not-found.innovation-not-found` (existing) | Nothing is drafted or handed over | Have the innovation recorded in Local innovation first (Innovation capture) |
| *Proposed.* A write-up is looked for and none exists for the innovation | `pt.not-found.innovation-write-up-not-found` | Nothing is returned as a write-up | Have one drafted |
| The shared innovation is asked for and the drafted write-up has not been approved | `pt.not-ready.innovation-sharing-not-approved` | No innovation has been handed over (guarantee 2) | Take the drafted write-up to the Innovation liaison for approval |
| The Innovation liaison declines the drafted write-up | `pt.declined.innovation-sharing-not-accepted` | Nothing is handed over; the innovation stays in Local innovation | Change the write-up and propose it again, or leave the innovation where it is |
| Sharing is asked to assign intellectual property, or is treated as an assignment | `pt.not-permitted.sharing-assigns-no-intellectual-property` | No intellectual property is assigned (guarantee 3) | Take the assignment to Intellectual property support (Business Support Team), where it is prepared for the Management Team's approval |
| *Proposed.* The write-up would hold customer information or name a person, or it cannot be said what it must contain | `pt.undecided.innovation-write-up-content-undefined` | Open: nothing is handed over that holds such a fact | Stop and raise the open question (open question 3) |
| *Proposed.* The Technical Team cannot or does not take the innovation in | Open: the code belongs to the Technical Team's side | Open (open question 5) | Open |

The row for `pt.undecided.retirement-harvest-scope-undefined` was removed: what the harvest covers and when it comes are settled (Product Evolution 10; guarantee 5).

## Rules enforced

- `mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team`: guarantee 3 and the `not-permitted` error.
- Guarantee 2 rests on Product Evolution 1 (decisions from the steward survey); no rule in a catalog states it.
- Guarantee 1 upholds two statements that have no catalog entry: the Product Team domain map's Local innovation row, and the Technical context map's design rule 3 (generalizing happens at the Technical Team's boundary, so the team hands over in its own terms).

## Related capabilities

Edges to capabilities of `pt:journey/product-retirement` and `pt:journey/local-innovation-sharing`; all are in the graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Innovation sharing | triggers | Product Team innovation intake (`tech:capability/product-team-innovation-intake`) | The approved hand-over (guarantee 1) is what the intake receives; both context maps carry "innovations discovered locally" |
| Innovation sharing | precedes | Production infrastructure operation (`pt:capability/production-infrastructure-operation`) and Records disposal (`bss:capability/records-disposal`) | The harvest comes before switch-off and record disposal (Product Evolution 10). Replaces the earlier `precedes` from Product retirement execution to Innovation sharing; now in the graph |
| Innovation capture (`pt:capability/innovation-capture`) | precedes | Innovation sharing | At a retirement, Innovation capture gathers the innovations and reusable knowledge first (Product Evolution 10); now in the graph |
| Innovation sharing | triggers | Semantic model registration (`tech:capability/semantic-model-registration`) | At the harvest stage of `pt:journey/product-retirement`, an offer and not an obligation, with no new stage (open register, pt-076); in the graph, with `props.note` and `props.basis` and no new field (open register 2, pt2-055) |
| Innovation sharing | precedes | Product results reporting (`pt:capability/product-results-reporting`) | Journey stage 8 before stage 9. Mere order |
| Innovation adoption reporting (`tech:capability/innovation-adoption-register`) | triggers | Innovation sharing | The adoption report sent to the origin team is attached to the innovation's record (guarantee 7; Experimentation & Innovation 2); in `pt:journey/local-innovation-sharing`, stage 7, which is removed (open register, pt-075); the adoption report is sent on the "innovations discovered locally" link and recorded here; now in the graph |
| Innovation sharing | requires | Innovation capture (`pt:capability/innovation-capture`) | Precondition 1: an innovation is held in Local innovation |
| Local innovation trials (`pt:capability/local-innovation-trials`) | precedes | Innovation sharing | A trial, when run, comes before sharing (Experimentation & Innovation 14) |

## Links

- Capability entry: [`../capabilities/innovation-sharing.md`](../capabilities/innovation-sharing.md)
- Specification: [`../specifications/innovation-sharing.feature`](../specifications/innovation-sharing.feature)
- Rules: [`ip-assignment-reserved-to-the-management-team`](../../../management/knowledge-catalog/policies/ip-assignment-reserved-to-the-management-team.md)
- Decisions: Product Team decisions from the steward survey, Product Evolution 1, 5, 10 and 11; Technical Team, Experimentation & Innovation 2 and 14; open register pt-062, pt-075, pt-076, tech-079; open register 2 tech2-044, pt2-054, pt2-055; third open register P-65 (pt3-069). Product Team domain map, Product Evolution row "Local innovation"; table "What the team decides, and what is reserved" (assigning IP is reserved outside the Product Team).
- Cross-domain contracts it relies on: [`local-innovation-to-technology-research-experiments-innovations-discovered-locally.md`](local-innovation-to-technology-research-experiments-innovations-discovered-locally.md)

## Open questions

1. *Settled (Experimentation & Innovation 14):* a local trial is optional; the write-up carries its result when there is one.
2. *Settled (third open register P-65, pt3-069 and pt3-041, 10 December 2026):* recording as Durion IP runs alongside sharing inside Durion and must come before any outside disclosure (guarantee 13). `pt.undecided.innovation-sharing-prior-steps` retires with no replacement. Evidence in part: under US federal patent law, a public disclosure before a patent filing can bar the patent, except the inventor's own disclosure within one year before filing; no rule was found that requires recording before sharing inside Durion (`mgmt:rag/research-note-valid-ip-assignments-us-federal`, finding 5, carried from earlier research and not read again). Needs evidence: that finding checked against the source; US federal trade-secret law; Canadian law on disclosure (the Patent Act was not read).
3. What a write-up must contain, and whether it may hold customer information or name the member who made the discovery. *Proposed:* it names no person and no customer.
4. *Settled (Product Evolution 1):* the Innovation liaison's approval suffices.
5. Whether the Technical Team may decline an innovation at intake, and what the team does then. *Settled in part (Product Evolution 5; open register, pt-075 and tech-079):* the outcome and credit come back through the Technical Team's generalization and validation journey, sent by `tech:capability/product-team-innovation-intake`; contract open question 2 of the Technical Team's `innovation-generalization` is closed (open register 2, tech2-044): the Innovation generalizer asks the origin team about meaning through that intake, the answer is recorded as advice, and the approval does not wait (guarantee 12). Whether the Technical Team may decline at intake stays open.
6. *Settled (Product Evolution 10 and 11):* the harvest covers innovations and reusable knowledge, comes before stages 6 and 7, and the remaining members, or else the rebuild's role in Product portfolio management, speak for the team. Who holds the Innovation liaison role is a role question, parked.
7. Where in the Technical Team the innovation arrives: Technology research & experiments (both context maps) or Generalization & validation (the Product Team graph's edge from this capability).
8. Whether an innovation referred as a new product idea is also shared, and in which order.
9. Which operation in Local innovation gives the origin team's answer to a meaning query (open register 2, tech2-044 names none), and who answers for the origin team: a role question, parked (`pt:role/innovation-liaison` is a candidate only).
