---
id: pt:catalog/contract/new-venture-proposal
status: accepted
steward: pt:role/venture-proposer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/new-venture-proposal
graph_nodes: [pt:capability/new-venture-proposal]
sources:
  - pt:catalog/capability/new-venture-proposal
  - pt:catalog/specification/new-venture-proposal
  - pt:catalog/invariant/consensus-not-voting
  - mgmt:catalog/policy/venture-authorization-reserved-to-the-management-team
  - pt:catalog/contract/opportunity-assessment
  - pt:catalog/contract/product-business-model-outline
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 6)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (P-36; C-08)
---

# New venture proposal: capability contract

Promises Product portfolio management that a venture proposal it receives from a Product Team is one the team agreed by consensus to make, with its approved parts; and promises the team that its proposal starts nothing by itself and that the decision on it is held by the team when it comes back. It sits in **New product & ontology proposals** (Product Team, Product Evolution). `mgmt:journey/new-venture-to-running-team` uses it at stage 1. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The opportunity assessment | The approved case for the idea | New product & ontology proposals (`pt:capability/opportunity-assessment`) | no | *Proposed:* always (open question 2) |
| The proposed ontology | The approved outline of the ontology the new product would start from | New product & ontology proposals (`pt:capability/proposed-ontology-drafting`) | no | *Proposed:* always (open question 2) |
| The business model outline | The approved outline | New product & ontology proposals (`pt:capability/product-business-model-outline`) | no | *Proposed:* always (open question 2) |
| The team's consensus to propose | That the team has agreed by consensus to propose the new product | Consensus decisions & escalation (graph edge; context map, section 2, "Management → Product Evolution: Consensus") | no | always, before submission |
| The venture decision | Authorized, or declined with reasons | Product portfolio management (Management Team), per the cross-domain contract | no | to end the capability |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The venture proposal | The proposal for a new ontology or application, with its three parts | Product portfolio management (Management Team), per the cross-domain contract | *Proposed:* no (it names no person; open question 5) |
| The venture decision as held by the team | Authorized, or declined with reasons | The proposing team; on authorization, `pt:capability/authorized-venture-handover` | no |

## Preconditions

1. The opportunity assessment and the business model outline are approved and the proposed ontology is approved (scenario "A proposal the team agreed by consensus is submitted for the venture decision", first Given; made true by `pt:capability/opportunity-assessment` guarantee 1, `pt:capability/product-business-model-outline` guarantee 1 and `pt:capability/proposed-ontology-drafting`). *Proposed:* Whether each is a condition of submission is open (open question 2).
2. Before submission: the team has agreed by consensus to propose (same scenario, second Given; "A proposal without the team's consensus is not submitted"; `pt:catalog/invariant/consensus-not-voting`, point 1; made true by `pt:capability/consensus-decision-making`).
3. Before a decision is held: a proposal has been submitted ("The proposing team receives the venture decision", Given).

## Guarantees

