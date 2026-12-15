---
id: pt:catalog/capability/succession-case-preparation
status: accepted
steward: pt:role/continuity-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/succession-case-preparation]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md (Product Evolution, Product succession & continuity; "What the team decides, and what is reserved"; Decisions from review; Open questions, 5)
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team
  - mgmt:catalog/policy/team-failure-determination-reserved-to-the-management-team
  - mgmt:catalog/policy/first-members-and-rebuilding-in-portfolio
  - mgmt:catalog/contract/product-succession-and-retirement
  - pt:catalog/contract/product-health-assessment
  - pt:catalog/contract/product-continuity-planning
  - mgmt:rag/organizational-operating-model
---

# Succession case preparation

Setting out the team's situation and options for the Management Team's decision on splitting the team, recruiting successors or transferring the product, including telling it when the team can no longer run its product and needs cover or a rebuild.

In the journey *Deciding the succession, transfer or retirement of a product* (stage 1, Preparation of the succession case) it is where the product's own team sets out what the Management Team will decide on at stage 2. The capability is a proposal of the domain agent (graph, `basis: proposal`), not taken from a domain map.

## Where it sits

Subdomain **Product succession & continuity**, in the Product Team's **Product Evolution** domain. The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to the Management Team's Product portfolio management ("destination of the case; the reserved decision; arrangement of cover or a rebuild").

No context-map row carries the succession case out of Product succession & continuity. Two rows are near it, and neither names the case:

- "proposals ⇄ venture, succession & failure decisions" (two-way) joins the Management Team to **New product & ontology proposals**, a different subdomain of the same domain. It brings succession decisions in; what goes out is named "proposals".
- "Cover for a product whose team cannot run it" comes into Product succession & continuity from the Management Team. It carries the cover, not the team's word that cover is needed.

See Open questions, 1.

## Roles

- **Accountable:** Continuity steward (`pt:role/continuity-steward`).
- **Contributing:** Roadmap steward (`pt:role/roadmap-steward`; product results and roadmap outlook for the case).
- **In the journeys, from other roles:** Team finance steward (`pt:role/team-finance-steward`) at the preparation stage of `pt:journey/succession-decision`; Team governance liaison (`pt:role/team-governance-liaison`) at its submission stage and at the notice stage of `pt:journey/product-cover-handover`; Consensus facilitator (`pt:role/consensus-facilitator`) where the team agrees to submit. On the Management Team's side, the Portfolio steward (`mgmt:role/portfolio-steward`) takes part in the decision that follows.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "The case concerns members' futures and may admit the team cannot continue; members must write it honestly themselves, with AI help."

## Starts when

Any of these, each from a journey (all candidates):

- The product health review shows the product has outgrown the team, or members' plans put support of the product at risk (trigger of `pt:journey/succession-decision`; the case is prepared at its stage 2).
- The team can no longer run its product, for example after losing most of its people (trigger of `pt:journey/product-cover-handover`, stage 1, Notice to the Management Team).
- A continuity concern: the continuity plan finds the team cannot keep the product supported by its own means (`pt:catalog/contract/product-continuity-planning`, Outputs and guarantee 3).

Whether the Management Team can ask a team for a succession case (after a portfolio review or a failure determination, the other grounds of `mgmt:journey/product-succession-or-retirement`) is not recorded (Open questions, 6).

## Ends when

The Continuity steward has recorded the succession case: the team's situation and its options, in the members' own words. In the journeys the case then goes to the Management Team (`pt:journey/succession-decision`, stage 4, Submission to the Management Team), where it is one of the grounds for a succession decision (`mgmt:catalog/contract/product-succession-and-retirement`, precondition 1). How it gets there is not recorded (Open questions, 1).

## Exceptions

Settled by a recorded decision or by the sources:

- **The case favours an option.** It decides none. Whether a team is split, successors are recruited or the product is transferred is decided by the Management Team ([policy](../../../management/knowledge-catalog/policies/product-succession-and-retirement-reserved-to-the-management-team.md); Product Team domain map, Product succession & continuity). The team's own agreement is never the decision (`mgmt:catalog/contract/product-succession-and-retirement`, guarantee 2).
- **The team can no longer run its product.** The case says so, and that cover or a rebuild is needed (graph description). The team arranges neither: arranging cover is reserved to the Management Team (Product Team domain map, Decisions from review, "What is reserved to the Management Team in an emergency?"), and rebuilding a team that has lost most of its people sits in Product portfolio management ([policy](../../../management/knowledge-catalog/policies/first-members-and-rebuilding-in-portfolio.md)).
- **The case admits the team cannot continue.** It declares no team failing: that determination is the Management Team's ([policy](../../../management/knowledge-catalog/policies/team-failure-determination-reserved-to-the-management-team.md)).
- **Only an AI-drafted text exists.** It is not the team's succession case: members write the case themselves, with AI help (the graph's reason for the mode; candidate).
- **The case rests on the product's health and no health judgement stands.** Computed indicators are not shown in the case as a judgement (`pt:catalog/contract/product-health-assessment`, guarantee 2).
- **Members cannot agree the case.** The case is submitted only on the team's consensus. Members who cannot agree ask Business Support for consensus facilitation (mediation); if that brings no consensus, the Management Team decides, and its decision binds the team once the team and facilitation have both failed (K-03). The team never sends the matter to the board of directors itself. With most members gone, the remaining members agree; if none remain, the role in Product portfolio management that holds the rebuild speaks for the team (Product Evolution 11). Decided in the third open register (pt3-040; escalation path E-0 to E-3, 10 December 2026); draft.

