---
id: tech:catalog/capability/adoption-support
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/adoption-support]
sources:
  - ontologies/technical/domain-models/domain-map.md (Experimentation & Innovation, Packaging & dissemination; purpose "Practices and tooling, not execution" and "Demonstrate, don't police"; Decisions from review "How many registers does the Technical Team keep of what it has recommended and who adopted it?")
  - ontologies/technical/domain-models/context-map.md (Product Teams, "Packaging & dissemination | packaged reusable assets | Out to the team"; domain coupling "Experimentation & Innovation → Product Teams, Open host service"; shared kernel "Experiment, innovation, reusable asset, adoption")
  - ontologies/product-team/domain-models/context-map.md (Technical Team, "Product engineering | packaged reusable assets | Into the Product Team")
  - ontologies/technical/domain-models/journey-map.md (Recommending an agent framework or automation tool, stage 6; Adopting a packaged innovation; Packaging and releasing a validated innovation, stage 6)
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability and roles; none agreed)
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/capability/adoption-documentation
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 6)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 9)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 11)
  - ontologies/management/domain-models/reviews/open-register-3/BOARD-ANSWERS.md (R-51, tech3-074)
---

# Adoption support

Helping other teams adopt a packaged innovation, driven by demonstrated value and never as an approval gate.

## Where it sits

Subdomain **Packaging & dissemination**, in the Technical Team's **Experimentation & Innovation** domain: "Packaging validated innovations, documenting them and helping other teams adopt them" (Technical domain map). The subdomain says where the responsibility sits; it does not act. Packaging sits in Innovation packaging and documenting in Adoption documentation, other candidate capabilities of the same subdomain; recording what was recommended and who adopted it sits in Reusable frameworks & components ([policy](../policies/one-register-of-recommendations-and-adoptions.md)).

What reaches the Product Teams is recorded in both teams' context maps:

- Technical context map, Product Teams: "Packaging & dissemination | packaged reusable assets | Out to the team".
- Product Team context map, Technical Team: "Product engineering | packaged reusable assets | Into the Product Team".

The coupling is an **open host service**: "Packaged assets are published once. Teams adopt them because they help, not because they must" (Technical context map, section 2). The graph relates this capability to the Product Team's **Product Evolution** domain ("destination of packaged reusable assets"), while both context maps end the row in **Product engineering** (Product Development) (Open questions 5).

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Innovation disseminator (`tech:role/innovation-disseminator`).
- **Contributing:** Technology researcher (`tech:role/technology-researcher`): "Demonstrations drawn from the original experiments"; Mentor (`tech:role/mentor`): "Learning support for members of adopting teams through shared work".
- **Confirms that a demonstration honestly shows the value:** Innovation generalizer (`tech:role/innovation-generalizer`), against the validation evidence (The Board, R-51, tech3-074, 10 December 2026). Not yet a relation in the graph (Open questions 8).
- In `tech:journey/agent-framework-recommendation`, stage 6, the journey map also names the Agent tooling engineer (`tech:role/agent-tooling-engineer`); on the adopting side, `tech:journey/innovation-adoption-by-a-team` names the Product engineer (`pt:role/product-engineer`).

## How it is done

Candidate, from the graph: mode **AI-assisted**, with **AI-autonomous** as a secondary mode; provider **in-house**. Reason given there: "Helping a team adopt by demonstrated value needs a person working with it; AI can answer routine questions unattended." Which questions are routine is not recorded (Open questions 3).

## Starts when

