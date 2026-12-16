---
id: bss:catalog/contract/team-work-planning
status: accepted
steward: bss:role/bss-work-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/team-work-planning
graph_nodes: [bss:capability/team-work-planning]
sources:
  - bss:catalog/capability/team-work-planning
  - bss:catalog/specification/team-work-planning
  - bss:catalog/contract/responsibility-allocation
  - bss:catalog/contract/tmlu-negotiation
  - bss:catalog/contract/team-capacity-planning
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 4)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 7)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 8)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 10)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-001)
---

# Team work planning: capability contract

Promises the Business Support Team that it has one current work plan, that a draft or a revision changes nothing until the team has agreed it by consensus, and that the plan allocates no responsibility and changes no TMLU commitment. It sits in **Project management** (Business Support Team, Team Management). In `bss:journey/new-member-onboarding` it is used at stage 6 (stage 5 before the needs stage was inserted; open register 2, bss2-001). The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The team's work items and expected demand | What work the team has to do and what demand it expects for its services | *Proposed:* Open: `bss:journey/team-work-planning-cycle`, stage 1, names Service request intake, Team usage reporting and Team capacity planning; no context-map row brings them to Project management (open question 1) | no | always |
| The allocation of responsibilities | Which member carries which responsibility | Responsibilities & TMLUs (`bss:capability/responsibility-allocation`, its second output) | yes; held in Responsibilities & TMLUs | always |
| That a member's TMLU is recorded or revised | A fact about the record, never its content | Responsibilities & TMLUs (`bss:capability/tmlu-record-keeping`, fact about a record; `bss:catalog/contract/tmlu-negotiation`, second output) | yes | when a member is included or a TMLU changes |
| The result of matching work to commitments | Which planned work is matched to a member who confirmed it, and which is unmatched | Project management (`bss:capability/work-to-commitment-matching`) | yes | after the plan is agreed: work is planned first, then matched (steward survey, Team Management 8); used when the plan is next revised |
| That a member is leaving or absent | That the member will not be doing work for a time or any longer; never the reason | Responsibilities & TMLUs (`bss:capability/member-departure-handover`, third output). *Proposed:* For a leave, Open | yes | when a departure or absence changes the plan |
| The team's agreement | That the team has agreed the draft or revised plan by consensus (steward survey, Team Management 4) | Consensus decisions & escalation (Consensus decision-making); the Business Support work coordinator confirms that the record matches what the team agreed | no | always, before a plan takes effect |
| That spending diverges from the operating budget | That actual spending diverges from the agreed operating budget; never a member's own spending | Team budget & profit-share allocation (`bss:capability/budget-to-actuals-tracking`) | no | when the plan is adjusted for a divergence (steward survey, Team Management 10) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The draft or revised plan | The proposed plan of the team's work | The team, for its consensus (Consensus decisions & escalation) | yes |
| The team's current work plan | Which work the team plans, and which member is planned to do it | Project management (Work-to-commitment matching; Progress tracking); the team's members | yes; held in Project management |
| A divergence between work and commitments | That planned work and a member's commitments diverge; never the commitments' content. Only shown: any member may raise a missed commitment in TMLU review (steward survey, Team Management 7) | The team's members; Responsibilities & TMLUs when a member raises it (`bss:journey/team-work-planning-cycle`, stage 5) | yes |

## Preconditions

1. The team's work items and expected demand are set out ("A drafted work plan becomes the team's plan when the team agrees it", Given; `bss:journey/team-work-planning-cycle`, stage 1). Which capability sets them out for Project management is Open (open question 1).
2. For the team's agreement: a draft or revised plan has been proposed (same scenario, Given).

That a new member has agreed first responsibilities and has a recorded first TMLU is the order `bss:journey/new-member-onboarding` gives (stages 4 and 5 before stage 6) and the Given of "A new member is included in the team's work plan". It is not written as a precondition: no source makes it a condition of planning work for a member.

## Guarantees

