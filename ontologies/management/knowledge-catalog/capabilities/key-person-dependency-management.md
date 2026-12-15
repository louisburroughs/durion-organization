---
id: mgmt:catalog/capability/key-person-dependency-management
status: accepted
steward: mgmt:role/management-responsibilities-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/key-person-dependency-management]
sources:
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md (Team Management, Responsibilities & TMLUs; Decisions from review, "Who holds the company-wide view of key-person dependency?", "Who holds emergency (break-glass) access to critical accounts held by one person or one team?", "Who owns business continuity?", the hiring decisions of 5 December 2026; Open questions 2 and 7)
  - ontologies/management/domain-models/context-map.md (section 1; section 2, "All domains → Risk & Compliance")
  - ontologies/management/domain-models/journey-map.md (Keeping the corporate continuity plan ready, stage 1; Reducing key-person dependency in the Management Team; Handing over a departing Management Team member's responsibilities, stage 3)
  - pt:catalog/policy/team-manages-its-own-key-person-dependency
  - mgmt:catalog/capability/corporate-continuity-planning
  - mgmt:catalog/contract/corporate-continuity-planning
  - mgmt:catalog/capability/responsibility-deputy-cover
  - mgmt:catalog/capability/responsibility-coverage-review
  - mgmt:catalog/capability/break-glass-access-custody
  - mgmt:catalog/capability/aggregate-people-risk-reporting
---

# Key-person dependency management

Identifying where the Management Team's own work depends on a single member's knowledge, access or relationships, and reducing that dependency beyond the cover a named deputy gives.

The capability rests on the domain map (graph `basis: map`): the Responsibilities & TMLUs row covers allocating and reallocating responsibilities and planning cover, and the decision "Who holds the company-wide view of key-person dependency? Nobody centrally. Each team manages its own, including the Management, Business Support and Technical Teams" places the Management Team's own dependency with the Management Team.

## Where it sits

Responsibilities & TMLUs subdomain, Team Management domain, Management Team. (A subdomain says where the responsibility lives; it does not act.)

The graph relates the capability to three other subdomains:

- Membership & hiring (same domain): "destination of dependencies that only a new member can relieve".
- Workplace technology & support (Shared Operations): "emergency access to critical accounts held by one person".
- Enterprise risk (Risk & Compliance): "destination of the team's aggregate people-risk signal".

The first is inside the Team Management domain, where subdomains may share a model. The other two cross a domain boundary, and the Management context map has no row between Responsibilities & TMLUs and any other subdomain ("Four of the five Team Management subdomains have no recorded links yet"). The domain-level pattern "All domains → Risk & Compliance: ACL in Risk & Compliance" (context map, section 2) says each domain reports in its own terms, but names no message from this subdomain. See open question 1.

## Roles

- Accountable: Management Team responsibilities steward (`mgmt:role/management-responsibilities-steward`).
- Contributing: Management Team membership steward (`mgmt:role/management-membership-steward`), "Intake of dependencies only a new member can relieve".
- In *Keeping the corporate continuity plan ready*, stage 1, the journey map names no Management Team role at this capability; the inputs go to the Continuity and emergency coordinator (`mgmt:role/continuity-and-emergency-coordinator`), accountable for Corporate continuity planning.
- The members who hold the knowledge, access or relationships take part as members of the team (graph, mode reason: "reducing reliance on relationships takes members' own effort"). The graph has no role for the team's members as such.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph. Mode: AI-assisted. Provider: in-house. Reason given in the graph: "AI can spot single-holder knowledge and access from records; reducing reliance on relationships takes members' own effort."

*Proposed* reading: listing where the records show a single holder is the part AI helps with; deciding what to do about a dependency, and the reduction itself, are done by people.

## Starts when

- In *Keeping the corporate continuity plan ready* (`mgmt:journey/corporate-continuity-plan`), stage 1, "Gathering of inputs on critical people, systems, suppliers and cash": the plan is due for review, an exercise is scheduled, or a change in people affects it (journey trigger).
- In *Reducing key-person dependency in the Management Team* (`mgmt:journey/mgmt-key-person-dependency`), stages 1 and 2: a scheduled review, or a change in membership or responsibilities. No period is recorded for the review.
- In *Handing over a departing Management Team member's responsibilities* (`mgmt:journey/mgmt-member-departure-handover`), stage 3: a member is leaving.

## Ends when

The Management Team knows where its work depends on a single member, and each dependency is reduced, covered, or passed on (`mgmt:journey/mgmt-key-person-dependency`, outcome: "Single-person dependencies are known, reduced or covered"). What it passes on:

- a dependency to cover through a named deputy, to Responsibility deputy cover (same subdomain; journey, stage 2);
- a dependency that needs a responsibility moved, to Responsibility allocation (same subdomain), where the team decides by consensus;
- a dependency only a new member can relieve, to Membership & hiring, where Membership needs assessment works out the membership need (graph relation; journey, stage 4);
- in the continuity journey, which of the team's responsibilities depend on a single member, as an input to Corporate continuity planning (journey, stage 1; that contract's Inputs table).

