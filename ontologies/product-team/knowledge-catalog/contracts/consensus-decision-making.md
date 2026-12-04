---
id: pt:catalog/contract/consensus-decision-making
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: pt:capability/consensus-decision-making
graph_nodes: [pt:capability/consensus-decision-making]
sources:
  - pt:catalog/capability/consensus-decision-making
  - pt:catalog/specification/consensus-decision-making
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/policy/team-selects-its-own-members
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
---

# Consensus decision-making: capability contract

Promises whoever brings a collective matter to the team that it ends in one of two ways only: a decision the team reached by consensus, or no decision. Never a vote, never a tie-breaker. It sits in **Consensus decisions & escalation** (Product Team, Management domain). `pt:journey/member-hiring` uses it twice: the need for a new member (stage 1) and the choice of candidate (stage 5). The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The matter to decide | A question the team must decide collectively | Any of the team's domains (journey `pt:journey/consensus-decision`, "Comes from") | depends on the matter | always |
| A gap in the team's membership | A responsibility no present member takes | Responsibilities & TMLUs (context map, "commitments & gaps") | no | at stage 1 of the hiring journey |
| The candidates the team has interviewed | Who the candidates are and what the team learned of them | Membership & hiring | yes; held in the team's own records, in Membership & hiring | at stage 5 of the hiring journey |
| Each member's position on the matter | Agreement or not | The team's members | yes; held by the team | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A decision of the team | What the team decided | The subdomain that raised the matter; recording is a separate candidate capability (`pt:capability/team-decision-record`) | depends on the matter |
| The need for a new member, decided | That the team needs a new member | Team budget & P&L (budget check, stage 2); Membership & hiring | no |
| The team's selection | The selected person's identity | Membership & hiring | yes; held in Membership & hiring |
| No decision | That the matter is undecided | The subdomain that raised the matter | no |

## Preconditions

1. The matter is one the team must decide collectively (specification, Background). A matter within one member's agreed delegated authority is not handled here (`pt:catalog/invariant/consensus-not-voting`, point 4).
2. The matter is not reserved outside the team (domain map, "What the team decides, and what is reserved", reserved column).
3. Stage 1: Responsibility allocation has surfaced a gap in the team's membership (scenario "The team agrees by consensus that it needs a new member").
4. Stage 5: the team has interviewed the candidates for a vacancy (scenario "The team selects a candidate by consensus").

## Guarantees

1. A matter is a decision of the team only when the team has reached consensus on it (scenario "The team decides a matter by consensus").
2. A majority never decides, and no vote or tie-breaker settles a matter (scenario "A majority does not decide for the team").
3. A matter without consensus stays undecided; the team can ask Business Support to coach and advise it, and a matter that stays unresolved goes to the Management Team (scenario "An unresolved matter leaves the team undecided, not outvoted").
4. Once the team agrees it needs a new member, the hiring journey can go on to the budget check (scenario "The team agrees by consensus that it needs a new member").
5. One candidate is the team's selection only by consensus; no candidate is selected while consensus is not reached (scenario "The team selects a candidate by consensus").
6. The capability carries the decision being reached properly, not its content; nobody consents for a member (capability entry, Roles and How it is done; no scenario).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The team has not reached consensus | `pt.declined.consensus-not-reached` | The matter is not a decision of the team; no option stands | Keep working on it, ask Business Support for coaching and advice, or escalate an unresolved issue to the Management Team (separate candidate capabilities) |
| A vote or tie-breaker is proposed to settle the matter | `pt.declined.vote-or-tie-breaker` | The matter is not decided | Return to seeking consensus |
| The matter is reserved outside the team | `pt.not-permitted.matter-reserved-outside-team` | The team makes no decision on it | Take it to where the domain map reserves it |
| A member, or a candidate for membership, has a personal stake in the matter | `pt.undecided.personal-stake-in-decision` | Open: no source says how this changes the decision | Stop and raise the open question (the conflict-of-interest rule comes from the Management Team and is not in a catalog) |
| A failed consensus may have become a persistent deadlock | `pt.undecided.persistent-deadlock-criteria` | The matter stays undecided | Stop and raise the open question (domain map, open question 2) |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: guarantees 1 to 3 and the first two error rows.
- `pt:catalog/policy/team-selects-its-own-members` (point 3): the selection at stage 5 is a collective decision; guarantee 5.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/consensus-decision-making` | requires | `pt:capability/responsibility-allocation` | At stage 1 the matter decided is the gap that allocation surfaced (precondition 3). Holds for this journey only, so the graph does not hold this edge: `requires` must hold in any journey. The graph holds `responsibility-allocation` `triggers` this capability |
| `pt:capability/operating-budget-planning` | requires | `pt:capability/consensus-decision-making` | The budget check starts from the membership need agreed by consensus (guarantee 4; operating-budget-planning entry, Starts when) |
| `pt:capability/member-selection-and-hiring` | requires | `pt:capability/consensus-decision-making` | Selection starts only once the need is agreed by consensus, and its outcome is this capability's stage 5 decision |

## Links

- Capability entry: [`../capabilities/consensus-decision-making.md`](../capabilities/consensus-decision-making.md)
- Specification: [`../specifications/consensus-decision-making.feature`](../specifications/consensus-decision-making.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md), [`../policies/team-selects-its-own-members.md`](../policies/team-selects-its-own-members.md)
- Decisions: Product Team domain map, Purpose and Management domain row "Consensus decisions & escalation".
- Cross-domain contracts it relies on: none written for this journey. Coaching and escalation cross to Business Support and the Management Team (context map: "conflict coaching"; "limits, contract signature, escalations"), outside this slice.

## Open questions

1. What counts as consensus, and who must take part for a decision to stand, are not defined. Guarantee 1 cannot be checked more closely until they are.
2. The escalation procedure and the criteria for persistent deadlock are still to define (domain map, open question 2).
3. Whether a member with a personal stake, or a candidate for membership, takes part in the decision.
4. Whether the team may delegate the need or the selection to one member under agreed delegated authority (policy `team-selects-its-own-members`, note on point 3).
5. No time limit is recorded for any decision, hiring included.
6. Guarantee 6 and the "reserved outside the team" row have no scenario in the specification.
