---
id: tech:catalog/contract/commitment-matching
status: draft
steward: TBD
version: 0.1.0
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
---

# Commitment matching: capability contract

Promises the Technical Team's members that planned work is matched to a member's commitment only when that member has confirmed the match, that planned work no commitment covers is shown as unmatched, and that matching changes no TMLU and no allocation. It sits in **Project management** (Technical Team, Team Management domain). In `tech:journey/graduate-and-developing-employee-placement` (stage 4) it is used where a placed person's initial responsibilities are allocated. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The planned work | The work the team has planned, to be set against commitments | Project management (Work coordinator; `tech:capability/team-work-planning`) | no | always |
| The members' recorded commitments | What each member has committed to in the member's TMLU | Responsibilities & TMLUs (TMLU steward; graph, "source of members' commitments" and "Source of members' current TMLU commitments") | yes; held in the team's own TMLU records, in Responsibilities & TMLUs | always. What an AI agent may read of it is Open (open question 4) |
| The member's confirmation of a match | Confirmation given or not given | The member concerned (no role in the graph stands for a member) | yes; the team's own record, in Project management | to approve a match |
| The allocated commitments of a person with no TMLU yet | Which first responsibilities a placed person has taken | Responsibilities & TMLUs (`tech:catalog/contract/responsibility-allocation`, output "The allocated commitments, for planning") | yes | Open: whether they are matched at all before the first TMLU (open question 1) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A proposed match | That a piece of planned work fits a member's commitment, not yet confirmed | The member concerned and the Work coordinator | yes |
| The matches | Which planned work is matched to which member's commitment | Project management (Work coordinator), for planning and tracking the team's work | yes; the team's own record |
| The unmatched work | Which planned work no member's commitment covers | Project management (Work coordinator). Where it goes next is Open (open question 2) | no (proposed: it names the work, not a member) |

## Preconditions

1. The team has planned work to match (specification, Background; `tech:journey/team-work-planning-cycle`, "Drafting of the work plan" before "Matching of work to members' commitments").
2. The member whose commitment is matched is a member of the Technical Team with commitments recorded in the team's own TMLU records (specification, Background; graph description, "the commitments members have made in their TMLUs"). Open for a placed person who has no TMLU yet (open question 1) and for a person who arrives by placement alone (open question 3).
3. To approve a match: a match has been proposed and the member whose commitment it is has confirmed it ("Planned work is matched to a commitment the member confirms").

## Guarantees

1. Planned work is matched to a member's commitment only once the member has confirmed the match and the Work coordinator has approved it ("Planned work is matched to a commitment the member confirms"). Whether both are needed is Open (open question 5).
2. The matches are available to the Work coordinator for planning and tracking the team's work (same scenario).
3. A proposed match the member has not confirmed does not stand, and the matches already confirmed and approved stand ("A proposed match does not stand until the member has confirmed it").
4. Planned work that no member's recorded commitment covers is shown to the Work coordinator as unmatched, and no commitment is matched to it ("Planned work that no commitment covers is shown as unmatched").
5. It never changes a member's TMLU or the allocation of responsibilities ("Matching changes no TMLU and no allocation").
6. It keeps no TMLU record: the commitments are read from the team's own TMLU records (Technical domain map, "The team keeps its own TMLU records"; no scenario, see open question 7).

## Error behaviour

