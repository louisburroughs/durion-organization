---
id: bss:catalog/contract/budget-planning-advice
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: bss:capability/budget-planning-advice
graph_nodes: [bss:capability/budget-planning-advice]
sources:
  - bss:catalog/capability/budget-planning-advice
  - bss:catalog/specification/budget-planning-advice
  - bss:catalog/policy/financial-advice-is-advisory
  - pt:catalog/capability/operating-budget-planning
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 4)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 5)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 7)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 5)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance other 16)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-19)
---

# Budget planning advice: capability contract

Promises a team that asks for it a review of its draft operating budget against its actual product results, handed back as advice. It never promises, and never returns, an approval or a refusal. Written for `pt:journey/member-hiring`, stage 2; the capability's other journeys were not examined (capability entry, "Used by").

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Request for advice | That a team asks for budget planning advice (entry, "Starts when") | Team budget & P&L (Product Team); candidate role Team finance steward | no | always |
| Draft operating budget | The team's draft budget, or a change to it; in the hiring journey, with the planned hire in it (specification, Background) | Team budget & P&L (Product Team) | no: a planned hire is a role, not a person. Whether a draft budget shows any member's own pay is not recorded (Open question 6) | always |
| Product results | The product's actual figures (glossary, "Product results"), as the team shares them with its request (Financial Advisory 7) | Team budget & P&L (Product Team), assembled by the team | no | when the team has them; without them partial advice goes out (Financial Advisory 5) |
| Revenue and cost forecast | The team's forecast, as the team shares it with its request (Financial Advisory 7) | Team budget & P&L (Product Team), assembled by the team | no | when the team has one; not required (Financial Advisory 5) |
| Recorded spend | The spend Payables reports against the team's budget, as the team shares it with its request (Financial Advisory 7); Financial Advisory reads no spend report directly | Team budget & P&L (Product Team), assembled by the team | no | when the team has it |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Advice on fit | Whether the planned hire fits the team's operating budget (fits / does not fit), from the review against product results; without product results or a forecast, partial advice on the budget effect alone, naming the missing inputs (Financial Advisory 5) | Team budget & P&L (Product Team) | no |
| Offer of alternatives | When it does not fit: that funding, phasing or cost alternatives are offered. The alternatives themselves come from Funding and phasing options (`bss:capability/funding-and-phasing-options`), which has no catalog entry yet | Team budget & P&L (Product Team) | no |
| Record of the advice | Open (entry, open question 6) | Open | Open |

## Preconditions

1. The team has asked for the advice. Nothing requires a team to ask (entry, open question 2).
2. A draft operating budget exists and is held in Team budget & P&L; made true by Operating budget planning (`pt:capability/operating-budget-planning`).
3. In the hiring journey: the team has identified, by consensus, a need for a new member (specification, Background; journey trigger and stage 1, Consensus decision-making).
4. *Removed by the decision of 7 December 2026 (Financial Advisory 5):* product results are no longer a precondition. They are used when the team shares them (Financial Advisory 7); without them partial advice goes out.

## Guarantees

