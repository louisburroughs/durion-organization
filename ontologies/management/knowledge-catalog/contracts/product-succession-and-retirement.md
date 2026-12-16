---
id: mgmt:catalog/contract/product-succession-and-retirement
status: accepted
steward: mgmt:role/portfolio-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/product-succession-and-retirement
graph_nodes: [mgmt:capability/product-succession-and-retirement]
sources:
  - mgmt:catalog/capability/product-succession-and-retirement
  - mgmt:catalog/specification/product-succession-and-retirement
  - mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team
  - mgmt:catalog/policy/product-level-and-company-level-moves
  - mgmt:catalog/invariant/only-management-ends-employment
  - mgmt:catalog/contract/collective-separation-measures
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 11, Strategy & Governance other 20, Finance & Investor Relations 7)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 12)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-139)
---

# Product succession and retirement: capability contract

Promises a Product Team that the succession, transfer or retirement of its product is decided by the Management Team and by nobody else, and that the decision comes back to the team to carry out. Promises Human Resources that the decision ends nobody's employment and that the signal of it names no person.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The ground for a decision | A succession case; or the outcome of the portfolio review; or a failure determination | Product succession & continuity (Product Team); Product portfolio management | no | always (one of them) |
| *Proposed.* Analysis and a transition plan | Analysis of the product and its options. Open: what it must hold | Product portfolio management | no | Open |
| The Management Team's decision | Succession, transfer or retirement, as decided by the Management Team's consensus (Strategy & Governance 11) | The Management Team | no | always, before anything is recorded as decided |
| That the Product Team has completed the succession, transfer or retirement | A fact about the product | Product succession & continuity (Product Team), on the row "Product succession & continuity ⇄ Product portfolio management" (Q-139) | no | at the close of the product in the portfolio |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The succession decision | Which product; succession, transfer or retirement | Product Team (context-map row "decisions on new ventures, succession and failure"; entry, open question 5) | no |
| The signal of the change that causes departures | Which product and which decision; no named person | Employment & separation. Open: no context-map row (entry, open question 4) | no |
| The decision, for the money side of the product | Which product, which decision and, for a retirement, its end date (Finance & Investor Relations 7) | Revenue collection & billing operations; Accounting & financial reporting. `mgmt:journey/product-financial-wind-down` starts on it; on the context-map rows Product portfolio management to Revenue collection & billing operations and to Accounting & financial reporting (Finance & Investor Relations 7) | no |
| Product portfolio management's confirmation that the retirement is complete | That the retirement is complete, data kept under a legal hold or the retention schedule counted as complete (Legal 12, Business Support) | Product succession & continuity (Product Team), for `pt:operation/product-retirement-execution/record-retirement-complete`; on the row "Product succession & continuity ⇄ Product portfolio management" (Q-139). Given by `record-succession-decision` at the close of the product in the portfolio, after the team reports completion (Q-139) | no |

## Preconditions

1. A ground for a decision exists: a succession case, the outcome of the portfolio review or a failure determination (entry, Starts when; trigger of the accepted journey `mgmt:journey/product-succession-or-retirement`).
2. For the decision to be recorded: the Management Team has decided ("A retirement is decided by the Management Team and carried out by the Product Team"). By the Management Team's consensus (Strategy & Governance 11).
3. For the decision to be returned to the Product Team or signalled to Employment & separation: the decision is recorded ("Analysis and a transition plan are not the decision").

## Guarantees

1. The succession, transfer or retirement of a product is decided only by the Management Team, in Product portfolio management ("A retirement is decided by the Management Team and carried out by the Product Team").
2. A Product Team's own agreement is never the decision ("A Product Team's own agreement is not the decision").
3. Analysis and a transition plan are never shown as the decision ("Analysis and a transition plan are not the decision").
4. The decision comes back to the product's team, which carries it out; the capability carries out nothing in the product ("A retirement is decided by the Management Team and carried out by the Product Team").
5. The decision ends nobody's employment ("The decision ends nobody's employment").
6. The signal to Employment & separation says which product and which decision and names no person ("The signal of the change names no person").
7. The decision is reached by the Management Team's consensus; a succession case agreed by the team may propose retirement, and the team's agreement is still not the decision (Strategy & Governance 11).
8. The retirement decision is passed with its end date to Revenue collection & billing operations and to Accounting & financial reporting (Finance & Investor Relations 7).
9. Per-customer steps of a retirement, succession or off-boarding sit in customer off-boarding, not here; data rules prevail over the contract only where law requires; an unanswered customer's data follows the rules after a set period (Strategy & Governance other 20).
10. A retirement is complete only when Product portfolio management has confirmed it, after the team reports completion; data kept under a legal hold or the retention schedule counts as done, and the team's `record-retirement-complete` takes the confirmation ("Product portfolio management confirms a retirement complete"; Legal 12; Q-139, confirmed by The Board in the second confirmation cycle). The Portfolio steward confirms, on the Retirement coordinator's report (The Board, R-43, 10 December 2026). The report is the team's `retirement-steps-done`, sent once when the last step is recorded, consumed by `record-succession-decision`; the report alone, with no separate completion message (open register 3, pt3-038). In the Product Team's product hand-over to another team (a transfer decided here), the receivers' readiness is confirmed by the Portfolio steward, a Management role (The Board, R-36); the hand-over capability is `pt-product-evolution`'s.