Outside this capability: naming deputies (Responsibility deputy cover); reallocating a responsibility (Responsibility allocation, by the team's consensus); stating a membership need and opening a vacancy (Membership needs assessment; the hiring journey); holding and using emergency access (Break-glass access custody, in Workplace technology & support); preparing the corporate continuity plan (Corporate continuity planning, in Enterprise risk); reporting aggregate people risk (Aggregate people-risk reporting, in Organizational well-being).

## Exceptions

Settled by the sources:

- **No company-wide view.** The Management Team's key-person dependency is managed by the Management Team; nobody holds a company-wide view, and the corporate continuity plan does not take one over ([the team manages its own key-person dependency](../../../product-team/knowledge-catalog/policies/team-manages-its-own-key-person-dependency.md), point 2; [Corporate continuity planning](corporate-continuity-planning.md), guarantee 5 of its contract). This capability assembles no view of another team's dependencies.
- **Emergency access is not held here.** Where a dependency is an account only one member holds, emergency access to it is held by the Management Team in Workplace technology & support (Management domain map, Decisions from review, break-glass access). This capability holds, grants and uses no access.
- **A dependency opens no vacancy.** The need for a new member is not a consensus decision of its own, and the only consensus before selection is the one to open the vacancy, after the team's own budget check (Management domain map, Decisions from review, 5 December 2026). A dependency passed to Membership & hiring is an input to the need, never a vacancy.

Not settled; each is an open question:

- Whether the input to the corporate continuity plan names members or only responsibilities.
- Who judges that only a new member can relieve a dependency.
- A dependency nobody in the team can or will take on, with no hire in sight.
- What makes an account critical (the same gap as in Break-glass access custody).

## Rules it depends on

- [The team manages its own key-person dependency](../../../product-team/knowledge-catalog/policies/team-manages-its-own-key-person-dependency.md) (Product Team, policy, draft). It states the Product Team's side of a decision that covers all four teams; the Management Team has no catalog entry of its own for it (open question 9).
- [The corporate continuity plan sits in Enterprise risk](../policies/corporate-continuity-plan-sits-in-enterprise-risk.md) (Management Team, policy, draft): the plan this capability feeds is prepared there, not here.
- [People risk is reported in aggregate only](../policies/people-risk-reported-in-aggregate-only.md) (Management Team, policy, draft): for any people-risk signal that leaves the team, once a route exists.
- Management domain map, Decisions from review: "Who holds emergency (break-glass) access to critical accounts held by one person or one team?"; the hiring decisions of 5 December 2026 (a stated need is not a consensus decision of its own). No catalog policy states them yet.
- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, invariant, draft), for a reallocation that may follow, which is outside this capability. That entry is worded for a Product Team; for the Management Team the rule rests on the Management domain map (Consensus decisions & escalation).

