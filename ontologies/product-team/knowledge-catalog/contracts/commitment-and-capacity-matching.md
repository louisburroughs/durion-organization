---
id: pt:catalog/contract/commitment-and-capacity-matching
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: pt:capability/commitment-and-capacity-matching
graph_nodes: [pt:capability/commitment-and-capacity-matching]
sources:
  - pt:catalog/capability/commitment-and-capacity-matching
  - pt:catalog/specification/commitment-and-capacity-matching
  - pt:catalog/policy/team-keeps-its-own-tmlu-records
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/responsibility-allocation
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 17)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 6)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 7)
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 9)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-039)
---

# Commitment and capacity matching: capability contract

Promises a Product Team's members that planned work is matched to a member's commitment only when that member has accepted the match, that planned work no commitment covers is shown as unmatched, and that matching changes no TMLU and no allocation. It sits in **Project management** (Product Team, Management domain). Written for `pt:journey/operating-budget-setting`, stage 2; what that stage takes from the capability is not recorded, so the contract promises nothing about cost (open question 1). The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The planned work | The work the team has planned, to be set against commitments | Project management (Work coordinator; the candidate capability Work planning) | no | always |
| Who does what | Which member holds which responsibility | Responsibilities & TMLUs (context map, "who does what"; [`responsibility-allocation`](responsibility-allocation.md), output "Who does what") | yes; the team's own record, in Responsibilities & TMLUs | always |
| The members' recorded commitments | What each member has committed to | Responsibilities & TMLUs (TMLU steward; graph, "source of who does what") | yes; held in the team's own TMLU records | always. What an AI agent may read of it is Open (open question 5) |
| The member's acceptance of a match | Acceptance given or not given | The member concerned (no role in the graph stands for a member) | yes; the team's own record, in Project management | to approve a match |
| A member's capacity | Open: no source says what it is or where it is read from (open question 2) | Open | Open | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A proposed match | That a piece of planned work fits a member's commitment, not yet accepted | The member concerned and the Work coordinator | yes |
| The matches | Which planned work is matched to which member's commitment | Project management (Work coordinator), for planning and tracking the team's work | yes; the team's own record |
| The unmatched work | Which planned work no member's commitment covers | Project management (Work coordinator). Where it goes next is Open (open question 3) | no (*Proposed:* it names the work, not a member) |
| What the forecast takes from the matching | The people the planned work needs; what exactly passes is Open (open question 1) | Revenue and cost forecasting, Team budget & P&L (`pt:capability/revenue-and-cost-forecasting`), never Operating budget planning directly (steward survey, Finance 6). No context-map row links Project management with Team budget & P&L | Open |

## Preconditions

1. The team has planned work to match (specification, Background; `pt:journey/work-planning-cycle`, "Planning of the work" before "Matching of work to members' commitments"). Work that lands on the team from another journey is not taken directly: it enters through Work planning, or Mandatory change planning for a declared change, and is matched only once it is planned work (steward survey, Management 17, 7 December 2026).
2. The member whose commitment is matched has commitments recorded in the team's own TMLU records (scenario "Planned work is matched to a commitment the member accepts", first Given; [`team-keeps-its-own-tmlu-records`](../policies/team-keeps-its-own-tmlu-records.md), point 1).
3. To approve a match: a match has been proposed and the member whose commitment it is has accepted it (same scenario; graph mode reason, a candidate).

## Guarantees

1. Planned work is matched to a member's commitment only once the member has accepted the match (and, for a cover arrangement, the covering member); the member's agreement is the approval, and a disagreement goes to the team ("Planned work is matched to a commitment the member accepts"; conflict 9, `OUTCOME.md`).
2. The matches are available for planning and tracking the team's work (same scenario).
3. A proposed match the member has not accepted does not stand, and the matches already accepted stand ("A proposed match does not stand until the member has accepted it").
4. Planned work that no member's recorded commitment covers is shown to the Work coordinator as unmatched, and no commitment is matched to it ("Planned work that no commitment covers is shown as unmatched").
5. It never changes a member's TMLU or the allocation of responsibilities ("Matching changes no TMLU and no allocation").
6. It keeps no TMLU record and copies no content of a TMLU: the commitments are read from the team's own TMLU records ([`team-keeps-its-own-tmlu-records`](../policies/team-keeps-its-own-tmlu-records.md), points 1 and 4; no scenario, see open question 9).
7. It states no cost and sets no budget: what it yields for the budget feeds Revenue and cost forecasting, never Operating budget planning directly, and nothing it matches commits spend until the agreed budget holds it (steward survey, Finance 6 and 7; no scenario). What exactly passes is open (open question 1).
8. The matches are not agreed by consensus: they stand on the member's agreement. The Work coordinator's approval is optional recording only and overrides no member's agreement. Finance 7 (plans that shape spending stand on the accountable role's approval) applies only where a match changes spending; only the budget and any change to it are agreed by consensus (conflict 9, `OUTCOME.md`; steward survey, Finance 7; no scenario).

## Error behaviour

