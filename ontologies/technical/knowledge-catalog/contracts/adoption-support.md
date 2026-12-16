---
id: tech:catalog/contract/adoption-support
status: accepted
steward: tech:role/innovation-disseminator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/adoption-support
graph_nodes: [tech:capability/adoption-support]
sources:
  - tech:catalog/capability/adoption-support
  - tech:catalog/specification/adoption-support
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/contract/recommendation-and-adoption-register
  - tech:catalog/contract/adoption-documentation
  - tech:catalog/contract/packaging-dissemination-to-product-engineering-packaged-reusable-assets
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 6)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 9)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 11)
  - ontologies/management/domain-models/reviews/open-register-3/BOARD-ANSWERS.md (R-51, tech3-074)
---

# Adoption support: capability contract

Promises a Product Team that wants a recommended or packaged item that it can see the item working and get help while it adopts it, that the help asks and gives no approval, that the team keeps its decision and does the work in its own product, and that helping records nothing in the register. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The recommended or packaged item | What the Technical Team recommends, as the register shows it; in this journey, an agent framework or automation tool whose recommendation Agent framework evaluation decided (steward survey decision, AI & Agent Engineering 9) | Reusable frameworks & components (`tech:capability/recommendation-and-adoption-register`, stage 5); Automation & agent tooling (`tech:capability/agent-framework-evaluation`, the recommendation); for a packaged innovation, Innovation packaging (same subdomain) | no | always |
| The approved adoption documentation | Documentation from which a team can understand and adopt the item | Adoption documentation, same subdomain (stage 6) | no | when it exists |
| The team's request | That a team asks to see the item or for help adopting it | Product engineering, a Product Team (context-map row "packaged reusable assets"). An input fact, not a request to approve | no | always |
| The team's decision to adopt | That the team has decided, by its own consensus, to adopt the item | The Product Team (`tech:journey/innovation-adoption-by-a-team`, stage 2) | no | for help during implementation |
| Demonstrations drawn from the original experiments | What the experiments showed, for a demonstration | Technology researcher (`tech:role/technology-researcher`), contributing role in the graph | no | when the item came from an experiment |
| The honesty confirmation | That the demonstration honestly shows the value of the item | Packaging & dissemination (steward survey decision, Experimentation & Innovation 6): the Innovation generalizer (`tech:role/innovation-generalizer`) confirms, checked against the validation evidence; the Innovation disseminator, who gives the demonstration, contributes (The Board, R-51, tech3-074, 10 December 2026) | no | always, before a demonstration is shown |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The demonstration | That the item was shown working to a team, in a tools-development sandbox | The Product Team (context-map row "packaged reusable assets"); *Proposed:* recorded in Packaging & dissemination | no |
| *Proposed.* The adoption help given | That a team was helped while adopting the item, and with what | The Product Team; recorded in Packaging & dissemination | no |
| *Proposed.* An answer to a routine question | Open: which questions are routine (entry, open question 3) | The Product Team | no |

## Preconditions

1. The item is recommended and the register shows it, or it is a packaged innovation (`tech:journey/agent-framework-recommendation`, stage 5 before stage 6; `tech:journey/innovation-packaging-and-release`, stages 5 and 6; specification, first scenario).
2. A team has asked to see the item or for help (first scenario; `tech:journey/innovation-adoption-by-a-team`, trigger). Open: the team is not a Product Team (entry, open question 4).
3. For help during implementation: the team has decided by its own consensus to adopt the item (third scenario; `tech:journey/innovation-adoption-by-a-team`, stages 2 and 3).
4. *Proposed.* For help to be read: it is recorded (guarantees 1 and 3).
5. For a demonstration: the item is a tool or a method, not an architecture, and Packaging & dissemination has confirmed that the demonstration honestly shows its value ("A demonstration is shown only once it is confirmed to show the value honestly"; "An architecture is shown in Architecture demonstration, not here"; steward survey decision, Experimentation & Innovation 6).

## Guarantees

1. *Proposed.* A team that asks sees the item working in a tools-development sandbox, and the demonstration is recorded with the item and the team ("A team that wants a recommended framework is shown it working").
2. Help asks the team for no approval and gives it none, and the team remains free not to adopt ("Help is not an approval gate"; context-map design rules; Technical domain map, "Demonstrate, don't police").
3. *Proposed:* Help during implementation is recorded with the item and the team; the team implements the item in its own product and nothing of the Technical Team runs in production ("Help during implementation follows the team's own decision and leaves the work to the team"; sandbox policy, point 1).
4. Adoption support records nothing in the recommendation and adoption register ("Help is not the record of an adoption"; `tech:catalog/policy/one-register-of-recommendations-and-adoptions`).
5. No demonstration is shown to a team before Packaging & dissemination has confirmed that it honestly shows the value of the item, and no architecture is demonstrated here (steward survey decision, Experimentation & Innovation 6). The Innovation generalizer confirms, against the validation evidence, and never the role that gives the demonstration alone (The Board, R-51, 10 December 2026).
6. A recommended agent framework or automation tool is demonstrated, and teams are helped with it, here; Agent framework evaluation records the findings and decides the recommendation and does not demonstrate ("A recommended agent framework is demonstrated here, not where it was evaluated"; steward survey decision, AI & Agent Engineering 9).
7. Tooling built from a domain agent method or from another team's process is not helped here: teams are helped to adopt it in Component adoption support, at the end of the full innovation path (steward survey decision, AI & Agent Engineering 11). No scenario states it.

