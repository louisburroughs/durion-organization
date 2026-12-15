---
id: bss:catalog/capability/work-to-commitment-matching
status: accepted
steward: bss:role/bss-work-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/work-to-commitment-matching]
sources:
  - ontologies/business-support/domain-models/domain-map.md (Team Management, "Project management", "Responsibilities & TMLUs"; Decisions from review, "Who keeps TMLU records?")
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/journey-map.md
  - bss:catalog/policy/business-support-team-keeps-its-own-tmlu-records
  - bss:catalog/contract/tmlu-record-keeping
  - bss:catalog/contract/team-work-planning
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 8)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-060)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-001)
---

# Work-to-commitment matching

Matching the Business Support Team's planned work to what members have committed to in their TMLUs. In the journey *Onboarding a new Business Support Team member* it is where the work planned for the new member is matched to the member's first TMLU.

## Where it sits

Subdomain **Project management**, in the Business Support Team's **Team Management** domain ("Planning and coordinating the team's own work, matching it to members' commitments and tracking progress", domain map). A subdomain says where the responsibility sits; it does not act.

The graph relates the capability to Responsibilities & TMLUs, in the same domain: "source of members' commitments". Subdomains inside one domain may share a model; the context map records no link between the two yet.

## Roles

- **Accountable:** Business Support work coordinator (`bss:role/bss-work-coordinator`).
- **Contributing:** Business Support TMLU record keeper (`bss:role/bss-tmlu-record-keeper`): "Current members' commitments from the team's TMLU records".
- **In `bss:journey/new-member-onboarding`, stage 6:** Business Support work coordinator.

The member who confirms the work assigned is a Business Support Team member; no role in the graph stands for "a member", so none is named.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**; provider **in-house**. Reason given there: "Matching work to recorded commitments is analysable by AI; each member confirms the work assigned against their TMLU."

Decided (steward survey, Team Management 8, 7 December 2026): work is planned first, then matched. Matching reads commitment facts only (capacity, availability and, since The Board's P-09 of 10 December 2026, the names of the team responsibilities the member holds or covers; names only), never the content of a TMLU. An AI agent may propose a match. A match stands on the member's acceptance within the plan the team agreed; the work coordinator adds no approval of their own and only records the accepted match. Evidence of delivered work goes to the TMLU record keeper in Responsibilities & TMLUs.

## Starts when

One of, from the journeys that use it:

- The team's work has been planned or replanned, and the plan agreed by the team, and is to be matched to commitments (`bss:journey/team-work-planning-cycle`, stage 3; `bss:journey/service-request-fulfilment`, stage 4; `bss:journey/responsibility-reallocation`, stage 4; `bss:journey/long-absence-cover`, stage 3).
- A new member has a recorded first TMLU and is to be included in the team's work (`bss:journey/new-member-onboarding`, stage 6).
- A member's commitments are reviewed against work delivered (`bss:journey/tmlu-review-cycle`, stage 2), demand is matched to capacity (`bss:journey/demand-and-capacity-planning`, stage 3), or a leave is planned around (`mgmt:journey/leave-request`, stage 3).

## Ends when

Each piece of planned work looked at is matched to a member who has accepted it within the agreed plan, or is shown as unmatched (`bss:journey/team-work-planning-cycle`, outcome: "planned, matched to commitments and tracked, with deviations acted on").

## Exceptions

Settled by a source:

- **No match without the member's acceptance.** "Each member confirms the work assigned against their TMLU" (graph mode reason); a match stands on the member's acceptance within the agreed plan, with no further approval (steward survey, Team Management 8).
- **Matching reads commitment facts only.** Capacity and availability, never the content of a TMLU (steward survey, Team Management 8).
- **Work is planned first, then matched.** Matching runs on the plan the team agreed, not on a draft (steward survey, Team Management 8).
- **Matching changes no commitment.** Commitments are negotiated in TMLU negotiation and reviewed in TMLU review, in Responsibilities & TMLUs; where work and commitments diverge the planning cycle goes to replanning and TMLU review (`bss:journey/team-work-planning-cycle`, stage 5).
- **The TMLU records stay the team's own, in Responsibilities & TMLUs** ([policy](../policies/business-support-team-keeps-its-own-tmlu-records.md)). Matching reads commitments from them (graph relation); it keeps no TMLU record of its own.
- **Work that exceeds commitments is not a staffing decision.** The work coordinator's view of "where the team's work exceeds members' commitments" contributes to Staffing needs identification (graph); matching decides nothing there.

Not settled; each is an open question:

- A member does not accept the work assigned.
- What follows for work no member's commitments cover.

## Rules it depends on

- [The Business Support Team keeps its own TMLU records](../policies/business-support-team-keeps-its-own-tmlu-records.md) (draft): matching keeps no TMLU record and passes no TMLU content on.

The member's acceptance, the fact-only reading and the order of planning and matching rest on the steward survey, Team Management 8, not on a catalog rule.

## Used by

- `bss:journey/new-member-onboarding`, "Onboarding a new Business Support Team member", stage 6, Inclusion of the member in the team's work plan.
- Not taken through phase 5 yet: `bss:journey/team-work-planning-cycle` (stage 3), `bss:journey/service-request-fulfilment` (4), `bss:journey/demand-and-capacity-planning` (3), `bss:journey/tmlu-review-cycle` (2), `bss:journey/long-absence-cover` (3), `bss:journey/responsibility-reallocation` (4), `mgmt:journey/leave-request` (3).

## Specification

[`../specifications/work-to-commitment-matching.feature`](../specifications/work-to-commitment-matching.feature)

## Contract

[`../contracts/work-to-commitment-matching.md`](../contracts/work-to-commitment-matching.md) (draft)

## Personal data

A member's commitments are personal to the member and confidential to the team; they stay in the team's own TMLU records. Which work is matched to which member, and that the member confirmed it, are facts about members held in Project management. None is stored in this repository.

## Open questions

1. Settled; no longer open: matching, and an AI agent proposing a match, reads commitment facts only (capacity, availability and the names of the team responsibilities held or covered; The Board, P-09), never TMLU content (steward survey, Team Management 8, 7 December 2026). Data Management & Security's agreement is recorded as Business Support's decision: an AI agent that proposes matches reads only commitment facts through `read-commitment-facts` of `bss:capability/tmlu-record-keeping`, never TMLU content, under an access grant limited to that operation and recorded in Identity & access management (open register 2, bss2-060, confirmed by The Board 10 December 2026).
2. Settled; no longer open: the work coordinator's approval is not wanted; a match stands on the member's acceptance within the agreed plan (steward survey, Team Management 8).
3. **What happens when a member does not accept** the work assigned.
4. **What follows for unmatched work**: replanning, a TMLU review, a staffing need or outside help. The journeys show each; no rule chooses.
5. Settled; no longer open: matching runs after the plan is agreed (steward survey, Team Management 8).
6. **How notice of a leave reaches matching** (`mgmt:journey/leave-request`, stage 3; no context-map row).
7. **Role question, parked:** who holds the Business Support work coordinator role is a role question for the Management domain map's open questions.
