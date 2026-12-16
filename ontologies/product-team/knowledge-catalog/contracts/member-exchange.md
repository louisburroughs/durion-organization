---
id: pt:catalog/contract/member-exchange
status: accepted
steward: pt:role/membership-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/member-exchange
graph_nodes: [pt:capability/member-exchange]
sources:
  - pt:catalog/capability/member-exchange
  - pt:catalog/specification/member-exchange
  - pt:catalog/policy/team-arranges-member-exchanges
  - pt:catalog/invariant/consensus-not-voting
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 10)
  - mgmt:catalog/invariant/only-management-ends-employment
  - pt:catalog/policy/team-keeps-its-own-tmlu-records
---

# Member exchange: capability contract

Promises the team that an exchange of members is its own agreement, made by consensus, and never happens on one team's wish alone; and promises the members concerned and the Management Team that an exchange ends nobody's employment. It sits in **Membership & hiring** (Product Team, Management domain). The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The proposal of an exchange | Which teams, and which member would leave and which would join | Membership & hiring (Membership coordinator), or the other team. *Proposed:* From where in the other team is Open (open question 2) | yes; held in Membership & hiring | always |
| The team's consensus decision on the exchange | That the team agrees to the exchange, or that the matter is undecided | Consensus decisions & escalation (`pt:capability/consensus-decision-making`) | yes; held in Membership & hiring | always |
| The other team's agreement | That the other team has agreed to the exchange, by its own decision | *Proposed:* Open: no context-map row carries it, and how it is recorded is not defined (open question 2) | yes; held in Membership & hiring | always |
| The agreement of each member concerned | That the member agrees to move, or withdraws that agreement before the move takes effect | The member concerned (Management steward survey, Human Resources 10) | yes | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The agreed exchange | Which teams, which member leaves and which joins | Responsibilities & TMLUs (TMLU steward; context map, "new members"). *Proposed:* To the other team, the Management Team and Business Support: Open, no context-map row carries it (open question 3) | yes; held in Membership & hiring |
| No exchange | That no exchange was agreed | The team | no |
| The agreed move, reported | The agreed exchange, with each moving member's agreement, and any withdrawal before the move takes effect | Advancement outcome intake, Talent retention, Management Team (`mgmt:capability/advancement-outcome-intake`; Management steward survey, Human Resources 10). No context-map row carries it yet | yes |

## Preconditions

1. An exchange of members has been proposed, by the team or by another team (specification, Background; trigger of `pt:journey/member-exchange`).
2. To record an agreed exchange: the team has reached consensus on the exchange (scenario "An exchange agreed in each team is the agreed exchange"; made true by `pt:capability/consensus-decision-making`).
3. To record an agreed exchange: the other team has agreed to it (scenarios "An exchange agreed in each team is the agreed exchange" and "The team cannot arrange an exchange alone"). What makes it true in the other team, and how it is shown, is Open (open question 2).
4. To record an agreed exchange: each member who moves has agreed to the move (scenario "No member moves without agreeing"; Management steward survey, Human Resources 10).

No vacancy, published role, budget result or approval is a precondition here: none is recorded for an exchange. Whether any should be is open question 4.

## Guarantees

