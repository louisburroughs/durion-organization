---
id: tech:catalog/contract/commitment-matching
status: accepted
steward: tech:role/work-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/commitment-matching
graph_nodes: [tech:capability/commitment-matching]
sources:
  - tech:catalog/capability/commitment-matching
  - tech:catalog/specification/commitment-matching
  - tech:catalog/capability/responsibility-allocation
  - pt:catalog/policy/team-keeps-its-own-tmlu-records
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 4)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 5)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 7)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 9)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-067)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-069)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-039)
---

# Commitment matching: capability contract

Promises the Technical Team's members that planned work is matched to a member's commitment only when that member has agreed to the match, that planned work no commitment covers is returned to Team work planning, and that matching changes no TMLU and no allocation. It sits in **Project management** (Technical Team, Team Management domain). In `tech:journey/graduate-and-developing-employee-placement` (stage 4) it is used where a placed person's initial responsibilities are allocated. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The planned work | The work the team has planned, to be set against commitments | Project management (Work coordinator; `tech:capability/team-work-planning`) | no | always |
| The members' recorded commitments | What each member has committed to in the member's TMLU | Responsibilities & TMLUs (TMLU steward; graph, "source of members' commitments" and "Source of members' current TMLU commitments") | yes; held in the team's own TMLU records, in Responsibilities & TMLUs | always. *Proposed:* What an AI agent may read of it is Open (open question 4) |
| The member's confirmation of a match | Confirmation given or not given; it is the approval (Team Management 4), the agreement of the member whose commitment it is and of the covering member, stated as "the member concerned" with no role id (open register pt-039) | The member concerned (no role in the graph stands for a member; a role id for "a team member as such" is a parked role question) | yes; the team's own record, in Project management | for a match to stand |
| The allocated commitments of a person with no TMLU yet | Which first responsibilities a placed person has taken | Responsibilities & TMLUs (`tech:catalog/contract/responsibility-allocation`, output "The allocated commitments, for planning") | yes | at placement, before the first TMLU: only these are matched (Team Management 5) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A proposed match | That a piece of planned work fits a member's commitment, not yet confirmed | The member concerned and the Work coordinator | yes |
| The matches | Which planned work is matched to which member's commitment | Project management, for planning and tracking the team's work | yes; the team's own record |
| The unmatched work | Which planned work no member's commitment covers | Project management: Team work planning (`tech:capability/team-work-planning`); then the team; then Staffing needs planning (`tech:capability/staffing-needs-planning`) (Team Management 5) | *Proposed:* no (it names the work, not a member) |
| A disagreement over a match | That a member disagrees with a proposed match | The team (Consensus decisions & escalation) (Team Management 4) | yes |

## Preconditions

1. The team has planned work to match: the current plan, after every replanning, including after a member leaves (specification, Background; `tech:journey/team-work-planning-cycle`, "Drafting of the work plan" before "Matching of work to members' commitments"; Team Management 5).
2. The member whose commitment is matched is a member of the Technical Team with commitments recorded in the team's own TMLU records (specification, Background; graph description, "the commitments members have made in their TMLUs"). For a placed person with no TMLU yet, only the first responsibilities are matched and the full match follows the first TMLU (Team Management 5). A person the Management Team places is a member only once the Technical Team has admitted the person by consensus (Talent Development 7).
3. For a match to stand: a match has been proposed and the member whose commitment it is has agreed to it ("Planned work is matched to a commitment the member agrees to").

## Guarantees

1. Planned work is matched to a member's commitment only once the member has agreed to the match; the member's agreement is the approval and no role holder approves it as well; the match is recorded in the team's own record ("Planned work is matched to a commitment the member agrees to"; Team Management 4). A role holder's recording is optional and approves nothing; a disagreement goes to the team; the Product Team's Finance 7 applies only where a match changes spending (conflict 9).
2. The matches are available for planning and tracking the team's work (same scenario).
3. A proposed match the member has not agreed to does not stand, and the matches already agreed stand ("A proposed match does not stand until the member has confirmed it"); a member's disagreement goes to the team ("A member's disagreement with a proposed match goes to the team").
4. Planned work that no member's recorded commitment covers is shown as unmatched, no commitment is matched to it, and it is returned to Team work planning; if replanning does not cover it, it goes to the team, then to Staffing needs planning ("Planned work that no commitment covers returns to Team work planning"; "Unmatched work that replanning does not cover goes to the team, then to Staffing needs planning").
5. It never changes a member's TMLU or the allocation of responsibilities ("Matching changes no TMLU and no allocation").
6. It keeps no TMLU record: the commitments are read from the team's own TMLU records (Technical domain map, "The team keeps its own TMLU records"; no scenario, see open question 7).
7. Matching runs against the current plan after every replanning, including after a member leaves, and no work is matched to a member who has left ("Matching runs against the current plan after every replanning"; "Matching runs again after a member leaves the team").
8. At placement only the placed person's first responsibilities are matched; the full match follows the first TMLU ("At placement only first responsibilities are matched").

