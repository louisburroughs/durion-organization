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
---

# Escalated deadlock resolution

Resolves decisions escalated by a team that could not reach consensus.

## Where it sits

Governance subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The domain map lists "resolving escalated deadlocks" in Governance, as reserved authority and not line management. The Management Team's own deadlocks are not handled here: they sit in Consensus decisions & escalation (Management Team), see [Decision conflict handling](decision-conflict-handling.md) and the candidate capability Own-deadlock handling.

## Roles

Candidates from the graph; none is agreed.

- Accountable: Chief executive officer (`mgmt:role/chief-executive-officer`).
- Contributing: Management Team consensus facilitator (framing of the escalated decision with the conflict-of-interest rule applied); Chief technology officer (technical judgement on escalated technical deadlocks); Governance rules steward (record of the resolution against the operating rules).
- On the other side, in the journey: the Team governance liaison (Product Team), the Business Support consensus steward and the Consensus facilitator (Technical Team) escalate; the Consensus facilitator and the Conflict coach (Business Support Team) report the steps already taken.

## How it is done

Candidate. Mode: human-only, with an AI-assisted secondary mode. Provider: in-house. Reason given in the graph: a team accepts a deadlock ruling only from accountable people it trusts; AI at most summarizes the steps already taken.

## Starts when

A Product, Business Support or Technical Team escalates a decision it could not reach by consensus (context map: "escalated deadlocks in" from Product Teams; own hiring decisions "escalated when consensus is still not reached after facilitation" from the Business Support and Technical Teams). In `mgmt:journey/escalated-deadlock-resolution` this is stage 6, after the escalation (stage 3), the consultation on the steps already taken (stage 4) and the check for conflicts of interest (stage 5).

## Ends when

The outcome has been returned to the team that escalated. For a hiring decision the outcome is direction to the team, which must then reach consensus itself (decision of 5 December 2026). The journey's outcome adds that the matter is recorded and that the team carries out the outcome; recording is stage 7 ([Team decision recording](team-decision-recording.md) and the team's own decision record).

## Exceptions

Settled by a recorded decision:

- On escalation the Management Team talks with Business Support first and learns only which earlier steps have been taken, never the content of coaching.
- A hiring decision is taken up only when consensus is still not reached after Business Support's consensus facilitation.
- The outcome of an escalated hiring decision never stands as the team's decision: no vacancy is opened and nobody is handed over for employment on it alone.

Not settled; each is an open question:

- What the outcome is for the team when the matter is not a hiring decision.
- Whether a failed consensus has become a persistent deadlock: the criteria and the escalation procedure are not defined.
- A person who would take part in the resolution has a personal stake in the matter: what the conflict-of-interest rule requires is not recorded.
- The team reaches consensus itself after escalating, or still cannot after the matter is returned to it.
- The Management Team itself cannot agree on the resolution.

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

1. What the resolution is for the team when the matter is not a hiring decision: a decision that binds the team, or direction that returns the matter to its own consensus, as decided for hiring. The journey says the Management Team "resolves it and returns it to the team" and that "the team carries out the outcome"; the decision of 5 December 2026 covers hiring decisions only. For the steward: it changes the specification's outcome.
2. Which role gives the resolution, and how: the graph names the Chief executive officer as accountable (candidate) and the Chief technology officer for technical deadlocks, while the journey's stage 6 also uses the Management Team's Consensus decision-making and Own-deadlock handling. Whether the resolution is the Management Team's consensus or belongs to the list of decisions of the CEO or the CTO is not recorded (Management domain map, open question 6, tabled). For the steward: it changes the capability's owner.
3. The escalation procedure and the criteria for persistent deadlock (Product Team domain map, open question 2; operating model, "To define").
4. Which steps must come first for a matter that is not a hiring decision (facilitation, conflict coaching, escalation readiness guidance).
5. What an escalated decision may hold, and how a matter that rests on a member's TMLU, on candidates or on coaching is put without content that must stay where it is held.
6. Whether the check for conflicts of interest (stage 5) is a condition of the resolution, and what the rule requires of a person with a personal stake; the rule's content is not recorded.
7. What happens when the team resolves the matter itself after escalating, and when it still cannot reach consensus after a hiring decision is returned to it.
8. No context-map row carries the outcome back to any team, and none carries the escalation of a Business Support or Technical Team matter that is not a hiring decision. Reported as hand-overs with no row.
9. Four journeys of the Business Support Team use this capability for matters that are not a team's failed consensus (a service complaint, an unfulfilled commitment). Whether those are escalated deadlocks is not recorded.
10. Whether the operating model's "action to protect team autonomy and performance" after repeated deadlock is part of this capability or of Product portfolio management (team failure determination) is not recorded.
