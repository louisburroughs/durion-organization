---
id: mgmt:catalog/contract/team-work-planning
status: accepted
steward: mgmt:role/management-work-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/team-work-planning
graph_nodes: [mgmt:capability/team-work-planning]
sources:
  - mgmt:catalog/capability/team-work-planning
  - mgmt:catalog/specification/team-work-planning
  - mgmt:catalog/contract/team-decision-recording
  - mgmt:catalog/contract/own-deadlock-handling
  - mgmt:catalog/contract/member-departure-handover
  - mgmt:catalog/contract/responsibility-deputy-cover
  - mgmt:catalog/contract/budget-spend-tracking
  - pt:catalog/invariant/consensus-not-voting
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 2, 3, 11)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-085)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-038)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (mgmt5-021)
  - ontologies/management/domain-models/reviews/open-register-5/CONFIRMATIONS-5.md (L-29, L-29a)
---

# Team work planning: capability contract

Promises the Management Team that it has one current work plan, that a draft or a revision binds no member until the members approve it by consensus, that the recorded outcome of a deadlock the team resolved is carried out through that plan, that a CEO's or CTO's answer that settles a deadlock is carried out as it stands while direction is never planned as the team's decision, and that the plan allocates no responsibility. It sits in **Project management** (Management Team, Team Management). In `mgmt:journey/mgmt-own-deadlock` it is used at stage 6. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| *Proposed.* The recorded decision, as work to plan | A decision of the team as a source of work for its plan. Open: whether the whole record or only the work it implies (team decision recording, open question 10) | Consensus decisions & escalation (`mgmt:capability/team-decision-recording`, its contract's second output), same domain | depends on the decision | when a decision adds work |
| The outcome of the deadlock | That the team resolved the matter by consensus after coaching; or the CEO's or the CTO's answer that settles it (strategy and product direction; technical matters; a reserved matter, both); or, on people and hiring, finance and sales, the direction returned to the team (Management domain map, Decisions from review, 7 December 2026) | Consensus decisions & escalation (`mgmt:capability/own-deadlock-handling`, its contract's third output), same domain | depends on the matter | in `mgmt:journey/mgmt-own-deadlock` |
| That a member's responsibilities need cover for a time | Only that cover is needed, with no complaint content | Employment & separation (Human Resources), where a complaint about the member is investigated (steward survey decision, Team Management 11), over the context-map row Employment & separation -> Responsibilities & TMLUs (Team Management 11), within the Team Management domain to Project management; no cross-domain contract yet | yes | when a complaint about a member is being investigated |
| A member's open commitments to replan | Which commitments of a leaving or absent member need replanning | Responsibilities & TMLUs (`mgmt:catalog/contract/member-departure-handover`, output "The open commitments to replan"), same domain | yes; held in Project management | when a member leaves or is absent |
| The deputy activation | That a named deputy holds a responsibility of an unavailable member | Responsibilities & TMLUs (`mgmt:catalog/contract/responsibility-deputy-cover`, guarantee 3), same domain | yes; held in Responsibilities & TMLUs | when a member is suddenly unavailable |
| The drift | That spending has drifted from the budget, and by how much | Team budget & profit-share allocation (`mgmt:catalog/contract/budget-spend-tracking`, output "The drift"), same domain | no | when spending drifts |
| The progress of the team's work | How the planned work stands against the plan | Project management (`mgmt:capability/progress-tracking`) | see that contract | for replanning (`mgmt:journey/mgmt-work-planning-cycle`, stage 5) |
| The approval | That the members have approved the draft or revised plan by consensus (steward survey decision, Team Management 3) | Consensus decisions & escalation (`mgmt:capability/consensus-decision-making`), same domain; recorded by the Management Team work coordinator | no | always, before a plan binds anyone |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The draft or revised plan | The proposed plan of the team's work, with the work that carries an outcome out | The members, for approval by consensus; Management Team work coordinator | yes |
| The team's current work plan | Which work the team plans, when, and which member is planned to do it | Project management (Commitment matching; Progress tracking); the team's members. Also read for costing (`mgmt:journey/mgmt-operating-budget-cycle`, stage 1) and by Responsibility coverage review ("Evidence of member overcommitment"), same domain | yes; held in Project management |
| A need for a responsibility | That planned work needs a responsibility no member holds; never an allocation | Responsibilities & TMLUs, same domain | no |

## Preconditions

1. The work to plan is set out: a recorded decision of the team, the recorded outcome of a deadlock, or another source of work the journeys name ("The recorded outcome of a deadlock the team resolved is carried out through the team's plan", Given; `mgmt:journey/mgmt-work-planning-cycle`, trigger; `mgmt:journey/mgmt-own-deadlock`, stage 5 before stage 6).
2. For approval: a draft or revised plan has been proposed, and the members have approved it by consensus ("A draft plan binds no member until the members approve it by consensus", Given; steward survey decision, Team Management 3).
3. For work that carries out direction the CEO or the CTO gave after a deadlock on people and hiring (other than opening a vacancy), finance or sales: the team itself has reached consensus on it ("An answer that is direction is not planned until the team reaches consensus"; "Direction on a deadlocked hiring decision is not planned as the team's decision"; made true by `mgmt:capability/consensus-decision-making`; Management domain map, Decisions from review, 5 and 7 December 2026).

## Guarantees

1. A plan the members approved by consensus is the team's current work plan, and progress can be tracked against it ("The recorded outcome of a deadlock the team resolved is carried out through the team's plan"; `mgmt:journey/mgmt-work-planning-cycle`, outcome; steward survey decision, Team Management 3).
2. A draft or a revision binds no member until the members approve it by consensus; the current plan stands ("A draft plan binds no member until the members approve it by consensus"; graph mode reason, candidate; steward survey decision, Team Management 3).
3. The recorded outcome of a deadlock the team resolved by consensus is carried out through the team's current plan (first scenario; `mgmt:journey/mgmt-own-deadlock`, stage 6 and outcome). So is a CEO's answer on strategy and product direction or a CTO's answer on technical matters, as it stands, without a further consensus on the matter ("An answer that settles a deadlock is carried out as it stands"; Management domain map, Decisions from review, 7 December 2026).
4. Direction from the CEO or the CTO on people and hiring (other than opening a vacancy), finance or sales is not planned as the team's decision: no work that carries it out, and for a hiring decision (the choice of a candidate) no work to hand over a selected candidate, is planned until the team itself reaches consensus. On opening a vacancy the answer binds and is carried out as it stands (L-29a) ("An answer that is direction is not planned until the team reaches consensus"; "Direction on a deadlocked hiring decision is not planned as the team's decision"; `mgmt:catalog/contract/own-deadlock-handling`, guarantee 6).
5. The plan allocates no responsibility; a need for one is passed to Responsibilities & TMLUs ("The plan allocates no responsibility"; domain map, Project management and Responsibilities & TMLUs).
6. Planning makes, changes or reopens no decision of the team, and the plan holds no member's position on a deadlocked matter (entry, Exceptions and Personal data; no scenario).
7. During an investigation of a complaint about a member, the team's work is replanned from the notice that the member's responsibilities need cover for a time; the plan holds no complaint content ("During an open complaint the team plans from a cover notice only"; steward survey decision, Team Management 11).

Which matters fall under which subject is settled (open register mgmt-085; [own-deadlock-handling](own-deadlock-handling.md), guarantees 13 and 14). It promises nothing about an outcome on a reserved matter beyond that it needs both the CEO and the CTO.

## Error behaviour

All codes below are new with this contract, except where marked (exists).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A plan is to be drafted and no work to plan is set out | `mgmt.not-ready.team-work-to-plan-not-set-out` | No plan is drafted | Have the decision recorded, or the work set out, then start again |
| A decision named as the source of work is not in the team's decision record | `mgmt.not-found.team-decision-not-recorded` (exists) | Nothing is planned from it | Check with Team decision recording whether the team has decided the matter |
| A plan is to bind members and the members have not approved the draft or revision by consensus | `mgmt.not-ready.team-work-plan-not-approved` | The current plan stands (guarantee 2) | Put the draft to the members for their consensus |
| *Proposed.* A plan is asked for and the team has no current work plan | `mgmt.not-found.team-work-plan-not-found` | Nothing changes | Have a plan drafted and approved |
| Work to hand over a candidate, or other work that carries out direction on people and hiring (other than opening a vacancy), finance or sales, is to be planned before the team has reached consensus | `mgmt.not-ready.hiring-direction-awaits-team-consensus` (worded for hiring; would need widening to every direction) | Nothing is planned for it (guarantee 4) | Take the matter back to the team's consensus decision |
| *Proposed.* The team still cannot reach consensus after direction | `mgmt.undecided.no-consensus-after-direction` (exists) | Nothing is planned for it (guarantee 4) | Take it to the board of directors (Own-deadlock handling); the board's answer binds and is then planned, except on a hiring decision, where it is direction and nothing is planned until the team agrees (mgmt5-021) |
| The plan is asked to allocate or reallocate a responsibility | `mgmt.declined.team-work-plan-allocates-no-responsibility` | No responsibility is allocated (guarantee 5) | Take the need to Responsibilities & TMLUs |
| *Proposed.* An outcome the CEO or the CTO decided is to be carried out and the record does not show which subject the matter falls under (narrowed, mgmt-038: the classification itself is settled, so whether the answer settles the matter or is direction cannot be told only from a missing subject) | `mgmt.undecided.executive-outcome-carrying-out` | Nothing is planned on the caller's assumption | Stop and have the subject shown on the record first (open question 1) |
| *Proposed.* The outcome to carry out was decided by the CEO or the CTO and how it is recorded is not settled | `mgmt.undecided.executive-outcome-recording` (exists) | Nothing is planned from an unrecorded outcome | Stop and raise the open question (team decision recording, open question 2) |
| *Proposed.* The work that carries an outcome out sits in another domain of the Management Team | `mgmt.undecided.outcome-work-in-another-domain` | Open; nothing is handed to that domain | Stop and raise the open question (open question 3) |

## Rules enforced

- No policy or invariant in a catalog governs this capability. Guarantees 1 and 2 rest on the accepted specification and the steward survey decision (Team Management 3). Guarantee 3 rests on the decisions "How are the Management Team's own deadlocks resolved?" and its refinement of 7 December 2026, and the journey; guarantee 4 on the decisions of 5 and 7 December 2026 (Management domain map, Decisions from review); guarantee 5 on the domain map's split between Project management and Responsibilities & TMLUs; guarantee 7 on the steward survey decision (Team Management 11).
- `pt:catalog/invariant/consensus-not-voting` (worded for a Product Team; extended to the Management Team by its domain map): precondition 3.

## Related capabilities

Edges to capabilities of `mgmt:journey/mgmt-own-deadlock` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Team decision recording (`mgmt:capability/team-decision-recording`) | precedes | Team work planning | Stage 5 before stage 6; the recorded decision passes "as work to plan" (team decision recording contract, second output). Mere order, not `requires`: whether the work rests on the consensus or on the confirmed record is open there (its open question 6) |
| Progress tracking (`mgmt:capability/progress-tracking`) | requires | Team work planning | Both in stage 6; there is a plan to track against only because planning made it the current plan (guarantee 1). Reported in the progress tracking contract |
| Team work planning | requires | Consensus decision-making (`mgmt:capability/consensus-decision-making`) | The work plan is approved by the members' consensus (steward survey decision, Team Management 3; open question 2). Outside this journey's edges, kept here because the graph holds it |

No edge to Own-deadlock handling: it comes before recording (stage 4 before stage 5), not before this capability directly.

## Links

- Capability entry: [`../capabilities/team-work-planning.md`](../capabilities/team-work-planning.md)
- Specification: [`../specifications/team-work-planning.feature`](../specifications/team-work-planning.feature)
- Rules: [`consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team)
- Decisions: Management domain map, Decisions from review: "How are the Management Team's own deadlocks resolved?"; "How do the executives fit a Management Team that decides by consensus?"; 5 December 2026, "When a hiring decision has gone through consensus facilitation and escalation, does the outcome count as the team's own decision?"
- Capability contracts it follows or feeds: [`team-decision-recording.md`](team-decision-recording.md), [`own-deadlock-handling.md`](own-deadlock-handling.md), [`progress-tracking.md`](progress-tracking.md), [`member-departure-handover.md`](member-departure-handover.md), [`responsibility-deputy-cover.md`](responsibility-deputy-cover.md), [`budget-spend-tracking.md`](budget-spend-tracking.md)
- The same capability in other teams: [Team work planning](../../../business-support/knowledge-catalog/contracts/team-work-planning.md) (Business Support Team).
- Cross-domain contracts it relies on: none. Everything it takes and hands over stays inside the Team Management domain, which may share a model. No context-map row carries an outcome's work to another domain (open question 3).

## Open questions

1. *Partly settled (Management domain map, Decisions from review, 7 December 2026):* guarantees 3 and 4. Which matters fall under which subject is settled (open register mgmt-085).
2. *Settled (steward survey decision, Team Management 3):* the members approve their plan by consensus. The tool design names the work coordinator as the role that records it, as the graph has no role for a member.
3. Whether the carrying out of an outcome whose work sits in another domain of the Management Team is planned here; no context-map row carries it. The Board's answer to the survey question (Team Management 2) does not say.
4. The planning period and its cadence.
5. Whether the outcome's work is matched to members' commitments before the plan is approved (Commitment matching has no contract yet).
6. Guarantee 6 has no scenario.
