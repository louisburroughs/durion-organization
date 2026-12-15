---
id: mgmt:catalog/capability/product-team-rebuilding
status: accepted
steward: mgmt:role/portfolio-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/product-team-rebuilding]
sources:
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 4, Strategy & Governance 12)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 13)
  - ontologies/management/domain-models/domain-map.md (Strategy & Governance, Product portfolio management; Human Resources; Decisions from review, "Who forms the first members of a new Product Team, or rebuilds a team that has lost most of its people?")
  - ontologies/management/domain-models/context-map.md (section 2, Strategy & Governance to Human Resources; section 3, Product Teams, Technical Team)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys)
  - mgmt:catalog/policy/first-members-and-rebuilding-in-portfolio
  - mgmt:rag/organizational-operating-model
---

# Product Team rebuilding

Rebuilds a Product Team that has lost most of its people, choosing members until the team can select and hire for itself again.

## Where it sits

Product portfolio management subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Decided: "Who forms the first members of a new Product Team, or rebuilds a team that has lost most of its people? Product portfolio management." (Management domain map, Decisions from review).

## Roles

- Accountable: Portfolio steward (`mgmt:role/portfolio-steward`).
- Contributing: Chief technology officer (choice of members with the technical skills the product needs).
- In the candidate journeys, from other teams: the Product Team's Membership coordinator and Team governance liaison (the team's cooperation, `pt:capability/team-rebuild-cooperation`) and Continuity steward (what remains and the product knowledge); the Technical Team's Talent pathway steward (members available for transfer); the People and pay framework steward (intake of the people chosen).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: human-only, with AI-assisted as a secondary mode. Provider: in-house. Reason given in the graph: choosing members for a broken team rests on trust and judgement about people; AI only helps with candidate search.

## Starts when

A Product Team has lost most of its people (`mgmt:journey/product-team-rebuild`, trigger). In the candidate journeys rebuilding is also reached as a chosen response to a failing team (`mgmt:journey/failing-team-response`, stage 4) and when a product under arranged cover is returned to a team (`mgmt:journey/product-cover-arrangement`, stage 6). The Business Support journey words its trigger as "the Management Team authorizes ... the rebuilding of a Product Team"; no capability or decision records such an authorization (open question 2).

## Ends when

The team has enough members to run the product and has resumed its own selection and hiring (`mgmt:journey/product-team-rebuild`, outcome). What shows that the team can hire for itself again is not defined (the same journey, gap at stage 6; `pt:journey/team-rebuild`, gap at stage 4).

## Exceptions

Settled by the maps:

- Rebuilding employs nobody and ends nobody's employment. A person chosen who is not yet an employee of Durion is taken on in Talent acquisition (Management domain map, Human Resources; graph edge "intake of the people selected"; [New-hire intake](new-hire-intake.md)).
- Once the team has resumed its own selection and hiring, no further member is chosen for it here: the choice is the team's again ([policy](../policies/first-members-and-rebuilding-in-portfolio.md), point 3).

Not settled; each is an open question:

- No suitable person is available.
- A person chosen declines.
- The remaining members object to a person chosen for their team.
- The team cannot be rebuilt, so that cover, transfer or retirement of the product has to be considered instead (`mgmt:journey/failing-team-response`, stage 4, lists them as other responses).

## Rules it depends on

- [First members and rebuilding sit in Product portfolio management](../policies/first-members-and-rebuilding-in-portfolio.md) (Management Team, draft).
- [The team selects its own members](../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md) (Product Team, draft): what the team resumes.
- [Only the Management Team ends employment](../invariants/only-management-ends-employment.md) (Management Team, draft): rebuilding ends nobody's employment.
- [Published roles and base pay](../policies/published-roles-and-base-pay.md) (Management Team, draft): a person taken on holds a published role at its published rate.
- "The portfolio asks for capacity (roles, skills, timing), never for named people ... and no personal data flows back" (Management context map, section 2). Recorded, with no catalog entry; choosing members here is at odds with it as written (open question 1).

## Used by

- Not used by `bss:journey/new-team-hiring-readiness`: Business Support People Enablement 13 removed this capability from that journey and no hand-over to Business Support is written.
- In the graphs, not taken through phase 5: `mgmt:journey/product-team-rebuild` (stages 1 and 2), `mgmt:journey/failing-team-response` (stage 4), `mgmt:journey/product-cover-arrangement` (stage 6), `bss:journey/new-team-service-onboarding` (stage 1), `pt:journey/team-rebuild` (stage 1) and `pt:journey/product-cover-handover` (stage 5).

## Specification

[`../specifications/product-team-rebuilding.feature`](../specifications/product-team-rebuilding.feature)

## Contract

[`../contracts/product-team-rebuilding.md`](../contracts/product-team-rebuilding.md) (draft)

## Open questions

1. **Named people and the Human Resources boundary.** The context map says the portfolio asks Human Resources for capacity, "never for named people", and that no personal data flows back; the only row from Product portfolio management to Talent acquisition carries "Team capacity needs". Yet rebuilding chooses people and the graph hands "the people selected" to intake. No context-map row carries a chosen person from Product portfolio management to Talent acquisition or to the team's Membership & hiring. For the steward: it changes what the specification promises about the people chosen.
2. **When the choice of members passes back to the team.** Settled in part (Strategy & Governance 12): the test is that the team can reach consensus, and Product portfolio management selects in the team's place by named hand-over to Talent acquisition until then. Also still open: whether a decision to rebuild is taken as such, and where.
3. What "lost most of its people" means: no number, share or period is recorded.
4. Whether the remaining members take part in, or may object to, the choice of new members. The Product Team's candidate capability is "cooperation"; what it gives the team is not recorded.
5. Settled (Business Support People Enablement 13): this capability gives no notice to Business Support; the team's own request reaches it.
6. Members available for transfer: the graph names the Technical Team's Advancement & transfer pathways as their source, but the Technical context map sends "members available for selection" to Product Teams and Business Support only, and the Technical capability says the receiving team decides the transfer.
7. Whether the hire approval against published conditions, the offer and the checks apply to a person chosen here, and whether they apply to a transfer (Management domain map, open question 8, fifth item).
8. Settled (Strategy & Governance 4): in a rebuild, the formed members hold the team's side and TMLUs are agreed before hiring returns to the team.
9. Who chooses when the holder of the accountable role is unavailable or stands aside: a role question (Management domain map, open question 7). A personal stake in a person considered is handled under Governance's conflict-of-interest rule ([policy](../policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md), points 4 to 8: the member with the stake declares it and stands aside; P-40 on what standing aside covers); its text is not yet published.
10. Outside evidence: no source in the RAG covers what US federal or state law, or Canadian law, requires when the Management Team chooses people for a team (selection and record-keeping rules for people considered). The Business Support research note on selection and applicant records covers a team's own hiring at federal level only.
