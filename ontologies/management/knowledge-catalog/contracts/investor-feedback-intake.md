---
id: mgmt:catalog/contract/investor-feedback-intake
status: accepted
steward: mgmt:role/chief-executive-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/investor-feedback-intake
graph_nodes: [mgmt:capability/investor-feedback-intake]
sources:
  - mgmt:catalog/capability/investor-feedback-intake
  - mgmt:catalog/specification/investor-feedback-intake
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
  - mgmt:catalog/contract/disclosure-policy
  - mgmt:catalog/contract/strategic-theme-setting
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 2)
---

# Investor feedback intake: capability contract

Promises those who draft the corporate strategy that investor expectations and feedback handed over by Existing investor relations are at hand as evidence, and promises Governance and Existing investor relations that taking feedback in never becomes a way of saying to investors what the disclosure policy does not allow.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Investor feedback | What investors expect of the strategy and say about it | Existing investor relations (`mgmt:capability/investor-feedback-handling`) | Open: whether it can name an investor (entry, open question 4); the investor record is held in Finance & Investor Relations | always |
| The disclosure policy in force | What information may leave the company and to whom | Governance (`mgmt:capability/disclosure-policy`) | no | when something is to be said to investors in reply |
| *Proposed.* The weighing of the feedback | A person's judgement of what the feedback means for the strategy | Strategy (Chief executive officer; candidate) | no | before the feedback is given as the weighed view |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Investor feedback, taken in | Investor expectations and feedback as evidence, with its weighing where a person has weighed it | Strategy (`mgmt:capability/strategic-theme-setting`) | Open, as the input |
| *Proposed.* What is proposed to be said in reply | Material for investors, to be checked and released elsewhere | Existing investor relations, by way of the disclosure gate. No context-map row carries it from Strategy (open question 1) | no |

## Preconditions

1. Existing investor relations has handed investor feedback over to Strategy ("Investor feedback handed over is taken into the strategy"; context map, Existing investor relations to Strategy; made true by `mgmt:capability/investor-feedback-handling`).
2. For anything to be said to investors in reply: a disclosure policy is in force ("Taking feedback in does not bypass the disclosure policy"; `mgmt:catalog/contract/disclosure-policy`, guarantee 1).

## Guarantees

1. Investor feedback that is handed over is taken into Strategy and is at hand to inform the drafting of the corporate themes and goals ("Investor feedback handed over is taken into the strategy").
2. Investor feedback is evidence: the choice of themes and goals remains the Management Team's ("Investor feedback informs the strategy and does not set it"; `mgmt:catalog/contract/strategic-theme-setting`, guarantee 4).
3. Nothing is said to investors in reply except through Existing investor relations and as the disclosure policy in force allows; internal plans and the portfolio model are never exposed directly ("Taking feedback in does not bypass the disclosure policy").
4. *Proposed.* A summary is given as a summary only; nothing is given as the weighed view of what investors expect unless a person holding an accountable role has weighed it ("A summary of investor feedback is not its weighing"; rests on the candidate mode).
5. Investor feedback is taken in only from Existing investor relations; feedback that reaches Strategy any other way is passed to Existing investor relations and not taken in directly ("Investor feedback comes only through Existing investor relations"; Strategy & Governance 2).
6. An investor's expectation binds the strategy only through an agreement, a board seat or a vote; otherwise it is evidence ("An investor's expectation binds only through an agreement, a board seat or a vote"; Strategy & Governance 2).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* Investor feedback is asked for and none has been handed over | `mgmt.not-found.investor-feedback-not-handed-over` | Nothing is returned in its place | Ask Existing investor relations; drafting may go on without it ("when there is any") |
| *Proposed.* The weighed view of investor feedback is asked for and no person has weighed it | `mgmt.not-ready.investor-feedback-not-weighed` | The summary is given as a summary only (guarantee 4) | Put the feedback to the accountable role |
| Something is to be said to investors in reply and no disclosure policy is in force | `mgmt.not-found.disclosure-policy-not-in-force` | Nothing is said (guarantee 3) | Stops; see the disclosure policy contract |
| Something is to be said to investors in reply that has not been cleared under the disclosure policy | `mgmt.not-ready.reply-to-investors-not-cleared` | It does not leave the company | Take it through the disclosure gate, by way of Existing investor relations |
| A reply is to go to investors from Strategy directly, not through Existing investor relations | `mgmt.not-permitted.reply-to-investors-outside-investor-relations` | Nothing is sent (guarantee 3) | Pass what is proposed to Existing investor relations |
| Investor feedback is to be passed on as the corporate themes and goals | `mgmt.not-permitted.investor-feedback-passed-on-as-strategy` | Nothing is passed on as themes and goals (guarantee 2) | Take it to the drafting of themes and goals as evidence |
| Feedback reaches a person in Strategy directly, not through Existing investor relations | `mgmt.not-permitted.investor-feedback-outside-investor-relations` | It is not taken in (guarantee 5) | Pass it to Existing investor relations |
| *Proposed.* The feedback names an investor or a person | `mgmt.undecided.investor-named-in-feedback` | Open: nothing naming a person is recorded in Strategy meanwhile | Stop and raise the open question (entry, open question 4) |

