---
id: pt:catalog/capability/conflict-of-interest-handling
status: accepted
steward: pt:role/consensus-facilitator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/conflict-of-interest-handling]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md (Management, "Consensus decisions & escalation")
  - ontologies/product-team/domain-models/context-map.md (Management Team table, "Code of conduct and conflict-of-interest rule")
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md (Decisions from review, "Who sets the code of conduct and the conflict-of-interest rule for consensus decisions?")
  - ontologies/management/domain-models/context-map.md
  - mgmt:catalog/policy/code-of-conduct-and-conflict-of-interest-rule-set-in-governance
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/consensus-decision-making
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management other 18)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-099)
---

# Conflict of interest handling

Recognizing when a member has a personal stake in a team decision, such as a removal, a bonus allocation or a TMLU review, and applying the conflict-of-interest rule set in Governance so the decision can still be made and stand.

The team does not set the rule: Governance, in the Management Team, sets it and every team applies it. What the rule requires of a personal stake and of a stake every decider shares was decided on 7 December 2026 (steward survey, Management other 18); the rest of its content is not in a catalog or in the RAG.

## Where it sits

Subdomain **Consensus decisions & escalation**, in the Product Team's **Management** domain (the team's own self-management, not the Management Team). A subdomain says where the responsibility sits; it does not act.

The graph relates the capability to:

- Governance (Management Team): "the conflict-of-interest rule the team applies". Both context maps carry it: Product Team context map, "Consensus decisions & escalation | Code of conduct and conflict-of-interest rule | Into the Product Team"; Management context map, "Product Teams | Governance | Code of conduct and conflict-of-interest rule | Out to the team".
- Membership & hiring ("source of removal decisions where a decider may be a party"), Responsibilities & TMLUs ("source of TMLU reviews where a decider may be a party"), both in the same domain.
- Profit participation allocation, Finance domain ("source of bonus allocations in which the deciders share"). No context-map row runs from it to Consensus decisions & escalation (open question 5).
- Consensus facilitation & escalation support, Business Support Team ("possible facilitation of a decision in which members have a stake"); the context-map row is "conflict coaching".

## Roles

- **Accountable:** Consensus facilitator (`pt:role/consensus-facilitator`).
- **Contributing:** Profit participation steward (`pt:role/profit-participation-steward`; "Identification of stakes in bonus allocation decisions"); Membership coordinator (`pt:role/membership-coordinator`; "Identification of stakes in removal decisions"); TMLU steward (`pt:role/tmlu-steward`; "Identification of stakes in TMLU reviews").
- **Acting for themselves:** the team's members, who "must declare interests" (graph mode reason). The graph has no role for "a member of the team" (open question 8).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**, with secondary mode **deterministic**; provider **in-house**. Reason given there: "The rule can be checked mechanically against known stakes, but members must declare interests and judge whether a decision stands."

What "known stakes" are and where they are held is not recorded (open question 4).

## Starts when

A matter is before the team for a consensus decision and a member may have a personal stake in it (`pt:journey/consensus-decision`, stage 2, "Check for conflicts of interest"). In `pt:journey/tmlu-agreement` this is stage 3, Agreement of the TMLU by consensus; in `pt:journey/tmlu-review` stage 4; in `pt:journey/member-removal` stage 3.

## Ends when

The stakes members have in the matter are known to the team and the conflict-of-interest rule has been applied, so that the decision can be made and stand; or no member has a stake in it. The decision itself is not part of this capability: it is reached in [Consensus decision-making](consensus-decision-making.md).

## Exceptions

Settled by a source:

- **The team sets no rule of its own.** Governance sets the rule and every team applies it ([Management policy](../../../management/knowledge-catalog/policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md)).
- **A member declares the member's own interest.** AI may check a matter against known stakes; it declares nothing for a member and does not judge whether a decision stands (graph mode reason, a candidate).
- **Handling a stake does not turn the decision into a vote.** The decision is still reached by consensus ([consensus, never voting](../invariants/consensus-not-voting.md)).

- **A member with a personal stake declares it and stands aside.** The team decides by consensus without that member (steward survey, Management other 18, 7 December 2026).
- **A decision every decider shares in goes ahead with every stake declared,** such as a bonus allocation; nobody stands aside for a shared stake (same decision).

Settled by the open register (pt-099, 9 December 2026):

