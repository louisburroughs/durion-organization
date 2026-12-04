---
id: bss:catalog/contract/consensus-decision-making
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: bss:capability/consensus-decision-making
graph_nodes: [bss:capability/consensus-decision-making]
sources:
  - bss:catalog/capability/consensus-decision-making
  - bss:catalog/specification/consensus-decision-making
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/consensus-decision-making
  - mgmt:catalog/policy/hiring-within-corporate-procedures
  - bss:catalog/policy/screening-is-advisory
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
---

# Consensus decision-making: capability contract

Promises whoever brings a collective matter to the Business Support Team that it ends in one of two ways only: a decision the team reached by consensus, or no decision. Never a vote, never a tie-breaker. It sits in **Consensus decisions & escalation** (Business Support Team, Team Management). `bss:journey/member-hiring` uses it twice: opening a vacancy (stage 2) and the choice of candidate (stage 6). It is the own-team counterpart of the Product Team's contract of the same name; the grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The matter to decide | A question the team must decide collectively | Any Team Management subdomain (journey `bss:journey/consensus-decision`) | depends on the matter | always |
| The staffing need | The skills and roles the team lacks, approved by the accountable role | Membership & hiring (Staffing needs identification) | no | at stage 2 of the hiring journey |
| The candidates for the vacancy | Who the candidates are and what the team learned of them | Membership & hiring (Member selection) | yes; held in the team's own records, in Membership & hiring | at stage 6 of the hiring journey |
| Each member's position on the matter | Agreement or not | The team's members | yes; held by the team | always |
| The code of conduct and the conflict-of-interest rule | The rule the team applies; content not in a catalog | Governance, Management Team (context map, "Code of conduct and conflict-of-interest rule", into Business Support) | no | Open: how it changes a decision |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A decision of the team | What the team decided | The subdomain that raised the matter; recording is a separate candidate capability (`bss:capability/team-decision-log`) | depends on the matter |
| The decision to open a vacancy | That the team has agreed to open a vacancy for the staffing need | Membership & hiring (Vacancy definition); Team budget & profit-share allocation (budget confirmation, stage 3) | no |
| The team's selection | The selected person's identity | Membership & hiring (Member selection) | yes; held in Membership & hiring |
| No decision | That the matter is undecided | The subdomain that raised the matter | no |

## Preconditions

1. The matter is one the team must decide collectively (specification, Background). A matter within one member's agreed delegated authority is not handled here (`pt:catalog/invariant/consensus-not-voting`, point 4, from the operating model).
2. The matter is not reserved to the Management Team (entry, Exceptions; context map, Management Team: "holds reserved decisions").
3. Stage 2: a staffing need has been put to the team (scenario "The team agrees by consensus to open a vacancy"; made true by `bss:capability/staffing-needs-identification`).
4. Stage 6: the team has candidates for its vacancy (scenario "The team selects a candidate by consensus"; made true in `bss:capability/member-selection`).

## Guarantees

