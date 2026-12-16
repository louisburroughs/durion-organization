---
id: mgmt:catalog/contract/team-failure-determination
status: accepted
steward: mgmt:role/portfolio-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/team-failure-determination
graph_nodes: [mgmt:capability/team-failure-determination]
sources:
  - mgmt:catalog/capability/team-failure-determination
  - mgmt:catalog/specification/team-failure-determination
  - mgmt:catalog/policy/team-failure-determination-reserved-to-the-management-team
  - mgmt:catalog/invariant/only-management-ends-employment
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 11)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-30, P-31)
---

# Team failure determination: capability contract

Promises a Product Team that only the Management Team determines whether it is failing, that the determination is a recorded judgement of people resting on signs of poor decision-making in the team, not on the product's results alone, and that it ends nobody's employment; and promises Enterprise risk the product and delivery risk that comes with it. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The product's results | Product results (Management glossary) | The product's Product Team (context-map row "product results back") | no | always |
| Risk signals | Delivery, technical and other risk about the product and its team; never a fact about a named member | Enterprise risk (journey stage 1, Enterprise risk register). On the row Enterprise risk to Product portfolio management (register summary; Strategy & Governance 11) | no | always |
| *Proposed.* The criteria for "failing" | Signs of poor decision-making in the team (The Board, P-31); which signs count is open (entry, open question 1) | Open | no | Open |
| The determination made | That the team is failing, or is not, reached by the Management Team's consensus (Strategy & Governance 11) | The Management Team; weighed by the Chief executive officer and the Chief technology officer (contributing roles) | no | before anything is recorded |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The signals put before the people who determine | A summary of results and signals; never a determination | Portfolio steward; CEO; CTO | no |
| The recorded determination | That the team is failing, or is not, and what it rests on | Product portfolio management, for the choice of response; the Product Team (context-map row "decisions on new ventures, succession and failure"). *Proposed:* Open: what the team is told | no |
| The product and delivery risk | A risk about the product | Enterprise risk (context-map row) | no |
| *Proposed.* The referral of a case that may end in termination | Open: whether a determination refers anyone, and what is passed (entry, open question 4) | Employment & separation. Open: no context-map row | Open |

## Preconditions

1. The product's results have come back from its Product Team ("A determination is made from product results and risk signals and recorded").
2. For a determination to be recorded: people of the Management Team have made it ("Monitoring of signals does not determine that a team is failing"). By the Management Team's consensus (Strategy & Governance 11).

## Guarantees

1. A recorded determination says that the team is failing or that it is not, and rests on signs of poor decision-making in the team, not on the product's results alone ("A determination is made and recorded"; The Board, P-31).
2. No determination is recorded on a Product Team's own declaration ("A Product Team does not declare a team failing"; policy, point 2).
3. No determination is recorded from monitored signals alone; the signals are put before the people who determine ("Monitoring of signals does not determine that a team is failing").
4. A determination ends nobody's employment: every member remains an employee ("A determination that a team is failing ends nobody's employment"; invariant).
5. When a team is determined to be failing, the product and delivery risk is passed to Enterprise risk (same scenario; context-map row).
6. The determination itself chooses no response and ends no employment; the response to a failing team (support, cover, rebuilding, transfer or retirement) is chosen here afterwards by the Management Team's consensus and carried out by the capability of that response ("The response to a failing team is chosen by the Management Team's consensus"; Strategy & Governance 11).
7. A team's health and financial risk reach the portfolio review inside its results report; Enterprise risk's register summary arrives on a new row, and benchmarks and pricing advice are optional inputs (Strategy & Governance 11).

## Error behaviour