1. An exchange the team has reached consensus on, and the other team has agreed to, is the agreed exchange and is recorded as such (scenario "An exchange agreed in each team is the agreed exchange").
2. Without the team's consensus no exchange is agreed, nobody moves and the matter stays undecided inside the team (scenario "No exchange is agreed without the team's consensus").
3. Without the other team's agreement no exchange is agreed and nobody moves; the team never arranges an exchange alone (scenario "The team cannot arrange an exchange alone").
4. An exchange ends nobody's employment: each exchanged member remains an employee of Durion Software Solutions (scenario "An exchange ends nobody's employment"). The capability promises nothing about a member's role, pay, profit-share eligibility, employment record or access.
5. The agreed exchange is not the reallocation or the new commitments: the outgoing member's responsibilities are reallocated in Responsibilities & TMLUs, the incoming member is brought in through New member onboarding, and first commitments are negotiated in TMLU negotiation. This capability sets no commitment and holds no TMLU (scenario "The agreed exchange is not the reallocation or the new commitments").
6. *Proposed.* No AI agent takes part in proposing, agreeing or recording an exchange (capability entry, How it is done: human-only; no scenario).
7. Every agreed exchange is reported to Advancement outcome intake in Talent retention, with each moving member's agreement; a member may withdraw before the move takes effect, and the withdrawal is reported the same way and nobody moves (scenarios "No member moves without agreeing" and "An agreed exchange is reported to Advancement outcome intake"; Management steward survey, Human Resources 10). The role after the move, and any change of pay, are recorded there, not here.

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An agreed exchange is to be recorded and no exchange has been proposed | `pt.not-ready.exchange-not-proposed` | Nothing is recorded as agreed | Record the proposal, then bring it to the team |
| The team does not reach consensus on the exchange | `pt.declined.consensus-not-reached` | No exchange is agreed and nobody moves (guarantee 2) | Keep working on it; Business Support's consensus facilitation first, then, once facilitation has failed, the Consensus facilitator sends the matter to the Management Team at any member's request (Strategy & Governance 7; E-0 to E-3; K-01). Whether the Management Team's decision binds or is input turns on whether an exchange is a hiring decision, which is open (open question 5) |
| An agreed exchange is to be recorded and the other team has not agreed | `pt.not-ready.other-team-agreement-not-received` | No exchange is agreed and nobody moves (guarantee 3) | Wait for the other team's own decision; how it is shown is Open (open question 2) |
| An agreed exchange is to be recorded and a member who would move has not agreed, or has withdrawn before the move takes effect | `pt.not-ready.member-agreement-to-move-not-given` | No exchange is agreed and nobody moves (precondition 4, guarantee 7) | Report a withdrawal to Advancement outcome intake; the team may propose again |
| *Proposed.* An agreed exchange is looked for and none is recorded | `pt.not-found.agreed-exchange-not-found` | Nothing rests on an exchange that is not recorded | Check whether the exchange was proposed and agreed |
| This capability is asked to set a commitment of an exchanged member, or to hold a TMLU | `pt.not-permitted.tmlu-content-not-held-here` | No commitment is set here (guarantee 5) | Take it to TMLU negotiation |
| *Proposed.* The exchange depends on a point the exchange procedure would settle (which teams, a published role or the team's budget, the shape or length of the exchange, a move decided by the Management Team) | `pt.undecided.member-exchange-procedure` | Open: the procedure for exchanges between teams is not defined | Stop and raise the open question (Product Team domain map, open question 3) |

## Rules enforced

- `pt:catalog/policy/team-arranges-member-exchanges`: guarantees 1 and 3, and preconditions 1 and 3.
- `pt:catalog/invariant/consensus-not-voting`: guarantee 2, precondition 2 and the second error row.
- `mgmt:catalog/invariant/only-management-ends-employment`: guarantee 4.
- `pt:catalog/policy/team-keeps-its-own-tmlu-records`: guarantee 5 and the fifth error row.

## Related capabilities

All six are in the graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/member-exchange` | requires | `pt:capability/consensus-decision-making` | Precondition 2: the team's agreement is that capability's decision (`pt:journey/member-exchange`, stage 1). Not a capability of `mgmt:journey/employee-transfer-between-teams` |
| `pt:capability/member-exchange` | triggers | `mgmt:capability/advancement-outcome-intake` | Guarantee 7: every agreed exchange, and any withdrawal, is reported to Advancement outcome intake (Management steward survey, Human Resources 10). Replaces the earlier `precedes` |
| `pt:capability/member-exchange` | precedes | `pt:capability/responsibility-allocation` | Guarantee 5: reallocation follows the agreed exchange (`pt:journey/member-exchange`, stage 2). Not a capability of this journey |
| `pt:capability/member-exchange` | precedes | `pt:capability/new-member-onboarding` | Guarantee 5: the incoming member is brought in after the exchange is agreed (`pt:journey/member-exchange`, stage 3). Not a capability of this journey |
| `pt:capability/member-exchange` | precedes | `pt:capability/tmlu-negotiation` | Guarantee 5: first commitments follow (`pt:journey/member-exchange`, stage 3; context map, "new members"). Not a capability of this journey |
| `pt:capability/member-exchange` | precedes | `tech:capability/member-transfer-handover` | In an exchange, the fact that it is agreed comes from this capability to the Technical Team's hand-over (third open register, C-29 and tech3-029, 10 December 2026); order only |

Not reported: an edge to `pt:capability/technical-team-member-selection` or `tech:capability/membership-change-handling`. They share stage 1 of `mgmt:journey/employee-transfer-between-teams` as different ways an agreed move arises; no source orders them or makes one depend on another. Nor an edge to `bss:capability/access-revocation` or `bss:capability/access-provisioning`: no signal from a team to Identity & access management is described.

## Links

- Capability entry: [`../capabilities/member-exchange.md`](../capabilities/member-exchange.md)
- Specification: [`../specifications/member-exchange.feature`](../specifications/member-exchange.feature)
- Rules: [`../policies/team-arranges-member-exchanges.md`](../policies/team-arranges-member-exchanges.md), [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md), [`../policies/team-keeps-its-own-tmlu-records.md`](../policies/team-keeps-its-own-tmlu-records.md), [`only-management-ends-employment`](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md)
- Decisions: Product Team domain map, "What the team decides, and what is reserved" (no "Decisions from review" row names an exchange).
- Cross-domain contracts it relies on: none, and none written. The only context-map row that carries what this capability produces, "new members" (Membership & hiring to Responsibilities & TMLUs), is inside one domain.

## Open questions

1. Settled: each member concerned must agree, and may withdraw before the move takes effect (precondition 4, guarantee 7; Management steward survey, Human Resources 10).
2. How the other team agrees and how its agreement is recorded and shown (gap on stage 1 of `pt:journey/member-exchange`); which teams an exchange may be made with. No context-map row joins the two teams' Membership & hiring for an exchange.
3. Who outside the team is told of an agreed exchange, and how: Advancement outcome intake in Talent retention receives every agreed move (guarantee 7; Human Resources 10), but no context-map row carries it yet; none carries it to the other team or to Business Support's Identity & access management.
4. Whether a stated membership need, a published role or the team's own budget check is a condition of an exchange (Product Team domain map, open question 3).
5. Whether an exchange is a hiring decision, on which the Management Team's decision would be input (K-03). The route for a failed consensus is set for every matter (E-0 to E-3, K-01).
6. Profit-share eligibility after an exchange (role is recorded by Advancement outcome intake, and pay changes only if the role does: Human Resources 10), and whether the published conditions of employment apply to an exchange (Management domain map, open question 8).
7. Whether an exchange is one member for one member, and whether it may be for a fixed time.
8. Whether a move of members the Management Team decides in a product transfer or split is an exchange under this contract (`pt:journey/product-transfer`, stage 5).
9. What each team is told about the member coming to it, what it may keep and for how long. No source is in the RAG for the handling of an employee's information in an internal move (US federal law first, then the states involved, not listed; Canada differs by province).