Not settled; each is an open question:

- What a succession case must hold, and whether it may put the retirement of the product.
- How the case reaches the Management Team, and how fast when the team can no longer run its product.
- What the case may say about named members and their plans, and who may see it.
- Whether a recorded case can be changed or withdrawn once the Management Team has it.

## Rules it depends on

- [The succession, transfer and retirement of a product are reserved to the Management Team](../../../management/knowledge-catalog/policies/product-succession-and-retirement-reserved-to-the-management-team.md) (Management Team, draft).
- [Determining that a team is failing is reserved to the Management Team](../../../management/knowledge-catalog/policies/team-failure-determination-reserved-to-the-management-team.md) (Management Team, draft).
- [First members and rebuilding sit in Product portfolio management](../../../management/knowledge-catalog/policies/first-members-and-rebuilding-in-portfolio.md) (Management Team, draft).
- Arranging cover when the team cannot run its product is reserved to the Management Team: Product Team domain map, Decisions from review. No catalog policy states it yet.
- No rule in a catalog says what a succession case holds or who writes it; that members write it themselves rests on the graph's candidate mode and its reason.

## Used by

- `mgmt:journey/product-succession-or-retirement`, "Deciding the succession, transfer or retirement of a product", stage 1, Preparation of the succession case.
- Other journeys in the graphs, not taken through phase 5 for this capability: `pt:journey/succession-decision` (stage 2, Preparation of the succession case and options; stage 4, Submission to the Management Team) and `pt:journey/product-cover-handover` (stage 1, Notice to the Management Team).

## Specification

[`../specifications/succession-case-preparation.feature`](../specifications/succession-case-preparation.feature)

## Contract

[`../contracts/succession-case-preparation.md`](../contracts/succession-case-preparation.md) (draft)

## Open questions

1. **How the case reaches the Management Team.** The graph names Product portfolio management as the destination, and the Management Team's contract takes a succession case as a ground "from Product succession & continuity". No context-map row carries the case out of Product succession & continuity. Whether the case travels on the row "proposals ⇄ venture, succession & failure decisions" (which starts in New product & ontology proposals), on a new row, or, when the team cannot run its product, with the emergency referral from Consensus decisions & escalation is not recorded. The same question is open on the Management Team's side (`mgmt:catalog/contract/product-succession-and-retirement`, open question 3).
2. **What the case must hold.** The graph says "the team's situation and options"; the Management glossary says what it must hold is not recorded. Whether the health judgement, the key dependencies, the continuity plan and a forecast are required parts is not stated anywhere. The graph names three options (split, successors, transfer); the Management Team's journey also decides retirement, and "abandon a product" is reserved (domain map). Whether a team may put retirement in its case is not recorded.
3. **Whether the team agrees the case.** Settled (third open register pt3-040, 10 December 2026): recorded by the Continuity steward, submitted on the team's consensus (stage 3 of `pt:journey/succession-decision`); failure takes facilitation, then the Management Team's decision; few members, Product Evolution 11. Whether the two other journeys need a consensus stage of their own is not recorded.
4. **A case about people.** The graph's reason says the case "concerns members' futures". What it may say about named members and their plans, who inside the team and in the Management Team may see it, and how long it is kept are not recorded. The Management Team's contract marks the ground for a decision as holding no personal data. No legal point is stated here: no source in the RAG covers what US federal or state law (states not listed) or Canadian law requires for employee personal information of this kind.
5. **Change and withdrawal.** Whether a recorded case can be revised or withdrawn, and until when, is not recorded.
6. **A case the Management Team asks for.** The Management Team's journey starts on a case, a portfolio review or a failure determination. Whether the team prepares a case in the last two, and on whose request, is not recorded. A request would be a fact the team receives, not a gate.
7. **The forecast.** `pt:journey/succession-decision` prepares the case with Revenue and cost forecasting, which sits in Team budget & P&L (Finance domain). No context-map row carries a forecast to Product succession & continuity.
8. **Role question, parked:** who holds the Continuity steward role, and who holds it when most members have left, is a role question for the Management domain map's open questions.
