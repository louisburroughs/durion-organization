---
id: mgmt:catalog/contract/product-cover-arrangement
status: accepted
steward: mgmt:role/portfolio-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/product-cover-arrangement
graph_nodes: [mgmt:capability/product-cover-arrangement]
sources:
  - mgmt:catalog/capability/product-cover-arrangement
  - mgmt:catalog/specification/product-cover-arrangement
  - mgmt:catalog/policy/product-cover-arranged-case-by-case-in-portfolio
  - mgmt:catalog/invariant/only-management-ends-employment
  - mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team
  - mgmt:catalog/policy/first-members-and-rebuilding-in-portfolio
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml (candidate capability, roles and journeys; none agreed)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 11)
---

# Product cover arrangement: capability contract

Promises a Product Team that cannot run its product that the Management Team arranges, case by case and from whoever is available, the people who keep it running, tells the team what was arranged, and ends the cover when a team takes the product back; and that the arrangement decides nothing about the product's future and ends nobody's employment. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| *Proposed.* That a Product Team cannot run its product | A fact about a team and its product. Open: what "cannot run" means and who reports it (entry, open question 3) | Open: no context-map row carries it into Product portfolio management | no | always |
| The response chosen for a failing team | That cover is the response to a team determined to be failing. Chosen by the Management Team's consensus in Team failure determination (Strategy & Governance 11) | Team failure determination (Product portfolio management), by the Management Team's consensus | no | in `mgmt:journey/failing-team-response` |
| The product's continuity plan | What the product needs to keep running (Product Team glossary, "Continuity plan") | Product succession & continuity (Product Team); held there | no | always |
| The skills and roles needed to keep the product running | Roles and skills, naming no person | Chief technology officer (contributing role) | no | always |
| *Proposed.* The people available and able to step in | Who could keep the product running. Open: from where, by name (entry, open question 4) | Open: Talent acquisition (graph, "help finding available people") and the Technical Team's transfer candidates (cover journey, stage 3); no row carries named people to Product portfolio management | yes | always |
| *Proposed.* Each person's agreement and the terms of cover | That a person asked has agreed to step in, and on what terms. Open: what the terms hold (entry, open question 7) | The person asked, through the holder of the accountable role | yes | before the arrangement is recorded |
| That a team takes the product back | That the product's team, a rebuilt team or a successor team takes the product back. Open: what shows it | Open | no | to end the cover |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* People found who are available and able | A list prepared with AI help; never an arrangement | Portfolio steward; Chief technology officer | yes |
| The cover arranged | Which people keep the product running, from when, and that cover is in place | Product succession & continuity (Product Team), on the context-map row "Cover for a product whose team cannot run it" | yes; where the record is held is open (entry, Personal data) |
| The return of the product to a team | That cover has ended and which team runs the product again | Product succession & continuity (Product Team); Product portfolio management | no |
| *Proposed.* The cover situation as a risk | Open: whether it travels on the row "Product and delivery risk" (entry, open question 9) | Enterprise risk | no |

## Preconditions