Codes with the prefix `pt` belong in the Product Team's [`errors.md`](errors.md). All ten are new with this contract and are proposed in the run's notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| There is no planned work to match | `pt.not-ready.no-planned-work-to-match` | Nothing is proposed or matched | Plan the work (Work planning), then start again |
| The member has no commitments recorded in the team's TMLU records | `pt.not-ready.commitments-not-recorded` | Nothing is matched to the member | Have the member's TMLU negotiated and recorded (TMLU negotiation) |
| A match is to be approved and none has been proposed | `pt.not-ready.commitment-match-not-proposed` | Nothing is matched | Propose the match first |
| A match is to stand or be approved and the member whose commitment it is has not accepted it | `pt.not-ready.commitment-match-not-accepted-by-member` | That work is not matched to the member; the others stand (guarantee 3) | Put the proposed match to the member |
| A match is to stand and the Work coordinator has not approved it | `pt.not-ready.commitment-match-not-approved` | No longer raised (conflict 9): the match stands on the member's agreement and the coordinator's approval is optional recording | None; the code is not used by this contract |
| Matches are looked for and none is recorded for the planned work | `pt.not-found.commitment-match-not-found` | Nothing is returned | Have the matches proposed |
| The matching is used to change a member's TMLU or the allocation of responsibilities | `pt.declined.tmlu-not-changed-by-matching` | The TMLU and the allocation are unchanged (guarantee 5) | TMLU negotiation or TMLU review for commitments; Responsibility allocation for responsibilities |
| Planned work is unmatched and something is to follow from that; no rule says what | `pt.undecided.unmatched-work-not-defined` | The work stays shown as unmatched | Stop and raise the open question (open question 3) |
| A member's capacity is needed to match or to refuse a match; no source says what capacity is | `pt.undecided.member-capacity-not-defined` | Nothing is matched on capacity; matches on recorded commitments stand | Stop and raise the open question (open question 2) |
| The matching is asked for people costs, or for what passes to the forecast | `pt.undecided.budget-input-from-matching` | No cost is stated; nothing passes to Operating budget planning directly, and nothing passes to Revenue and cost forecasting until what passes is recorded (guarantee 7) | Stop and raise the open question (open question 1) |

## Rules enforced

- `pt:catalog/policy/team-keeps-its-own-tmlu-records`: guarantees 5 and 6, and the Personal data column.
- `pt:catalog/invariant/consensus-not-voting`: the matching decides no collective matter; shows as guarantee 4 (unmatched work is shown, not settled).
- "The team manages its own projects; there is no project manager role above it" (domain map, Project management); no catalog rule entry. Shows as the capability as a whole.

Guarantees 1 and 3 rest on the graph's mode and mode reason, which are candidates.

## Related capabilities

Edges to capabilities of `pt:journey/operating-budget-setting` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/roadmap-prioritization` | precedes | `pt:capability/commitment-and-capacity-matching` | Stage 1 before stage 2; the context map carries "roadmap items" from Product roadmap & improvement to Project management. Order only: the planned work is made in Work planning, which this journey does not use |
| `pt:capability/commitment-and-capacity-matching` | parallel_with | `bss:capability/team-usage-reporting` | Both are in stage 2; no source orders them or relates them |
| `pt:capability/commitment-and-capacity-matching` | precedes | `pt:capability/revenue-and-cost-forecasting` | People inputs reach the draft budget through the forecast, and Operating budget planning requires only the forecast (Product Team steward survey, Finance 6). Replaces the earlier `precedes` to `pt:capability/operating-budget-planning`. Order only |

Not reported: an edge to `pt:capability/operating-budget-planning` (Finance 6: the matching reaches it only through the forecast), `pt:capability/revenue-expectation-forecasting` or `pt:capability/capacity-and-cost-planning` (stage 1; the last is production capacity, in DevOps): no source relates them to the matching. No edge to the Business Support advice of stage 3.

## Links

- Capability entry: [`../capabilities/commitment-and-capacity-matching.md`](../capabilities/commitment-and-capacity-matching.md)
- Specification: [`../specifications/commitment-and-capacity-matching.feature`](../specifications/commitment-and-capacity-matching.feature)
- Rules: [`../policies/team-keeps-its-own-tmlu-records.md`](../policies/team-keeps-its-own-tmlu-records.md); [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md)
- Decisions: Product Team domain map, Management domain, "Project management" ("The team manages its own projects; there is no project manager role above it"). No "Decisions from review" row concerns the matching.
- Cross-domain contracts it relies on: none exists, and none was written. "Who does what" arrives from Responsibilities & TMLUs inside the Management domain. No context-map row carries anything from Project management to Team budget & P&L (Finance), so no cross-domain contract could be written for the budget journey.

## Open questions

1. Settled in part: what the matching yields feeds Revenue and cost forecasting, not the budget directly (steward survey, Finance 6). Still open: what exactly passes (the people the planned work needs, their cost, or a check of capacity), from which role, and over which link. The last error row waits on it. How people are costed is already open in [`operating-budget-planning`](operating-budget-planning.md) (open question 3) and needs agreement from `pt-finance`, `mgmt-human-resources` and `mgmt-finance-investor-relations`.
2. What a member's capacity is, how it is measured and where it is read from.
3. What follows for planned work that no member's commitment covers.
4. Settled (conflict 9, `OUTCOME.md`, 9 December 2026): the member's agreement is the approval, as in the Technical Team (Technical steward survey, Team Management 4); the Work coordinator's approval is optional recording. Which role records a match is still open (question 7). The approval is recorded as the operation's approval with the approver stated as "the member concerned" (and the covering member's, for a cover arrangement) and no role id; the mode stays ai-led-human-approved (open register, pt-039). A role id for a team member as such is a role question (R), parked.
5. What an AI agent may read of a TMLU to compare.
6. How notice of a leave or a long absence reaches the team for planning (`mgmt:journey/leave-request`, stage 3); no context-map row carries it.
7. Where a match is recorded, and for how long.
8. What happens to a match when the member's TMLU is revised, or the member leaves the team.
9. Guarantees 6 and 7 have no scenario in the specification.