## Error behaviour

Strategy & Governance 11 settled how the decision is reached, so `mgmt.undecided.succession-decision-authority` is no longer used here.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A decision is asked for and no ground for one exists | `mgmt.not-ready.succession-ground-missing` | Nothing is proposed or decided | Has the succession case prepared, or waits for the portfolio review or a failure determination |
| The decision is to be returned, signalled or carried out and the Management Team has not decided | `mgmt.not-ready.succession-decision-not-made` | Nothing is shown as decided (guarantee 3) | Takes the matter to the Management Team's decision |
| *Proposed.* A decision is asked for a product the portfolio's record holds none for | `mgmt.not-found.succession-decision-not-found` | Nothing is returned | Checks whether a ground for a decision was raised |
| A Product Team treats its own agreement as the decision | `mgmt.not-permitted.succession-decision-outside-management-team` | The product is not retired, transferred or succeeded on it (guarantee 2) | Puts its succession case to Product portfolio management |
| A termination is asked of the decision itself | `mgmt.not-permitted.termination-outside-termination-decision` | Nobody's employment is ended (guarantee 5) | Takes each case to the termination decision in Employment & separation |
| A sale or spin-off is asked for as a succession decision | `mgmt.not-permitted.sale-not-a-succession-decision` | Nothing is decided here | Takes it to [Product sale and spin-off](product-sale-and-spin-off.md) |
| *Proposed.* What the decision is judged on is asked | `mgmt.undecided.succession-decision-criteria` | Nothing is assumed | Stops and raises the open question (entry, open question 2) |
| *Proposed.* Where the team's members go next, or places in other teams first, is asked | `mgmt.undecided.redeployment-before-separation` | No team's membership is decided here | Stops and raises the open question (entry, open question 3) |
| *Proposed.* The signal to Employment & separation is to be given and no agreed message carries it | `mgmt.undecided.departure-signal-not-agreed` | The signal names no person (guarantee 6) | Stops and raises the open question (entry, open question 4) |

## Rules enforced

- `mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team`: guarantees 1, 2, 4 and 5.
- `mgmt:catalog/invariant/only-management-ends-employment`: guarantee 5.
- `mgmt:catalog/policy/product-level-and-company-level-moves`: the error `mgmt.not-permitted.sale-not-a-succession-decision`.
- Management context map, section 2 (Strategy & Governance to Human Resources: never named people; no catalog rule): guarantee 6.

## Related capabilities

Edges inside `mgmt:journey/collective-separation`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Product succession and retirement | triggers | Collective separation measures (`mgmt:capability/collective-separation-measures`) | A retirement or transfer that means many people leave is one of the causes the measure is planned from (journey trigger and `hands_from`; that contract's precondition 1). Not `requires`: an agreed workforce plan or another signal can also be the cause |
| Product succession and retirement | precedes | Internal corporate announcements (`mgmt:capability/internal-corporate-announcements`) | The change is signalled in stage 1 and communicated to the company in stage 4 |

## Links

- Capability entry: [`../capabilities/product-succession-and-retirement.md`](../capabilities/product-succession-and-retirement.md)
- Specification: [`../specifications/product-succession-and-retirement.feature`](../specifications/product-succession-and-retirement.feature)
- Rules: [`../policies/product-succession-and-retirement-reserved-to-the-management-team.md`](../policies/product-succession-and-retirement-reserved-to-the-management-team.md), [`../policies/product-level-and-company-level-moves.md`](../policies/product-level-and-company-level-moves.md), [`../invariants/only-management-ends-employment.md`](../invariants/only-management-ends-employment.md)
- Decisions: Management domain map, Decisions from review: "Who carries out a product retirement ...?", "Who owns restructuring, mergers, acquisitions and exit?", "Who owns employment termination?"
- Cross-domain contracts it relies on: none. [`product-portfolio-management-to-new-product-ontology-proposals-venture-decisions`](product-portfolio-management-to-new-product-ontology-proposals-venture-decisions.md) realizes the row that also carries succession decisions, and covers venture decisions only (its open question 4).

## Open questions

1. Settled (Strategy & Governance 11): the Management Team's consensus reaches the decision.
2. The signal to Employment & separation crosses a domain boundary with no context-map row; the decision passed to the money side has rows (Finance & Investor Relations 7).
3. Whether succession decisions get a cross-domain contract of their own, are added to the venture-decisions contract, and which Product Team subdomain is the other end (entry, open question 5). Needs agreement from `pt-product-evolution`.
4. Whether the signal may say which roles are affected. Guarantee 6 says only that no person is named.
