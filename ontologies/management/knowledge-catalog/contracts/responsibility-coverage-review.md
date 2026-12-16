---
id: mgmt:catalog/contract/responsibility-coverage-review
status: accepted
steward: mgmt:role/management-responsibilities-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/responsibility-coverage-review
graph_nodes: [mgmt:capability/responsibility-coverage-review]
sources:
  - mgmt:catalog/capability/responsibility-coverage-review
  - mgmt:catalog/specification/responsibility-coverage-review
  - mgmt:catalog/contract/common-need-identification
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 6)
---

# Responsibility coverage review: capability contract

Promises the Management Team that a confirmed coverage finding says which of its subdomains has no member responsible for it, that a finding stands only when the member concerned confirms it, that a confirmed gap goes to Responsibility allocation before Membership & hiring, and promises that the review decides nothing: it reallocates no responsibility, states no membership need and opens no vacancy. It is the Management Team's own addition to stage 1 of `mgmt:journey/mgmt-member-hiring` (a deliberate difference, Management domain map, Decisions from review, 5 December 2026). The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The allocation of responsibilities | Which member is responsible for which of the team's subdomains | Responsibilities & TMLUs (Responsibility allocation); Management Team responsibilities steward | yes (ties a responsibility to a member); held in Responsibilities & TMLUs | always |
| *Proposed.* The Management Team's subdomains | The subdomains the team is responsible for, as the Management domain map lists them | Responsibilities & TMLUs, which reads the list from the Management domain map. Open: no source says where a change of the domain map is made known to the team | no | always |
| *Proposed.* Evidence of member overcommitment | What the work plan shows of a member's planned work against their commitments | Project management; Management Team work coordinator | yes; held in Project management | when overcommitment is reviewed. Open: no measure is defined (Open questions, 2) |
| Members' commitment facts | Each member's capacity and availability, never TMLU content (third open register mgmt3-061, option B, 10 December 2026) | Responsibilities & TMLUs ([Member TMLU record keeping](member-tmlu-record-keeping.md), `check-member-tmlu-record`), same subdomain | yes | always |
| The confirmation of a finding | That the member concerned confirms a proposed coverage finding (steward survey decision, Team Management 6) | The member concerned; *Proposed:* the graph has no role for a member as such, so the Management Team responsibilities steward records it. Open: who confirms a finding that names no member | yes, where the finding is about a member | always, before a finding stands |
| The outcome of reallocation | Whether Responsibility allocation closed a confirmed gap | Responsibilities & TMLUs (`mgmt:capability/responsibility-allocation`), same subdomain | no | before a gap goes to Membership & hiring |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A confirmed coverage finding: an uncovered subdomain | That a subdomain has no member responsible for it | Responsibilities & TMLUs (Responsibility allocation) | no |
| *Proposed.* A confirmed coverage finding: an overcommitted member | That a member is overcommitted. Open: by what measure | Responsibilities & TMLUs (Responsibility allocation) | yes; held in Responsibilities & TMLUs |
| A gap that may need a new member | Which responsibility is not covered after reallocation was tried; it names no person | Membership & hiring (Membership needs assessment); Management Team membership steward. Only a gap reallocation has not closed (steward survey decision, Team Management 6) | no |
| No finding | That the review found every subdomain covered | Responsibilities & TMLUs | no |
| Role facts for the team risk report | Role facts at role level only, for the team risk report (role X has one holder; no cover for role Y; dependency on the CEO or the CTO); never why a holder is absent or may leave (fourth open register mgmt4-048; fifth open register mgmt5-036) | Project management (Team risk reporting), carried in its "residual key-person dependency and continuity input" | no |

## Preconditions

1. An allocation of responsibilities among the Management Team's members exists to be checked (specification, Background; made true by `mgmt:capability/responsibility-allocation`).
2. The subdomains checked are those the Management domain map lists for the Management Team (entry, "Starts when": a change in the domain map starts a review).

## Guarantees

1. Every subdomain that has no member responsible for it is named in a coverage finding, and that finding names no person ("A subdomain with no responsible member is found").
2. A coverage finding stands, and is passed on, only when the member concerned has confirmed it; no consensus of the team is asked ("A finding stands only when the member concerned confirms it"; steward survey decision, Team Management 6).
3. A confirmed gap goes to Responsibility allocation first; only a gap reallocation has not closed is passed to Membership & hiring. The review states no membership need and opens no vacancy: the need is stated in Membership needs assessment and is not a consensus decision of its own, and the only consensus before selection is the one to open the vacancy, after the budget check ("A confirmed gap goes to Responsibility allocation first"; "A gap reallocation has not closed goes to Membership & hiring and decides nothing"; Management domain map, Decisions from review, 5 December 2026; steward survey decision, Team Management 6).
4. The review reallocates no responsibility: a finding goes to Responsibility allocation, where the team reallocates by consensus ("The review changes no allocation").

