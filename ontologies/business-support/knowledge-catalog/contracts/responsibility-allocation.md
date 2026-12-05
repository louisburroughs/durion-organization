---
id: bss:catalog/contract/responsibility-allocation
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: bss:capability/responsibility-allocation
graph_nodes: [bss:capability/responsibility-allocation]
sources:
  - bss:catalog/capability/responsibility-allocation
  - bss:catalog/specification/responsibility-allocation
  - bss:catalog/contract/new-member-onboarding
  - bss:catalog/contract/tmlu-negotiation
  - bss:catalog/contract/member-departure-handover
  - bss:catalog/policy/access-follows-access-policy
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
---

# Responsibility allocation: capability contract

Promises a Business Support Team member and the rest of the team that a responsibility is allocated only to a member who has agreed to carry it, that people and not an AI agent decide it, and that the allocation is held where the negotiation of the member's TMLU and the team's work planning can rely on it. It sits in **Responsibilities & TMLUs** (Business Support Team, Team Management). In `bss:journey/new-member-onboarding` it is used at stage 3. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The member concerned | That the person is a member of the Business Support Team | Membership & hiring (Business Support membership coordinator), same domain | yes; held in Membership & hiring | always |
| That first responsibilities are due | That the new member has been introduced and passed on for the allocation of first responsibilities | Membership & hiring (`bss:capability/new-member-onboarding`, its contract's second output) | yes | when first responsibilities are allocated |
| The team's responsibilities | Which responsibilities the team has to carry | Open: no source names where the list comes from (open question 3) | no | Open |
| The current spread and gaps | Which member carries which responsibility, and which responsibility no member carries | Responsibilities & TMLUs (the team's own records) | yes; held in Responsibilities & TMLUs | always |
| The member's agreement | That the member agrees to carry the responsibility | The member concerned, in person (no role in the graph stands for a member) | yes | always, before an allocation is recorded |
| The rest of the team's agreement | That the rest of the team agrees the allocation | The team's members, in person. Whether this is a consensus decision is Open (open question 1) | yes | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The allocation | Which member has agreed to carry which responsibility | Responsibilities & TMLUs (Business Support TMLU record keeper; TMLU negotiation, `bss:capability/tmlu-negotiation`, its input "The member's allocated responsibilities") | yes; held in Responsibilities & TMLUs |
| The allocation, for work planning | Which member carries which responsibility | Project management (Business Support work coordinator; graph, "Matching of allocated responsibilities to the team's planned work") | yes |
| The responsibilities no member carries | Which responsibilities are not allocated | Business Support TMLU record keeper; Business Support work coordinator | no |

## Preconditions

1. The person to whom a responsibility is allocated is a member of the Business Support Team (specification, all scenarios, Given; for a new hire made true as `bss:catalog/contract/new-member-onboarding` precondition 1 records).
2. For first responsibilities: the new member has been passed on from onboarding for the allocation of first responsibilities ("A new member's first responsibilities are allocated by agreement", Given; `bss:catalog/contract/new-member-onboarding`, guarantee 1).

## Guarantees

1. A responsibility recorded as allocated is carried by a member who agreed to carry it, and the allocation is held in Responsibilities & TMLUs, where TMLU negotiation and work planning can rely on it ("A new member's first responsibilities are allocated by agreement").
2. Nothing is recorded as allocated to a member who has not agreed; the responsibility is shown as not allocated ("Nothing is allocated to a member who has not agreed to carry it"; graph mode reason, a candidate).
3. No AI agent decides or records an allocation; showing the current spread and gaps changes nothing ("No AI agent decides an allocation"; graph mode and mode reason, candidates).
4. The allocation negotiates and records no TMLU commitment: that is TMLU negotiation's and TMLU record keeping's ("An allocation negotiates no TMLU and grants no access"; `bss:journey/new-member-onboarding`, stages 3 and 4).
5. The allocation grants, moves and removes no access (same scenario; `bss:catalog/policy/access-follows-access-policy`).

## Error behaviour

Codes marked (exists) are in the team's [`errors.md`](errors.md); the others are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A responsibility is to be allocated to a person who is not a member of the Business Support Team | `bss.not-ready.own-allocation-person-not-a-team-member` | Nothing is allocated | Wait until the person has been handed to the team as its member |
| First responsibilities are to be allocated and the new member has not been passed on from onboarding | `bss.not-ready.own-new-member-not-passed-on-for-first-responsibilities` | Nothing is allocated | Have the new member introduced and passed on (New member onboarding), then start again |
| An allocation is to be recorded and the member has not agreed to carry the responsibility | `bss.not-ready.own-allocation-member-not-agreed` | Nothing is recorded; the responsibility is shown as not allocated (guarantee 2) | The member and the rest of the team agree, or another member takes it |
| An AI agent is to decide or record an allocation | `bss.not-permitted.own-responsibility-allocation-by-ai-agent` | Nothing is decided or recorded (guarantee 3) | The members act themselves |
| The allocation is asked to grant, move or remove access | `bss.declined.own-allocation-changes-no-access` | No access is changed (guarantee 5) | Take it to Identity & access management (Access provisioning, Access revocation) |
| It matters to the caller whether the allocation needs the team's consensus | `bss.undecided.own-allocation-consensus` | Open; nothing is recorded on the caller's assumption | Stop and raise the open question (open question 1) |
| No member agrees to take a responsibility | `bss.undecided.responsibility-no-member-takes` (exists) | Open; the responsibility stays not allocated and is shown so | Stop and raise the open question (open question 2) |
| The member and the rest of the team do not agree on the member's first responsibilities | `bss.undecided.own-first-responsibilities-not-agreed` | Open; nothing is recorded, and the first TMLU has no allocation to rely on | Stop and raise the open question (open question 2) |
| The list of the team's responsibilities is needed and no source says where it comes from | `bss.undecided.own-responsibilities-list-source` | Open | Stop and raise the open question (open question 3) |
| Responsibilities are to be returned to a member who comes back from a long absence | `bss.undecided.return-from-long-absence` (exists) | Open; the cover stands | Stop and raise the open question (open question 6) |

## Rules enforced

No policy or invariant in a catalog governs the allocation itself.

- `bss:catalog/policy/access-follows-access-policy`: guarantee 5 and the error `bss.declined.own-allocation-changes-no-access`.
- Business Support domain map, Responsibilities & TMLUs row: the capability as a whole.

Guarantees 2 and 3 rest on the graph's mode and mode reason, which are candidates.

## Related capabilities

Edges to capabilities of `bss:journey/new-member-onboarding` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/new-member-onboarding` | precedes | `bss:capability/responsibility-allocation` | Onboarding passes the new member on for the allocation of first responsibilities (its contract, guarantee 1; stage 2 before stage 3). Not `requires`: precondition 2 holds for first responsibilities only, and this capability is used in seven other journeys without onboarding |
| `bss:capability/responsibility-allocation` | precedes | `bss:capability/tmlu-negotiation` | Stage 3 before stage 4; the allocation is an input of the negotiation. Not `requires`: the TMLU negotiation contract declines to make it a precondition (its note under Preconditions and its open question 2) |
| `bss:capability/responsibility-allocation` | precedes | `bss:capability/team-work-planning` | Stage 3 before stage 5; the work coordinator matches allocated responsibilities to the team's planned work (graph, contributing role) |

Not reported: an edge to `bss:capability/work-to-commitment-matching` (it matches work to TMLU commitments, not to the allocation) or to `bss:capability/tmlu-record-keeping` (nothing of the allocation is shown to reach the TMLU record except through the negotiation).

## Links

- Capability entry: [`../capabilities/responsibility-allocation.md`](../capabilities/responsibility-allocation.md)
- Specification: [`../specifications/responsibility-allocation.feature`](../specifications/responsibility-allocation.feature)
- Rules: [`access-follows-access-policy`](../policies/access-follows-access-policy.md)
- Decisions: Business Support domain map, Decisions from review, "How does Business Support run itself?" and "Where does a team member's long absence sit?".
- Capability contracts it follows or feeds: [`new-member-onboarding.md`](new-member-onboarding.md), [`tmlu-negotiation.md`](tmlu-negotiation.md), [`member-departure-handover.md`](member-departure-handover.md).
- Cross-domain contracts it relies on: none exists, and none was written. Every hand-over stays inside Team Management, where the context map records no links yet.

## Open questions

1. Whether an allocation needs the team's consensus (`bss:journey/responsibility-reallocation`, stage 2, has one; the onboarding journey has none).
2. What happens when the member and the rest of the team do not agree, or no member takes a responsibility.
3. Where the list of the team's responsibilities comes from; no link to the service catalog is recorded.
4. In what record the allocation is kept, and whether it is anything apart from the member's TMLU.
5. Where this capability ends and Member departure handover starts when a member leaves or is on long absence.
6. How responsibilities are returned after a long absence.
7. Whether the hand-overs inside Team Management need an agreed message.
8. Guarantee 5 has a scenario but no source that an allocation was ever meant to carry access; it is stated so that nobody reads an allocation as an access grant.
