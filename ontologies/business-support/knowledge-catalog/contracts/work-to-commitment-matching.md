---
id: bss:catalog/contract/work-to-commitment-matching
status: accepted
steward: bss:role/bss-work-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/work-to-commitment-matching
graph_nodes: [bss:capability/work-to-commitment-matching]
sources:
  - bss:catalog/capability/work-to-commitment-matching
  - bss:catalog/specification/work-to-commitment-matching
  - bss:catalog/contract/team-work-planning
  - bss:catalog/contract/tmlu-record-keeping
  - bss:catalog/policy/business-support-team-keeps-its-own-tmlu-records
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 8)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-060)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-001)
---

# Work-to-commitment matching: capability contract

Promises a Business Support Team member that no planned work is recorded as matched to the member unless the member has accepted it within the plan the team agreed, that matching reads only facts about the member's commitments, never the TMLU's content, and promises the team that work no commitment covers is shown, not hidden, and that matching changes no commitment. It sits in **Project management** (Business Support Team, Team Management). In `bss:journey/new-member-onboarding` it is used at stage 6 (stage 5 before the needs stage was inserted; open register 2, bss2-001). The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The planned work | Which work the team plans, and which member is planned to do it | Project management (`bss:capability/team-work-planning`, the plan the team agreed by consensus; steward survey, Team Management 8) | yes; held in Project management | always |
| The members' commitment facts | Facts about members' commitments only: capacity, availability and the names of the team responsibilities the member holds or covers; never the content of a TMLU (steward survey, Team Management 8; The Board, P-09, 10 December 2026) | Responsibilities & TMLUs (`bss:capability/tmlu-record-keeping`; graph, "source of members' commitments"; Business Support TMLU record keeper) | yes; held in the team's own TMLU records | always |
| The member's acceptance | That the member accepts the work assigned within the agreed plan | The member concerned, in person (no role in the graph stands for a member) | yes | always, before a match is recorded |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The matched work | Which planned work is matched to which member, who accepted it | Project management (Team work planning; Progress tracking; Business Support work coordinator) | yes; held in Project management |
| Evidence of delivered work | Which matched work a member delivered, as evidence for the member's TMLU review | Business Support TMLU record keeper, in Responsibilities & TMLUs (steward survey, Team Management 8) | yes |
| The unmatched work | Which planned work no member's commitments cover, or no member has accepted; never a commitment's content | Business Support work coordinator; *Proposed:* Business Support TMLU record keeper (for TMLU review); Membership & hiring (graph, the work coordinator's "View of where the team's work exceeds members' commitments", to Staffing needs identification) | no |

## Preconditions

1. The work to be matched is set out in the work plan the team agreed by consensus; a draft is not enough ("Matching runs only on a plan the team has agreed"; made true by `bss:capability/team-work-planning`; steward survey, Team Management 8).
2. The commitments of the member concerned are recorded in the team's own TMLU records ("Work planned for a new member is matched to the member's first TMLU", Given; made true by `bss:capability/tmlu-record-keeping`, guarantee 1 of its contract).

## Guarantees

1. Work recorded as matched is matched to a member who accepted it within the agreed plan; the match stands on that acceptance, with no further approval ("Work planned for a new member is matched to the member's first TMLU"; steward survey, Team Management 8).
2. No match is recorded without the member's acceptance; the work is shown as unmatched ("No match is recorded without the member's acceptance").
3. Planned work that no member's recorded commitments cover is shown as unmatched to the Business Support work coordinator ("Work that no member's commitments cover is shown as unmatched and changes no commitment").
4. Matching changes no TMLU commitment and states no staffing need (same scenario; domain map, Responsibilities & TMLUs and Membership & hiring rows).
5. Matching keeps no TMLU record and passes no content of a TMLU on: its outputs name work and members, never a commitment's content (`bss:catalog/policy/business-support-team-keeps-its-own-tmlu-records`, points 1 and 4, the latter *Proposed* there; "A proposed match reads commitment facts only").
6. Matching, and an AI agent proposing a match, reads only facts about members' commitments (capacity, availability and the names of the team responsibilities the member holds or covers; names only, never what was committed or how well), never the content of a TMLU ("A proposed match reads commitment facts only"; steward survey, Team Management 8; The Board, P-09, 10 December 2026). An AI agent reads them only through `read-commitment-facts` of `bss:capability/tmlu-record-keeping`, under an access grant limited to that operation and recorded in Identity & access management (open register 2, bss2-060).
7. Evidence of delivered work goes to the Business Support TMLU record keeper, in Responsibilities & TMLUs (steward survey, Team Management 8; no scenario).

## Error behaviour

All codes below are new with this contract, except where marked. `bss.not-ready.own-matching-not-approved` and `bss.undecided.own-planning-and-matching-order` are no longer used here (steward survey, Team Management 8).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Work is to be matched and it is not set out in the work plan the team agreed (a draft is not enough) | `bss.not-ready.own-planned-work-not-set-out` | Nothing is matched | Have the work planned and the plan agreed (Team work planning), then start again |
| Work is to be matched to a member whose commitments are not recorded in the team's own TMLU records | `bss.not-ready.own-member-commitments-not-recorded` | Nothing is matched to that member | Have the member's TMLU negotiated and recorded (TMLU negotiation, TMLU record keeping) |
| A match is to be recorded and the member has not accepted the work assigned | `bss.not-ready.own-matching-member-not-confirmed` | No match is recorded; the work is shown as unmatched (guarantee 2) | Ask the member. *Proposed:* What happens when the member does not accept is Open (open question 3) |
| Matching is asked to change a commitment, or to state a staffing need | `bss.declined.own-matching-changes-no-commitment` | No commitment is changed and no need stated (guarantee 4) | Take it to TMLU review and TMLU negotiation, or to Staffing needs identification |
| Matching, or an AI agent proposing a match, asks for the content of a member's TMLU | `bss.not-permitted.own-tmlu-content-stays-in-team-records` (exists) | Nothing of the TMLU's content is read; only commitment facts are (guarantee 6) | Use the commitment facts (capacity, availability, names of responsibilities held or covered; P-09) |
| *Proposed.* It matters to the caller what follows for unmatched work | `bss.undecided.own-unmatched-work-next-step` | Open; the work stays shown as unmatched | Stop and raise the open question (open question 4) |

## Rules enforced

- `bss:catalog/policy/business-support-team-keeps-its-own-tmlu-records`: guarantee 5 and the Personal data columns.

Guarantees 1, 2, 6 and 7 rest on the steward survey, Team Management 8 (7 December 2026). Guarantee 4 rests on the domain map's rows for Responsibilities & TMLUs and Membership & hiring.

## Related capabilities

Edges to capabilities of `bss:journey/new-member-onboarding` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/work-to-commitment-matching` | requires | `bss:capability/tmlu-record-keeping` | Precondition 2: the member's commitments are recorded in the team's own TMLU records only because record keeping recorded them (its contract, guarantee 1; graph, "source of members' commitments"; stage 5 before stage 6) |
| `bss:capability/work-to-commitment-matching` | requires | `bss:capability/team-work-planning` | Precondition 1: the work to be matched is set out only because planning set it out (`bss:journey/team-work-planning-cycle`, stage 2 before stage 3). In the onboarding journey both are in stage 6; work is planned and the plan agreed first, then matched (steward survey, Team Management 8) |

No edge to `bss:capability/tmlu-negotiation` or `bss:capability/responsibility-allocation`: matching reads recorded commitments, not the negotiation or the allocation.

## Links

- Capability entry: [`../capabilities/work-to-commitment-matching.md`](../capabilities/work-to-commitment-matching.md)
- Specification: [`../specifications/work-to-commitment-matching.feature`](../specifications/work-to-commitment-matching.feature)
- Rules: [`business-support-team-keeps-its-own-tmlu-records`](../policies/business-support-team-keeps-its-own-tmlu-records.md)
- Decisions: Business Support domain map, Decisions from review, "Who keeps TMLU records?" and "How does Business Support run itself?".
- Capability contracts it follows or feeds: [`team-work-planning.md`](team-work-planning.md), [`tmlu-record-keeping.md`](tmlu-record-keeping.md).
- Cross-domain contracts it relies on: none exists, and none was written. Every hand-over stays inside Team Management.

## Open questions

1. Settled; no longer open: matching, and an AI agent proposing a match, reads commitment facts only (steward survey, Team Management 8, 7 December 2026). Data Management & Security's agreement is recorded as Business Support's decision: the AI agent reads them only through `read-commitment-facts` of `bss:capability/tmlu-record-keeping`, under an access grant limited to that operation and recorded in Identity & access management (open register 2, bss2-060). Settled since: the facts are capacity, availability and the names of the team responsibilities the member holds or covers (The Board, P-09, 10 December 2026; bss3-056; marked "needs evidence": state privacy law where members work is not checked).
2. Settled; no longer open: no approval by the work coordinator; a match stands on the member's acceptance (steward survey, Team Management 8).
3. What happens when a member does not accept the work assigned.
4. What follows for unmatched work: replanning, a TMLU review, a staffing need or outside help.
5. Settled; no longer open: matching runs on the plan the team agreed (steward survey, Team Management 8).
6. How notice of a leave reaches matching (`mgmt:journey/leave-request`, stage 3); no context-map row carries it.
7. Guarantee 7 has no scenario, and how the evidence of delivered work reaches the TMLU record keeper (an operation or a shared model inside Team Management) is not described.