1. The draft operating budget is reviewed against the actual product results, and the team receives advice on whether the planned hire fits. Scenario: "A planned hire is reviewed against the team's actual product results".
2. The decision on the operating budget stays with the team; the capability ends with advice, never an approval or a refusal. Same scenario; entry, "Ends when".
3. Advice that the hire does not fit does not stop the team: its consensus decision stands and needs no approval from Business Support. Scenario: "The team decides, whatever the advice says".
4. A hire that does not fit is stated as such and comes with an offer of funding, phasing or cost alternatives; the choice among them stays with the team. Scenario: "A hire that does not fit leads to options, not a refusal".
5. The team is not charged for the advice. Scenario: "The team is not charged for the advice"; domain map, scope decision "Funding".
6. It never sets pay and never goes beyond the Management Team's limits (entry, "Rules it depends on"; policy, "What it does not change").
7. Without product results or a forecast, the team still receives partial advice on the effect on its budget alone, naming the missing inputs. Scenario: "Without product results or a forecast, partial advice still goes out" (Financial Advisory 5).
8. The advice rests only on what the team shared with its request; the Business Support Team reads no forecast or spend report of the team directly. Scenario: "The advisor works from what the team shares" (Financial Advisory 7).
9. Nothing is given to the team until a Business Support role has reviewed the advice. Scenario: "The advice is reviewed before the team receives it" (Financial Advisory 4; Product Team decision Finance other 16).
10. The advice is given on the team's draft budget, drafted in Team budget & P&L, and before the team agrees its budget by consensus; the consensus comes after the advice. Scenario: "The advice comes on the team's draft, before its consensus" (Product Team decision Finance 5).
11. For a planned hire, fit is advised against the team's own agreed operating budget, counting the hire's full cost (published base pay, employer taxes and benefits) for the rest of the budget period. The corporate personnel and budget procedures ask nothing more: there is no corporate approval, and if the hire does not fit, the vacancy is not opened (the team's own check binds; the advice decides nothing). Scenario: "A hire is advised on against the team's own budget at full cost" (third open register, P-19).

"Does not fit" is an output (guarantee 4), not an error; so is partial advice when product results or a forecast are missing (guarantee 7), which replaces the error `bss.undecided.no-product-results-baseline` here.

## Error behaviour

Codes are defined in [`errors.md`](errors.md). No scenario covers any of these; the handling is *Proposed:* shape only, and the `undecided` ones stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| No draft operating budget is handed over (precondition 2) | `bss.not-ready.draft-budget-missing` | No advice is given; nothing is decided for the team | Drafts the budget in Operating budget planning, then asks again |
| The team asks whether the hire fits the corporate personnel and budget procedures | None: not an error. The procedures say only what is decided (guarantee 11; third open register, P-19). It replaces `bss.undecided.corporate-budget-procedures-not-defined`, which retires | The advice covers the team's own agreed operating budget at full cost | Reads the advice; the team's own check decides whether the vacancy is opened |
| The request comes from a team that is not a Product Team | `bss.undecided.advice-for-other-teams` | Open | Open: entry open question 3 |

## Rules enforced

- `bss:catalog/policy/financial-advice-is-advisory`: guarantees 2, 3 and 4, and the limits in guarantee 6.
- `pt:catalog/invariant/consensus-not-voting`: precondition 3 and guarantee 3 (the team's decision is by consensus).
- `mgmt:catalog/policy/hiring-within-corporate-procedures`: guarantee 11. Its content for budgets is set by The Board's answer P-19 (third open register, 10 December 2026); writing it into the policy entry is the Management Team's.
- `mgmt:catalog/policy/published-roles-and-base-pay`: guarantee 6 (this capability does not set pay). How published pay enters the budget is Open.

## Related capabilities

Edges within `pt:journey/member-hiring` only.

| From | Edge | To | Why |
| --- | --- | --- | --- |
| `bss:capability/budget-planning-advice` | requires | `pt:capability/operating-budget-planning` | The draft operating budget with the planned hire in it (precondition 2) comes from it. It has started, not finished: it ends after the advice (its entry, "Ends when") |
| `pt:capability/operating-budget-planning` | precedes | `bss:capability/budget-planning-advice` | Held in the Product Team graph: the budget is drafted first, then advised on (Product Team decisions, Finance 5). It says the same order as the `requires` row above, which also names the draft as an input |
| `bss:capability/budget-planning-advice` | requires | `pt:capability/consensus-decision-making` | The need for a new member is identified by consensus at stage 1 (precondition 3) |
| `pt:capability/responsibility-allocation` | precedes | `bss:capability/budget-planning-advice` | Stage 1 comes before stage 2; no output of it is named as a precondition |
| `bss:capability/budget-planning-advice` | precedes | `mgmt:capability/hiring-procedures` | Stage 2 comes before stage 3. Not `requires`: no source says the advice must be taken before a vacancy opens (Open question 1) |

## Links

- Capability entry: [`../capabilities/budget-planning-advice.md`](../capabilities/budget-planning-advice.md)
- Specification: [`../specifications/budget-planning-advice.feature`](../specifications/budget-planning-advice.feature)
- Rules: [`../policies/financial-advice-is-advisory.md`](../policies/financial-advice-is-advisory.md); [`consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md); [`hiring-within-corporate-procedures`](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md); [`published-roles-and-base-pay`](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md)
- Decisions: Business Support domain map, scope decision "Funding" (no charges to teams) and "Decisions from review" (the Management Team sets the limits; Business Support publishes them)
- Cross-domain contracts it relies on: [`pricing-budgeting-expense-advisory-to-team-budget-pl-advice.md`](pricing-budgeting-expense-advisory-to-team-budget-pl-advice.md). The product results come over a link inside the Financial Advisory domain (a shared model), so no cross-domain contract.

## Open questions

For the steward (the answer would change a stage or a specification outcome):

1. Is asking for this advice required before a hire, or optional? (entry, open question 2). If required, the edge to stage 3 becomes `requires` and a `not-ready` outcome is needed in the Management Team's hiring procedures.
2. *Decided 7 December 2026 (Financial Advisory 5):* partial advice on the budget effect alone, naming the missing inputs (guarantee 7). Needs agreement from `pt-finance`.
3. *Decided 10 December 2026 (third open register, P-19):* the procedures say only what is decided: the hire is checked against the team's own agreed operating budget at full cost (published base pay, employer taxes and benefits) for the rest of the budget period; no corporate approval; if it does not fit, the vacancy is not opened (guarantee 11).

Parked:

4. Whether, where and for how long the advice is recorded (entry, open question 6; Records management & retention).
5. Which teams other than Product Teams may ask (entry, open question 3), the service level (open question 7), the candidate role names (open question 9). Review before issue is decided (Financial Advisory 4; guarantee 9).
6. Whether a draft operating budget shows individual members' pay. If it does, the input is personal data and this contract's column changes. Not recorded anywhere.
7. How a planned hire is costed (entry, open question 4). *Decided 10 December 2026 (P-19):* full cost, meaning published base pay, employer taxes and benefits, for the rest of the budget period. How employer taxes and benefits are estimated for a role is not recorded (needs `mgmt-human-resources` and `mgmt-finance-investor-relations`); no source in the RAG says how far employer taxes vary by US state or Canadian province, and the states and provinces are not known (E-01, parked).
8. Funding and phasing options has no catalog entry or contract; the hand-over to it in guarantee 4 rests on the specification alone.
