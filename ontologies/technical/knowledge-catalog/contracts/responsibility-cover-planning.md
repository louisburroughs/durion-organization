---
id: tech:catalog/contract/responsibility-cover-planning
status: accepted
steward: tech:role/tmlu-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/responsibility-cover-planning
graph_nodes: [tech:capability/responsibility-cover-planning]
sources:
  - tech:catalog/capability/responsibility-cover-planning
  - tech:catalog/specification/responsibility-cover-planning
  - mgmt:catalog/contract/common-need-identification
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 4)
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 7)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-024)
  - ontologies/management/domain-models/reviews/open-register-3/BOARD-ANSWERS.md (R-32)
  - mgmt:catalog/contract/workplace-technology-support-to-tech-responsibilities-tmlus-emergency-access
---

# Responsibility cover planning: capability contract

Promises the Technical Team that each responsibility, piece of knowledge or tool or sandbox access held by a single member ends with either a second member who has agreed to cover it or a recorded cover gap passed on as one that needs a new member; and that passing a gap on decides nothing about hiring. It sits in **Responsibilities & TMLUs** (Technical Team, Team Management domain) and is used at stage 1 of `tech:journey/member-hiring`, as the team's own addition to the stage. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The team's responsibilities and their holders | Which responsibilities and knowledge the team has, and which member holds each | Responsibilities & TMLUs (the team's own allocation and TMLU records) | yes; held in the team's own TMLU records | always |
| *Proposed.* Tool and sandbox access held by one member | Which tool or sandbox access only one member has | Open: no source names where this view comes from (open question 2) | yes | Open |
| That a member is on long absence | That a member is, or is expected to be, on long absence; never the reason | Payroll & benefits, Management Team (graph, "administration of the absent member's leave"). No context-map row; how the notice arrives is Open (open question 1) | yes; the leave record stays in Payroll & benefits | when a long absence starts it |
| The covering member's agreement | That the member who would cover agrees to take the cover on | Responsibilities & TMLUs (the member; no role in the graph stands for a member) | yes | always, before a cover arrangement is recorded |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The cover arrangement | Which member is able to cover which responsibility, knowledge or access | Responsibilities & TMLUs; Project management (Work coordinator, for the adjustment of planned work in a long absence) | yes; held in Responsibilities & TMLUs |
| The cover gap that needs a new member | Which responsibility, knowledge or access no present member can cover; *Proposed:* not the holder | Membership & hiring (Membership coordinator; graph, "destination of cover gaps that need a new member") | no |
| *Proposed.* Critical accounts with a single holder | Which critical accounts are held by one person or the team alone | Workplace technology & support, Management Team (graph, "break-glass access to critical accounts held by one person or one team"). What is passed is Open (open question 1) | Open |
| A request to use emergency (break-glass) access | Which critical account, that its holder is unavailable, and that the team's consensus authorises the request (guarantee 7) | Workplace technology & support, Management Team, on the two-way row of mgmt3-041, *Proposed:* as the Proposed event `tech:event/responsibility-cover-planning/emergency-access-requested` (mgmt5-071); the record of the use comes back as `mgmt:event/break-glass-access-custody/emergency-access-used`, taken in by `record-emergency-access-use` (mgmt5-008). Cross-domain contract: `mgmt:catalog/contract/workplace-technology-support-to-tech-responsibilities-tmlus-emergency-access` | yes |

## Preconditions

1. The team's responsibilities are allocated among its members and the allocation is recorded (specification, all scenarios, Given; made true in Responsibilities & TMLUs, `tech:capability/responsibility-allocation`).
2. Where the work starts from a long absence: the team knows that a member is, or is expected to be, on long absence ("In a long absence the team covers the responsibilities and does not administer the leave"; `tech:journey/long-absence-cover`, stage 1).

## Guarantees

1. Each single-holder dependency found ends with a recorded cover arrangement or a recorded cover gap ("A single-holder dependency gets a second member able to cover it"; "A cover gap no present member can cover is passed on as one that needs a new member"; `tech:journey/single-holder-cover-review`, outcome).
2. No cover arrangement is recorded until the member who would cover has agreed to take it on ("No cover arrangement takes effect without the covering member's agreement"; graph mode reason, a candidate).
3. The members' agreement is the approval of a cover arrangement: no role holder approves it as well, and a disagreement goes to the team ("A single-holder dependency gets a second member able to cover it"; "A disagreement over a proposed cover arrangement goes to the team"; Team Management 4).
4. A cover gap no present member can cover is recorded once and, in the same act, passed to Membership & hiring as a cover gap that needs a new member (Team Management 4); nobody confirms it first and no separate approval comes between the recording and its arrival in Membership & hiring (Management steward survey, Team Management 7). Passing it states no staffing need, opens no vacancy and decides nothing: the need, the team's own budget check and the consensus on opening a vacancy follow, in that order ("A cover gap no present member can cover is passed on as one that needs a new member"; Management domain map, Decisions from review, 5 December 2026).
5. In a long absence the absent member's responsibilities are reallocated and covered in the team, and the capability never administers the leave or holds the reason for the absence ("In a long absence the team covers the responsibilities and does not administer the leave"; Technical domain map, Decisions from review, "Where does a team member's long absence sit?").
6. It holds no emergency access to critical accounts: that is held in Workplace technology & support (entry, Exceptions; graph relation).
7. When a member who holds a critical account is absent or has left and the cover plan needs the account, the team may ask Workplace technology & support to use emergency (break-glass) access. The team's responsibilities role asks; the team's consensus, recorded by its Consensus facilitator, authorises, never the role that asks; the Access administrator carries it out; the record of the use comes back (R-32; Technical context map, row of mgmt3-041; fourth open register, tech4-024). The request carries no credentials and never the reason for an absence.

## Error behaviour

Codes with the prefix `tech` are defined in the Technical Team's [`errors.md`](errors.md); the four below were new with this contract. `tech.not-ready.cover-not-approved` is no longer used here (Team Management 4).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The team's responsibilities and their holders are not recorded | `tech.not-ready.responsibilities-not-recorded` | No cover arrangement and no cover gap is recorded | Have the responsibilities allocated and recorded (Responsibility allocation), then start again |
| The member who would cover has not agreed | `tech.not-ready.cover-not-agreed` | No cover arrangement is recorded; the dependency stays a single-holder one | Ask the member, or propose another member; a disagreement goes to the team. *Proposed:* What follows when the team does not settle it and nobody else can cover is Open (open question 5) |
| *Proposed.* Cover is asked for an absence and no source says whether it is a long absence | `tech.undecided.long-absence-not-defined` | Open: no length is defined | Stop and raise the open question (entry, open question 4) |
| *Proposed.* Notice of a leave would have to carry personal or medical detail to reach the team | `tech.undecided.absence-notice-route` | Open; no such detail is taken in | Stop and raise the open question (entry, open question 5) |

## Rules enforced

No policy or invariant in a catalog governs this capability. The guarantees rest on recorded decisions, cited above, and on the graph's candidate mode:

- Technical and Management domain maps, Decisions from review, "Where does a team member's long absence sit?": precondition 2 and guarantee 5.
- Technical and Management domain maps, Decisions from review, "Who holds the company-wide view of key-person dependency?": the capability as a whole (each team manages its own).
- Management domain map, Decisions from review, 5 December 2026 (order of need, budget check and consensus to open): guarantee 4.

Guarantees 2 and 3 rest on the Technical decisions from the steward survey, Team Management 4 (7 December 2026); no catalog rule stands behind them.

## Related capabilities

Edges to capabilities of `tech:journey/member-hiring` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/responsibility-cover-planning` | triggers | `tech:capability/staffing-needs-planning` | Guarantee 4: a cover gap that needs a new member is passed to Membership & hiring, where the staffing need is worked out (graph relation "destination of cover gaps that need a new member"; `tech:journey/single-holder-cover-review`, stage 4; `tech:journey/member-hiring`, trigger and "Comes from"). Only where a gap needs a new member; Staffing needs planning also starts without one |

No edge to `tech:capability/mentor-capacity-monitoring`, the other capability of stage 1: no source relates the two.

## Links

- Capability entry: [`../capabilities/responsibility-cover-planning.md`](../capabilities/responsibility-cover-planning.md)
- Specification: [`../specifications/responsibility-cover-planning.feature`](../specifications/responsibility-cover-planning.feature)
- Rules: none in a catalog (see Rules enforced).
- Decisions: Technical Team domain map and Management domain map, Decisions from review: "Who holds the company-wide view of key-person dependency?"; "Where does a team member's long absence sit?". Management domain map, Decisions from review (5 December 2026): the order of need, budget check and consensus to open; the deliberate differences from the common shape.
- Slot it works alongside: [Need identification (common)](../../../management/knowledge-catalog/contracts/common-need-identification.md), filled in this team by Staffing needs planning.
- Cross-domain contracts it relies on: [`workplace-technology-support-to-tech-responsibilities-tmlus-emergency-access`](../../../management/knowledge-catalog/contracts/workplace-technology-support-to-tech-responsibilities-tmlus-emergency-access.md) (the break-glass row, mgmt4-018; mgmt5-008); the long-absence row has none (open question 1). The hand-over of a cover gap to Membership & hiring stays inside the Team Management domain.

## Open questions

1. *Narrowed:* the Technical context map now carries the fact of a long absence from Payroll & benefits and the two-way break-glass row with Workplace technology & support (mgmt3-041); the request is designed (guarantee 7; tech4-024). The break-glass row's cross-domain contract is written (mgmt4-018); the request goes out as a Proposed event and the use comes back as `emergency-access-used` (fifth open register, mgmt5-008, mgmt5-071). The long-absence row has none. What list of single-holder critical accounts is passed is still Open.
2. Where the view of tool and sandbox access held by one member comes from, and who gives the covering member the access.
3. *Closed (Team Management 4):* no role holder's approval; the members' agreement is the approval. Which role records it stays parked (Management open question 7).
4. What counts as a long absence.
5. What happens when the member asked does not agree, the team does not settle it, and nobody else can cover.
6. What makes a cover gap one that needs a new member rather than one closed by reallocation.
7. Whether a cover arrangement revises the covering member's TMLU, and how the hand-back on return is recorded (`tech:journey/long-absence-cover`, stages 4 and 6).
8. Leave law: none is stated. US federal law first, then the states involved, which are not listed; Canada differs by province. The RAG holds no source on leave, or on what an employer may tell a team about a member's absence.
