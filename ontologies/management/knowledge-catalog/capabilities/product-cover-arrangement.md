---
id: mgmt:catalog/capability/product-cover-arrangement
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/product-cover-arrangement]
sources:
  - ontologies/management/domain-models/domain-map.md (Strategy & Governance, Product portfolio management; Decisions from review, "Who keeps a product running when its Product Team cannot?" and "Which Management subdomain arranges cover for a product whose team cannot run it?")
  - ontologies/product-team/domain-models/domain-map.md (Decisions from review, "What is reserved to the Management Team in an emergency?")
  - ontologies/management/domain-models/context-map.md (section 1, Product portfolio management to Talent acquisition and to Enterprise risk; section 3, Other Durion teams, Product Teams and Product portfolio management)
  - ontologies/product-team/domain-models/context-map.md (section 4, Management Team)
  - ontologies/management/domain-models/journey-map.md (Determining and responding to a failing Product Team; Arranging cover for a product its team cannot run)
  - ontologies/product-team/domain-models/journey-map.md (Handing a product to cover when the team cannot run it)
  - ontologies/management/knowledge-graph/graph.yaml (candidate capability, roles and journeys; none agreed)
  - mgmt:catalog/policy/product-cover-arranged-case-by-case-in-portfolio
  - mgmt:catalog/invariant/only-management-ends-employment
---

# Product cover arrangement

Arranges, case by case and from whoever is available, the people who keep a product running when its Product Team cannot.

It arranges the cover and ends it when a team takes the product back. It does not decide the product's future (succession, transfer, retirement), does not rebuild the team, and ends nobody's employment.

## Where it sits

Product portfolio management subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Decided: "Which Management subdomain arranges cover for a product whose team cannot run it? Product portfolio management." and "The Management Team arranges cover case by case from whoever is available. There is no standing operator, and the Technical Team still runs nothing in production." (Management domain map, Decisions from review). The Product Team domain map lists it among what is reserved to the Management Team in an emergency.

Graph relations (candidates): the Product Team's Product succession & continuity ("source of the product's continuity plan; hand-over of what is needed to run it"); Workplace technology & support ("use of break-glass access to recover the product's critical accounts"); Enterprise risk ("destination of the situation as a risk; coordination if it becomes a declared emergency"); Talent acquisition ("help finding available people").

## Roles

Candidates from the graph; none is agreed.

- Accountable: Portfolio steward (`mgmt:role/portfolio-steward`).
- Contributing: Chief technology officer (`mgmt:role/chief-technology-officer`; "Identification of people able to keep the product running").
- In this journey's stage 4, "Choice of response", the Portfolio steward and the Chief technology officer are named.
- In the other candidate journeys: the Continuity and emergency coordinator (`mgmt:role/continuity-and-emergency-coordinator`) in the arrangement of cover (`pt:journey/product-cover-handover`, stage 2); the Technical Team's Talent pathway steward and the People and pay framework steward in finding available people (`mgmt:journey/product-cover-arrangement`, stage 3).

## How it is done

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: "AI can find who is available and able; asking people to step in and agreeing terms needs a person."

## Starts when