- The framework or tool has been recommended and entered in the register, and help is offered to the teams (`tech:journey/agent-framework-recommendation`, stages 5 and 6; outcome "recommended and registered with adoption help").
- A team asks to adopt a packaged innovation, or sees it demonstrated and wants it (`tech:journey/innovation-adoption-by-a-team`, trigger and stage 1).
- A team that has decided to adopt is implementing it (`tech:journey/innovation-adoption-by-a-team`, stage 3, after the team's own decision in stage 2).

## Ends when

*Proposed* boundary, drawn from the candidate journeys and not from a decision: the team has had the demonstration or the help it asked for, recorded with the item and the team; the team has adopted, or chosen not to. Implementing the item is the team's (`tech:journey/innovation-adoption-by-a-team`, stage 4); confirming and recording the adoption sits in Innovation adoption reporting and the recommendation and adoption register (stage 5).

## Exceptions

Settled by a domain map, a context map or a catalog rule:

- **Never an approval gate.** Product Teams are customers; interfaces to them are services or published constraints, never routine approval gates (context-map design rules; graph description). Adoption is driven by demonstrated value and only Standards-approved standards bind (Technical domain map, purpose). Help asks no approval of the team and gives none; the team may choose not to adopt.
- **The team decides and does the work.** The decision to adopt is the team's own (`tech:journey/innovation-adoption-by-a-team`, stage 2, Product Team consensus); implementation in the product is the team's (stage 4). The Technical Team runs nothing in production (domain map, scope decision "Production operations"); demonstrations run in its own tools-development sandboxes ([policy](../policies/tools-development-sandboxes-are-non-production.md)).
- **Help is not registration.** Adoption support records nothing in the register; there is one register, in Reusable frameworks & components ([policy](../policies/one-register-of-recommendations-and-adoptions.md)).
- **It shows tools and methods; architectures are shown elsewhere.** Adoption support demonstrates tools and methods. Architecture demonstration (Reference architectures & patterns) shows only architectures (steward survey decision, Experimentation & Innovation 6).
- **A recommended agent framework is demonstrated here.** Agent framework evaluation records the findings and decides the recommendation; Adoption support demonstrates and helps (steward survey decision, AI & Agent Engineering 9, as amended in review).
- **Tooling built from a method is helped elsewhere.** Tooling built from a domain agent method or from another team's process follows the full innovation path and is helped in Component adoption support, not here (steward survey decision, AI & Agent Engineering 11).
- **Every demonstration is confirmed as honest.** Each demonstration carries a confirmation by Packaging & dissemination that it honestly shows the value of the item; a demonstration not so confirmed is shown to no team (same decision). The Innovation generalizer confirms, against the validation evidence; the Innovation disseminator contributes (The Board, R-51, 10 December 2026; Open questions 8).

Not settled; each is an open question:

- Whether it covers a recommended framework or component that was not packaged here, and how it divides that work with Component adoption support (Open questions 1).
- How teams learn that help is on offer (Open questions 2).
- Which questions AI may answer unattended (Open questions 3).
- Help for a team that is not a Product Team (Open questions 4).

## Rules it depends on

- [One register of recommendations and adoptions](../policies/one-register-of-recommendations-and-adoptions.md) (Technical Team, draft).
- [Tools-development sandboxes are non-production](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft), point 1.
- "Product Teams are customers. Interfaces to them are services or published constraints with help to meet them, never routine approval gates" (context-map design rules). Recorded; no catalog entry.
- "Demonstrate, don't police" (Technical domain map, purpose). Recorded; no catalog entry.
- No law is stated here.

## Used by

- `tech:journey/agent-framework-recommendation`, "Recommending an agent framework or automation tool", stage 6, Demonstration and adoption help. The specification and contract are written for this journey.
- Its home journey is `tech:journey/innovation-adoption-by-a-team` (stages 1 and 3). Also, in the graphs: `tech:journey/innovation-packaging-and-release` (6), `tech:journey/shared-component-lifecycle` (3), `tech:journey/mandatory-change-method-supply` (7), `tech:journey/mandatory-change-tooling-supply` (6), `tech:journey/ontology-method-development`, `tech:journey/domain-agent-method-release`, `tech:journey/agent-interview-method-adaptation`, `tech:journey/domain-agent-tooling-release` (stage 6 to use Component adoption support instead, AI & Agent Engineering 11), `tech:journey/agent-tooling-fault-correction`, `tech:journey/agent-tooling-retirement`, `tech:journey/pipeline-tooling-adoption`, `tech:journey/incident-practice-learning` and `mgmt:journey/standard-non-conformance`.

## Specification

[`../specifications/adoption-support.feature`](../specifications/adoption-support.feature)

## Contract

[`../contracts/adoption-support.md`](../contracts/adoption-support.md) (draft), and the cross-domain contract for the row "packaged reusable assets", written with this entry: [`../contracts/packaging-dissemination-to-product-engineering-packaged-reusable-assets.md`](../contracts/packaging-dissemination-to-product-engineering-packaged-reusable-assets.md) (draft).

## Personal data

None intended. What is recorded names the item and the team helped, not a member. Which members of an adopting team took part in shared work with a Mentor, and what they learned, are facts about identifiable people, held where the work sits and never in this repository.

## Open questions

1. **Packaged innovations or anything recommended.** The graph description says "a packaged innovation"; this journey uses the capability for a recommended agent framework or automation tool, which may be a third party's and not packaged here, and `tech:journey/shared-component-lifecycle`, stage 3, puts it beside Component adoption support (Reusable frameworks & components). Whether it covers recommended frameworks and components, and how the two divide the help, is not recorded. **Decided in part:** a recommended agent framework or automation tool is demonstrated and helped here (AI & Agent Engineering 9), and tooling built from a domain agent method or another team's process is helped in Component adoption support (AI & Agent Engineering 11); other recommended components remain open. Needs agreement from `tech-architecture-standards`.
2. **Announcement.** "No capability names how a release is announced to the teams" (gap, `tech:journey/innovation-packaging-and-release`, stage 6). How a team learns that a recommendation and help exist is open; nothing here announces.
3. **Routine questions.** The secondary mode lets AI "answer routine questions unattended"; which questions are routine, and what answers may rest on (for example only approved adoption documentation), is not recorded.
4. **Teams other than Product Teams.** The graph description says "other teams"; the only recorded row runs to the Product Teams. Help for the Business Support Team or the Management Team (for example in `mgmt:journey/standard-non-conformance`) has no row.
5. **Where the row ends.** The graph names the Product Team's Product Evolution domain as destination; both context maps end the row in Product engineering. Needs agreement from `pt-product-evolution` and `pt-product-development`.
6. **The reasons for not recommending.** The journey outcome includes "the reasons for not recommending it are published"; no capability in stage 6, this one included, is recorded as publishing them. Needs agreement from `tech-architecture-standards`.
7. **Role question, parked:** who holds the Innovation disseminator role belongs in the Management domain map's open questions.
8. **Who confirms a demonstration is honest.** Settled (The Board, R-51, tech3-074, 10 December 2026): the Innovation generalizer confirms, checked against the validation evidence; the Innovation disseminator, who gives the demonstration, contributes and does not confirm its own demonstration. Architecture demonstrations keep the Reference architect's confirmation (Architecture demonstration). Stage 1 of `tech:journey/innovation-adoption-by-a-team` keeps both Adoption support and Architecture demonstration; which one is used depends on whether the packaged innovation is an architecture.