1. A plan the team has agreed by consensus is the team's current work plan, and progress can be tracked against it ("A drafted work plan becomes the team's plan when the team agrees it"; `bss:journey/team-work-planning-cycle`, outcome; steward survey, Team Management 4).
2. A draft or a revision changes nothing until the team has agreed it by consensus; the work coordinator's confirmation alone does not make it stand, and the current plan stands ("A draft changes nothing until the team has agreed it"; steward survey, Team Management 4).
3. Once the team agrees a revised plan that includes work for a new member, the team's current plan includes the member ("A new member is included in the team's work plan"; `bss:journey/new-member-onboarding`, stage 6).
4. The plan allocates no responsibility and changes no TMLU commitment; a divergence between work and commitments is only shown, for any member to raise in the review of the member's TMLU ("The plan changes no responsibility and no TMLU commitment"; `bss:journey/team-work-planning-cycle`, stage 5; steward survey, Team Management 7).
5. The plan holds nothing of the content of a TMLU and no reason for an absence (entry, Personal data; *Proposed* shape; no scenario).
6. Work is planned before it is matched: matching starts from the agreed plan, and no work is matched that is not in it ("Work is planned before it is matched to commitments"; steward survey, Team Management 8).
7. When spending diverges from the operating budget, the work plan is adjusted under the same planning agreement (the team's consensus), and the plan never changes the operating budget itself ("The work plan is adjusted when spending diverges from the operating budget"; steward survey, Team Management 10).

## Error behaviour

All codes below are new with this contract, except where marked (exists).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A plan is to be drafted and the team's work items and expected demand are not set out | `bss.not-ready.own-work-items-not-set-out` | No plan is drafted | Have them gathered, then start again. Which capability sets them out is Open (open question 1) |
| A plan is to take effect and the team has not agreed the draft or revision by consensus | `bss.not-ready.own-work-plan-not-approved` | The current plan stands (guarantee 2) | Put the draft to the team's consensus decision |
| *Proposed.* A plan is asked for and the team has no current work plan | `bss.not-found.own-work-plan-not-found` | Nothing changes | Have a plan drafted and agreed by the team |
| The plan is asked to allocate a responsibility or to change a TMLU commitment | `bss.declined.own-work-plan-changes-no-commitment` | No responsibility is allocated and no commitment changed (guarantee 4) | Take it to Responsibility allocation, or to TMLU review and TMLU negotiation |
| *Proposed.* The team's available capacity is needed for the draft and is not set out | `bss.not-ready.team-capacity-not-set-out` (exists) | No draft relies on an assumed capacity | Have it set out in Project management (Team capacity planning) |
| *Proposed.* A leave or an absence is to be planned around, and no source says how its notice reaches work planning | `bss.undecided.departure-or-absence-notice-to-team` (exists) | Open; no reason for an absence is taken in | Stop and raise the open question |

## Rules enforced

No policy or invariant in a catalog governs this capability. Guarantees 1 and 2 rest on the steward survey, Team Management 4; guarantee 6 on Team Management 8; guarantee 7 on Team Management 10. Guarantee 4 rests on the domain map's split between Project management and Responsibilities & TMLUs and on the planning cycle's stage 5.

## Related capabilities

Edges to capabilities of `bss:journey/new-member-onboarding` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/tmlu-negotiation` | precedes | `bss:capability/team-work-planning` | Stage 5 before stage 6; the fact that the negotiation has concluded goes to the work coordinator (TMLU negotiation contract, second output). Mere order: no precondition here rests on it |

The edge `bss:capability/responsibility-allocation` precedes `bss:capability/team-work-planning` is reported in the allocation contract. The edge `bss:capability/work-to-commitment-matching` requires `bss:capability/team-work-planning` is reported in the matching contract (planned work must be set out before it can be matched).

## Links

- Capability entry: [`../capabilities/team-work-planning.md`](../capabilities/team-work-planning.md)
- Specification: [`../specifications/team-work-planning.feature`](../specifications/team-work-planning.feature)
- Rules: none in a catalog.
- Decisions: Business Support domain map, Decisions from review, "How does Business Support run itself?".
- Capability contracts it follows or feeds: [`responsibility-allocation.md`](responsibility-allocation.md), [`tmlu-negotiation.md`](tmlu-negotiation.md), [`work-to-commitment-matching.md`](work-to-commitment-matching.md), [`team-capacity-planning.md`](team-capacity-planning.md).
- Cross-domain contracts it relies on: none exists, and none was written. No context-map row links Project management with Service Management or with any other domain.

## Open questions

1. No context-map row brings work items or demand to Project management from Service Management; the first input rests on a journey only.
2. Settled; no longer open: the team agrees its plan by consensus and the work coordinator confirms the record (steward survey, Team Management 4).
3. The planning period and its cadence.
4. Settled; no longer open: work is planned first, then matched (guarantee 6; steward survey, Team Management 8).
5. What the plan may hold about a member, and whether an AI agent drafting it may read members' commitments.
6. Whether the hand-overs inside Team Management need an agreed message.
7. Guarantee 5 has no scenario.
8. Settled: the graph holds `bss:capability/budget-to-actuals-tracking` triggers this capability (guarantee 7).