## Error behaviour

Codes with the prefix `tech` are defined in the Technical Team's [`errors.md`](errors.md). `tech.not-ready.person-not-a-team-member` exists there; the others were new with this contract. After the steward survey (Team Management 4 and 5), three are no longer used here (`tech.undecided.commitment-match-before-first-tmlu`, `tech.not-ready.commitment-match-not-approved`, `tech.undecided.unmatched-work-not-defined`).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| There is no planned work to match | `tech.not-ready.no-planned-work-to-match` | Nothing is proposed or matched | Plan the work (Team work planning), then start again |
| The person is not a member of the Technical Team | `tech.not-ready.person-not-a-team-member` | Nothing is matched to the person | Wait until the person has joined the team as a member |
| The member has no commitments recorded in the team's TMLU records | `tech.not-ready.commitments-not-recorded` | Nothing is matched to the member | Have the member's TMLU agreed and recorded (TMLU negotiation; TMLU record keeping) |
| A match is to be recorded and none has been proposed | `tech.not-ready.commitment-match-not-proposed` | Nothing is matched | Propose the match first |
| A match is to stand and the member whose commitment it is has not agreed to it | `tech.not-ready.commitment-match-not-confirmed-by-member` | That work is not matched to the member; the others stand (guarantee 3) | Put the proposed match to the member; a disagreement goes to the team |
| The matching is used to change a member's TMLU or the allocation of responsibilities | `tech.declined.tmlu-not-changed-by-matching` | The TMLU and the allocation are unchanged (guarantee 5) | TMLU negotiation or TMLU review for commitments; Responsibility allocation for responsibilities |

## Rules enforced

No policy or invariant in the Technical Team's catalog governs this capability.

- The team matches its own work to its members' commitments (Technical domain map, Project management); no catalog rule entry. Shows as the capability as a whole.
- `pt:catalog/policy/team-keeps-its-own-tmlu-records` (the Technical domain map states the same for this team): shows as guarantee 6 and in the Personal data column.

Guarantees 1 and 3 rest on Team Management 4 and the specification's scenarios.

## Related capabilities

Edges to capabilities of `tech:journey/graduate-and-developing-employee-placement`, and the Team work planning edge (tech-069).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/responsibility-allocation` | precedes | `tech:capability/commitment-matching` | Both are in stage 4, "Allocation of initial responsibilities"; `tech:journey/first-tmlu-agreement` puts the allocation (stage 1) before the matching (stage 5), and `tech:journey/team-work-planning-cycle` uses both in stage 3. Order only: no output of the allocation is a settled precondition here (open question 1) |
| `tech:capability/team-work-planning` | triggers | `tech:capability/commitment-matching` | The planned work is handed on to be matched to members' commitments (open register tech-069; replaces the "precedes or triggers" doubt) |

Not reported: an edge from `tech:capability/member-selection` or `tech:capability/consensus-decision-making` (stage 3, "Admission to membership"): admission by the team's consensus is what makes the person a member (Talent Development 7), and the order of the stages is already carried by Responsibility allocation. No edge to `tech:capability/mentor-capacity-monitoring` or `tech:capability/staffing-needs-planning` (stage 2): no source relates them to the matching.

## Links

- Capability entry: [`../capabilities/commitment-matching.md`](../capabilities/commitment-matching.md)
- Specification: [`../specifications/commitment-matching.feature`](../specifications/commitment-matching.feature)
- Rules: [The team keeps its own TMLU records](../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md)
- Decisions: Technical domain map, Decisions from review: "How does the Technical Team run itself?"; "Is placement in the team part of hiring a Technical Team member?" (5 December 2026).
- Cross-domain contracts it relies on: none exists, and none was written. The commitments come from Responsibilities & TMLUs and the planned work from Project management, both inside the Team Management domain; no context-map row is involved.

## Open questions

1. *Closed (Team Management 5):* at placement only first responsibilities are matched; the full match follows the first TMLU.
2. *Closed (Team Management 5):* unmatched work returns to Team work planning, then to the team, then to Staffing needs planning.
3. *Closed (Talent Development 7):* a person placed by the Management Team is a member only once the team admits the person by consensus; until then `tech.not-ready.person-not-a-team-member` applies.
4. What an AI agent may read of a TMLU to compare; TMLUs are confidential to the team.
5. *Closed (Team Management 4):* the member's agreement is the approval. Which role records it stays parked (Management open question 7).
6. *Closed (open register tech-067, 9 December 2026):* a match is "the team's own record"; no subdomain holds a separate record. Commitment matching keeps its home in Project management (Team Management 5). How long a match is kept is still not recorded.
7. Guarantee 6 has no scenario in the specification.
8. What happens to a match when the member's TMLU is revised: not recorded. When a member leaves, matching runs again after replanning (guarantee 7).