1. A matter is a decision of the team only when the team has reached consensus on it ("The team decides a matter by consensus").
2. A majority never decides, and no vote or tie-breaker settles a matter ("A majority does not decide for the team").
3. A matter without consensus stays undecided; an unresolved issue goes to the Management Team ("An unresolved matter leaves the team undecided, not outvoted").
4. Opening a vacancy is a decision of the team only by consensus; no vacancy is defined while consensus is not reached ("The team agrees by consensus to open a vacancy").
5. One candidate is the team's selection only by consensus; no candidate is selected while consensus is not reached ("The team selects a candidate by consensus").
6. The capability carries the decision being reached properly, not its content; nobody, and no AI, agrees for a member (entry, Roles and How it is done; no scenario).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The team has not reached consensus | `bss.declined.own-consensus-not-reached` | The matter is not a decision of the team; no option stands | Keep working on it, or take an unresolved issue to the Management Team (`bss:capability/escalation-to-management-team`). Open: facilitation of the team's own decision |
| A vote or tie-breaker is proposed to settle the matter | `bss.declined.own-vote-or-tie-breaker` | The matter is not decided | Return to seeking consensus |
| The matter is within one member's agreed delegated authority | `bss.declined.own-matter-within-delegated-authority` | The team makes no collective decision on it | The member acts within the delegated authority |
| The matter is reserved to the Management Team | `bss.not-permitted.own-matter-reserved-to-management` | The team makes no decision on it | Take it to the Management Team |
| A decision on opening a vacancy is asked for and no staffing need has been put to the team | `bss.not-ready.staffing-need-not-put-to-team` | No decision on a vacancy is recorded | State the need (`bss:capability/staffing-needs-identification`), then bring it to the team |
| A selection is asked for and the team has no candidates for its vacancy | `bss.not-ready.own-no-candidates-for-vacancy` | Nobody is selected | See the Member selection contract |
| A member has a personal stake in the matter | `bss.undecided.own-personal-stake-in-decision` | Open: no source says how this changes the decision | Stops and raises the open question (the rule comes from Governance and is not in a catalog) |
| A failed consensus may have become a persistent deadlock | `bss.undecided.own-persistent-deadlock-criteria` | The matter stays undecided | Stops and raises the open question (operating model, "To define") |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting` (as extended to this team; entry, Rules): guarantees 1 to 3, precondition 1 and the first three error rows.
- `mgmt:catalog/policy/hiring-within-corporate-procedures` (point 1): the selection at stage 6 is the team's; guarantee 5.
- `bss:catalog/policy/screening-is-advisory`: a screening result is an input to the members' deliberation at stage 6 and never the decision; guarantee 5.

## Related capabilities

Edges to capabilities of `bss:journey/member-hiring`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Staffing needs identification (`bss:capability/staffing-needs-identification`) | triggers | Consensus decision-making | At stage 2 the matter decided is the need that capability put to the team (precondition 3). Not `requires`: that would have to hold in every journey that uses this capability |
| Consensus decision-making | triggers | Team decision log (`bss:capability/team-decision-log`) | Stage 2 lists both; the log records "the team's collective decisions and their status" (graph). Written by another run; its contract may state the edge from its side |
| Consensus decision-making | precedes | Vacancy definition (`bss:capability/vacancy-definition`) | Stage 2 before stage 3; guarantee 4. Written by another run; whether its precondition makes this `requires` is for its contract |
| Operating budget management (`bss:capability/operating-budget-management`) | requires | Consensus decision-making | In this journey the budget confirmation starts from the decision to open a vacancy (its precondition 1) |
| Member selection (`bss:capability/member-selection`) | requires | Consensus decision-making | Its outcome is this capability's stage 6 decision (guarantee 5) |

## Links

- Capability entry: [`../capabilities/consensus-decision-making.md`](../capabilities/consensus-decision-making.md)
- Specification: [`../specifications/consensus-decision-making.feature`](../specifications/consensus-decision-making.feature)
- Rules: [`consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md), [`hiring-within-corporate-procedures`](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md), [`screening-is-advisory`](../policies/screening-is-advisory.md)
- Decisions: Business Support domain map, Decisions from review, "How does Business Support run itself?"; Team Management row "Consensus decisions & escalation".
- Cross-domain contracts it relies on: none exists. The context-map row "Consensus decisions & escalation | Code of conduct and conflict-of-interest rule | Into Business Support" is owned on the Management Team's side (Governance), which has written no cross-domain contract for it. The Product Team counterpart is [`consensus-decision-making`](../../../product-team/knowledge-catalog/contracts/consensus-decision-making.md).

## Open questions

1. What counts as consensus, and who must take part for a decision to stand, are not defined. Guarantee 1 cannot be checked more closely until they are.
2. The escalation procedure and the criteria for persistent deadlock are still to define.
3. Whether a member with a personal stake takes part in the decision; the conflict-of-interest rule is not in a catalog.
4. Whether the team may delegate opening a vacancy or the selection to one member under agreed delegated authority.
5. No time limit is recorded for any decision.
6. Facilitation of the team's own decision by Consensus facilitation & escalation support has no context-map row, and whether a member of the team may facilitate it is not recorded.
7. Guarantee 6 and the rows for delegated authority and reserved matters have no scenario in the specification. What is reserved from the Business Support Team's own decisions is not set out in its domain map.
8. No context-map row carries an unresolved issue from Consensus decisions & escalation to the Management Team; that hand-over belongs to `bss:capability/escalation-to-management-team`.
