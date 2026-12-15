---
id: mgmt:catalog/capability/responsibility-coverage-review
status: accepted
steward: mgmt:role/management-responsibilities-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/responsibility-coverage-review]
sources:
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md (Team Management; Decisions from review, 5 December 2026; Open questions 2 and 7)
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - mgmt:catalog/capability/common-need-identification
  - mgmt:catalog/contract/common-need-identification
  - mgmt:rag/organizational-operating-model
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 6)
---

# Responsibility coverage review

Checking periodically that every Management Team subdomain has a member responsible for it and that no member is overcommitted.

The capability is a proposal of the domain agent (graph `basis: proposal`): the domain map's Responsibilities & TMLUs row names allocating and reallocating responsibilities and planning cover, not a review of coverage. In the journey *Hiring a Management Team member* it is the Management Team's own addition to the need stage of the common shape, recorded as a deliberate difference (Management domain map, Decisions from review, 5 December 2026: "Nine differences from the hiring shape were left ... All nine are deliberate differences").

## Where it sits

Responsibilities & TMLUs subdomain, Team Management domain, Management Team. (A subdomain says where the responsibility lives; it does not act.)

The graph relates the capability to Membership & hiring ("destination of gaps that need a new member"). Both subdomains are in the same domain, so no agreed message between domains is involved.

## Roles

- Accountable: Management Team responsibilities steward (`mgmt:role/management-responsibilities-steward`).
- Contributing: Management Team membership steward (`mgmt:role/management-membership-steward`), "Intake of gaps that need a new member"; Management Team work coordinator (`mgmt:role/management-work-coordinator`), "Evidence of member overcommitment from the work plan".
- A finding is proposed in Responsibilities & TMLUs and confirmed by the member concerned (steward survey decision, Team Management 6). Which role proposes stays open (Management domain map, open question 7). The graph has no role for the team's members as such, so the tool design names the responsibilities steward as the role that records the member's confirmation.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph. Mode: AI-led and human-approved, with deterministic as a secondary mode. Provider: in-house. Reason given in the graph: "Coverage gaps are checkable from the allocation record and overcommitment can be estimated; members confirm the findings."

## Starts when

- A scheduled review falls due, or the Management Team's domain map or membership changes (`mgmt:journey/mgmt-responsibility-coverage-cycle`, trigger). No period is recorded for "periodically".
- In *Hiring a Management Team member* (`mgmt:journey/mgmt-member-hiring`), stage 1, "Identification of the membership need": the review is used alongside Membership needs assessment, the Management Team's filler of the slot [Need identification (common)](common-need-identification.md).
- In *Reducing key-person dependency in the Management Team* (`mgmt:journey/mgmt-key-person-dependency`), stage 1: a scheduled review, or a change in membership or responsibilities.

## Ends when

The findings of the review are confirmed and passed on, or the review ends with no finding:

- a subdomain with no member responsible for it, and a member who is overcommitted, go to Responsibility allocation in the same subdomain (`mgmt:journey/mgmt-responsibility-coverage-cycle`, stage 2, "Reallocation of responsibilities by consensus");
- only a gap that reallocation has not closed goes on to Membership & hiring (graph relation), where Membership needs assessment works out the membership need (steward survey decision, Team Management 6).

Outside this capability: reallocating a responsibility (Responsibility allocation, by the team's consensus), naming deputies (Responsibility deputy cover), stating a membership need (Membership needs assessment), checking a planned hire against the team budget and deciding to open a vacancy (stages 2 and 3 of the hiring journey).

## Exceptions

Settled by the sources:

- **A finding leads to no vacancy by itself.** The need for a new member is stated at stage 1 and is not a consensus decision of its own; the only consensus before selection is the one to open the vacancy, after the team's own budget check (Management domain map, Decisions from review, 5 December 2026). A finding of this review is an input to the need, never a decision.
- **A finding is not confirmed.** It does not stand and is not passed on. The member concerned confirms it; no consensus of the team is needed (steward survey decision, Team Management 6; the only consensus before selection is the one to open the vacancy, 5 December 2026).
- **Reallocation comes first.** A confirmed gap goes to Responsibility allocation; only a gap that reallocation has not closed goes to Membership & hiring (steward survey decision, Team Management 6).

Not settled; each is an open question:

- The allocation of responsibilities is missing or out of date.
- A member does not confirm a finding that concerns them.
- Who confirms a finding that names no member (an uncovered subdomain).
- No measure says when a member is overcommitted.
- A subdomain is held only by a member who is absent for a long period or about to leave. Cover in a long absence sits in this subdomain (domain map), in capabilities of its own.

## Rules it depends on

No rule about reviewing coverage is stated in a domain map, a recorded decision or the catalog; none is written here. The capability relies on:

- The decisions of 5 December 2026 named above (Management domain map, Decisions from review): the review is a deliberate difference at the need stage; a stated need is not a consensus decision of its own.
- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, invariant, draft), as the rule for the reallocation that may follow a finding, which is outside this capability. That entry is worded for a Product Team; for the Management Team the rule rests on the Management domain map (Consensus decisions & escalation).
- The Management domain map, Decisions from review: "Who holds the company-wide view of key-person dependency? Nobody centrally. Each team manages its own"; the reason the review is the team's own and reports to no other team.