Codes with the prefix `tech` are defined in the Technical Team's [`errors.md`](errors.md). `tech.not-ready.person-not-a-team-member` and `tech.undecided.placement-or-own-selection` exist there; the other eight are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| There is no planned work to match | `tech.not-ready.no-planned-work-to-match` | Nothing is proposed or matched | Plan the work (Team work planning), then start again |
| The person is not a member of the Technical Team | `tech.not-ready.person-not-a-team-member` | Nothing is matched to the person | Wait until the person has joined the team as a member |
| The person arrived by the Management Team's placement alone and no rule says whether that makes the person a member | `tech.undecided.placement-or-own-selection` | Open | Stop and raise the open question (open question 3) |
| The member has no commitments recorded in the team's TMLU records | `tech.not-ready.commitments-not-recorded` | Nothing is matched to the member | Have the member's TMLU agreed and recorded (TMLU negotiation; TMLU record keeping) |
| Work is to be matched for a placed person whose first TMLU is not yet agreed, on the person's first responsibilities alone | `tech.undecided.commitment-match-before-first-tmlu` | Open | Stop and raise the open question (open question 1) |
| A match is to be approved and none has been proposed | `tech.not-ready.commitment-match-not-proposed` | Nothing is matched | Propose the match first |
| A match is to stand or be approved and the member whose commitment it is has not confirmed it | `tech.not-ready.commitment-match-not-confirmed-by-member` | That work is not matched to the member; the others stand (guarantee 3) | Put the proposed match to the member |
| A match is to stand and the Work coordinator has not approved it | `tech.not-ready.commitment-match-not-approved` | That work is not matched | Put the confirmed match to the Work coordinator |
| The matching is used to change a member's TMLU or the allocation of responsibilities | `tech.declined.tmlu-not-changed-by-matching` | The TMLU and the allocation are unchanged (guarantee 5) | TMLU negotiation or TMLU review for commitments; Responsibility allocation for responsibilities |
| Planned work is unmatched and something is to follow from that (replanning, a TMLU review, a consensus decision, a staffing need); no rule says what | `tech.undecided.unmatched-work-not-defined` | The work stays shown as unmatched | Stop and raise the open question (open question 2) |

## Rules enforced

No policy or invariant in the Technical Team's catalog governs this capability.

- The team matches its own work to its members' commitments (Technical domain map, Project management); no catalog rule entry. Shows as the capability as a whole.
- `pt:catalog/policy/team-keeps-its-own-tmlu-records` (the Technical domain map states the same for this team): shows as guarantee 6 and in the Personal data column.

Guarantees 1 and 3 rest on the graph's mode and mode reason, which are candidates.

## Related capabilities

Edges to capabilities of `tech:journey/graduate-and-developing-employee-placement` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/responsibility-allocation` | precedes | `tech:capability/commitment-matching` | Both are in stage 4, "Allocation of initial responsibilities"; `tech:journey/first-tmlu-agreement` puts the allocation (stage 1) before the matching (stage 5), and `tech:journey/team-work-planning-cycle` uses both in stage 3. Order only: no output of the allocation is a settled precondition here (open question 1) |

Not reported: an edge from `tech:capability/member-selection` or `tech:capability/consensus-decision-making` (stage 3, "Admission to membership"): whether admission is what makes the person a member is the open question of stage 2, and the order of the stages is already carried by Responsibility allocation. No edge to `tech:capability/mentor-capacity-monitoring` or `tech:capability/staffing-needs-planning` (stage 2): no source relates them to the matching.

## Links

- Capability entry: [`../capabilities/commitment-matching.md`](../capabilities/commitment-matching.md)
- Specification: [`../specifications/commitment-matching.feature`](../specifications/commitment-matching.feature)
- Rules: [The team keeps its own TMLU records](../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md)
- Decisions: Technical domain map, Decisions from review: "How does the Technical Team run itself?"; "Is placement in the team part of hiring a Technical Team member?" (5 December 2026).
- Cross-domain contracts it relies on: none exists, and none was written. The commitments come from Responsibilities & TMLUs and the planned work from Project management, both inside the Team Management domain; no context-map row is involved.

## Open questions

1. What is matched for a placed person who has no TMLU yet, and whether the capability belongs in stage 4 of the placement journey at all (entry, open question 1). The fourth input and precondition 2 wait on it.
2. What follows for planned work that no member's commitment covers (entry, open question 3).
3. Whether a person placed by the Management Team is a member on placement alone (journey stage 2, gap).
4. What an AI agent may read of a TMLU to compare; TMLUs are confidential to the team.
5. Whether the member's confirmation is the approval the mode asks for, or the Work coordinator also approves (entry, open question 4). Guarantee 1 takes both, as a proposal.
6. Where a match is recorded, and for how long.
7. Guarantee 6 has no scenario in the specification.
8. What happens to a match when the member's TMLU is revised, or the member leaves the team: not recorded.
