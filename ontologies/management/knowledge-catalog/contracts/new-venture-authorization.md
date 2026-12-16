---
id: mgmt:catalog/contract/new-venture-authorization
status: accepted
steward: mgmt:role/portfolio-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/new-venture-authorization
graph_nodes: [mgmt:capability/new-venture-authorization]
sources:
  - mgmt:catalog/capability/new-venture-authorization
  - mgmt:catalog/specification/new-venture-authorization
  - mgmt:catalog/policy/venture-authorization-reserved-to-the-management-team
  - mgmt:catalog/contract/common-consensus-decision-making
  - mgmt:catalog/contract/strategic-theme-setting
  - mgmt:catalog/contract/investment-case-management
  - mgmt:catalog/contract/capital-allocation
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 12)
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 9, Team Management 10)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (16)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (C-08, P-36)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (mgmt5-001, mgmt5-002, mgmt5-003, mgmt5-004, pt5-040)
---

# New venture authorization: capability contract

Promises a team that proposes a new product or ontology that its proposal ends in one of two recorded decisions of the Management Team, authorized or declined with reasons, and that the decision comes back to it. Promises the rest of the company that nothing is a venture until the Management Team has decided so.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The venture proposal | A proposal for a new product or ontology. Open: what it must contain (entry, open question 8) | New product & ontology proposals (Product Team); Venture proposer (candidate role) | no | always |
| Strategic themes and goals | The corporate themes and goals the portfolio follows | Strategy | no | always (strategic fit is judged against them) |
| *Proposed.* The view on strategic fit | Whether the proposed venture fits the corporate strategy | Chief executive officer (candidate contributing role) | no | Open: how it weighs (entry, open question 2) |
| *Proposed.* The view on technical feasibility | Whether the proposed product or ontology is technically feasible | Chief technology officer (candidate contributing role) | no | Open: how it weighs |
| The investment case for the proposed venture | Product, outcome, capacity, cost and timing | Product portfolio management (Investment case management; same subdomain) | no | always: venture authorization requires an approved investment case (Strategy & Governance 12) |
| The Management Team's decision | That the team has decided, by consensus, to authorize the proposal or not to, and its reasons | Consensus decisions & escalation (Management Team) | no | always, before anything is recorded as a venture decision |
| The portfolio funding envelope | The capital available for ventures and any conditions on its use, within which the venture envelope is set (C-08) | Capital planning (existing row "Funding envelopes") | no | before a venture envelope is set |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The venture decision | Authorized, or declined with reasons | New product & ontology proposals (Product Team), under the cross-domain contract below | no |
| The venture envelope | The venture's amount, time box and milestones, set within the portfolio envelope at the investment decision (C-08, P-36) | Venture establishment (first-member choice) and the first budget; Accounting & financial reporting, on the existing row "Product portfolio management to Accounting & financial reporting", widened, as `mgmt:event/new-venture-authorization/venture-envelope-set`, consumed by `mgmt:capability/funding-envelope-accounting` (mgmt5-001 (a), fifth open register, 11 December 2026). It is a separate funding record, not a budget line: Product portfolio management sets and owns the record, Accounting & financial reporting keeps the copy it receives and tracks spending against it, and the first operating budget cites it by venture (pt5-040). Only a Product Team venture has a venture envelope; the Business Support, Technical and Management Teams work from their operating budgets (mgmt5-004 (b)) | no |
| The record of the venture decision | The same, held as the portfolio's record of the proposal | Product portfolio management (held there) | no |
| *Proposed.* The evaluation of the proposal | An assessment of the proposal and its assumptions, prepared for the deciding members | The Management Team's members, through the Portfolio steward | no |

The graph also relates this capability to Talent acquisition ("destination of team capacity needs"). Whether the authorization itself sends capacity needs is Open; it is not an output here (entry, open question 5).

## Preconditions