## Used by

- `mgmt:journey/mgmt-member-hiring`, "Hiring a Management Team member", stage 1, Identification of the membership need (added to the shape's stage; a deliberate difference).
- `mgmt:journey/mgmt-responsibility-coverage-cycle`, "Keeping the Management Team's responsibilities allocated", stage 1, Review of responsibility coverage and load.
- `mgmt:journey/mgmt-key-person-dependency`, "Reducing key-person dependency in the Management Team", stage 1, Identification of single-person dependencies.

Only the first has been taken through phases 5 to 8.

## Specification

[`../specifications/responsibility-coverage-review.feature`](../specifications/responsibility-coverage-review.feature)

## Contract

[`../contracts/responsibility-coverage-review.md`](../contracts/responsibility-coverage-review.md) (draft)

## Personal data

The allocation of responsibilities ties a responsibility to a member, and a finding of overcommitment is about a member: both are personal data, held in Responsibilities & TMLUs in the team's own records. None is stored in this repository. A finding that a subdomain has no responsible member names a subdomain, not a person. The review reads only a member's commitment facts (capacity and availability) from the team's own TMLU records, never the TMLU's content (open question 4).

## Open questions

1. **How often.** "Periodically" has no period, and "a scheduled review" has no schedule.
2. **What overcommitted means.** No source gives a measure, a threshold or a period; the graph says only that overcommitment "can be estimated". The specification has no scenario on finding overcommitment.
3. *Settled (steward survey decision, Team Management 6):* a finding is proposed in Responsibilities & TMLUs and confirmed by the member concerned; it is not a consensus decision. Still open: which role proposes (Management domain map, open question 7), and who confirms a finding that names no member, such as an uncovered subdomain.
4. *Settled (third open register mgmt3-061, option B, 10 December 2026):* the review reads the commitment facts (capacity and availability, never TMLU content) from [Member TMLU record keeping](member-tmlu-record-keeping.md), beside the work plan in Project management.
5. **Subdomain or role.** The capability checks that each *subdomain* has a responsible member. The domain map records that a subdomain says where a responsibility lives and that who does the work is a role question, with candidate roles not agreed (Decisions from review; open question 7). Whether coverage is to be checked per subdomain, per role or per responsibility is not recorded.
6. **Deputies.** The outcome of the coverage cycle is "a responsible member and a deputy" for every subdomain; the capability's description names the responsible member only. Whether a subdomain with no deputy is a finding of this review is not recorded.
7. *Settled (steward survey decision, Team Management 6):* only a gap that reallocation has not closed goes to Membership & hiring. Settled (mgmt-069): stage 1 also uses Responsibility allocation, as a "consider" use only.
8. **How this review and Membership needs assessment divide the work** in stage 1 of the hiring journey: the slot's contract takes "the team's views of its work, responsibilities and members' commitments" as its input; whether this review is the only source of the responsibilities view is not recorded.
9. **Whether the capability is wanted** as a capability of its own: it rests on a proposal, not on the domain map.
10. **Role question, parked:** who holds the Management Team responsibilities steward role (Management domain map, open question 7).
11. **Law.** Whether any law bears on recording a finding about one employee's workload is not in the RAG: US federal law and the states involved first, which are not listed; then Canada, by province. No legal point is stated here.