- **A candidate stands aside** from the decision on their own selection.
- **The member whose removal is decided** declares the stake, stands aside and is heard first.
- **A member's own TMLU is a stake:** the member declares it, may give facts and views, does not count when the team consents on its side, but still agrees or declines as a party to it; no member is barred from a TMLU they are party to (P-27, The Board, third open register, 10 December 2026, Governance's conflict-of-interest rule, draft). It replaces the *Proposal* (c) of pt-099 that a member's own TMLU is not a stake. P-40 governs the meeting (a member with a personal stake gives facts when asked, then leaves) and P-27 governs what is recorded; both apply in every team (The Board, K-24, 10 December 2026).
- Governance's conflict-of-interest rule is recorded (Product Team "Management other 18" and "Finance 2"; Management "Team Management 10"). The earlier statement that it is "not recorded anywhere" is out of date.
- The wording of `pt.undecided.personal-stake-in-decision`: "A member declares a stake particular to them and stands aside; a stake every decider shares is declared and does not stop the decision." Since the question is settled, the code is no longer raised by any contract or tool design and is to be retired; a member who has declared a stake and would take part raises `pt.not-permitted.member-with-stake-stands-aside` (second-register confirmation 16, 10 December 2026).

Not settled; each is an open question:

- What counts as a personal stake beyond the decisions above.
- A stake the member does not declare, or one that comes to light after the decision.
- A decision in which so many members have a stake that few or none remain.

## Rules it depends on

- [The code of conduct and the conflict-of-interest rule are set in Governance and applied by every team](../../../management/knowledge-catalog/policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md) (Management Team, draft). Points 4 to 8 record its content (P-27, P-40); its text is not yet published.
- [Consensus, never voting](../invariants/consensus-not-voting.md) (Product Team, draft).
- No Product Team rule was written for this capability: the rule is Governance's.

## Used by

- `pt:journey/tmlu-agreement`, "Agreeing a member's TMLU", stage 3, Agreement of the TMLU by consensus.
- Not taken through phase 5 yet: `pt:journey/consensus-decision` (stage 2), `pt:journey/tmlu-review` (4), `pt:journey/member-removal` (3).

## Specification

[`../specifications/conflict-of-interest-handling.feature`](../specifications/conflict-of-interest-handling.feature)

## Contract

[`../contracts/conflict-of-interest-handling.md`](../contracts/conflict-of-interest-handling.md) (draft)

## Personal data

That a named member has a personal stake in a matter, what kind of stake it is, and how the rule was applied to the member are personal data. *Proposed:* they are held in the team's own records, in Consensus decisions & escalation; no source says where. None is stored in this repository.

## Open questions

1. **The content of the conflict-of-interest rule.** Settled in part: a personal stake is declared and the member stands aside (steward survey, Management other 18). Still not recorded: what counts as a stake and who says a member stands aside. Governance's policy entry is `mgmt-strategy-governance`'s to update.
2. **Decisions in which every member has a stake.** Settled: they go ahead with every stake declared (steward survey, Management other 18).
3. **Settled (pt-099):** the member whose removal is decided declares the stake, stands aside and is heard first; a candidate stands aside from the decision on their own selection; for a member's own TMLU, P-27 (third open register) now applies: it is a stake, declared, and the member does not count when the team consents on its side but still agrees or declines as a party.
4. **Known stakes.** The mode reason speaks of checking "against known stakes"; no source says whether stakes are declared once and kept, or per matter, where they are held, or for how long. Retention follows Business Support's rules, which no context-map row carries to this subdomain.
5. **No context-map row** from Profit participation allocation to Consensus decisions & escalation for bonus allocations to be decided.
6. **An undeclared stake**, a stake found after the decision, and too few members remaining: what follows is not recorded. A failed consensus follows the route for every matter (E-0 to E-3, K-01, K-03).
7. **Whether the code of conduct is applied here too.** The context-map row carries both the code and the rule; the graph description names the rule only. The Technical Team's counterpart applies both.
8. **Role question, parked:** who holds the Consensus facilitator role, who handles the matter when the facilitator has the stake, and whether "member" needs a role of its own.
9. **Law.** Whether any law bears on members' interests in a team's decisions is not stated here: the RAG holds no source. US federal law first, then Delaware for the entity and the states involved, which are not listed; Canada differs by province.
