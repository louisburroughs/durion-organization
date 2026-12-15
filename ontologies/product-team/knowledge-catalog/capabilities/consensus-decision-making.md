---
id: pt:catalog/capability/consensus-decision-making
status: accepted
steward: pt:role/consensus-facilitator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/consensus-decision-making]
sources:
  - mgmt:rag/organizational-operating-model
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management other 18)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-123)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-124)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-099)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-066)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-024)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 7)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
---

# Consensus decision-making

Reaching the team's collective decisions by consensus, never by voting. The Product Team has no managers, so this is how anything the team decides together becomes a decision.

## Where it sits

Subdomain **Consensus decisions & escalation**, in the Product Team's **Management** domain (the team's own self-management, not the Management Team). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to three other Product Team subdomains: Responsibilities & TMLUs (source of commitments and gaps), Project management (source of progress and trade-offs) and Product roadmap & improvement (destination of team decisions on the roadmap).

## Roles

- **Accountable:** Consensus facilitator (`pt:role/consensus-facilitator`).
- **Contributing (graph-wide):** Work coordinator (progress and trade-offs brought for the team's decision), Roadmap steward (roadmap options presented for consensus), Team finance steward (budget, forecast and variance questions prepared for decision).
- **In the hiring journey:** Membership coordinator at stage 3; Membership coordinator and People-practice trainer (Business Support Team) at stage 6.

The facilitator is accountable for the decision being reached properly, not for its content. The decision belongs to the members.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **human-only**, provider **in-house**. Reason given there: "Consensus is the members' own agreement and accountability; AI may prepare material but cannot consent for anyone."

## Starts when

A matter that the team must decide collectively is raised. In the hiring journey this happens twice:

- Stage 3: a membership need has been stated (stage 1) and the planned hire checked against the team budget (stage 2), with a result of "fits", and the team must decide, knowing both, whether to open a vacancy. This is the only consensus before selection: the need is not agreed by a consensus decision of its own. On a result of "does not fit" the decision to open cannot be taken (decisions of 5 December 2026, Management domain map, Decisions from review; see Exceptions).
- Stage 6: the team has interviewed candidates and must choose one.

This follows the common version, [Consensus decision-making (common)](../../../management/knowledge-catalog/capabilities/common-consensus-decision-making.md), which this capability fills.

## Ends when

The team has reached consensus and the matter is a decision of the team, or consensus has not been reached and the matter leaves this capability undecided (see Exceptions).

Recording the decision is a separate candidate capability (`pt:capability/team-decision-record`), not part of this one.

## Exceptions

- **No consensus.** The matter stays undecided inside the team. A majority does not decide it and nobody breaks the tie. Business Support can coach the team through it and advise it; an unresolved issue goes to the Management Team. Asking for that help and escalating are separate candidate capabilities (`pt:capability/facilitation-and-mediation-requests`, `pt:capability/deadlock-escalation`).
- **No consensus on a hiring decision** (to open the vacancy, stage 3, or to select a candidate, stage 6). The order is set: Business Support's consensus facilitation first (subdomain Consensus facilitation & escalation support; `bss:capability/consensus-facilitation`), then escalation to the Management Team (Governance, which resolves escalated deadlocks; `mgmt:capability/escalated-deadlock-resolution`). The outcome is not the team's decision: it only returns the matter to the team. The Management Team gives input, and the team must then reach consensus itself before anything proceeds. No vacancy is opened and nobody is selected or handed over on the outcome of an escalation alone (decisions of 5 December 2026, Management domain map, Decisions from review: "When a team other than a Product Team cannot reach consensus on a hiring decision ..., where does it go?" and "When a hiring decision has gone through consensus facilitation and escalation, does the outcome count as the team's own decision?"). How facilitation and escalation work are set in open questions 3 and 10; what happens if the team still cannot reach consensus after the Management Team's input on a hiring decision is settled: no vacancy is opened, nobody is handed over, and the team may withdraw the need (K-04, 10 December 2026; open question 10).
- **Matter within one member's delegated authority.** Not a collective decision: individuals act independently within agreed delegated authority (operating model, "Consensus, not voting").
- **Matter reserved outside the team.** The team cannot decide it by consensus; see the reserved column of "What the team decides, and what is reserved" in the domain map.
- **Opening a vacancy for a planned hire that does not fit the budget.** The team's consensus to open a vacancy can only be taken on a result of "fits" from its own budget check; a result of "does not fit" stops the vacancy, and the members' agreement to open it anyway does not make it a decision of the team (decision of 5 December 2026, Management domain map, Decisions from review). The check is the team's own and nobody approves or confirms it. What follows is settled (open register, pt-123; open register 2, pt2-024, Board answer 5): a revised draft budget never opens the vacancy in the journey that gave "does not fit"; a later check gives "fits" only in a new hiring journey restarted from the need, against the agreed budget in force at the time of that check ([Operating budget planning (common)](../../../management/knowledge-catalog/capabilities/common-operating-budget-planning.md), questions 9 to 11).
- **A member has a personal stake.** The graph holds a separate candidate capability for conflict of interest handling; the rule it applies comes from the Management Team (context map: "Code of conduct and conflict-of-interest rule", into the Product Team). A member with a personal stake declares it and stands aside; a decision every decider shares in, such as a bonus allocation, goes ahead with every stake declared (steward survey, Management other 18, 7 December 2026).

## Rules it depends on

- [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md)
- In the hiring journey, stage 6: [`../policies/team-selects-its-own-members.md`](../policies/team-selects-its-own-members.md)

## Used by

- `pt:journey/member-hiring`, "Hiring a team member":
  - stage 3, Consensus to open, and opening of the vacancy within corporate hiring procedures
  - stage 6, Interviewing and selection of the candidate by the team
- `pt:journey/consensus-decision`, "Making a team decision by consensus" (stages 1 and 3), which is this capability's own journey.
- Many other journeys in all seven Product Team domains (the graph holds about sixty `uses` edges to this capability); see [`../../domain-models/journey-map.md`](../../domain-models/journey-map.md). They are not taken through phase 5 yet.

## Specification

[`../specifications/consensus-decision-making.feature`](../specifications/consensus-decision-making.feature)

## Contract

[`../contracts/consensus-decision-making.md`](../contracts/consensus-decision-making.md) (draft)

## Open questions

1. **What counts as consensus?** No source defines it: every member's stated agreement, or no member's reasoned objection (consent)? The specification avoids depending on the answer.
2. **Who must take part** for a decision to stand, and how is a member's absence (including a long absence) treated?
3. **Escalation procedure.** Settled (Management decisions steward survey, Strategy & Governance 7; second-register confirmation 16): for every matter, direct discussion and consensus facilitation come before escalation, and any member may escalate once facilitation has failed. No operation waits on separate criteria for a "persistent deadlock"; whether the domain map's open question 2 needs any as policy content is parked (open register 2, pt2-067, P).
4. **Time limits.** None is recorded for reaching a decision or for a hiring decision in particular.
5. **Does a candidate for membership take part in the decision?** Settled for a member with a personal stake, who stands aside (steward survey, Management other 18). Settled by the open register (pt-099): a candidate stands aside from the decision on their own selection; the member whose removal is decided declares the stake, stands aside and is heard first; for a member's own TMLU, P-27 (third open register, Governance's conflict-of-interest rule) applies: it is a stake the member declares; the member does not count when the team consents on its side but still agrees or declines as a party (this replaces the earlier Proposal that it is not a stake).
6. **Is every hiring-related decision collective?** Settled; no longer open, in part: the need is not a consensus decision of its own; the consensus decisions in hiring are the one to open the vacancy (stage 3) and the selection (stage 6) (decision of 5 December 2026, Management domain map, Decisions from review). Settled (open register, pt-124): the need's approval sits with the membership role (a role, not one person; who holds it is a role question), the role description is agreed inside the consensus to open the vacancy, and selection is always collective and never delegated; only preparing (screening, interviewing, drafting) may be delegated, the consensus then covering the result.
7. **Role question, parked:** who holds the Consensus facilitator role, and whether it rotates, is a role question for the Management domain map's open questions.
8. Settled; no longer open: the team may not agree to open a vacancy when the result of its budget check is "does not fit"; the consensus to open can only be taken on a result of "fits" (decision of 5 December 2026; Exceptions). After "does not fit" (open register, pt-123): Budget tracking records a deferral or refusal, a revised draft budget goes to the team's consensus, extra funding is a separate request to Product portfolio management, and the vacancy is not opened while the hire does not fit (Product Team decisions-steward-survey Finance 9 and Management 2; Management decisions of 5 December 2026). Settled (open register 2, pt2-024): the revised draft budget never opens the vacancy in that journey; "fits" comes only in a new hiring journey restarted from the need, which needs its own consensus to open the vacancy. That this consensus cites the dated "fits" result is a **Proposal** (pt2-024, Q10).
9. Settled; no longer open: where a failed consensus on a hiring decision goes, and what the outcome yields. Business Support's consensus facilitation first, then escalation to the Management Team; the outcome only returns the matter to the team, as input, and the team must then reach consensus itself (decisions of 5 December 2026; Exceptions).
10. **Settled (The Board, E-0 to E-3, 10 December 2026, third open register `REVISIT.md`; superseding tech-066 here):** a team that cannot reach consensus gets Business Support's facilitation (a Coaching & Advice member outside the debate, K-01), then the Management Team decides a decision that belongs to the team, which binds the team only on a decision that belongs to the team, after the team and facilitation have both failed, and on a hiring decision is input that returns the matter to the team, which must still reach consensus itself (K-03). A team never sends a matter to the board of directors; the board of directors weighs in only when the Management Team cannot reach consensus. Settled (K-04, 10 December 2026): no vacancy is opened and nobody is handed over until the team agrees; the team may withdraw the need.
