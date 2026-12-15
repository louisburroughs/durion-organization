---
id: mgmt:catalog/capability/venture-establishment
status: accepted
steward: mgmt:role/portfolio-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/venture-establishment]
sources:
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 12)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 13)
  - ontologies/management/domain-models/domain-map.md (Strategy & Governance, Product portfolio management; Finance & Investor Relations, Capital planning; Human Resources; Decisions from review, "Who forms the first members of a new Product Team, or rebuilds a team that has lost most of its people?")
  - ontologies/management/domain-models/context-map.md (section 1, Product portfolio management to Talent acquisition, Capital planning to Product portfolio management; section 2, Strategy & Governance to Human Resources; section 3, Product Teams)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys)
  - mgmt:catalog/policy/first-members-and-rebuilding-in-portfolio
  - mgmt:rag/organizational-operating-model
---

# Venture establishment

Stands up an authorized venture as a product with its mandate and funding envelope, forms the first members of its Product Team, and follows it until the team runs itself.

## Where it sits

Product portfolio management subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Decided: "Who forms the first members of a new Product Team, or rebuilds a team that has lost most of its people? Product portfolio management." (Management domain map, Decisions from review). "Portfolio" here always means the product portfolio (Management glossary).

## Roles

- Accountable: Portfolio steward (`mgmt:role/portfolio-steward`).
- Contributing: Chief technology officer (selection of first members with technical skills).
- In the candidate journeys, from other subdomains and teams: the Treasurer (the funding envelope); the People and pay framework steward (workforce planning and intake of the people chosen); the Technical Team's Talent pathway steward (members available for transfer); the Product Team's Venture proposer (the proposal and its hand-over) and Membership coordinator (the team's own selection and hiring).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted, with human-only as a secondary mode. Provider: in-house. Reason given in the graph: AI can prepare the mandate and funding envelope; choosing founding members and guiding the new team is work between people.

## Starts when

A new venture has been authorized in Product portfolio management (`mgmt:capability/new-venture-authorization`; `mgmt:journey/new-venture-to-running-team`, stage 3) and its venture envelope has been set within the portfolio envelope at the investment decision (The Board, C-08; the journey's stage 4). In that journey the capability is used at stage 5, "Forming of the first members", and stage 7, "Follow-up until the team runs itself".

## Ends when

The venture's Product Team runs itself (graph description). The journey's outcome words it as "its Product Team selects and hires for itself". What shows that a new team runs itself is not defined (`mgmt:journey/new-venture-to-running-team`, gap at stage 7).

## Exceptions

Settled by the maps:

- A proposal that has not been authorized is not established: the capability stands up "an authorized venture" (graph description; the Management Team decides whether to authorize a new venture, operating model and Product Team context map, "Reserved decisions").
- Establishing employs nobody: a first member who is not yet an employee of Durion is taken on in Talent acquisition (Management domain map, Human Resources; graph edge "intake of the people selected"; [New-hire intake](new-hire-intake.md)).
- Team capacity needs passed to Talent acquisition state roles, skills and timing and name no person (Management context map, section 2).
- Once the first members are formed, the team's own selection and hiring is the team's (graph edge to the Product Team's Membership & hiring: "taken over once the first members are formed").
- Members of the proposing team join the new venture by transfer (Strategy & Governance 12).

Not settled; each is an open question:

- No funding envelope has been set for the venture. Capital planning's contract has a code for it; whether a venture can be stood up before its envelope is open.
- No suitable person is available as a first member, or a person chosen declines.
- The new team does not come to run itself.

## Rules it depends on

- [First members and rebuilding sit in Product portfolio management](../policies/first-members-and-rebuilding-in-portfolio.md) (Management Team, draft).
- [The team selects its own members](../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md) (Product Team, draft): what the team takes over.
- [Portfolio capital apart from the corporation's own spending](../policies/portfolio-capital-apart-from-corporate-own-spending.md) (Management Team, draft): the portfolio envelope is set in Capital planning and each venture's envelope within it in Product portfolio management (C-08).
- [Published roles and base pay](../policies/published-roles-and-base-pay.md) (Management Team, draft): a first member taken on holds a published role at its published rate.
- "The portfolio asks for capacity (roles, skills, timing), never for named people ... and no personal data flows back" (Management context map, section 2). Recorded, with no catalog entry; forming first members is at odds with it as written (open question 1).

## Used by

- Not used by `bss:journey/new-team-hiring-readiness`: Business Support People Enablement 13 removed this capability from that journey and no hand-over to Business Support is written.
- In the graphs, not taken through phase 5: `mgmt:journey/new-venture-to-running-team` (stages 5 and 7), `bss:journey/new-team-service-onboarding` (stage 1), `pt:journey/new-product-initial-budget` (stage 1), `pt:journey/authorized-venture-handover` (stage 1) and `pt:journey/initial-ontology-establishment` (stage 1).

## Specification

[`../specifications/venture-establishment.feature`](../specifications/venture-establishment.feature)

## Contract

[`../contracts/venture-establishment.md`](../contracts/venture-establishment.md) (draft). Cross-domain contract for the capacity needs it passes on: [`product-portfolio-management-to-talent-acquisition-team-capacity-needs`](../contracts/product-portfolio-management-to-talent-acquisition-team-capacity-needs.md) (draft).

## Open questions

1. **Named people and the Human Resources boundary.** Settled in part (Strategy & Governance 12): Product portfolio management selects in a forming team's place, by a named hand-over to Talent acquisition, until the team can reach consensus; the context-map row for it is not yet written. The context map says the portfolio asks Human Resources for capacity, "never for named people", and that no personal data flows back; the only row from Product portfolio management to Talent acquisition carries "Team capacity needs". Yet forming first members means choosing people, and the graph hands "the people selected" to intake. No context-map row carries a chosen person from Product portfolio management to Talent acquisition or to the new team. For the steward: it changes what the specification promises about the first members.
2. **When the choice of members passes to the team.** Three wordings exist: the team takes over its own selection and hiring "once the first members are formed" (graph edge); the venture is followed "until the team runs itself" (graph description); the journey ends when the team "selects and hires for itself". In `bss:journey/new-team-hiring-readiness` the "founding members" are trained to hire and the team "makes its own hiring decisions" (stage 5). How many members are "first members", and what the follow-up still decides after they are formed, is not recorded. The specification follows the graph edge.
3. What a venture's mandate holds, and who the mandate is given to. "Mandate" appears only in the graph description.
4. Settled (Business Support People Enablement 13): this capability gives no notice to Business Support; the new team's own request is what reaches it.
5. Settled (Strategy & Governance 12): the proposing team's members join by transfer.
6. Members available for transfer: the graph names the Technical Team's Advancement & transfer pathways as their source, but the Technical context map sends "members available for selection" to Product Teams and Business Support only, and the Technical capability says the receiving team decides the transfer.
7. Whether the hire approval against published conditions, the offer and the checks apply to a first member, and to a transfer (Management domain map, open question 8, fifth item).
8. Whether the team capacity needs of an existing product come from this capability, from new venture authorization, from the investment case or from a capacity request no capability yet produces ([Investment case management](investment-case-management.md), open question 1). This entry covers only the needs of a venture being established.
9. Whether a venture is ever stood up as a legal entity of its own. Nothing records one; the entry treats a venture as a product of Durion Software Solutions (Delaware, US). If a separate entity were intended, entity formation would be a Governance matter with its own evidence.
10. Who decides when the holder of the accountable role is unavailable or stands aside: a role question (Management domain map, open question 7). A personal stake in a person considered is handled under Governance's conflict-of-interest rule ([policy](../policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md), points 4 to 8: the member with the stake declares it and stands aside; P-40 on what standing aside covers); its text is not yet published.
11. Outside evidence: no source in the RAG covers what US federal or state law, or Canadian law, requires when the Management Team chooses people for a team (selection and record-keeping rules for people considered).