Codes are defined in the Management Team's [`errors.md`](errors.md). `mgmt.not-ready.product-results-missing` exists; the others are new with this contract. Strategy & Governance 11 settled how the determination is reached (Management Team consensus), so `mgmt.undecided.team-failure-decision-authority` is no longer used here.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* The product's results have not come back from its team | `mgmt.not-ready.product-results-missing` | No determination is made on assumed results | Asks the Product Team for its results |
| A Product Team, or anyone outside the Management Team's determination, declares a team failing | `mgmt.not-permitted.team-failure-determination-reserved-to-management-team` | No determination is recorded (guarantee 2) | Brings the results and signals to Product portfolio management |
| A determination is to be recorded and no person's determination stands behind it | `mgmt.not-ready.team-failure-determination-not-made` | Nothing is recorded from signals alone (guarantee 3) | Puts the signals before the people who determine |
| *Proposed.* A determination is asked about and none is recorded for the team | `mgmt.not-found.team-failure-determination-not-found` | Nothing is returned as a determination; the absence is not a finding that the team is not failing | Asks whether a determination is under way |
| *Proposed.* The criteria for "failing" are needed and not defined | `mgmt.undecided.failing-criteria-not-defined` | No determination is tested against an assumed criterion | Stops and raises the open question (entry, open question 1) |
| *Proposed.* The team asks to be heard, or contests the determination, and no rule covers it | `mgmt.undecided.team-hearing-before-determination` | Open | Stops and raises the open question (entry, open question 3) |
| *Proposed.* A determination of failing is to be taken as the referral of a termination case | `mgmt.undecided.failure-determination-as-termination-referral` | Nobody's employment is affected (guarantee 4); nothing passes to Employment & separation | Stops and raises the open question (entry, open question 4) |
| *Proposed.* The team in question is not a Product Team | `mgmt.undecided.failure-of-team-other-than-product-team` | Nothing is recorded | Stops and raises the open question (entry, open question 5) |

## Rules enforced

- `mgmt:catalog/policy/team-failure-determination-reserved-to-the-management-team`: guarantees 2 and 4; the not-permitted error.
- `mgmt:catalog/invariant/only-management-ends-employment`: guarantee 4.
- Guarantee 3 rests on the decided scenario "Monitoring of signals does not determine that a team is failing"; precondition 2 on Strategy & Governance 11.
- No external constraint is enforced here.

## Related capabilities

Edges inside `mgmt:journey/termination`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Team failure determination | precedes | Termination decision (`mgmt:capability/termination-decision`) | The referral of the case (stage 1) comes before the termination decision (stage 4). Order only: whether a determination refers a case is open, so no `requires` or `triggers` is reported |

No edge to Corrective outcome decisions or Member removal from team, which share stage 1: they are other sources of a referral, with no dependency recorded. No edge to TMLU procedure stewardship (stage 2) beyond the order the termination decision already has.

## Links

- Capability entry: [`../capabilities/team-failure-determination.md`](../capabilities/team-failure-determination.md)
- Specification: [`../specifications/team-failure-determination.feature`](../specifications/team-failure-determination.feature)
- Rules: [`../policies/team-failure-determination-reserved-to-the-management-team.md`](../policies/team-failure-determination-reserved-to-the-management-team.md), [`../invariants/only-management-ends-employment.md`](../invariants/only-management-ends-employment.md)
- Decisions: Management domain map, Product portfolio management row; Product Team context map, design rule 4. Strategy & Governance 11 (consensus; what reaches the portfolio review); The Board, P-30 and P-31 (failing product and failing team), fifth open register.
- Cross-domain contracts it relies on: [`product-portfolio-management-to-enterprise-risk-product-and-delivery-risk`](product-portfolio-management-to-enterprise-risk-product-and-delivery-risk.md). The row to the Product Team is realized by [`product-portfolio-management-to-new-product-ontology-proposals-venture-decisions`](product-portfolio-management-to-new-product-ontology-proposals-venture-decisions.md), which covers the venture decision only.

## Open questions

1. The criteria (entry, open question 1). Guarantee 1 cannot be tested against a rule until then. How the determination is reached is settled (Strategy & Governance 11).
2. Whether a determination refers members to a termination case (entry, open question 4). The output is listed and left Open; no row carries it to Employment & separation.
3. What the team is told and by what contract: the failure decision has no cross-domain contract of its own (entry, open question 6). Needs agreement from `pt-product-evolution`.
4. Risk signals reach Product portfolio management on the row Enterprise risk to Product portfolio management (register summary; Strategy & Governance 11); the row from Product Teams to Enterprise risk ("Delivery risk") is the other source. Needs agreement from `mgmt-risk-compliance`.