1. A submitted proposal is held by Product portfolio management for the Management Team's decision and carries the opportunity assessment, the proposed ontology and the business model outline ("A proposal the team agreed by consensus is submitted for the venture decision").
2. A proposal the team has not agreed by consensus is never submitted ("A proposal without the team's consensus is not submitted").
3. A proposal authorizes nothing: no venture is started, no product mandate is replaced and no funding or people are committed on a proposal ("A submitted proposal starts no venture"; domain map, reserved column).
4. The venture decision is held by the proposing team as the Management Team made it, a decline with its reasons; the capability neither makes nor changes the decision ("The proposing team receives the venture decision").
5. A proposal is not judged here against incubation criteria. Those are set per venture: the envelope, time box and milestones are set in Product portfolio management when the venture is authorized, within the portfolio envelope set in Capital planning; there are no company-wide figures; unless the authorization says otherwise, a review (never automatic closure) opens when losses exceed the envelope for two consecutive quarters or a milestone is missed by more than one quarter (fourth open register P-36, pt4-077, and C-08, The Board, 11 December 2026; draft; figures not checked against a Durion number; the default kept by fifth open register P-25, pt5-070, The Board, 11 December 2026, and rechecked after the first venture's results). A received authorization carries them to the team (guarantee 4). No scenario.

It promises nothing about how or when the Management Team decides (open question 3).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* Submission is asked for and a part of the proposal is missing or not approved | `pt.not-ready.venture-proposal-parts-not-approved` | Nothing is submitted. Open: whether each part is a condition (open question 2) | Have the missing part prepared and approved |
| Submission is asked for and the team has not agreed by consensus to propose | `pt.not-ready.no-consensus-to-propose-venture` | Nothing is submitted (guarantee 2) | Take the matter to the team's consensus decision (`pt:capability/consensus-decision-making`) |
| The proposal is used as authority to start the venture or replace the product mandate | `pt.not-permitted.matter-reserved-outside-team` (existing code) | Nothing is started (guarantee 3) | Wait for the Management Team's decision |
| A decision is to be recorded and no proposal has been submitted | `pt.not-ready.venture-proposal-not-submitted` | Nothing is held as a venture decision | Submit the proposal first |
| *Proposed.* A proposal is looked for and none exists | `pt.not-found.venture-proposal-not-found` | Nothing is returned as a proposal | Check whether one was prepared |
| *Proposed.* A submitted proposal is to be withdrawn, or a declined one submitted again | `pt.undecided.venture-proposal-withdrawal-or-resubmission` | Open: the submitted proposal and any decision stay as they are | Stops and raises the open question (open question 4) |

A decline by the Management Team is not an error of this capability: it is an outcome, held under guarantee 4. Its code, if any, belongs to the contract for `mgmt:capability/new-venture-authorization`.

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting` (point 1): precondition 2 and guarantee 2.
- Product Team domain map, Product Evolution row and reserved column (the Management Team decides whether to authorize a new venture; the team may not replace the product mandate with an entirely new product): guarantee 3. Stated by `mgmt:catalog/policy/venture-authorization-reserved-to-the-management-team` (points 2 and 3).

## Related capabilities

Edges to capabilities of `mgmt:journey/new-venture-to-running-team`, and the `requires` edge of `pt:journey/new-product-proposal`; all are in the graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| New venture proposal | requires | Opportunity assessment (`pt:capability/opportunity-assessment`) | Precondition 1 |
| New venture proposal | requires | Product business model outline (`pt:capability/product-business-model-outline`) | Precondition 1; the outline is "part of a new product proposal" (graph description) |
| New venture proposal | requires | Proposed ontology drafting (`pt:capability/proposed-ontology-drafting`) | Precondition 1; "A new product starts with a proposed ontology" (context map) |
| New venture authorization (`mgmt:capability/new-venture-authorization`) | requires | New venture proposal | It "decides whether a proposed new product or ontology becomes a funded venture" (Management graph); guarantee 1 gives it the proposal |
| New venture proposal | precedes | Investment case management (`mgmt:capability/investment-case-management`) | Stage 1 before stage 2. Mere order |
| Authorized venture handover (`pt:capability/authorized-venture-handover`) | requires | New venture proposal | The hand-over passes on the proposal (its contract, precondition 2) |
| New venture proposal | requires | Consensus decision-making (`pt:capability/consensus-decision-making`) | Precondition 2: a product proposal binds the team, so its consensus is a precondition, not mere order (decisions from the steward survey, Management 6). In `pt:journey/new-product-proposal` (stage 5); now in the graph |

The Management Team's consensus decision-making at stage 3 of `mgmt:journey/new-venture-to-running-team` is not the Product Team's; the team's own consensus has no stage in that journey (open question 6).

## Links

- Capability entry: [`../capabilities/new-venture-proposal.md`](../capabilities/new-venture-proposal.md)
- Specification: [`../specifications/new-venture-proposal.feature`](../specifications/new-venture-proposal.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md); [`venture-authorization-reserved-to-the-management-team`](../../../management/knowledge-catalog/policies/venture-authorization-reserved-to-the-management-team.md)
- Decisions: Product Team decisions from the steward survey, Management 6; fourth open register P-36 and C-08; fifth open register P-25 (pt5-070); open register 2, Q-052. Domain map, Product Evolution row "New product & ontology proposals" and "What the team decides, and what is reserved".
- Cross-domain contracts it relies on: [`new-product-ontology-proposals-to-product-portfolio-management-proposals`](new-product-ontology-proposals-to-product-portfolio-management-proposals.md); for the venture decision coming back, the Management Team's [`product-portfolio-management-to-new-product-ontology-proposals-venture-decisions`](../../../management/knowledge-catalog/contracts/product-portfolio-management-to-new-product-ontology-proposals-venture-decisions.md) (event `mgmt:event/new-venture-authorization/venture-decision-returned`, consumed by `record-venture-decision`; open register 2, Q-052)

## Open questions

1. How a proposal from the Technical Team or the Management Team (named in the journey's trigger) is prepared: this capability belongs to a Product Team.
2. Whether each part is a condition of submission.
3. What a proposal must contain and what it is decided against. *Settled for incubation criteria (fourth open register P-36 and C-08, 11 December 2026):* set per venture at authorization, with a standing default review (guarantee 5); `pt.undecided.incubation-criteria-undefined` is no longer raised here.
4. Withdrawal, resubmission, and what the team may do while the decision is pending.
5. Whether a proposal may name people.
6. The Product Team's consensus to propose has no stage in `mgmt:journey/new-venture-to-running-team` (it is stage 5 of `pt:journey/new-product-proposal`).
7. Whether the proposal and the decision received are entered in the team decision record.
