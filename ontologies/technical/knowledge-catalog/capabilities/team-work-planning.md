---
id: tech:catalog/capability/team-work-planning
status: accepted
steward: tech:role/work-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/team-work-planning]
sources:
  - mgmt:rag/organizational-operating-model
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/context-map.md
  - tech:catalog/capability/responsibility-allocation
  - tech:catalog/capability/staffing-needs-planning
  - tech:catalog/capability/commitment-matching
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 1)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 5)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 6)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 14)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 12)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-065)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-069)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (mgmt3-040)
  - ontologies/management/domain-models/reviews/open-register-4/README.md (tech4-031)
  - tech:catalog/policy/scouted-work-share-of-planned-research
---

# Team work planning

Planning the Technical Team's own work across its experiments, methods and tooling, including the method and tooling it supplies for a mandatory cross-team change in time for its fixed date. In *Adjusting membership after a member is selected by another team* it is where the team's work is replanned once the member's responsibilities have been reallocated.

## Where it sits

Subdomain **Project management**, in the Technical Team's **Team Management** domain ("Planning and coordinating the team's own work, matching it to members' commitments and tracking progress", Technical domain map). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to:

- Technology research & experiments (Experimentation & Innovation): "source of technical priorities and experiment work";
- Shared services management (Management Team): "declaration that the change is mandatory; the date the team plans its method and tooling work to";
- Technology portability & migration methods: "source of the method for a mandatory cross-team change, whose work is planned here";
- CI/CD practices & pipeline tooling: "source of the tooling for a mandatory cross-team change, whose work is planned here".

The Technical Team context map says the five Team Management subdomains have no recorded links inside the team yet, and it has no row that carries any of the four relations above into Project management (open question 5).

## Roles

- **Accountable:** Work coordinator (`tech:role/work-coordinator`).
- **Contributing:** none is recorded on the capability.
- **In `tech:journey/membership-adjustment-after-transfer`, stage 5:** the stage's roles are the Work coordinator, the Membership coordinator (`tech:role/membership-coordinator`) and the Talent pathway steward (`tech:role/talent-pathway-steward`); the stage also uses Staffing needs planning, to which the Work coordinator contributes the "Workload view from the team's planned work" (graph).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "Choosing and ordering experiments and tooling work is the team's judgement; AI can draft plans and check fixed dates."

## Starts when

A planning period starts or priorities change (`tech:journey/team-work-planning-cycle`, trigger); Shared services management declares a mandatory cross-team change with a fixed date (`tech:journey/mandatory-change-work-planning`, trigger); or something the plan counts on changes. In `tech:journey/membership-adjustment-after-transfer` (stage 5, "Replanning of work, mentor capacity and staffing") it starts when a member selected by another team is leaving the team's membership and the member's responsibilities have been reallocated (stages 2 and 3).

## Ends when

The team's work plan covers the team's own work as the team has chosen and ordered it, and the planned work is available for matching to members' commitments (Technical domain map; `tech:journey/team-work-planning-cycle`, outcome "An agreed team work plan matched to TMLU commitments"). In the membership-adjustment journey it ends when the plan no longer counts on the member who has left and the workload view from the planned work is available for Staffing needs planning.

## Exceptions

Settled by a source:

- **A mandatory cross-team change.** The Technical Team does not run or track the change: "The Management Team tracks the change (Shared services management) ... The Technical Team supplies the method and tooling" (Technical domain map, Decisions from review). What is planned here is the team's own method and tooling work, in time for the fixed date. The method is supplied from Technology portability & migration methods and the tooling from CI/CD practices & pipeline tooling (Decisions from review).
- **What an AI agent drafts is not the plan.** "Choosing and ordering experiments and tooling work is the team's judgement; AI can draft plans and check fixed dates" (graph mode reason).
- **Only the team's own work.** The Technical Team "runs nothing in production" and Product Teams "build, deploy and run their own products" (Technical domain map, Purpose and scope decisions); no Product Team's work is planned here.
- **Matching to commitments, allocation and TMLUs are elsewhere.** Planned work is matched to members' commitments in [Commitment matching](commitment-matching.md); responsibilities are allocated in [Responsibility allocation](responsibility-allocation.md); this capability changes no TMLU and no allocation.

Settled by the Technical decisions from the steward survey (7 December 2026):

- **The cycle's plan needs the whole team's consensus**; priorities the affected members agreed in a clash feed the plan directly (Team Management 1).
- **Replanning requires reallocation** after a member leaves or responsibilities change (Team Management 6).
- **Unmatched work** returned from Commitment matching is replanned; what replanning does not cover goes to the team, then to Staffing needs planning (Team Management 5).
- **Something the plan counts on cannot be met in time.** The team replans; a remaining gap is reported to Team risk reporting. For the team's method or tooling for a mandatory change, Shared services management is told at once and decides what gives way (Team Management 14); the notice is sent by CI/CD practices & pipeline tooling for tooling, or Technology portability & migration methods for a method, which planning tells at once (open register 3, mgmt3-040 option B; open register 4, tech4-031).
- **Scouted work and the research agenda.** The plan keeps the share of capacity the agreed research agenda reserves for scouted work, which the researcher may use alone; if consensus on a new agenda fails, the previous agenda stands while the matter goes to Business Support's consensus facilitation, then to the Management Team, whose decision binds the team only on a decision that belongs to it, once facilitation has also failed (The Board, K-03) (Experimentation & Innovation 12, as changed by The Board's escalation answers E-0 and E-2, 10 December 2026). The size of the share is policy content, not recorded.

