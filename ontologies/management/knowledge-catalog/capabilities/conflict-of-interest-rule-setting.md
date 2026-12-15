---
id: mgmt:catalog/capability/conflict-of-interest-rule-setting
status: accepted
steward: mgmt:role/governance-rules-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/conflict-of-interest-rule-setting]
sources:
  - ontologies/management/domain-models/domain-map.md (Governance; Decisions from review, code of conduct and conflict-of-interest rule)
  - ontologies/management/domain-models/context-map.md (Governance and the other teams)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - mgmt:catalog/policy/code-of-conduct-and-conflict-of-interest-rule-set-in-governance
  - mgmt:catalog/capability/decision-conflict-handling
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 3)
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 9)
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 10)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management other 18)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 2)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-099)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-012)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-27, P-40)
---

# Conflict-of-interest rule setting

Sets and maintains the conflict-of-interest rule that every team applies in its consensus decisions.

It keeps one rule in force and makes it known. It handles nobody's personal stake: each team applies the rule in its own decisions (for the Management Team, [Decision conflict handling](decision-conflict-handling.md)).

## Where it sits

Governance subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Decided: "**Governance** sets both. Every team applies them" (Management domain map, Decisions from review).

The graph relates the capability to Consensus decisions & escalation in all four teams ("application of the rule in ... decisions") and to Business Support's Consensus facilitation & escalation support ("facilitation of decisions in which the rule comes into play").

## Roles

- Accountable: Governance rules steward (`mgmt:role/governance-rules-steward`).
- Contributing: Management Team consensus facilitator (`mgmt:role/management-consensus-facilitator`; "Feedback from applying the rule in the Management Team's own decisions").

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: "The rule affects every consensus decision, so people set it; AI drafts wording and tests it against example cases."

## Starts when

The rule is to be set, or a change need arises: the rule is due for review, a law changes, an investigation or escalation exposes a gap, or a team asks for a change (`mgmt:journey/operating-rule-revision`, trigger and stage 2).

## Ends when

The rule, or the change, is decided and in force and has been made known to every team; or the draft is not agreed and the rule in force stands. Documenting and publishing it is [Operating procedure documentation](operating-procedure-documentation.md) (same journey, stage 5).

## Exceptions

Settled by a recorded decision or a map:

- A team applies the rule and does not set it; a change a team wants comes to Governance as a change need ([policy](../policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md), points 1 and 2; journey trigger).
- **What the rule requires** ([policy](../policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md), points 4 to 8): a member with a personal stake declares it and stands aside; only a stake particular to one member counts; a decision every decider shares in goes ahead with every stake declared; anyone may raise a stake, and the handling is judged and recorded only if the stake is disputed; a disputed stake goes to Governance's intake, or to complaint intake in Employment & separation when the person works in Governance (steward survey decisions: Product Team Management other 18 and Finance 2; Management Team Management 9 and 10).
- **Stakes in a removal, a TMLU and a selection** (open register pt-099, 9 December 2026): a candidate stands aside from the decision on their own selection; the member whose removal is decided declares the stake, stands aside and is heard first; for a member's own TMLU, see the next point.
- **A member's own TMLU is a stake** (The Board, P-27, 10 December 2026, replacing the Proposal of open register pt-099 that it was not): when the team decides on a member's own agreement with the team, the member declares the stake, may give facts and views, and does not count when the team consents on its side, but still agrees or declines as a party to the TMLU. The policy content is marked "needs evidence (`mgmt-strategy-governance`)": no note in the research library covers conflicts of interest, and the fifth evidence pass added none (reviewed 11 December 2026).
- **What standing aside covers** (The Board, P-40): a member standing aside from a decision they have a stake in may give facts when asked, then leaves the discussion and takes no part in consensus; the record notes in one line that and why they stood aside. For a member's own TMLU, P-27's wider "facts and views" applies, since the member remains a party. The wording of `pt.undecided.personal-stake-in-decision` is "A member declares a stake particular to them and stands aside; a stake every decider shares is declared and does not stop the decision". The rule is recorded (Product Team Management other 18 and Finance 2; Management Team Management 10); statements in the register and in the hiring notes that it is "not recorded anywhere" are out of date.
- **Applying it to a case is the deciding team's.** The deciding team applies the check before a deadlock decision or an investigation; this capability sets the rule and checks no case (Strategy & Governance 3).
- **Who decides the rule.** The Management Team agrees a change by consensus; the rule is not in the board's reserved set (Strategy & Governance 1 and 3).
- **One shape for every team** (open register 2, tech2-012; Board answer 9, 10 December 2026): until Governance's rule text is published, every team uses the one conflict-of-interest shape of Management Team Management 10 (anyone may raise an interest, the member declares it and stands aside, and it is judged and recorded only if disputed; a disputed stake goes to Governance's intake under Team Management 9 as amended). Technical Team Management 8 (each team keeps its own shape) is superseded by Management Team Management 10. No refusal code arises when an interest is identified and not yet declared: `tech.undecided.interest-identified-not-declared` is retired with no replacement (the Technical Team's to apply).

Not settled; each is an open question:

- The rule's text is not yet published, so the teams' catalogs still stop on it (`mgmt.undecided.personal-stake-in-decision` and the codes beside it) until Operating procedure documentation publishes it. With P-27 and P-40 the content that code waited on is decided; its retirement or narrowing (to the case where every member has a stake, as in profit-share allocation) is listed for the steward.
- The rule changes while a decision it bears on is under way.
- Whether interests are declared ahead of a matter.

## Rules it depends on

- [The code of conduct and the conflict-of-interest rule are set in Governance and applied by every team](../policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md) (Management Team, draft).
- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, draft): the decisions the rule is applied in.
- No external constraint is linked. Whether corporate or employment law bears on a personal stake in a decision (United States: Delaware for the entity, federal law and the states involved, which are not listed; Canada differs) is not in the RAG.

## Used by

- `mgmt:journey/operating-rule-revision`, stage 2, "Drafting of the revised rule".
- `mgmt:journey/board-membership-change`, stage 2; `mgmt:journey/mgmt-consensus-decision`, stage 2; `mgmt:journey/escalated-deadlock-resolution`, stage 5; `mgmt:journey/management-member-complaint-investigation`, stage 2.
- `bss:journey/consensus-decision`, stage 2; `bss:journey/consensus-facilitation`, stage 4; `pt:journey/member-removal`, stage 2; `tech:journey/team-consensus-decision`, stage 2; `tech:journey/conflict-of-interest-declaration`, stage 1.

## Specification

[`../specifications/conflict-of-interest-rule-setting.feature`](../specifications/conflict-of-interest-rule-setting.feature)

## Contract

[`../contracts/conflict-of-interest-rule-setting.md`](../contracts/conflict-of-interest-rule-setting.md) (draft)

## Open questions

1. *Mostly settled* (see Exceptions): the rule's content is decided, including what standing aside covers (P-40) and a member's own TMLU (P-27). Left open: whether interests are declared ahead of a matter.
2. *Settled* (Strategy & Governance 1 and 3): Management Team consensus; the board does not approve it.
3. **Its reach.** Strategy & Governance 3 extends the check to a deadlock decision and an investigation. Whether it covers a board nominee is not recorded.
4. *Settled* (Strategy & Governance 3): the deciding team applies the rule to a case. The journeys that stage a check on this capability (board-membership-change stage 2, escalated-deadlock-resolution stage 5, management-member-complaint-investigation stage 2) should use the applying capability instead; listed for the graph.
5. **The Management Team's own decisions.** No context-map row carries the rule from Governance to the Management Team's own Consensus decisions & escalation, and none carries the facilitator's feedback back.
6. **A change during a decision**: which text applies.
7. **Law** (United States first, then Canada): not in the RAG.