1. A Product Team cannot run its product ("A product whose team cannot run it is kept running by cover arranged case by case"; policy, point 1). Open: what "cannot run" means.
2. *Proposed.* For an arrangement to be recorded: each person arranged as cover has been asked by the holder of a role and has agreed, with the terms agreed by the holder of a role ("People are asked and terms agreed by a person"; rests on the capability's candidate mode).
3. For the cover to end: the product's team, a rebuilt team or a successor team takes the product back ("Cover lasts until a team takes the product back"). Open: what shows it.

## Guarantees

1. Cover is arranged case by case from whoever is available; no standing operator is called on ("A product whose team cannot run it is kept running by cover arranged case by case"; policy, point 2).
2. The Product Team is told the cover arranged for its product (same scenario; context-map row, out to the team). Telling the team is a service to it, not an approval the team must obtain.
3. The Technical Team is not made the product's operator; it runs nothing in production ("Cover never makes the Technical Team the product's operator"; policy, point 3).
4. *Proposed.* Each person is asked and the terms are agreed by the holder of a role; AI only helps find who is available, and no AI agent arranges cover on its own ("People are asked and terms agreed by a person"; graph mode reason, candidate).
5. Cover lasts until a team takes the product back; the return is recorded in Product portfolio management ("Cover lasts until a team takes the product back").
6. Arranging cover decides no succession, transfer or retirement of the product and no rebuilding, and ends nobody's employment ("Arranging cover decides nothing about the product's future or anyone's employment"; succession policy; invariant).
7. Cover is arranged only for a team that cannot run its product; it is chosen as a response by the Management Team's consensus in Team failure determination and is not imposed on a team that can still run its product (Strategy & Governance 11).
8. A Technical Team member covers only by joining the team (Strategy & Governance 11).

## Error behaviour

Codes are defined in the Management Team's [`errors.md`](errors.md). `mgmt.not-ready.emergency-access-not-authorised` exists and replaces `mgmt.undecided.emergency-access-request-and-authorisation` here (open register 3, mgmt3-045); the others are new with this contract. Strategy & Governance 11 settled who chooses cover as a response, who may be given it, and how a Technical Team member covers, so `mgmt.undecided.cover-as-response-to-failing-team` and `mgmt.undecided.technical-team-member-as-cover` are no longer used here.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* Cover is asked for and nothing settles whether the team cannot run its product, or who may report it | `mgmt.undecided.team-cannot-run-product-not-defined` | No cover is arranged on an assumed meaning | Stops and raises the open question (entry, open question 3) |
| *Proposed.* Named people are needed and no agreed message carries them to Product portfolio management | `mgmt.undecided.cover-people-source-not-agreed` | No personal data is taken on an unrecorded link | Stops and raises the open question (entry, open question 4) |
| The Technical Team is asked to run the product as its operator | `mgmt.not-permitted.technical-team-runs-product-in-production` | Nothing is arranged with the Technical Team as operator (guarantee 3) | Looks for other people available |
| *Proposed.* No suitable person is available | `mgmt.not-found.no-person-available-for-cover` | No cover is arranged. Open: what follows (rebuilding, transfer, retirement) | Open |
| *Proposed.* An arrangement is to be recorded and a person has not agreed, or the terms have not been agreed by a person | `mgmt.not-ready.cover-not-agreed` | Nothing is recorded as cover (guarantee 4) | The holder of the role asks the person and agrees the terms |
| *Proposed.* A person asked declines, or withdraws while covering | `mgmt.withdrawn.cover-person-declined` | The person does not cover. Open: what follows | Looks for other people available; open |
| *Proposed.* The terms of cover are to be agreed and nothing records what they hold | `mgmt.undecided.cover-terms-not-defined` | Open | Stops and raises the open question (entry, open question 7) |
| The product's critical accounts must be recovered and no authorisation of emergency access by a holder of a role different from the requester's is recorded | `mgmt.not-ready.emergency-access-not-authorised` | No emergency access is used through this capability; nothing is recovered | Obtain the authorisation (C-17): by case, the team's responsibilities role or the owning function requests, the team's consensus or the owning function authorises, and the Workplace technology administrator carries it out (The Board, R-32 and K-13) |
| *Proposed.* The cover is to end and nothing defines what shows that a team can take the product back | `mgmt.undecided.product-return-readiness-not-defined` | The cover stays in place | Stops and raises the open question (entry, open question 6) |
| *Proposed.* Cover is asked about for a product with none recorded | `mgmt.not-found.cover-arrangement-not-found` | Nothing is returned as cover; the absence is not a finding that the product is running | Asks whether cover is being arranged |
| A succession, transfer, retirement or rebuild is asked of the arrangement | `mgmt.not-permitted.cover-decides-no-product-future` | Nothing is decided (guarantee 6) | Takes it to Product succession and retirement or Product Team rebuilding |

## Rules enforced

- `mgmt:catalog/policy/product-cover-arranged-case-by-case-in-portfolio`: precondition 1, guarantees 1 to 3 and the `not-permitted.technical-team-runs-product-in-production` error.
- `mgmt:catalog/invariant/only-management-ends-employment`: guarantee 6.
- `mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team` and `mgmt:catalog/policy/first-members-and-rebuilding-in-portfolio`: guarantee 6 and the `not-permitted.cover-decides-no-product-future` error.
- Guarantee 4 and precondition 2 rest on the graph's mode reason (candidate).
- No external constraint is enforced here.

## Related capabilities

Edges to capabilities of `mgmt:journey/failing-team-response` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| *Proposed.* Team failure determination (`mgmt:capability/team-failure-determination`) | precedes | Product cover arrangement | Stage 3 before stage 4. Order only: the determination chooses no response (its contract, guarantee 6), and cover is also arranged without one (`mgmt:journey/product-cover-arrangement`) |
| Product cover arrangement | parallel_with | Product Team rebuilding (`mgmt:capability/product-team-rebuilding`) | The product runs under cover while its team is rebuilt, until the rebuilt team takes it back (`mgmt:journey/product-cover-arrangement`, outcome and stage 6; `pt:journey/product-cover-handover`, stages 4 and 5) |
| Product cover arrangement | precedes | Risk assessment and treatment (`mgmt:capability/risk-assessment-and-treatment`) | Stage 4 before stage 5, "Reporting of the risk". Order only: no row is agreed to carry the cover situation (entry, open question 9) |

Not reported: an edge to Product succession and retirement (a successor team may take the product back from cover, but no source states the dependency), and the edges of the cover journey (break-glass custody, product handover, emergency declaration), which are outside this journey.

## Links

- Capability entry: [`../capabilities/product-cover-arrangement.md`](../capabilities/product-cover-arrangement.md)
- Specification: [`../specifications/product-cover-arrangement.feature`](../specifications/product-cover-arrangement.feature)
- Rules: [`../policies/product-cover-arranged-case-by-case-in-portfolio.md`](../policies/product-cover-arranged-case-by-case-in-portfolio.md), [`../invariants/only-management-ends-employment.md`](../invariants/only-management-ends-employment.md), [`../policies/product-succession-and-retirement-reserved-to-the-management-team.md`](../policies/product-succession-and-retirement-reserved-to-the-management-team.md), [`../policies/first-members-and-rebuilding-in-portfolio.md`](../policies/first-members-and-rebuilding-in-portfolio.md)
- Decisions: Management domain map, Decisions from review, "Who keeps a product running when its Product Team cannot?" and "Which Management subdomain arranges cover for a product whose team cannot run it?"; Product Team domain map, Decisions from review, "What is reserved to the Management Team in an emergency?"
- Cross-domain contracts it relies on: [`product-portfolio-management-to-product-succession-continuity-cover-for-a-product-whose-team-cannot-run-it`](product-portfolio-management-to-product-succession-continuity-cover-for-a-product-whose-team-cannot-run-it.md). No row carries the report that a team cannot run its product, named people from Talent acquisition or the Technical Team, or a request to Workplace technology & support for emergency access.

## Open questions

1. Settled (Strategy & Governance 11): the Management Team chooses the response by consensus in Team failure determination, and cover is only for a team that cannot run its product.
2. What "cannot run" means and who reports it (entry, open question 3). Precondition 1 cannot be tested until then.
3. Where named people come from, and where the record of who covers is held (entry, open question 4 and Personal data).
4. The terms of cover, and what shows that a team can take the product back (entry, open questions 6 and 7). Precondition 3 cannot be tested until then.
5. Needs agreement from `pt-product-evolution` (the continuity plan and what the team is told), `tech-talent-development` (Technical Team people as cover), `mgmt-human-resources` (finding available people), `mgmt-shared-operations` (break-glass access) and `mgmt-risk-compliance` (risk and declared emergencies).
