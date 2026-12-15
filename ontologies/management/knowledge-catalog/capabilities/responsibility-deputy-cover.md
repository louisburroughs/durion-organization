---
id: mgmt:catalog/capability/responsibility-deputy-cover
status: accepted
steward: mgmt:role/management-responsibilities-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/responsibility-deputy-cover]
sources:
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md (Team Management; Decisions from review; Open questions 2 and 7)
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - mgmt:catalog/capability/member-departure-handover
  - mgmt:catalog/contract/member-departure-handover
  - mgmt:catalog/capability/responsibility-coverage-review
  - mgmt:catalog/contract/leave-administration
  - mgmt:catalog/policy/workplace-technology-within-security-and-access-policies
  - tech:catalog/capability/responsibility-cover-planning
---

# Responsibility deputy cover

Naming, for each responsibility a Management Team member holds, who steps in when that member is suddenly unavailable, and keeping that cover current.

The capability is a proposal of the domain agent (graph `basis: proposal`). The domain map's Responsibilities & TMLUs row names "reallocating responsibilities and planning cover in a member's long absence"; it does not name deputies. In the journey *Supporting an employee through a long absence* (`mgmt:journey/long-absence`) it is the Management Team's capability at stage 3, "Reallocation of responsibilities and cover in the team", used when the absent employee is a Management Team member; the other three teams have their own capability at that stage.

## Where it sits

Responsibilities & TMLUs subdomain, Team Management domain, Management Team. (A subdomain says where the responsibility lives; it does not act.)

The graph relates the capability to:

- Project management, in the same domain: "replanning of the absent member's work".
- Workplace technology & support, in the Shared Operations domain: "emergency access to critical accounts the deputy may need".

The Management context map records that four of the five Team Management subdomains, this one among them, "have no recorded links yet". No context-map row links Responsibilities & TMLUs with Workplace technology & support or with Payroll & benefits. See open question 1.

## Roles

- Accountable: Management Team responsibilities steward (`mgmt:role/management-responsibilities-steward`).
- Contributing: Management Team work coordinator (`mgmt:role/management-work-coordinator`), "Replanning of the absent member's work".
- The member named as deputy agrees to it (graph, mode reason). The graph has no role for the team's members as such, so none is named.
- In `mgmt:journey/long-absence`, stage 3, the Management Team's role is the responsibilities steward.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph. Mode: AI-assisted, with deterministic as a secondary mode. Provider: in-house. Reason given in the graph: "Missing or stale cover can be detected by rule, but a deputy must agree and be able to step in."

*Proposed* reading of the two modes: finding a responsibility with no deputy is the deterministic part; naming a deputy and recording that a deputy has stepped in are done by a person, with AI help. No rule says when cover is stale (open question 3).

## Starts when

One of, from the journeys that use it:

- A Management Team member becomes unavailable without notice (`mgmt:journey/mgmt-sudden-unavailability-cover`, trigger and stage 1, "Activation of the named deputy for each responsibility").
- A Management Team member is going to be, or is, absent for a long period (`mgmt:journey/long-absence`, stage 3; `mgmt:journey/mgmt-member-long-absence-cover`, trigger and stage 2).
- Responsibilities have been reallocated and deputy cover is renewed (`mgmt:journey/mgmt-responsibility-coverage-cycle`, stage 3, "Renewal of deputy cover"). No period is recorded for the cycle.
- A single-person dependency is to be reduced through deputies (`mgmt:journey/mgmt-key-person-dependency`, stage 2).

## Ends when

- In keeping cover current: every responsibility a member holds has a named deputy who has agreed, or is reported as having no deputy (`mgmt:journey/mgmt-responsibility-coverage-cycle`, outcome: "Every Management Team subdomain has a responsible member and a deputy").
- In a sudden unavailability: the named deputies hold the member's responsibilities until the absence is understood (`mgmt:journey/mgmt-sudden-unavailability-cover`, outcome), and the matter passes to the long-absence or departure journey.
- In a long absence: for each responsibility the absent member holds, the team knows the named deputy or that there is none, as the start of its planning of cover (`mgmt:journey/mgmt-member-long-absence-cover`, stage 2).