## Rules enforced

- `mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company`: precondition 2 and guarantee 3 (points 3 to 5).
- Guarantee 2 upholds the Strategic theme setting contract; no policy or invariant in the catalog states it.
- Guarantee 4 rests on the graph's mode and mode reason, which are candidates.

## Related capabilities

Edges to capabilities of `mgmt:journey/corporate-strategy-cycle` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Investor feedback handling (`mgmt:capability/investor-feedback-handling`) | triggers | Investor feedback intake | Precondition 1: there is feedback to take in only because Existing investor relations collected it and handed it over; the hand-over starts the intake (context map, Existing investor relations to Strategy, "Investor feedback"; the graph's edge, stage 2). Retyped from "Investor feedback intake requires" (contract-tables review, 13 December 2026) |
| Investor feedback intake | precedes | Strategic theme setting (`mgmt:capability/strategic-theme-setting`) | Stage 2 before stage 5: the feedback informs the drafting (guarantee 1). Not `requires`: theme setting takes it "when there is any" |

## Links

- Capability entry: [`../capabilities/investor-feedback-intake.md`](../capabilities/investor-feedback-intake.md)
- Specification: [`../specifications/investor-feedback-intake.feature`](../specifications/investor-feedback-intake.feature)
- Rules: [`../policies/disclosure-gate-for-what-leaves-the-company.md`](../policies/disclosure-gate-for-what-leaves-the-company.md); [`disclosure-policy.md`](disclosure-policy.md) (capability contract)
- Decisions: steward survey, Strategy & Governance 2 (`ontologies/management/domain-models/decisions-steward-survey.md`).
- Cross-domain contracts it relies on: [`governance-to-existing-investor-relations-disclosure-policy`](governance-to-existing-investor-relations-disclosure-policy.md) for what may be said to investors. The row "Existing investor relations to Strategy, Investor feedback" is owned on the Existing investor relations side; no contract for it exists yet, and none was written here.

## Open questions

1. No context-map row runs from Strategy to Existing investor relations, so what is proposed in reply, and the fact that feedback has reached Strategy (the outcome of `mgmt:journey/investor-reporting-cycle`), have no row. Reported as hand-overs with no row.
2. What "bypass the disclosure policy" covers (entry, open question 1). Guarantee 3 is the reading the maps support.
3. *Settled* (Strategy & Governance 2): an investor's expectation binds only through an agreement, a board seat or a vote (guarantee 6), and feedback comes only through Existing investor relations (guarantee 5). How a board member's view as a director is kept apart from investor feedback is not recorded.
4. Needs agreement from `mgmt-finance-investor-relations` on where handling ends and intake begins, and on whether the feedback crosses with or without the investor's identity.
