---
id: tech:catalog/contract/product-team-innovation-intake
status: accepted
steward: tech:role/technology-researcher
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/product-team-innovation-intake
graph_nodes: [tech:capability/product-team-innovation-intake]
sources:
  - tech:catalog/capability/product-team-innovation-intake
  - tech:catalog/specification/product-team-innovation-intake
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 14)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 3)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 10)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-079)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-075)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-044)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-054)
---

# Product Team innovation intake: capability contract

Promises a Product Team that an innovation it shares is recorded as received with its origin and in its own terms, on a person's confirmation, and that receiving it asks no approval and changes nothing in the team's product; and promises every other team that nothing is offered for reuse as received and nothing is run in production. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The shared innovation | What a Product Team discovered locally and has shared, in the team's own terms | Local innovation (`pt:subdomain/local-innovation`), Innovation liaison (`pt:role/innovation-liaison`); context-map row "innovations discovered locally". An input fact, not a request to approve | no. Open: whether the member who discovered it is named (entry, Personal data) | always |
| The origin team | Which Product Team the innovation comes from | Local innovation (`pt:subdomain/local-innovation`) | no | always |
| The result of the local trial | What the team's own small-scale trial, run in its own sandbox, showed; carried in the shared write-up | Local innovation (`pt:subdomain/local-innovation`); a trial is optional (steward survey decision, Experimentation & Innovation 14; where it runs is the Product Team's rule, P-66, K-16) | no | when a trial was run |
| That the innovation comes from a product being retired | That what is shared is the harvest of a retirement (`pt:journey/product-retirement`, stage 8) | Local innovation (`pt:subdomain/local-innovation`). Open: no context-map row says the retirement itself is made known to the Technical Team | no | when the origin team is retiring its product |
| Reusable knowledge that is not an innovation | The reusable knowledge of a retirement's harvest (the ontology, lessons); the Technical Team receives the harvest through this intake or the Shared semantic model registry (steward survey decision, Product Evolution 10). *Proposed:* Open: which route takes which kind (entry, open question 3) | Local innovation (`pt:subdomain/local-innovation`) | no | when the origin team is retiring its product |
| *Proposed.* Whether the innovation is recorded as Durion intellectual property | Open: when a local innovation needs recording is not decided (entry, open question 10) | Open: Intellectual property support (Business Support Team); no context-map row carries it to the Technical Team | no | Open |
| An early view of how far the innovation could be generalized | A person's first judgement of how general the innovation could become | Innovation generalizer (`tech:role/innovation-generalizer`), contributing role in the graph | no | when the Innovation generalizer gives one |
| The outcome of generalization and validation | That the innovation was generalized and validated, or not, with the result | Innovation generalization (`tech:capability/innovation-generalization`), Generalization & validation | no | for the reply to the origin team |
| The experiment's findings | What an experiment on the received innovation showed, as confirmed by the Technology researcher | Practical experimentation, same subdomain (`tech:journey/innovation-intake-and-experiment`, stage 6; open register 2, tech2-044) | no | for the findings to be sent to the origin team |
| The meaning query | The Innovation generalizer's question to the origin team about what its innovation means, before a draft generalization is approved | Innovation generalizer (`tech:role/innovation-generalizer`), Innovation generalization (open register 2, tech2-044) | no | when the Innovation generalizer asks one |
| The origin team's advice on meaning | The origin team's answer to the meaning query; advice only | Local innovation (`pt:subdomain/local-innovation`). Who answers for the team is a role question (`pt:role/innovation-liaison` is a candidate only) | no | when the origin team answers |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The received innovation | That an innovation is recorded as received, with its origin team and in that team's own terms | Technology researcher (`tech:role/technology-researcher`); held in Technology research & experiments | no |
| A candidate topic for the research agenda | That a received innovation is available to be chosen for investigation | Research agenda setting, same subdomain (`tech:journey/research-agenda-cycle`, stage 1) | no |
| The early view of generalization | How far the received innovation could be generalized, as first judged | Generalization & validation (`tech:subdomain/generalization-validation`), same domain | no |
| The outcome and credit back | The outcome of generalization and validation of the innovation, and the credit back to Local innovation | Local innovation (`pt:subdomain/local-innovation`), the origin team's side; row from Generalization & validation to Local innovation (open register, tech-079 and pt-075) | no |
| The experiment's findings | What an experiment on the innovation showed, sent to the origin team | Local innovation (`pt:subdomain/local-innovation`), on the same row from Generalization & validation to Local innovation (open register 2, tech2-044) | no |
| The meaning query | The Innovation generalizer's question about the meaning of the innovation | Local innovation (`pt:subdomain/local-innovation`), on the same row (open register 2, tech2-044) | no |
| The origin team's advice on meaning | The answer, recorded as advice | Innovation generalization (`tech:capability/innovation-generalization`), same domain | no |
| Promising results | What the investigation showed, where it holds up | Generalization & validation (context-map link "promising results", same domain). *Proposed:* Open: whether intake or Practical experimentation records them (entry, open question 1) | no |

