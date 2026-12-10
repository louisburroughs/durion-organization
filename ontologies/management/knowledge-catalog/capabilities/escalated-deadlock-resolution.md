---
id: mgmt:catalog/capability/escalated-deadlock-resolution
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/escalated-deadlock-resolution]
sources:
  - ontologies/management/domain-models/domain-map.md (introduction; Strategy & Governance, Governance; Decisions from review, 5 December 2026, on the route of a hiring decision and on what an escalation's outcome yields)
  - ontologies/management/domain-models/context-map.md (section 3, Product Teams, Business Support Team and Technical Team rows to Governance)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/domain-map.md (Consensus facilitation & escalation support; Decisions from review, "What is shared on escalation?")
  - ontologies/product-team/domain-models/domain-map.md (Consensus decisions & escalation; open question 2)
  - ontologies/management/knowledge-graph/graph.yaml (candidate capability, roles and journeys; none agreed)
  - mgmt:catalog/policy/escalated-deadlocks-resolved-in-governance
  - mgmt:rag/organizational-operating-model
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 3)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 6)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 7)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 17)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance other 18)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Service Management 6, Team Management 6)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 10, Management other 18)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 3)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 4)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-066)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-039)
  - ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3, 10 December 2026; they supersede tech-066, pt2-039, Strategy & Governance 6 and 7 as far as they set the escalation path and the outcome, confirmation 6, and C-32 as far as it concerns the board's answer binding a team)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-17; R-20)
---

# Escalated deadlock resolution

Resolves decisions escalated by a team that could not reach consensus.

## Where it sits

Governance subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The domain map lists "resolving escalated deadlocks" in Governance, as reserved authority and not line management. The Management Team's own deadlocks are not handled here: they sit in Consensus decisions & escalation (Management Team), see [Decision conflict handling](decision-conflict-handling.md) and the candidate capability Own-deadlock handling.

## Roles

Candidates from the graph; none is agreed.

- Accountable: Chief executive officer (`mgmt:role/chief-executive-officer`), for running the process; the outcome stays the Management Team's (The Board, R-20, 10 December 2026). A CEO or CTO who is party to the matter steps aside.
- Contributing: Management Team consensus facilitator (framing of the escalated decision with the conflict-of-interest rule applied); Chief technology officer (technical judgement on escalated technical deadlocks); Governance rules steward (record of the resolution against the operating rules).
- On the other side: in each team the **Consensus facilitator** sends the matter to the Management Team and records the Management Team's decision (The Board, E-3, 10 December 2026; R-40, R-42 and R-55 settle the same way). The journey's stage 3 still names the Team governance liaison (Product Team) and the Business Support consensus steward; the graph change is listed for the steward. The Consensus facilitator and the Conflict coach (Business Support Team) report the steps already taken.

## How it is done

Candidate. Mode: human-only, with an AI-assisted secondary mode. Provider: in-house. Reason given in the graph: a team accepts a deadlock ruling only from accountable people it trusts; AI at most summarizes the steps already taken.

## Starts when

A Product, Business Support or Technical Team escalates a decision it could not reach by consensus (context map: "escalated deadlocks in" from Product Teams; own hiring decisions "escalated when consensus is still not reached after facilitation" from the Business Support and Technical Teams). Before it escalates, Business Support's consensus facilitation has been tried and has failed: it is the only step Business Support requires or reports as required (conflict 4). Governance expects direct discussion, asks the team about it and records it as information, but Business Support does not verify it and no escalation is blocked for want of it. Any member may escalate once facilitation has failed; a service complaint between teams uses the same route (Strategy & Governance 7). In `mgmt:journey/escalated-deadlock-resolution` this is stage 6, after the escalation (stage 3), the consultation on the steps already taken (stage 4) and the check for conflicts of interest (stage 5).

## Ends when