Settled by the open register (confirmed 9 December 2026):

- **A replanning within the cycle needs the agreement of the members whose commitments change** (through `tech:capability/responsibility-allocation`), not whole-team consensus. Whole-team consensus stays for the cycle's work plan itself (precondition 3) and for any dispute over a replanning (tech-065).
- **Team work planning `triggers` Commitment matching:** the planned work is handed on to be matched to members' commitments (tech-069).

Not settled; each is an open question:

- Where mentor capacity is replanned in the membership-adjustment journey (open question 4).

## Rules it depends on

One rule in the Technical Team's catalog governs this capability: [`scouted-work-share-of-planned-research`](../policies/scouted-work-share-of-planned-research.md) (draft, held by Experimentation & Innovation; its Governs list names this capability, tech5-040). Scouted work may use up to 20% of the person-days the agreed research agenda plans for research, counted from this work plan (P-25); this capability only counts.

- The team plans its own work: Technical domain map, Team Management, Project management. It has no catalog rule entry (open question 7).
- The Technical Team does not run a mandatory cross-team change and supplies its method and tooling: Technical domain map, Decisions from review ("Does the Technical Team run a mandatory cross-team change ...?"; "Which Technical Team subdomain supplies the method and tooling ...?"). No catalog rule entry (open question 7).
- Consensus, where the plan needs a collective decision: the slot's files govern, [Consensus decision-making (common)](../../../management/knowledge-catalog/capabilities/common-consensus-decision-making.md).

## Used by

- `tech:journey/membership-adjustment-after-transfer`, "Adjusting membership after a member is selected by another team", stage 5, Replanning of work, mentor capacity and staffing.
- Other journeys in the graph, not taken through phase 5 for this capability: `tech:journey/team-work-planning-cycle` (stages 1, 2 and 6), `tech:journey/mandatory-change-work-planning` (1, 3), `tech:journey/first-tmlu-agreement` (5), `tech:journey/long-absence-cover` (5), `tech:journey/member-resignation` (6), `tech:journey/staffing-plan-review` (2), `tech:journey/research-agenda-cycle` (5), `tech:journey/innovation-intake-and-experiment` (3), `tech:journey/sandbox-lifecycle` (1), `tech:journey/ontology-practice-assessment` (4), `tech:journey/team-consensus-decision` (5), `tech:journey/unresolved-issue-escalation` (4), `tech:journey/team-risk-reporting` (4), `tech:journey/operating-budget-cycle` (1), `tech:journey/budget-tracking-and-adjustment` (3), `tech:journey/team-process-improvement` (3); in the Management graph, `mgmt:journey/service-performance-review` (4). The full list is in [`../../domain-models/journey-map.md`](../../domain-models/journey-map.md).

## Specification

[`../specifications/team-work-planning.feature`](../specifications/team-work-planning.feature)

## Contract

[`../contracts/team-work-planning.md`](../contracts/team-work-planning.md) (draft)

## Personal data

The work plan may name which member carries which planned work, and the notice that a member is leaving the membership is a fact about a member. They are the team's own records, held in Project management and Membership & hiring; none is stored in this repository. The priorities and the declared change and its date are not personal data.

## Open questions

1. **How does a plan become the team's plan?** `tech:journey/team-work-planning-cycle` has a stage "Team agreement of the plan" (Consensus facilitator) and an outcome "An agreed team work plan"; the graph's mode reason calls choosing and ordering "the team's judgement". `tech:journey/membership-adjustment-after-transfer` replans at stage 5 with no agreement stage. *Closed (Team Management 1; open register tech-065):* the cycle's plan needs the team's consensus; a replanning within the cycle needs the agreement of the members whose commitments change, not whole-team consensus; a dispute over a replanning goes to whole-team consensus.
2. **What a planning period is**, and how often the plan is made, is not recorded.
3. *Closed (Team Management 14):* Shared services management is told at once and decides what gives way; a remaining gap in other work goes to Team risk reporting. The sender is CI/CD practices & pipeline tooling or Technology portability & migration methods (tech4-031).
4. **Where mentor capacity is replanned.** Decided (Team Management 6): stage 5 of the membership-adjustment journey adds Mentor capacity monitoring; the graph change is for pass 2.
5. **No context-map row** carries the technical priorities, the declaration of a mandatory change and its date, or the method and tooling work into Project management. The Management Team's row "technical priorities" arrives in Technology research & experiments; the Product Team's context map has a row for mandatory changes into its Project management, the Technical Team's has none.
6. **What the plan holds about members.** Whether the plan names members, and what an AI agent may read to draft it, are not recorded.
7. **Whether "the team plans its own work" and "the Technical Team runs no mandatory cross-team change" become catalog rules**, and in which team's catalog.
8. **Where the plan is recorded, and for how long.**
9. **Role question, parked:** who holds the Work coordinator role is a role question for the Management domain map's open questions.