In this journey: cover is the response chosen for a Product Team determined to be failing (`mgmt:journey/failing-team-response`, stage 4, "Choice of response"; the journey's outcome lists cover among the responses). No capability in the journey makes the choice of response, and a team determined to be failing is not, as such, a team that cannot run its product (open questions 1 and 2).

In general: a Product Team cannot run its product, for example because most members are unavailable (trigger of `mgmt:journey/product-cover-arrangement`). What "cannot run" means, and who reports it when no member is available, is not recorded (open question 3).

## Ends when

The product is run by arranged cover until its team, or a rebuilt or successor team, takes it back (outcome of `mgmt:journey/product-cover-arrangement`; stage 6, "Return of the product to a team"). What shows that a team can take the product back is not defined (open question 6).

## Exceptions

Settled by a recorded decision:

- **No standing operator.** Cover is found case by case from whoever is available; nobody holds a standing duty to run products ([policy](../policies/product-cover-arranged-case-by-case-in-portfolio.md), point 2).
- **The Technical Team is not the operator.** The Technical Team still runs nothing in production (policy, point 3).
- **Cover ends nobody's employment.** Only a termination decision of the Management Team, in Employment & separation, does ([invariant](../invariants/only-management-ends-employment.md)).
- **Cover decides nothing about the product's future.** Succession, transfer and retirement are decided in Product succession and retirement, and rebuilding the team in Product Team rebuilding ([succession policy](../policies/product-succession-and-retirement-reserved-to-the-management-team.md); [first members and rebuilding](../policies/first-members-and-rebuilding-in-portfolio.md)).

Not settled; each is an open question:

- Nobody suitable is available.
- A person asked declines, or withdraws while covering.
- A Technical Team member is the person available (whether Technical Team people may provide cover as individuals is not decided; gap at stage 3 of `mgmt:journey/product-cover-arrangement`).
- The situation is, or becomes, a declared emergency (Enterprise risk decides that, stage 2 of the same journey; how cover joins the coordination is not recorded).
- The product's critical accounts cannot be reached without emergency access (who may ask for its use is not set; [Break-glass access custody](break-glass-access-custody.md), open question 1).

## Rules it depends on

- [Cover for a product whose team cannot run it is arranged case by case in Product portfolio management](../policies/product-cover-arranged-case-by-case-in-portfolio.md) (Management Team, draft).
- [Only the Management Team ends employment](../invariants/only-management-ends-employment.md) (Management Team, draft).
- [The succession, transfer and retirement of a product are reserved to the Management Team](../policies/product-succession-and-retirement-reserved-to-the-management-team.md) and [First members and rebuilding sit in Product portfolio management](../policies/first-members-and-rebuilding-in-portfolio.md) (Management Team, drafts): what cover does not decide.
- [Determining that a Product Team is failing is reserved to the Management Team](../policies/team-failure-determination-reserved-to-the-management-team.md) (Management Team, draft): the determination that precedes this journey's choice of response.
- [Emergency access is not held in Identity & access management](../../../business-support/knowledge-catalog/policies/emergency-access-not-held-in-identity-access-management.md) (Business Support Team, draft): the recovery of critical accounts uses break-glass access held in Workplace technology & support.
- "The portfolio asks for capacity (roles, skills, timing), never for named people ... and no personal data flows back" (Management context map, section 2, Strategy & Governance to Human Resources). Recorded, with no catalog entry; finding named people for cover is at odds with it as written (open question 4).

No external constraint is linked. No source in the RAG covers what US federal or state law (states not listed), or Canadian law, requires when people are asked to step in to run a product outside their own team.

## Used by

- `mgmt:journey/failing-team-response`, stage 4, "Choice of response".
- Also, in the graphs, not taken through phase 5: `mgmt:journey/product-cover-arrangement` (stages 3 and 6), `mgmt:journey/cross-team-emergency` (stage 3) and `pt:journey/product-cover-handover` (stage 2).

## Specification

[`../specifications/product-cover-arrangement.feature`](../specifications/product-cover-arrangement.feature)

## Contract

[`../contracts/product-cover-arrangement.md`](../contracts/product-cover-arrangement.md) (draft)

## Personal data

The people arranged as cover are named people, and the terms they agree are about them: personal data. Where the record of who covers a product is held is not recorded (Human Resources holds personal data about employees; open question 4). The product's continuity plan and critical accounts are facts about the product, held by the Product Team and Workplace technology & support. Nothing personal is stored in this repository.

## Open questions

1. **Who chooses the response to a failing team.** Stage 4 of `mgmt:journey/failing-team-response` names the Portfolio steward and the Chief technology officer and lists cover, rebuilding and succession or retirement, but no capability makes the choice and no rule says how it is made. For the steward: it changes the journey's stages.
2. **Whether a failing team that can still run its product may be given cover.** The decision speaks of a product "whose Product Team cannot" run it; the failing-team journey offers cover as a response to failure. Whether cover may be imposed on a team that can still run its product, and whether that would be a routine gate on a Product Team, is not recorded. For the steward: it changes the specification's outcome.
3. What "cannot run its product" means, and who reports it when no member of the team is available (gap at stage 1 of `mgmt:journey/product-cover-arrangement`). No context-map row carries the report into Product portfolio management: the cover row runs out to the team only.
4. **Where the people come from, by name.** The graph relates the capability to Talent acquisition for "help finding available people" and the cover journey to the Technical Team's transfer candidates; the only row to Talent acquisition carries team capacity needs, "never for named people", and the Technical context map sends members available for selection to Product Teams and Business Support only.
5. **Technical Team people as cover.** Whether they may provide cover as individuals is not decided (gap at stage 3 of `mgmt:journey/product-cover-arrangement`). For the steward: it changes who the specification allows as cover.
6. What shows that the product's team, a rebuilt team or a successor team can take the product back, and who decides it (stage 6 of the same journey names the Portfolio steward).
7. The terms agreed with a person who steps in (duration, time, pay, the person's own team's work) are not recorded. Whether stepping in changes the person's TMLU, team membership or profit share is not recorded.
8. How the use of break-glass access to recover the product's critical accounts is asked for: no context-map row links Product portfolio management and Workplace technology & support, and who may ask for emergency access is not set.
9. Whether the cover situation is passed to Enterprise risk on the row "Product and delivery risk" (whose contract covers the failure determination only), and how cover joins a declared emergency's coordination.
10. Whether arranging cover is reserved only in an emergency (Product Team domain map) or also outside one (Management domain map).
11. Who arranges cover when the holder of the accountable role is unavailable, or has a personal stake in a person considered: a role question (Management domain map, open question 7) and a question for Governance's conflict-of-interest rule, which is not recorded.