1. A proposal for a new product or ontology has been submitted to Product portfolio management (context map, section 3, "Proposals for new products or ontologies"; specification, "A proposal is authorized as a venture"; made true by `pt:capability/new-venture-proposal`).
2. The corporate themes and goals are set (`mgmt:capability/strategic-theme-setting`, guarantee 1; context map, Strategy to Product portfolio management; graph, the CEO's contribution "Strategic fit of the proposed venture").
3. Before a decision is recorded or returned: the Management Team has decided the matter by consensus (`mgmt:capability/consensus-decision-making`, which fills `mgmt:capability/common-consensus-decision-making`, guarantee 1; specification, "A proposal is authorized as a venture" and "A proposal is declined with reasons"). Settled: the decision is the Management Team's consensus (Strategy & Governance 1 and 12).

## Guarantees

1. A proposal the Management Team has decided to authorize is recorded as an authorized venture, and the decision is returned to the proposing team ("A proposal is authorized as a venture").
2. A proposal the Management Team has decided not to authorize is recorded as declined with the reasons, the decision and its reasons are returned to the proposing team, and no venture is established from it ("A proposal is declined with reasons").
3. Nothing is a venture by a proposing team's own agreement: a proposal becomes a venture only by the Management Team's decision ("A proposing team does not authorize its own venture"; `mgmt:catalog/policy/venture-authorization-reserved-to-the-management-team`).
4. An evaluation decides nothing: while the Management Team has not decided, the proposal is neither authorized nor declined and nothing is returned as a decision ("An evaluation does not decide"; graph, mode reason).
5. Without consensus the proposal stays undecided; no vote or tie-breaker settles it ("Without consensus the proposal stays undecided"; common consensus contract, guarantees 2 and 3).
6. It allocates no capital and sets no portfolio funding envelope, and it selects no person: the funding envelope for the whole portfolio (the capital available for ventures and any conditions on its use) sits in Capital planning, and the forming of first members in Venture establishment (Management domain map; The Board, C-08, 11 December 2026; no scenario).
7. Venture authorization requires an approved investment case; a funding envelope requires the authorization, and the authorization lapses without a funding envelope (Strategy & Governance 12).
8. A declined proposal ends "declined" (Strategy & Governance 12).
9. A proposal from any team carries all three parts, a proposed ontology included (Strategy & Governance 12).
10. The decision is the Management Team's consensus (Strategy & Governance 1, Strategy & Governance 12).
11. A member of the Management Team with a personal stake in the proposal declares it and stands aside, and anyone may raise it; the handling is judged and recorded only if the stake is disputed, in the Management Team's decision conflict handling, and a disputed stake goes to Governance's intake (or, for someone in Governance, to complaint intake in Employment & separation) (Team Management 10; Team Management 9 as amended; Confirmation 16 of the second open register, 10 December 2026).
12. When it authorizes a venture, Product portfolio management sets the venture's own envelope (its amount, time box and milestones) within the portfolio envelope Capital planning sets, at the investment decision (P-56; The Board, C-08, 11 December 2026). A venture envelope that would go beyond the portfolio envelope or its conditions goes back to Capital planning first, before the investment decision is made; Capital planning widens the portfolio envelope or returns the case with the room left, and never resizes a venture envelope itself, and a widening outside the board-approved budget, or above P-39's line, goes to the board first (mgmt5-002, fifth open register; Capital planning's to apply). The venture envelope then travels from Product portfolio management as the precondition of first-member choice and the first budget.
13. No company-wide figures apply to a venture not yet profitable: the envelope, time box and milestones are set per venture at its authorization. *Proposed:* Unless the authorization says otherwise, a review (never automatic closure) opens when the venture's losses exceed its envelope for two consecutive quarters, or a milestone is missed by more than one quarter (The Board, P-36, 11 December 2026; the figures are Proposals, not checked against any Durion number). No scenario yet.

## Error behaviour

Strategy & Governance 1 and 12 settled whose decision it is and which team's proposal is accepted, so `mgmt.undecided.venture-decision-authority` (retired by The Board in the second confirmation cycle, C-07) and `mgmt.undecided.venture-proposal-from-other-team` are no longer used here. `mgmt.undecided.personal-stake-in-decision` is no longer raised here either: Team Management 10 gives the shape (guarantee 11).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A decision is asked for and no proposal has been submitted | `mgmt.not-ready.venture-proposal-not-submitted` | Nothing is evaluated or decided | Submit the proposal (Product Team, New product & ontology proposals) |
| *Proposed.* No corporate themes and goals have been set | `mgmt.not-found.themes-and-goals-not-set` | No strategic fit is stated against themes that do not exist | Wait, or ask that themes and goals be set (strategic theme setting contract) |
| A venture decision is asked for, or is to be recorded or returned, and the Management Team has not decided | `mgmt.not-ready.venture-decision-not-made` | The proposal is neither authorized nor declined; nothing is returned as a decision (guarantees 4 and 5) | Wait for the decision. If the team cannot reach consensus, its own deadlock route applies (Business Support's coaching, then the CEO or the CTO; Management domain map) |
| *Proposed.* A venture decision is asked for a proposal the portfolio's record does not hold | `mgmt.not-found.venture-decision-not-found` | Nothing is returned as a decision | Check whether the proposal was submitted |
| A venture envelope is to be set that would go beyond the portfolio funding envelope or its conditions | `mgmt.not-ready.venture-envelope-beyond-portfolio-envelope` | No venture envelope is set or sent (guarantee 12) | Take it back to Capital planning first, which widens the portfolio envelope or returns the case with the room left (mgmt5-002, mgmt5-003 (b)) |
| Something that needs an authorized venture (its funding, its establishment, its hand-over) is asked for a proposal that was declined | `mgmt.declined.venture-not-authorized` | No venture exists for that proposal (guarantee 2) | Read the reasons. Open: whether the proposal may be submitted again (entry, open question 7) |
| A team, or anyone outside the Management Team's decision, treats a proposal as authorized | `mgmt.not-permitted.venture-authorization-outside-management-team` | The proposal is not a venture (guarantee 3) | Submit the proposal for the Management Team's decision |
| *Proposed.* What a proposal is judged on is needed and no criteria exist | `mgmt.undecided.venture-authorization-criteria` | Open | Stops and raises the open question (entry, open question 2) |
| *Proposed.* The proposal is to be authorized in part, with conditions, or sent back for more work | `mgmt.undecided.venture-decision-other-than-authorized-or-declined` | Open | Stops and raises the open question (entry, open question 6) |

## Rules enforced

- `mgmt:catalog/policy/venture-authorization-reserved-to-the-management-team`: guarantee 3 and the error `mgmt.not-permitted.venture-authorization-outside-management-team`.
- `pt:catalog/invariant/consensus-not-voting`, through the common consensus slot: precondition 3 and guarantee 5.
- Management domain map, Capital planning row (no catalog entry beyond `mgmt:catalog/policy/portfolio-capital-apart-from-corporate-own-spending`): guarantee 6.

## Related capabilities

Edges inside `mgmt:journey/new-venture-to-running-team` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| New venture authorization | requires | New venture proposal (`pt:capability/new-venture-proposal`) | Precondition 1: the proposal is what is decided (context-map row; graph edge "source of proposals; destination of decisions") |
| New venture authorization | requires | Strategic theme setting (`mgmt:capability/strategic-theme-setting`) | Precondition 2: strategic fit is judged against the themes and goals (context map, Strategy to Product portfolio management) |
| New venture authorization | requires | Consensus decision-making (`mgmt:capability/consensus-decision-making`) | Precondition 3: the decision recorded is the Management Team's consensus (journey stage 3; Strategy & Governance 1 and 12) |
| New venture authorization | requires | Investment case management (`mgmt:capability/investment-case-management`) | Venture authorization requires an approved investment case (Strategy & Governance 12) |
| New venture authorization | precedes | Capital allocation (`mgmt:capability/capital-allocation`) | Order only: journey stage 3 before stage 4. The capital allocation contract requires an investment case, not an authorization |
| Venture establishment (`mgmt:capability/venture-establishment`) | requires | New venture authorization | The graph describes it as standing up "an authorized venture"; no venture exists without guarantee 1 |

Not reported: an edge to the other three Product Team capabilities of stage 1 (they feed the proposal, not this capability), and to Authorized venture handover (the Product Team's to state).

## Links

- Capability entry: [`../capabilities/new-venture-authorization.md`](../capabilities/new-venture-authorization.md)
- Specification: [`../specifications/new-venture-authorization.feature`](../specifications/new-venture-authorization.feature)
- Rules: [`../policies/venture-authorization-reserved-to-the-management-team.md`](../policies/venture-authorization-reserved-to-the-management-team.md)
- Decisions: Management domain map, Decisions from review, "Where does product portfolio management sit?", "How do the executives fit a Management Team that decides by consensus?", "How are the Management Team's own deadlocks resolved?"
- Cross-domain contracts it relies on: [`product-portfolio-management-to-new-product-ontology-proposals-venture-decisions`](product-portfolio-management-to-new-product-ontology-proposals-venture-decisions.md) (draft)

## Open questions

1. Settled (Strategy & Governance 1, 12): the authorization is the Management Team's consensus decision.
2. Settled (Strategy & Governance 12): an approved investment case is required, a funding envelope requires the authorization, and the authorization lapses without one.
3. Whether the authorization hands team capacity needs to Talent acquisition (entry, open question 5). The row exists in the context map; no cross-domain contract is written for it here.
4. `mgmt:journey/venture-financial-setup` starts from "Receipt of the authorized venture" in Finance & Investor Relations. No context-map row carries a venture decision from Product portfolio management to Capital planning; the rows carry investment cases and funding envelopes only. The venture envelope reaches Accounting & financial reporting on the widened row "Product portfolio management to Accounting & financial reporting" (mgmt5-001 (a)), under `mgmt:catalog/contract/product-portfolio-management-to-accounting-financial-reporting-venture-envelope`; the cartographer widens the row's text.
5. `tech:journey/new-product-ontology-start` uses this capability at its stage 1. No context-map row carries a venture decision to the Technical Team.
6. How the decision is recorded beside the Management Team's own decision record (`mgmt:capability/team-decision-recording`): one record or two is not stated.