Outside this capability: reallocating a responsibility (Responsibility allocation, by the team's consensus); listing the member's responsibilities, open commitments and knowledge for a handover (Member departure handover); replanning the absent member's work (Team work planning, Commitment matching, in Project management); administering the leave, pay and benefits (Payroll & benefits); emergency access to critical accounts (Break-glass access custody, in Workplace technology & support); the return to work (no capability names it; journey gap).

## Exceptions

Settled by the sources:

- **The leave itself.** Not this capability. "Administering the leave sits in Payroll & benefits. Reallocating the absent member's responsibilities and planning cover sit in the member's own team, in Responsibilities & TMLUs" (Management domain map, Decisions from review, "Where does a team member's long absence sit?"). The reason for an absence is never held here; the leave record and the reason stay inside Human Resources (`mgmt:catalog/contract/leave-administration`, guarantee 5).
- **Access the deputy may need.** Naming or activating a deputy grants no access. Emergency (break-glass) access to critical accounts held by one person or one team is held by the Management Team in Workplace technology & support (Management domain map, Decisions from review).
- **No company-wide view.** Each team manages its own key-person dependency (Management domain map, Decisions from review, "Who holds the company-wide view of key-person dependency?"). Deputy cover is the Management Team's own and is reported to no other team.
- **An employee of another team.** In `mgmt:journey/long-absence` this capability applies only when the absent employee is a Management Team member; cover for a member of another team is planned in that team (same decision).

Not settled; each is an open question:

- A deputy named for a sudden unavailability when the absence turns out to be long: whether the deputy goes on holding the responsibility or the team reallocates it by consensus.
- The member asked to deputise does not agree, or no member is able to.
- The deputy is unavailable too.
- When cover is stale.
- What counts as a long absence, and how the team learns of it.

## Rules it depends on

No rule about deputies is stated in a domain map, a recorded decision or the catalog; none is written here. The capability relies on:

- Management domain map, Decisions from review: "Where does a team member's long absence sit?"; "Who holds emergency (break-glass) access to critical accounts held by one person or one team?"; "Who holds the company-wide view of key-person dependency?". No catalog policy states them yet.
- [Workplace technology within security and access policies](../policies/workplace-technology-within-security-and-access-policies.md) (policy, draft), for the access a deputy may need, which is outside this capability.
- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, invariant, draft), as the rule for a reallocation that may follow, which is outside this capability. That entry is worded for a Product Team; for the Management Team the rule rests on the Management domain map (Consensus decisions & escalation).

## Used by

- `mgmt:journey/long-absence`, "Supporting an employee through a long absence", stage 3, Reallocation of responsibilities and cover in the team.
- `mgmt:journey/mgmt-member-long-absence-cover`, "Covering a Management Team member's long absence", stage 2, Planning of cover for the absent member's responsibilities.
- `mgmt:journey/mgmt-sudden-unavailability-cover`, "Stepping in when a Management Team member is suddenly unavailable", stage 1.
- `mgmt:journey/mgmt-responsibility-coverage-cycle`, "Keeping the Management Team's responsibilities allocated", stage 3, Renewal of deputy cover.
- `mgmt:journey/mgmt-key-person-dependency`, "Reducing key-person dependency in the Management Team", stage 2.

Only the first is being taken through phases 5 to 8.

## Specification

[`../specifications/responsibility-deputy-cover.feature`](../specifications/responsibility-deputy-cover.feature)

## Contract

[`../contracts/responsibility-deputy-cover.md`](../contracts/responsibility-deputy-cover.md) (draft)

## Personal data

Which member holds a responsibility, which member is its deputy, and that a member is unavailable or on a long absence are facts about members. They are held in Responsibilities & TMLUs in the team's own records; none is stored in this repository. The reason for an absence is never held in this capability.

## Open questions

1. **No context-map row carries what crosses the domain boundary.** The notice of a long absence in from Payroll & benefits, and anything about critical accounts a deputy may need to Workplace technology & support, rest on the graph's relations and the journeys only. No cross-domain contract was written. The leave-administration contract has the same gap from its side (`mgmt.undecided.absence-notice-to-team`).
2. **Deputy cover and reallocation in a long absence.** The description is about a member who is "suddenly unavailable"; two journeys use the capability for a long absence, alongside Member departure handover and Responsibility allocation in one stage. Whether, in a long absence, the named deputy holds the responsibility for the whole absence, or holds it only until the team reallocates by consensus, is not recorded. Member departure handover's contract already promises that "each responsibility the absent member holds has cover planned or is reported as uncovered" (guarantee 4); how the two capabilities divide that work is not recorded.
3. **When cover is stale.** The graph says stale cover "can be detected by rule"; no rule, period or event is recorded. The specification has no scenario on stale cover.
4. **What happens when no member agrees or is able to deputise.** The graph gives this capability no relation to Membership & hiring (the Technical Team's cover capability has one). Whether a responsibility with no possible deputy is passed to Membership needs assessment is not recorded here; the coverage cycle and the key-person journey each refer such gaps at a later stage through other capabilities.
5. **The deputy is unavailable too.** Nothing is recorded.
6. **Who activates a deputy, and on what evidence,** when a member is suddenly unavailable: the journey's stage names the responsibilities steward; no source says what makes a member "unavailable" or who says so. If the steward is the member who is unavailable, nothing is recorded.
7. **What counts as a long absence.** No source gives a length (`mgmt.undecided.long-absence-not-defined`, existing).
8. **Subdomain, role or responsibility.** The coverage cycle's outcome speaks of a deputy for every *subdomain*; the description speaks of each *responsibility a member holds*. The unit is not recorded (same question as Responsibility coverage review, open question 5; Management domain map, open question 7).
9. **Whether a deputy shows in a TMLU.** Management Team members have TMLUs (Coaching & Advice 13; Q-001); whether a deputy shows in a TMLU is still open.
10. **Whether the capability is wanted** as one of its own: it rests on a proposal. The Business Support and Technical Teams have one capability, Responsibility cover planning, and the Product Team has Long-absence cover, for what the Management Team spreads over Responsibility deputy cover, Member departure handover and Responsibility allocation.
11. **The return.** No capability names handing responsibilities back on return (`mgmt:journey/mgmt-member-long-absence-cover`, stage 5, gap).
12. **Role question, parked:** who holds the Management Team responsibilities steward role (Management domain map, open question 7).
13. **Law.** No legal point is stated. What an employer may tell a team about a member's absence, and leave and job-protection rights, are not in the RAG for this capability: US federal law and the states involved first, which are not listed; then Canada, by province.