## Used by

- `mgmt:journey/corporate-continuity-plan`, "Keeping the corporate continuity plan ready", stage 1, Gathering of inputs on critical people, systems, suppliers and cash.
- `mgmt:journey/mgmt-key-person-dependency`, "Reducing key-person dependency in the Management Team", stage 1 (Identification of single-person dependencies) and stage 2 (Reduction through shared knowledge and deputies).
- `mgmt:journey/mgmt-member-departure-handover`, "Handing over a departing Management Team member's responsibilities", stage 3, Handover of knowledge, access and open commitments.

Only the first is being taken through phases 5 to 8 in this run.

## Specification

[`../specifications/key-person-dependency-management.feature`](../specifications/key-person-dependency-management.feature)

## Contract

[`../contracts/key-person-dependency-management.md`](../contracts/key-person-dependency-management.md) (draft). No cross-domain contract was written: no context-map row carries anything from Responsibilities & TMLUs to Enterprise risk or to Workplace technology & support.

## Personal data

That a responsibility, a piece of knowledge, an account or a relationship rests with one member is a fact about that member. It is held in Responsibilities & TMLUs in the team's own records; none is stored in this repository. What the capability passes to Membership & hiring names a responsibility, not a person (*Proposed*, following Member departure handover). Whether what it gives to Corporate continuity planning names members is open (open question 2); the continuity contract treats it as by role meanwhile.

## Open questions

1. **No context-map row** carries the team's key-person dependency to Enterprise risk (as an input to the continuity plan, or as an aggregate people-risk signal), or anything about accounts held by one member to Workplace technology & support. The graph and the journeys show each; no cross-domain contract was written.
2. **Names or responsibilities.** Whether the input to the corporate continuity plan names the member a dependency rests on, or only the responsibility (corporate continuity planning, open question 7).
3. *Settled (Risk & Compliance 5 and 7; second open register, Confirmation 16; second confirmation cycle, Q-083 and The Board, C-14, 10 December 2026):* the team's residual key-person dependency reaches Enterprise risk only in the Management Team's one risk report per cycle, which [Team risk reporting](team-risk-reporting.md) (Project management) assembles, agrees by consensus and sends on the row Project management to Enterprise risk; a group too small to hide a person is merged or withheld with the reason given. Still open: in a team as small as the Management Team, whether any aggregate of its key-person dependency can avoid pointing to one person.
4. **How often.** "A scheduled review" has no schedule, and no change in people is defined as one that triggers a review.
5. **Who judges** that a dependency can be relieved only by a new member, and whether the team agrees it.
6. **Who confirms a finding.** The mode reason leaves the reduction to members; whether a listed dependency stands on the steward's word, the member's or the team's is not recorded (the Product Team's capability has its Continuity steward agree findings; the Management Team has no such rule).
7. **What counts as a key-person dependency** and when one is serious enough to act on: no measure or threshold is recorded. What makes an account critical is open too (`mgmt.undecided.critical-account-not-defined`).
8. **How this capability, Responsibility coverage review and Responsibility deputy cover divide the work.** The coverage review looks for subdomains with no responsible member; deputy cover for responsibilities with no deputy; this capability for work resting on one member "beyond the cover a named deputy gives". Whether a responsibility with a named deputy can still be a key-person dependency (for example, through relationships the deputy lacks) is implied by the description but not recorded.
9. **No Management catalog entry for the decision** "Each team manages its own" key-person dependency: only the Product Team's policy states it.
10. **Whether members' commitments show in a TMLU.** Management Team members have TMLUs (Coaching & Advice 13; Q-001); whether commitments show in a TMLU is still open.
11. **Role question, parked:** who holds the Management Team responsibilities steward role (Management domain map, open question 7).
12. **Law.** No legal point is stated. Whether any law bears on recording that a business process depends on one employee, or on passing that fact to a risk function, is not in the RAG: US federal law and the states involved first, which are not listed; then Canada, federally and by province.
