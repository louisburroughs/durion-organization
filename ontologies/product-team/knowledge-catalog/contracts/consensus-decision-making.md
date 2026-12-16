---
id: pt:catalog/contract/consensus-decision-making
status: accepted
steward: pt:role/consensus-facilitator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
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
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management other 18)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 2)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 1)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-123)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-124)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-066)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-024)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-099)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 7)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (points 3 and 16)
---

# Consensus decision-making: capability contract

Promises whoever brings a collective matter to the team that it ends in one of two ways only: a decision the team reached by consensus, or no decision. Never a vote, never a tie-breaker. It sits in **Consensus decisions & escalation** (Product Team, Management domain). `pt:journey/member-hiring` uses it twice: the consensus to open a vacancy (stage 3) and the choice of candidate (stage 6). It fills the slot Consensus decision-making (common) (`mgmt:catalog/contract/common-consensus-decision-making`) and follows it. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The matter to decide | A question the team must decide collectively | Any of the team's domains (journey `pt:journey/consensus-decision`, "Comes from") | depends on the matter | always |
| The membership need | What the team lacks and what a new member is needed for. Stated, not agreed by a consensus decision of its own (decision of 5 December 2026, Management domain map, Decisions from review) | Membership & hiring (`pt:capability/membership-need-identification`) | no | at stage 3 of the hiring journey |
| The result of the budget check | Whether the planned hire fits the team's operating budget (fits, or does not fit). The team's own check, which it weighs in this decision; not an approval, and nobody confirms it (decision of 5 December 2026). Its result binds: the decision to open a vacancy can only be taken on "fits" (precondition 5) | Team budget & P&L (`pt:capability/operating-budget-planning`) | no | at stage 3 of the hiring journey |
| The candidates the team has interviewed | Who the candidates are and what the team learned of them | Membership & hiring | yes; held in the team's own records, in Membership & hiring | at stage 6 of the hiring journey |
| Each member's position on the matter | Agreement or not | The team's members | yes; held by the team | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A decision of the team | What the team decided | The subdomain that raised the matter; recording is a separate candidate capability (`pt:capability/team-decision-record`) | depends on the matter |
| The decision to open a vacancy | That the team has agreed to open a vacancy for the membership need | Membership & hiring (`pt:capability/vacancy-definition`) | no |
| The team's selection | The selected person's identity | Membership & hiring | yes; held in Membership & hiring |
| No decision | That the matter is undecided | The subdomain that raised the matter | no |

## Preconditions

1. The matter is one the team must decide collectively (specification, Background). A matter within one member's agreed delegated authority is not handled here (`pt:catalog/invariant/consensus-not-voting`, point 4).
2. The matter is not reserved outside the team (domain map, "What the team decides, and what is reserved", reserved column).
3. Stage 3: a membership need has been stated and the team knows the result of the check of the planned hire against its budget (scenario "The team agrees by consensus to open a vacancy"; made true by `pt:capability/membership-need-identification` and `pt:capability/operating-budget-planning`). The need is not agreed by a consensus decision of its own; this is the only consensus before selection (decision of 5 December 2026, Management domain map, Decisions from review). The check is the team's own: no role and no other team confirms or approves the budget for the hire, and the team weighs the result in this decision (same decision). What the result must be is precondition 5. This replaces the earlier precondition (Responsibility allocation has surfaced a gap, for a consensus on the need at stage 1), removed by the decision of 5 December 2026.
4. Stage 6: the team has interviewed the candidates for a vacancy (scenario "The team selects a candidate by consensus").
5. Stage 3: the result of the team's own check of the planned hire against its existing operating budget is "fits" (scenarios "The team agrees by consensus to open a vacancy" and "The team cannot agree to open a vacancy for a hire that does not fit its budget"). The consensus to open the vacancy can only be taken on that result; a result of "does not fit" stops the vacancy (decision of 5 December 2026, Management domain map, Decisions from review, "When a team's own check says a planned hire does not fit its operating budget, what can the team do?"). It is a condition on the result of the team's own check, not a confirmation or an approval by anyone. It applies to the decision to open a vacancy only, not to other matters the team decides.

## Guarantees

