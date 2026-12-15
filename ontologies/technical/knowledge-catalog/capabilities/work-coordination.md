---
id: tech:catalog/capability/work-coordination
status: accepted
steward: tech:role/work-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/work-coordination]
sources:
  - mgmt:rag/organizational-operating-model
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - tech:catalog/capability/team-work-planning
  - tech:catalog/contract/team-work-planning
  - tech:catalog/contract/progress-tracking
  - tech:catalog/contract/commitment-matching
  - tech:catalog/contract/team-decision-record-keeping
  - tech:catalog/contract/emergency-referral-and-response
  - mgmt:catalog/capability/common-consensus-decision-making
  - pt:catalog/invariant/consensus-not-voting
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 1)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 14)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (16)
---

# Work coordination

Coordinating work across the Technical Team's domains so that dependencies and hand-offs are met (graph description). In *Planning and tracking the team's work* it is where, once the plan has been through the team's agreement, the dependencies and hand-offs between pieces of planned work in the team's different domains are watched and coordinated.

## Where it sits

Subdomain **Project management**, in the Technical Team's **Team Management** domain ("Planning and coordinating the team's own work, matching it to members' commitments and tracking progress", Technical domain map). The subdomain says where the responsibility sits; it does not act.

The graph gives the capability no relation to another subdomain. The work it coordinates is the team's own planned work across its domains (Experimentation & Innovation, Knowledge Engineering, AI & Agent Engineering, Architecture & Standards, Delivery Practices & Tooling, Talent Development and Team Management itself). The Technical context map says the five Team Management subdomains "have no recorded links inside the team yet", and its design principle 4 says "Between domains, only agreed messages cross". No row carries a prompt or an agreed priority from Project management to another domain (open question 5).

## Roles

- **Accountable:** Work coordinator (`tech:role/work-coordinator`).
- **Contributing:** none is recorded on the capability.
- **In `tech:journey/team-work-planning-cycle`, stage 5** ("Coordination of dependencies and hand-offs"): the stage's only role is the Work coordinator.
- The members whose planned work depends on other work, or whose priorities clash, are Technical Team members; no role in the graph stands for "a member", so none is named.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**, secondary **AI-autonomous**; provider **in-house**. Reason given there: "AI can watch dependencies and prompt hand-offs, but resolving clashes between domains needs members to agree priorities." *Proposed:* the AI-autonomous part is the watching and prompting; everything that changes a record is done in a session a person drives.

## Starts when

- The team has a work plan, and in `tech:journey/team-work-planning-cycle` the plan has been through stage 4, "Team agreement of the plan" (journey order). Coordination then runs while the plan does.
- In `tech:journey/team-consensus-decision`, stage 5 ("Carrying out of the decision in team plans"): a decision the team reached by consensus has been recorded (stage 4) and is to be carried out in the team's work.
- In `tech:journey/emergency-referral-and-response`, stage 3 ("Carrying out of binding decisions in the team"): the Management Team has made known a binding emergency decision that binds the team (`tech:catalog/contract/emergency-referral-and-response`, precondition 4).

## Ends when

*Proposed:* coordination itself does not end while the plan runs. Each use ends when:

- each dependency or hand-off it was watching has been recorded as met by the Work coordinator (journey outcome "dependencies met"); or
- a clash between domains has been put to the members, and the priorities they agree are recorded; or
- the dependencies and hand-offs a recorded team decision or a binding emergency decision creates have been recorded for coordination.

## Exceptions

Settled by a source:

- **A prompt is not a decision.** An AI agent "can watch dependencies and prompt hand-offs" (graph mode reason). A prompt changes no plan, no priority, no match, no allocation and no TMLU. Replanning is in [Team work planning](team-work-planning.md) (same journey, stage 6); matches in [Commitment matching](commitment-matching.md); allocations in [Responsibility allocation](responsibility-allocation.md).
- **A clash between domains is resolved by the members.** "Resolving clashes between domains needs members to agree priorities" (graph mode reason). Neither the Work coordinator alone nor an AI agent settles one; an AI agent may draft options. A collective decision of the team is by consensus, never by vote (the slot's files govern consensus for this team: [Consensus decision-making (common)](../../../management/knowledge-catalog/capabilities/common-consensus-decision-making.md); [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) states the rule for a Product Team, and the Technical domain map mirrors it).
- **A decision being carried out is not reopened here.** Coordination carries out a recorded team decision or a binding emergency decision in the team's work; it does not change either (journey stages "Carrying out of the decision in team plans" and "Carrying out of binding decisions in the team").
- **Coordination carries no hand-off itself.** *Proposed,* from context-map design principle 4: what one domain hands another (for example "promising results" from Technology research & experiments to Generalization & validation) crosses on that domain's own context-map row; coordination watches that it is met.
- **Only the team's own work.** The Technical Team "runs nothing in production" (Technical domain map); no Product Team's work is coordinated here.
- **A clash needs the agreement of those affected.** A clash between domains is settled by the agreement of the members whose work is affected; whole-team consensus in Consensus decisions & escalation is kept for a dispute; priorities agreed in a clash feed Team work planning directly (Team Management 1; open register tech-065).
- **An unmet dependency is replanned.** When a dependency the plan counts on cannot be met in time, the team replans in Team work planning and reports a remaining gap to Team risk reporting (Team Management 14).

Not settled; each is an open question:

- Whether a binding emergency decision may override priorities the team agreed by consensus (open question 3).
- Whether a prompt may name the member who carries the work (open question 4).

## Rules it depends on

No rule in the Technical Team's catalog governs this capability, and none was written.

- The team coordinates its own work: Technical domain map, Team Management, Project management. No catalog rule entry (open question 7).
- Consensus for the team's collective decisions: [Consensus decision-making (common)](../../../management/knowledge-catalog/capabilities/common-consensus-decision-making.md) (the slot's files govern for the Technical Team); [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team catalog).
- [Emergencies that cross teams are declared and coordinated in Enterprise risk](../../../management/knowledge-catalog/policies/cross-team-emergencies-declared-in-enterprise-risk.md) (Management catalog): a binding decision comes from there, never from the team.
- [Retention schedule and legal holds reach everything Durion holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support catalog): reaches the coordination records the team keeps itself. No period is set for them.
- Operating model, as evidence only: "The team defines its desired outcomes, necessary responsibilities and dependencies" and "Identify gaps, overlaps, dependencies, measures and decision rights" (section "Accountability through the TMLU", process steps 1 and 3).

## Used by

- `tech:journey/team-work-planning-cycle`, "Planning and tracking the team's work", stage 5, Coordination of dependencies and hand-offs.
- Other journeys in the graph, not taken through phase 5 for this capability: `tech:journey/team-consensus-decision` (stage 5) and `tech:journey/emergency-referral-and-response` (stage 3). The specification covers both uses because the contract would otherwise leave them undefined. Full list in [`../../domain-models/journey-map.md`](../../domain-models/journey-map.md).

## Specification

[`../specifications/work-coordination.feature`](../specifications/work-coordination.feature)

## Contract

[`../contracts/work-coordination.md`](../contracts/work-coordination.md) (draft)

## Personal data

A dependency or hand-off between pieces of planned work names no one in itself. It becomes a fact about a member when it shows which member carries the work, as a prompt to a member would. Those are the team's own records, in Project management. None is stored in this repository.

## Open questions

1. *Closed (Team Management 1; open register tech-065; open register 2, confirmation 16):* priorities in a clash are agreed by the members whose work is affected; whole-team consensus only for a dispute (scenario "A clash needs the agreement of the members affected, not the whole team").
2. *Closed (Team Management 14; open register 2, confirmation 16):* the team replans in Team work planning and reports a remaining gap to Team risk reporting (scenario "A dependency that cannot be met in time is replanned").
3. **Whether a binding emergency decision may override priorities the team agreed by consensus** (`mgmt.undecided.emergency-binding-decision-scope`; emergency contract open question 5).
4. **Whether a prompt names a member** and what an AI agent may read to watch dependencies. *Proposed:* it reads only the team's work plan and the progress of the team's work (Progress tracking's output); the plan's naming of members is itself open (team work planning, open question 6).
5. **No context-map row** carries prompts or agreed priorities from Project management to the team's other domains.
6. **Where the coordination record is kept, and for how long.**
7. **Whether "the team coordinates its own work" becomes a catalog rule**, and in which team's catalog.
8. **Role question, parked:** who holds the Work coordinator role, and whether the role may settle a clash alone under delegated authority, are for the Management domain map's open questions.