The outcome has been returned to the team that escalated. The outcome is direction that returns the matter to the team, which must then reach consensus itself; it binds the team only on a reserved matter (Strategy & Governance 6; for hiring, the decision of 5 December 2026). A team that still cannot agree sends the matter to The Board with each member's position; there is no second escalation (FINAL-SET tech-066; confirmed as already settled by open register 2, pt2-039). The journey's outcome adds that the matter is recorded; recording is stage 7 ([Team decision recording](team-decision-recording.md) and the team's own decision record).

## Exceptions

Settled by a recorded decision:

- On escalation the Management Team talks with Business Support first and learns only which earlier steps have been taken, never the content of coaching. Escalated deadlock resolution itself asks Business Support for them (Strategy & Governance 7). A content-free fact of Business Support's suitability check is kept and shown on escalation, and the team supplies the steps Business Support never saw, such as direct discussion (Strategy & Governance other 17).
- Coaching & Advice alone keeps, as process history, that a suitability check was made, on which team and date, and its result (which may be "not the applicable step"), with no person, content or reasons; it is shown here on escalation only. The team and the Management Team keep nothing of it (conflict 3, A).
- A matter is taken up when Business Support's consensus facilitation has been tried and consensus is still not reached; for a hiring decision, after Business Support's consensus facilitation (Strategy & Governance 7). Direct discussion is expected and asked about, never a gate (conflict 4).
- A reserved matter is referred to the Management Team, not escalated as a deadlock (Strategy & Governance 7).
- The resolution is the Management Team's consensus. Before it decides, the Management Team applies the conflict-of-interest check (Strategy & Governance 3); a CEO or CTO who is party to the matter steps aside for the other (Strategy & Governance 6).
- If the Management Team cannot agree on the resolution, its own-deadlock route applies ([Own-deadlock handling](own-deadlock-handling.md)), and the escalating team is told when the matter stalls (Strategy & Governance 6).
- The outcome never stands as the team's decision unless the matter is reserved: for a hiring decision no vacancy is opened and nobody is handed over for employment on it alone.

Not settled; each is an open question:

- How long a matter may stall before the escalating team is told (policy content).
- What the conflict-of-interest rule requires of a person with a personal stake who is not a CEO or CTO party to the matter: its content is not recorded.

Settled by FINAL-SET tech-066 (confirmed by open register 2, pt2-039): a team that still cannot reach consensus after the matter is returned to it sends the matter to The Board with each member's position; the status quo stands meanwhile and there is no second escalation.

Settled in the second confirmation cycle (10 December 2026): the team's step is only sending the matter to Governance, which puts it to the board through Board reporting (Q-087); the board's answer comes back through Governance on the row that carried the matter out, made two-way, and `hand-over-outcome` returns it as a second kind of outcome (Q-086 option B); the board's answer binds the team, which records it as the board's answer, apart from its own consensus (The Board, C-02); on a hiring decision it is direction and the team must still reach consensus, with nobody handed over on the board's answer alone (The Board, C-32). Governance's direction on a risk treatment the team and Enterprise risk did not agree returns the matter to the team, which agrees the treatment by consensus (Q-030 option A).

## Rules it depends on

- [Escalated deadlocks are resolved in Governance](../policies/escalated-deadlocks-resolved-in-governance.md) (Management Team, draft).
- [Code of conduct and conflict-of-interest rule set in Governance](../policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md) (Management Team, draft): every team applies the rule; its content is not recorded.
- [Coaching content stays behind the confidentiality wall](../../../business-support/knowledge-catalog/policies/coaching-content-stays-behind-confidentiality-wall.md) (Business Support Team, draft).
- [Consensus, not voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, draft): the team's own decision stays a consensus decision.
- [Consensus decision-making (common)](../contracts/common-consensus-decision-making.md), guarantee 8: a hiring decision still unresolved after facilitation is escalated to Governance.
- Context-map design rule: interfaces to Product Teams are never routine approval gates. Only a decision a team itself escalates is taken up.

## Used by

- `mgmt:journey/escalated-deadlock-resolution`, stage 6, "Resolution of the deadlock by the Management Team".
- Also, in the graphs, not taken through phase 5 here: `bss:journey/escalation-support` (stages 2 and 5), `bss:journey/unresolved-issue-escalation` (stage 3), `bss:journey/service-complaint-resolution` (stage 4), `bss:journey/unfulfilled-commitment-resolution` (stage 4) and `tech:journey/unresolved-issue-escalation` (stage 3).

## Specification

[`../specifications/escalated-deadlock-resolution.feature`](../specifications/escalated-deadlock-resolution.feature)

## Contract

[`../contracts/escalated-deadlock-resolution.md`](../contracts/escalated-deadlock-resolution.md) (draft)

## Open questions

Settled on 7 December 2026: the outcome for a matter that is not a hiring decision is direction, binding only on a reserved matter (Strategy & Governance 6); the resolution is the Management Team's consensus (Strategy & Governance 6); the steps required before escalation and who may escalate (Strategy & Governance 7); the conflict-of-interest check comes before the resolution (Strategy & Governance 3); a service complaint between teams uses this route (Strategy & Governance 7).

1. The graph still names the Chief executive officer as accountable (candidate role). The resolution is the Management Team's consensus; which role is accountable for running it is a role question, parked.
2. The criteria for persistent deadlock beyond "facilitation has failed", and how long a stall may last before the escalating team is told (policy content).
3. What an escalated decision may hold, and how a matter that rests on a member's TMLU, on candidates or on coaching is put without content that must stay where it is held.
4. What the conflict-of-interest rule requires of a person with a personal stake; the rule's content is not recorded.
5. What happens when the team resolves the matter itself after escalating. (When it still cannot reach consensus after the matter is returned to it, it sends the matter to The Board: FINAL-SET tech-066; open register 2, pt2-039.)
6. No context-map row carries the outcome back to any team, and none carries the escalation of a Business Support or Technical Team matter that is not a hiring decision. Reported as hand-overs with no row.
7. Whether an unfulfilled commitment (a Business Support journey) is an escalated deadlock is not recorded.
8. Whether the operating model's "action to protect team autonomy and performance" after repeated deadlock is part of this capability or of Product portfolio management (team failure determination) is not recorded.