## Preconditions

1. A Product Team has shared an innovation it discovered locally (context-map row "innovations discovered locally", both teams' maps; Innovation sharing, `pt:capability/innovation-sharing`; specification, first scenario).
2. The origin is a Product Team (the row names Product Teams only). Open: innovations from another team (entry, open question 8). Until it is decided, receiving them stops on `tech.undecided.innovation-source-not-a-product-team`. A post-incident finding is not an innovation received here: it goes directly into Incident practice guidance (steward survey decision, Delivery Practices & Tooling 3).
3. *Proposed.* For anything recorded against a received innovation (the early view, an investigation): the innovation is recorded as received (guarantee 1).

## Guarantees

1. An innovation a Product Team shares is recorded as received, with its origin team and in that team's own terms, and is available as a candidate topic for the research agenda ("An innovation a Product Team shares is received").
2. *Proposed.* An innovation counts as received only when a person holding the Technology researcher role has confirmed the record; a record an AI agent helped prepare is not a receipt by itself ("An innovation counts as received only when a person has confirmed it"). Rests on the graph's candidate mode.
3. Receiving an innovation asks no approval of the Product Team and changes nothing about the team's use of the innovation in its own product ("Receiving an innovation is not an approval of the Product Team's work").
4. Nothing of the investigation of a received innovation runs in production ("Investigating a received innovation runs nothing in production").
5. Intake offers nothing of a received innovation to another team for reuse; promising results are available for generalization and validation ("A received innovation is not offered to other teams as received").
6. An innovation is received whether or not the Product Team trialled it; when a trial was run, its result is recorded with the received innovation as the shared write-up carries it. Intake runs no local trial, and a local trial is the Product Team's, in its own sandbox ("An untrialled innovation is received; a trial's result is kept with it"; steward survey decision, Experimentation & Innovation 14, which covers only the Technical Team's experiments, K-16; a Product Team's own trial is governed by P-66).
7. A post-incident finding is not received as an innovation: it is not recorded here and goes to Incident practice guidance ("A post-incident finding is not received through intake"; steward survey decision, Delivery Practices & Tooling 3).

8. The origin team is sent the outcome of generalization and validation and the credit back to Local innovation, by this capability and by no other ("The origin team is told the outcome and given credit"; open register, tech-079 and pt-075). The reply is a report: it asks the team for no approval and changes nothing in its product.
9. The origin team is sent an experiment's findings on the received innovation, once the Technology researcher has confirmed them, by this capability and on the same row ("The origin team is sent an experiment's findings"; open register 2, tech2-044, stage 6 of `tech:journey/innovation-intake-and-experiment`). It is a report and asks the team for no approval.
10. A meaning query from the Innovation generalizer reaches the origin team through this capability, and the origin team's answer is recorded as advice and passed to Innovation generalization; the approval of a draft does not wait for it, and "The origin team's advice does not bind it to adopt the generalized result (FINAL-SET pt-076: an offer, not an obligation)" ("The origin team's answer on meaning is advice"; open register 2, tech2-044).

Not promised, because nothing recorded supports it: how long experiment records are kept (policy content; stage 6 gap of `tech:journey/innovation-intake-and-experiment`); that a received innovation is investigated, or when (ranking on the research agenda is undecided; entry, open question 12); that reusable knowledge other than an innovation is taken in (entry, open question 3); any assignment or recording of intellectual property (entry, Exceptions and open question 10).

## Error behaviour

`tech.not-ready.experiment-findings-not-confirmed` is existing; the other codes are new and are reported in the run notes for `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* An innovation is to be recorded as received and no Product Team has shared one | `tech.not-ready.innovation-not-shared` | Nothing is recorded as received | Waits for the Product Team to share it (Innovation sharing); the Technical Team's own finds go to Technology scouting |
| *Proposed.* Something is to be recorded against an innovation whose receipt a Technology researcher has not confirmed | `tech.not-ready.innovation-receipt-not-confirmed` | The innovation is not recorded as received (guarantee 2) | A person holding the Technology researcher role confirms the record, or sets it aside |
| *Proposed.* An innovation is asked about, or something is to be recorded against one, and no such innovation is recorded as received | `tech.not-found.received-innovation-not-found` | Nothing changes | Records the receipt first, or asks about another |
| Intake is asked to approve or stop a Product Team's use of its innovation, to run something in production, to offer a received innovation to another team as received, to assign intellectual property, to require a local trial before receipt, to run a Product Team's local trial, or to receive a post-incident finding | `tech.declined.outside-product-team-innovation-intake` | Nothing is approved, stopped, run, offered, assigned, required or received (guarantees 3 to 7) | Goes to Generalization & validation and Packaging & dissemination for reuse; to the Management Team for an assignment of intellectual property; to Incident practice guidance for a lesson from an incident |
| *Proposed.* What arrives comes from a team that is not a Product Team | `tech.undecided.innovation-source-not-a-product-team` | Nothing is recorded as received | Stops and raises the open question (entry, open question 8) |
| *Proposed.* What a retiring team hands over at the harvest is reusable knowledge that is not an innovation | `tech.undecided.harvest-of-knowledge-other-than-innovations` | Nothing of it is recorded as a received innovation | Stops and raises the open question (entry, open question 3) |
| *Proposed.* What is shared holds customer data or personal data, or an experiment would need data from the product | `tech.undecided.innovation-material-data-rules-not-stated` | Nothing of that data is taken in | Stops and raises the open question (entry, open question 6) |
| *Proposed.* The investigation needs the origin team and the team no longer exists after its product's retirement | `tech.undecided.origin-team-after-retirement-not-defined` | The record of the received innovation stands; guarantees 3 to 5 still hold | Stops and raises the open question (entry, open question 5) |
| The outcome is to be reported to the origin team and generalization and validation has reported none | `tech.not-ready.innovation-outcome-not-reported` (new) | Nothing is sent to the origin team (guarantee 8) | Waits for Innovation generalization to report the outcome |
| An experiment's findings are to be sent to the origin team and the Technology researcher has not confirmed them | `tech.not-ready.experiment-findings-not-confirmed` (existing) | Nothing is sent to the origin team (guarantee 9) | Waits for the Technology researcher to confirm the findings in Practical experimentation |
| *Proposed.* The origin team withdraws what it shared | `tech.withdrawn.innovation-withdrawn-by-origin-team` | Open; guarantees 3 to 5 still hold | Open (entry, open question 7) |

## Rules enforced

- `tech:catalog/policy/tools-development-sandboxes-are-non-production` (point 1, the team-wide rule that the Technical Team runs nothing in production; no team-wide catalog entry): guarantee 4 and the error `tech.declined.outside-product-team-innovation-intake`.
- `mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team`: the same error, where an assignment is asked for.
- "Product Teams are customers. Interfaces to them are services or published constraints with help to meet them, never routine approval gates" (context-map design rules; no catalog entry): guarantee 3.
- "Generalize at the boundary" (Technical context map, design principle 3 and section 2; no catalog entry): guarantees 1 and 5.

## Related capabilities

Edges to other capabilities of `pt:journey/product-retirement` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/innovation-sharing` | triggers | `tech:capability/product-team-innovation-intake` | Precondition 1: the approved hand-over (Innovation sharing, guarantee 1) is what this intake receives (context-map row "innovations discovered locally", both teams' maps; the graph and `pt:catalog/contract/innovation-sharing` give it as `triggers`) |

No edge is reported to the capabilities of stages 6, 7 and 9. The journey puts the harvest (stage 6) before records are kept or disposed of (stage 7) and the product is switched off (stage 8) (Product Evolution 10), but whether the harvest depends on either, or the report on the harvest, is not recorded (open question 3 below); an order resting on that is not reported as `precedes`.

## Links

- Capability entry: [`../capabilities/product-team-innovation-intake.md`](../capabilities/product-team-innovation-intake.md)
- Specification: [`../specifications/product-team-innovation-intake.feature`](../specifications/product-team-innovation-intake.feature)
- Rules: [`tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md) (point 1); [`ip-assignment-reserved-to-the-management-team`](../../../management/knowledge-catalog/policies/ip-assignment-reserved-to-the-management-team.md); [`retention-schedule-and-legal-holds-reach-everything`](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (the record of a received innovation)
- Decisions: Technical domain map, scope decision "Production operations" and Decisions from review "Lab environments"
- Cross-domain contracts it relies on: [`pt:catalog/contract/local-innovation-to-technology-research-experiments-innovations-discovered-locally`](../../../product-team/knowledge-catalog/contracts/local-innovation-to-technology-research-experiments-innovations-discovered-locally.md) (owned by Local innovation, Product Team), for the row "innovations discovered locally".

## Open questions

1. Settled: the Product Team's cross-domain contract for the row "innovations discovered locally" now exists, and this capability's tool design consumes the event `pt:event/innovation-sharing/innovation-shared` at `record-innovation-received` (open register 2, confirmation point 23). What goes back to Local innovation (outcome and credit, findings, meaning query) has no event that a Product Team operation consumes.
2. Settled (open register, tech-079 and pt-075): the reply and credit back are sent by this capability, used at stage 5 of `tech:journey/innovation-generalization-and-validation`; the row from Generalization & validation to Local innovation is drawn. The code `tech.undecided.findings-reply-to-origin-team-not-defined` is no longer used here. Settled (open register 2, tech2-044, Board choice C): the findings of an experiment and the meaning query are sent by this capability on the same row (guarantees 9 and 10); the stage 6 gap keeps only the retention of experiment records (policy content). The outcome of `pt:journey/local-innovation-sharing` is the one adopted in open register 2, pt2-054.
3. Decided in part (Product Evolution 10): in a retirement the harvest comes before records are disposed of and the product is switched off, covers innovations and reusable knowledge, and is received through this intake or the Shared semantic model registry. The journey's stages now put the harvest at stage 6, before stages 7 and 8. The harvested ontology goes to Semantic model registration by the typed edge `pt:capability/innovation-sharing` triggers `tech:capability/semantic-model-registration`, read as an offer (pt-076). Which route takes which kind, and with whom the conversation is held once the team is gone, are open (entry, open questions 3, 5 and 6).
4. Where intake ends and Practical experimentation begins (entry, open question 1): the fourth output is open, and guarantee 4 is promised for the investigation whichever capability runs it.
5. Guarantee 2 rests on the graph's candidate mode and mode reason; precondition 1 and guarantees 1 and 5 on decided scenarios, accepted journeys and the context maps; precondition 3 on nothing recorded.
6. Recording as Durion intellectual property (entry, open question 10): the sixth input is open; nothing here waits for it.
7. No law is stated; evidence is needed for the US (federal and the states involved, not listed) and Canada (entry, Personal data).