1. A matter is a decision of the team only when the team has reached consensus on it (scenario "The team decides a matter by consensus").
2. A majority never decides, and no vote or tie-breaker settles a matter (scenario "A majority does not decide for the team").
3. A matter without consensus stays undecided; the team can ask Business Support to coach and advise it, and a matter that stays unresolved goes to the Management Team (scenario "An unresolved matter leaves the team undecided, not outvoted").
4. Opening a vacancy is a decision of the team only by consensus; no vacancy is defined or opened while consensus is not reached (scenario "The team agrees by consensus to open a vacancy"). This replaces the earlier guarantee (once the team agrees it needs a new member, the journey goes on to the budget check), removed by the decision of 5 December 2026: the need is not agreed by consensus and the budget check comes before this decision.
5. One candidate is the team's selection only by consensus; no candidate is selected while consensus is not reached (scenario "The team selects a candidate by consensus").
6. The capability carries the decision being reached properly, not its content; nobody consents for a member (capability entry, Roles and How it is done; no scenario).
7. Opening a vacancy for a planned hire whose budget check gave "does not fit" is never a decision of the team: the members' agreement to open it anyway does not make it one, and no vacancy is defined or opened on it (scenario "The team cannot agree to open a vacancy for a hire that does not fit its budget"; decision of 5 December 2026). It promises nothing about what the team does next.
8. A hiring decision (to open the vacancy, stage 3, or to select a candidate, stage 6) that the team cannot reach by consensus goes first to Business Support's consensus facilitation (subdomain Consensus facilitation & escalation support), then by escalation to the Management Team (Governance, which resolves escalated deadlocks) (scenario "A hiring decision without consensus goes to consensus facilitation first, then to the Management Team"; decision of 5 December 2026, Management domain map, Decisions from review). The Management Team's decision on that route is not the team's decision: on a hiring decision it only returns the matter to the team. The Management Team gives input, and the team must then reach consensus itself before anything proceeds (kept by E-2, third open register; on any other matter the Management Team's decision binds the team) (scenario "The outcome of an escalation returns a hiring decision to the team"; decision of 5 December 2026, same table). Throughout, guarantees 4 and 5 hold: no vacancy is opened and no candidate is selected on the outcome of an escalation alone, only on the team's own consensus. The same order holds for every matter, not only hiring decisions: direct discussion and consensus facilitation come before escalation (coaching only where it applies), and, once facilitation has failed, the Consensus facilitator sends the matter to the Management Team at any member's request (R-40, E-3) (Management decisions steward survey, Strategy & Governance 7; open questions 2 and 9). It promises nothing about how facilitation itself works.
9. A member with a personal stake in the matter declares it and stands aside, and the decision is reached by consensus of the other members; a decision every decider shares in, such as a bonus allocation, goes ahead with every stake declared: only a stake particular to one member counts under the conflict-of-interest rule (steward survey, Management other 18 and Finance 2; applied in `pt:capability/conflict-of-interest-handling`, guarantees 6 and 7). A candidate stands aside from the decision on their own selection; the member whose removal is decided declares the stake, stands aside and is heard first; no member is barred from deciding a TMLU they are party to (open register, pt-099). A member's own TMLU is a stake: the member declares it, may give facts and views, does not count when the team consents on its side, but still agrees or declines as a party (P-27, third open register, Governance's conflict-of-interest rule, draft; it replaces the Proposal that it is not a stake).
10. For the product's ontology, these matters are decided here by the team's consensus: the team's decision rights over its ontology, agreed once in Ontology bundle setup; the first model; the context map; and each exposure of a capability to the product's AI agent. Ordinary catalog entries are not brought here: they are approved in Catalog stewardship & change control under the agreed rights (steward survey, Product Ontology 1). No scenario.

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The team has not reached consensus | `pt.declined.consensus-not-reached` | The matter is not a decision of the team; no option stands | Keep working on it, ask Business Support for coaching and advice, or escalate an unresolved issue to the Management Team (separate candidate capabilities). For every matter the order is set (guarantee 8; decision of 5 December 2026 for hiring decisions; Strategy & Governance 7 for every matter): Business Support's consensus facilitation first (`bss:capability/consensus-facilitation`, asked for through `pt:capability/facilitation-and-mediation-requests`), then, once facilitation has failed, escalation to the Management Team by the Consensus facilitator at any member's request (R-40, E-3) (`mgmt:capability/escalated-deadlock-resolution`, through `pt:capability/deadlock-escalation`). The Management Team's decision binds the team only on a decision that belongs to the team, after the team and facilitation have both failed, and on a hiring decision is input and the team must then reach consensus itself before a vacancy is opened or a candidate is selected (E-2, third open register). The team never sends a matter to the board of directors (E-0; open question 9) |
| A vote or tie-breaker is proposed to settle the matter | `pt.declined.vote-or-tie-breaker` | The matter is not decided | Return to seeking consensus |
| The matter is reserved outside the team | `pt.not-permitted.matter-reserved-outside-team` | The team makes no decision on it | Take it to where the domain map reserves it |
| A decision on opening a vacancy is asked for and no membership need has been put to the team | `pt.not-ready.membership-need-not-put-to-team` | No decision on a vacancy is made | State the need (`pt:capability/membership-need-identification`), then bring it to the team |
| *Proposed.* A decision on opening a vacancy is asked for and the result of the budget check is not known to the team | Open: no code is defined | No decision on a vacancy is made | Check the planned hire against the team budget (`pt:capability/operating-budget-planning`), then bring the matter to the team |
| A decision on opening a vacancy is asked for and the result of the budget check is "does not fit" | `pt.declined.hire-does-not-fit-budget` | Opening the vacancy is not a decision of the team, whatever the members' positions; no vacancy is defined or opened (guarantee 7) | Do not open the vacancy. A revised draft budget never opens it in this hiring journey; a later check gives "fits" only in a new hiring journey restarted from the need, against the agreed budget in force at the time of that check (open question 8; open register 2, pt2-024) |
| A member who has declared a personal stake particular to them (the member whose removal is decided, or a candidate on their own selection) is to take part in deciding the matter | `pt.not-permitted.member-with-stake-stands-aside` (exists) | The member stands aside; the decision is reached by consensus of the other members; a stake every decider shares raises nothing (guarantee 9) | Decide without that member; the member whose removal is decided is heard first (open register, pt-099) |

