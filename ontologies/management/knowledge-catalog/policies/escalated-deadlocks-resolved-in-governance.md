---
id: mgmt:catalog/policy/escalated-deadlocks-resolved-in-governance
status: draft
steward: TBD
version: 0.1.0
supersedes:
graph_nodes: [mgmt:capability/escalated-deadlock-resolution, mgmt:subdomain/governance]
rule_kind: application-policy
sources:
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/business-support/domain-models/domain-map.md
  - mgmt:rag/organizational-operating-model
  - ontologies/management/domain-models/reviews/open-register-3/REVISIT.md
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md
---

# Escalated deadlocks are resolved in Governance

Draft. Not agreed until the steward approves it. Points 2 and 3 touch Business Support and every team's Consensus decisions & escalation: needs agreement from `bss-coaching-advice`, `pt-management`, `bss-team-management` and `tech-team-management`.

1. **Where it sits.** Resolving a decision a team has escalated because it could not reach consensus sits in Governance, as part of the Management Team's reserved authority.[^1]
2. **Process history first, never coaching content.** When an issue escalates, the Management Team talks with Business Support first to learn which earlier steps have been taken. Only that process history is shared, never the content of coaching.[^2]
3. **A hiring decision is taken up only after consensus facilitation.** A team's hiring decision (to open the vacancy, or to select a candidate) is escalated only when consensus is still not reached after Business Support's consensus facilitation.[^3]
4. **For a hiring decision, the outcome is input.** The outcome of an escalated hiring decision only returns the matter to the team, which must then reach consensus itself. No vacancy is opened and nobody is handed over for employment on the outcome alone, until the team agrees; the team may withdraw the need (K-04).[^4]
5. **The path, and the outcome binds.** A team other than the Management Team that cannot reach consensus goes to Business Support for facilitation (a Coaching & Advice member outside the debate helps the team reach consensus; K-01), then to the Management Team for a decision. That decision binds the team only on a decision that belongs to the team, after the team and the facilitation have both failed to reach consensus; on a hiring decision it is input and the matter goes back to the team (point 4; The Board, K-03, 10 December 2026, replacing Strategy & Governance 6 for team decisions). A matter that does not belong to a team (a reserved matter) is not decided this way. In each team the Consensus facilitator sends the matter and records the Management Team's decision.[^6]
6. **The Board only when the Management Team cannot agree.** A team never sends a dispute to The Board itself. The Board weighs in only when the Management Team cannot reach consensus on the matter, and that referral is recorded by the Management Team's Consensus facilitator (K-07). The Management Team's own disagreements keep their path: Business Support coaching, then the CEO or the CTO, then The Board.[^6]
7. **No test of being stuck.** Any member may escalate once facilitation was tried and brought no consensus, on the team's own statement; Business Support checks only that facilitation took place.[^7]

## Classification

`application-policy`: a responsibility the domain map places in Governance and decisions recorded in "Decisions from review" and by The Board on 10 December 2026. The criteria for persistent deadlock are settled by point 7 (failed facilitation is the whole test); how long a stall may last before the team is told would be a `configurable-policy` and is not stated.[^5]

## Open questions

- *Settled* (points 5 to 7): the escalation procedure and the criteria for persistent deadlock; whether the outcome binds when the matter is not a hiring decision; that the resolution is the Management Team's consensus (the CEO accountable for running it, The Board, R-20).
- *Settled* (K-04): on a hiring decision still without consensus after the Management Team's input, no vacancy is opened and nobody is handed over until the team agrees; the team may withdraw the need.
- *Settled* (K-07): the Management Team's Consensus facilitator records the referral to The Board. Still open: which Management capability holds the operation, and whether the CEO-or-CTO step comes before The Board for a team's matter.
- How long a matter may stall before the escalating team is told.

[^1]: `ontologies/management/domain-models/domain-map.md`, introduction ("It resolves issues escalated when teams cannot reach consensus") and Governance row ("resolving escalated deadlocks"); `mgmt:rag/organizational-operating-model` ("the Management Team holds reserved authority and resolves escalated decisions"; evidence, not policy).
[^2]: `ontologies/business-support/domain-models/domain-map.md`, Consensus facilitation & escalation support row and Decisions from review, "What is shared on escalation?"; `ontologies/management/domain-models/context-map.md`, Business Support Team to Governance ("On escalation, the steps already taken (never the content of coaching)").
[^3]: `ontologies/management/domain-models/domain-map.md`, Decisions from review, "When a team other than a Product Team cannot reach consensus on a hiring decision ..., where does it go?" (5 December 2026); `ontologies/management/domain-models/context-map.md`, Business Support Team and Technical Team rows to Governance.
[^4]: `ontologies/management/domain-models/domain-map.md`, Decisions from review, "When a hiring decision has gone through consensus facilitation and escalation, does the outcome count as the team's own decision?" (5 December 2026).
[^5]: `mgmt:rag/organizational-operating-model` ("To define: escalation procedure, criteria for persistent deadlock").
[^6]: `ontologies/management/domain-models/reviews/open-register-3/REVISIT.md`, section 3 (The Board, E-0 to E-3, 10 December 2026). They supersede open register 1 tech-066 and pt-116, open register 2 pt2-039, Strategy & Governance 6 and 7 and confirmation 6 as far as they set the path, and C-32 as far as it concerns the board's answer binding a team.
[^7]: `ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md`, section 4, P-17 (The Board, 10 December 2026).