## Error behaviour

New codes are proposed in the run's notes for `contracts/errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* No allocation of responsibilities exists to check | `mgmt.not-ready.allocation-of-responsibilities-missing` | No coverage finding is drafted | Have the responsibilities allocated (Responsibility allocation), then start again |
| A finding is to be passed on and has not been confirmed | `mgmt.not-ready.coverage-finding-not-confirmed` | The finding is not passed on (guarantee 2) | Take the finding to confirmation |
| *Proposed.* The member concerned does not confirm a proposed finding | `mgmt.declined.coverage-finding-not-accepted` | The finding does not stand | Correct the allocation record or the draft and propose again. Open: what follows when the member still does not confirm |
| *Proposed.* Findings are asked for and no review has been made | `mgmt.not-found.coverage-review-not-made` | Nothing is returned as a finding | Have the coverage reviewed |
| *Proposed.* A finding of overcommitment is asked for and no measure of overcommitment is defined | `mgmt.undecided.overcommitment-measure` | Open | Stop and raise the open question (entry, open question 2) |

The row for `mgmt.undecided.management-tmlu-not-ratified` was removed with no replacement (second confirmation cycle, Q-001, 10 December 2026): Management Team members have TMLUs (Coaching & Advice 13).

## Rules enforced

- No policy or invariant about coverage review exists. Guarantees 1 and 4 rest on the accepted specification; guarantee 2 on the steward survey decision (Team Management 6).
- Management domain map, Decisions from review, 5 December 2026, and the steward survey decision (Team Management 6) (no catalog policy states them yet): guarantee 3.
- `pt:catalog/invariant/consensus-not-voting`: nothing is enforced here; the reallocation that may follow is decided by consensus outside this capability.

## Related capabilities

Edges to capabilities of `mgmt:journey/mgmt-member-hiring` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Responsibility coverage review | precedes | Membership needs assessment (`mgmt:capability/membership-needs-assessment`) | Guarantee 3: a gap reallocation has not closed is passed to Membership & hiring, where the need is worked out (graph relation "destination of gaps that need a new member"; the coverage cycle has the review at stage 1 and the referral at stage 5). Mere order, not `requires`: no source says the need can be worked out only from this review, and both sit in stage 1 of the hiring journey |
| Responsibility coverage review | requires | Member TMLU record keeping (`mgmt:capability/member-tmlu-record-keeping`) | The commitment facts always come from the record (mgmt3-061 B); confirmed as `requires` (fourth open register mgmt4-050 (a)). Outside this journey's edges, kept here because the graph holds it |
| Responsibility coverage review | precedes | Responsibility allocation (`mgmt:capability/responsibility-allocation`) | Precondition 1; a confirmed finding goes to reallocation first (steward survey decisions, Team Management 5 and 6). Outside this journey's edges, kept here because the graph holds it. Mere order |

Responsibility allocation is not a capability of this journey; the graph holds its edges with this capability (above) and its own `precedes` Membership needs assessment, which the responsibility allocation contract lists.

## Links

- Capability entry: [`../capabilities/responsibility-coverage-review.md`](../capabilities/responsibility-coverage-review.md)
- Specification: [`../specifications/responsibility-coverage-review.feature`](../specifications/responsibility-coverage-review.feature)
- Rules: none of its own; [`consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) for what follows.
- Decisions: Management domain map, Decisions from review, 5 December 2026: "Nine differences from the hiring shape were left ..."; "In hiring a team member, is the need for a new member agreed by consensus before the budget check?"
- Slot contract it feeds: [`common-need-identification`](common-need-identification.md) (input "The team's views of its work, responsibilities and members' commitments").
- Cross-domain contracts it relies on: none. Everything it takes in and hands on stays inside the Team Management domain, where subdomains may share a model.

## Open questions

1. *Settled (steward survey decision, Team Management 6):* the member concerned confirms. Still open: which role proposes, and who confirms a finding that names no member (entry, open question 3).
2. What overcommitted means; no measure is defined, so the overcommitment output is open (entry, open question 2).
3. *Settled (third open register mgmt3-061, option B, 10 December 2026):* the review reads the commitment facts (capacity and availability, never TMLU content) from [Member TMLU record keeping](member-tmlu-record-keeping.md) (Inputs).
4. Whether coverage is checked per subdomain, per role or per responsibility, and whether a missing deputy is a finding (entry, open questions 5 and 6).
5. *Settled (steward survey decision, Team Management 6):* only a gap reallocation has not closed goes to Membership & hiring.
6. How often the review is made (entry, open question 1).