The earlier rows for `pt.undecided.personal-stake-in-decision` (settled by Management other 18 and open register pt-099) and `pt.undecided.persistent-deadlock-criteria` (escalation now turns on failed facilitation, Strategy & Governance 7) were removed on 10 December 2026 (second-register confirmation 16).

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: guarantees 1 to 3 and the first two error rows.
- `pt:catalog/policy/team-selects-its-own-members` (point 3): the selection at stage 6 is a collective decision; guarantee 5.
- `mgmt:catalog/policy/hiring-within-corporate-procedures`, the numbered point that a team's budget-check result binds the vacancy (second-register confirmation 3: an application policy, not an invariant; the point is added on the Management side): precondition 5 and guarantee 7.
- Precondition 3 and guarantees 4 and 8 rest on the decisions of 5 December 2026 (Management domain map, Decisions from review) and, for guarantee 8 on matters other than hiring, on Strategy & Governance 7; no policy or invariant in a catalog states them yet.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/operating-budget-planning` | precedes | `pt:capability/consensus-decision-making` | Stage 2 before stage 3: the team decides on opening the vacancy knowing the need and the result of the budget check, and only on a result of "fits" (preconditions 3 and 5; decisions of 5 December 2026). Not `requires`: that would have to hold in every journey, and preconditions 3 and 5 hold for the decision to open a vacancy only |
| `pt:capability/consensus-decision-making` | precedes | `pt:capability/vacancy-definition` | Guarantee 4: no vacancy is defined before the consensus to open |
| `pt:capability/member-selection-and-hiring` | requires | `pt:capability/consensus-decision-making` | The vacancy it selects for was opened by this capability's stage 3 decision, and its outcome is this capability's stage 6 decision (guarantee 5) |
| `pt:capability/consensus-decision-making` | precedes | `pt:capability/facilitation-and-mediation-requests` | Guarantee 8: a decision the team cannot reach by consensus goes first to Business Support's consensus facilitation, and every request for that help goes through Facilitation and mediation requests (Product Team steward survey, Management 11). Replaces the earlier `precedes` straight to `bss:capability/consensus-facilitation`. Only when consensus fails, so `precedes` and not `requires` or `triggers` |

No longer hold (decision of 5 December 2026: the need is not agreed by a consensus decision of its own, and the budget check comes before the consensus): `pt:capability/operating-budget-planning` `requires` this capability (the budget check started from the need agreed by consensus), and `pt:capability/responsibility-allocation` `triggers` this capability (a surfaced gap was brought to the team for a decision on the need at stage 1). Both have been removed from the graph; the earlier row "this capability `requires` `pt:capability/responsibility-allocation`" (never in the graph) goes with them.

## Links

- Capability entry: [`../capabilities/consensus-decision-making.md`](../capabilities/consensus-decision-making.md)
- Specification: [`../specifications/consensus-decision-making.feature`](../specifications/consensus-decision-making.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md), [`../policies/team-selects-its-own-members.md`](../policies/team-selects-its-own-members.md)
- Decisions: Product Team domain map, Purpose and Management domain row "Consensus decisions & escalation". Management domain map, Decisions from review, 5 December 2026 (the need is not agreed by consensus before the budget check; there is no budget confirmation; the vacancy cannot be opened until the hire fits the existing budget; where a failed consensus on a hiring decision goes; the outcome of consensus facilitation and escalation only returns the matter to the team).
- Common version: [`common-consensus-decision-making`](../../../management/knowledge-catalog/contracts/common-consensus-decision-making.md) (the slot this capability fills).
- Cross-domain contracts it relies on: none written for this journey. Coaching and escalation cross to Business Support and the Management Team (context map: "conflict coaching"; "limits, contract signature, escalations") through separate capabilities (`bss:capability/consensus-facilitation`, `mgmt:capability/escalated-deadlock-resolution`; guarantee 8).

## Open questions

1. What counts as consensus, and who must take part for a decision to stand, are not defined. Guarantee 1 cannot be checked more closely until they are.
2. Settled for the escalation procedure (Management decisions steward survey, Strategy & Governance 7; second-register confirmation 16): direct discussion and consensus facilitation come before escalation, and any member may escalate once facilitation has failed (guarantee 8). No operation here waits on criteria for a "persistent deadlock": there is no test of being stuck, and Business Support checks only that facilitation took place (P-17, third open register).
3. Settled (steward survey, Management other 18; open register, pt-099): a member with a personal stake declares it and stands aside; a stake every decider shares goes ahead with every stake declared; a candidate stands aside from the decision on their own selection; the member whose removal is decided stands aside and is heard first; no member is barred from a TMLU they are party to. That a member's own TMLU is not a stake (Proposal, pt-099 (c)) collides with P-27 (third open register, Governance's conflict-of-interest rule, mgmt3-071): a member's own TMLU is a stake; the member declares it, may give facts and views, does not count when the team consents on its side, but still agrees or declines as a party. P-27 is applied in `conflict-of-interest-handling`; The Board confirmed on 10 December 2026 (K-24) that P-40 governs the meeting (a member with a personal stake gives facts when asked, then leaves) and P-27 the record, in every team.
4. Settled (open register, pt-124): the need's approval sits with the membership role (a role, not one person; who holds it is a role question), the role description is agreed inside the consensus to open the vacancy, and selection is always collective and never delegated; only preparing (screening, interviewing, drafting) may be delegated, the consensus then covering the result. The need is not a consensus decision of its own (decision of 5 December 2026).
5. No time limit is recorded for any decision, hiring included.
6. Guarantee 6 and the "reserved outside the team" row have no scenario in the specification.
7. No error code is defined for a decision on opening a vacancy asked for before the result of the budget check is known (the common contract has none either).
8. Settled (open register, pt-123): after "does not fit", Budget tracking records a deferral or refusal, a revised draft budget goes to the team's consensus, extra funding is a separate request to Product portfolio management, and the vacancy is not opened while the hire does not fit (Product Team decisions-steward-survey Finance 9 and Management 2; Management decisions of 5 December 2026). The decision of 5 December 2026 that the vacancy cannot be opened until the hire fits the existing budget stands. Settled (open register 2, pt2-024, Board answer 5): the revised draft budget never opens the vacancy in the journey that gave "does not fit"; a later check gives "fits" only in a new hiring journey restarted from the need, against the agreed budget in force at the time of that check, and that journey needs its own consensus to open the vacancy. **Proposal** (pt2-024, Q10, not decided): the consensus to open the vacancy cites the dated "fits" result recorded in `pt:capability/operating-budget-planning`; how long a "fits" result stands is `pt-finance`'s to say.
9. Settled (The Board, E-0 to E-3, 10 December 2026, third open register `REVISIT.md`; superseding tech-066, Q-086, Q-087, C-02 and C-32 as far as they concerned the board): a team that cannot reach consensus gets Business Support's facilitation (a Coaching & Advice member outside the debate, K-01), then the Management Team decides a decision that belongs to the team. The decision binds the team only on a decision that belongs to the team, after the team and facilitation have both failed, and on a hiring decision is input that returns the matter to the team, which must still reach consensus itself (K-03). It is recorded by Deadlock escalation as the Management Team's decision, never as "What the team decided" here (`deadlock-escalation` guarantee 10). A team never sends a matter to the board of directors. Settled (K-04, 10 December 2026): no vacancy is opened and nobody is handed over until the team agrees; the team may withdraw the need.