Not promised, because nothing recorded supports it: that teams are told help is available (entry, open question 2); unattended answers to routine questions (entry, open question 3); help for a team that is not a Product Team (entry, open question 4); publishing the reasons for not recommending (entry, open question 6).

## Error behaviour

`tech.not-found.recommendation-not-in-register` is existing (Technical `errors.md`); every other code is new and is reported in the run notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* Help or a demonstration is asked for an item the register does not show as recommended, and that is not a packaged innovation | `tech.not-found.recommendation-not-in-register` (existing) | No help is recorded | Asks about a recommended item, or waits for the recommendation |
| *Proposed.* Help during implementation is asked before the team has decided to adopt | `tech.not-ready.team-has-not-chosen-to-adopt` | No implementation help is recorded; a demonstration is still available (guarantee 1) | The team decides by its own consensus, then asks again |
| *Proposed.* Help or a demonstration is asked for and none is recorded | `tech.not-found.adoption-help-not-found` | Nothing changes | Checks which item and team are meant |
| A demonstration is to be shown and Packaging & dissemination has not confirmed that it honestly shows the value | `tech.not-ready.demonstration-not-confirmed-honest` | Nothing is shown to the team (guarantee 5) | Has the demonstration confirmed, or changes it |
| A demonstration of an architecture is asked for | `tech.declined.architecture-demonstrated-elsewhere` | Nothing is demonstrated here (guarantee 5) | Architecture demonstration, in Reference architectures & patterns |
| Adoption support is asked to approve, require or stop a team's adoption, to do work in a team's product, to run something in production, or to record an adoption in the register | `tech.declined.outside-adoption-support` | Nothing is approved, required, stopped, done, run or recorded (guarantees 2 to 4) | The team decides and implements; Innovation adoption reporting passes adoptions to the register; a requirement on every team goes to the standards path |
| *Proposed.* A question is to be answered with no person present and no rule says which questions are routine | `tech.undecided.routine-adoption-questions-not-defined` | No unattended answer is given | A person answers; the open question is raised (entry, open question 3) |
| *Proposed.* Help is asked by a team that is not a Product Team, for which no context-map row carries it | `tech.undecided.adoption-support-for-a-team-without-a-row` | Nothing crosses on an assumed link | Stops and raises the open question (entry, open question 4) |

## Rules enforced

- `tech:catalog/policy/one-register-of-recommendations-and-adoptions`: guarantee 4 and the declined error.
- `tech:catalog/policy/tools-development-sandboxes-are-non-production` (point 1): guarantees 1 and 3.
- "Product Teams are customers ... never routine approval gates" (context-map design rules; no catalog entry): guarantee 2 and the declined error.

## Related capabilities

Edges to other capabilities of `tech:journey/agent-framework-recommendation` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/adoption-support` | requires | `tech:capability/recommendation-and-adoption-register` | Precondition 1 holds only because the register shows the recommendation (journey stage 5, then stage 6; outcome "recommended and registered with adoption help") |
| `tech:capability/agent-framework-evaluation` | precedes | `tech:capability/adoption-support` | The recommendation is decided in Agent framework evaluation before it is demonstrated here (guarantee 6; AI & Agent Engineering 9; edge proposed in `tech-ai-agent-engineering`'s survey knock-on notes) |
| `tech:capability/adoption-documentation` | precedes | `tech:capability/adoption-support` | Both in stage 6; in `tech:journey/innovation-packaging-and-release` documentation (stage 3) comes before the announcement (stage 6). Not `requires`: no source says help waits for documentation |

## Links

- Capability entry: [`../capabilities/adoption-support.md`](../capabilities/adoption-support.md)
- Specification: [`../specifications/adoption-support.feature`](../specifications/adoption-support.feature)
- Rules: [`one-register-of-recommendations-and-adoptions`](../policies/one-register-of-recommendations-and-adoptions.md); [`tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md)
- Decisions: Technical domain map, purpose ("Demonstrate, don't police") and Decisions from review "How many registers does the Technical Team keep of what it has recommended and who adopted it?"
- Cross-domain contracts it relies on: [`packaging-dissemination-to-product-engineering-packaged-reusable-assets`](packaging-dissemination-to-product-engineering-packaged-reusable-assets.md) (draft, written in this run). A recommended framework not packaged here may instead reach the team on [`reusable-frameworks-components-to-product-engineering-frameworks-standard-billing-integration`](reusable-frameworks-components-to-product-engineering-frameworks-standard-billing-integration.md) (entry, open question 1).

## Open questions

1. Whether the capability covers recommended frameworks and components not packaged here, and its division with Component adoption support (entry, open question 1). Decided in part: a recommended agent framework or automation tool is demonstrated and helped here (AI & Agent Engineering 9); tooling built from a domain agent method or from another team's process is helped in Component adoption support (AI & Agent Engineering 11). Other components remain open.
2. How teams learn that help is offered (entry, open question 2).
3. Which questions AI may answer unattended (entry, open question 3): the third output is open.
4. Help for teams other than Product Teams (entry, open question 4): precondition 2 is open for them.
5. The recording in guarantees 1 and 3 rests on @proposed scenarios (approval round 5c); guarantee 5 and precondition 5 rest on the steward survey decision (Experimentation & Innovation 6).
6. Settled (The Board, R-51, tech3-074, 10 December 2026): the Innovation generalizer confirms that a demonstration is honest, against the validation evidence, and the Innovation disseminator contributes (entry, open question 8). The two error codes the decision needs are defined (open register 2, tech2-035).
