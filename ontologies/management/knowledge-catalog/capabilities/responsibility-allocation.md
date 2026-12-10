---
id: mgmt:catalog/capability/responsibility-allocation
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/responsibility-allocation]
sources:
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md (Team Management, Responsibilities & TMLUs; Decisions from review, "Where does a team member's long absence sit?", "How do the executives fit a Management Team that decides by consensus?", "How are the Management Team's own deadlocks resolved?", "Who holds the company-wide view of key-person dependency?", the hiring decisions of 5 December 2026; Open questions 2 and 7)
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - mgmt:catalog/capability/member-departure-handover
  - mgmt:catalog/contract/member-departure-handover
  - mgmt:catalog/contract/responsibility-coverage-review
  - mgmt:catalog/contract/responsibility-deputy-cover
  - mgmt:catalog/contract/team-work-planning
  - mgmt:catalog/policy/consensus-unless-on-the-executive-decision-list
  - pt:catalog/invariant/consensus-not-voting
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 1, 5, 6, 11)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-069)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-011)
---

# Responsibility allocation

Allocating the Management Team's responsibilities among its members. In *Handing over a departing Management Team member's responsibilities* it is where the departing member's responsibilities are reallocated, with the team's consensus, after the handover has listed them.

The capability rests on the domain map (graph `basis: map`): the Responsibilities & TMLUs row reads "Allocating responsibilities among Management Team members ... Also reallocating responsibilities and planning cover in a member's long absence". Nothing in this entry is agreed until its steward approves it.

## Where it sits

Subdomain **Responsibilities & TMLUs**, in the Management Team's **Team Management** domain. A subdomain says where the responsibility lives; it does not act.

The graph relates the capability to no other subdomain. The context map records no link for Responsibilities & TMLUs ("Four of the five Team Management subdomains have no recorded links yet"); inside the Team Management domain the subdomains may share a model ("Member, responsibility, commitment, work item, decision").

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Management Team responsibilities steward (`mgmt:role/management-responsibilities-steward`).
- **Contributing:** Management Team consensus facilitator (`mgmt:role/management-consensus-facilitator`): "Facilitation of the team's consensus on the allocation".
- **In `mgmt:journey/mgmt-member-departure-handover`, stage 4:** the responsibilities steward and the consensus facilitator.
- The members who take a responsibility on, and the rest of the team, take part as members. The graph has no role for a member as such, so none is named.

## How it is done

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "AI can propose a balanced allocation, but each member must personally accept the responsibilities and the team must agree."

## Starts when

One of, from the journeys that use it:

- A departing member's responsibilities, knowledge and open commitments have been handed over (`mgmt:journey/mgmt-member-departure-handover`, stage 4, after stage 3).
- Cover is planned for a member's long absence, or the member returns (`mgmt:journey/mgmt-member-long-absence-cover`, stages 2 and 5; the return has no capability, journey gap).
- A coverage review has confirmed a finding: an uncovered subdomain or an overcommitted member (`mgmt:journey/mgmt-responsibility-coverage-cycle`, stage 2; `mgmt:catalog/contract/responsibility-coverage-review`, guarantee 4).
- A new member has been onboarded (`mgmt:journey/mgmt-new-member-onboarding`, stage 2).
- A complaint about a member is being investigated and Employment & separation, where it is investigated, tells the team that the member's responsibilities need cover for a time (`mgmt:journey/mgmt-code-of-conduct-in-team`, stage 3). The notice carries no complaint content (steward survey decision, Team Management 11).
- A responsibility a member's departure or a coverage finding left uncovered has not been closed and comes back for allocation (steward survey decision, Team Management 5).
- The team states the need for a new member (`mgmt:journey/mgmt-member-hiring`, stage 1, "Identification of the membership need"): there it is used as a "consider" use only (open register mgmt-069, The Board, 9 December 2026). The team considers how a new member's responsibilities would be allocated; this informs the need, and nothing is allocated, no acceptance is sought and no hand-over edge is drawn. The allocation itself still follows onboarding (`mgmt:journey/mgmt-new-member-onboarding`, stage 2).

## Ends when

Each responsibility considered is allocated to a member who has accepted it, with the team's consensus, or is reported as one no member takes on; the allocation of responsibilities is held in Responsibilities & TMLUs, where the departure handover, deputy cover, the coverage review and commitment matching read it. In `mgmt:journey/mgmt-member-departure-handover` the journey's outcome reads: "The departing member's responsibilities, knowledge and open commitments are reallocated".

What it passes on when it ends:

- the allocation of responsibilities, to Project management (Commitment matching, stage 5), where planned work is matched to members' commitments;
- a responsibility no member takes on, to Membership & hiring. Gaps and unmatched work come back here first; only a gap that reallocation has not closed goes on to Membership & hiring (steward survey decisions, Team Management 5 and 6).

## Exceptions

Settled by a source:

- **Nothing is allocated that the member has not accepted, or that the team has not agreed.** "Each member must personally accept the responsibilities and the team must agree" (graph mode reason, candidate). The team agrees by consensus, never by a vote ([consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md), extended to the Management Team by its domain map; [the Management Team decides by consensus unless a decision is on the executive decision list](../policies/consensus-unless-on-the-executive-decision-list.md)).
- **An AI-proposed allocation is a proposal.** The mode is AI-assisted: AI can propose a balanced allocation, and nothing stands on the proposal.
- **A deadlock goes the Management Team's own route.** Business Support coaches the team through it; if that does not resolve it, the CEO or the CTO decides (Management domain map, Decisions from review, "How are the Management Team's own deadlocks resolved?"). That route sits in Consensus decisions & escalation, not here.
- **The allocation administers no leave.** In a long absence the leave is administered in Payroll & benefits; reallocating and planning cover sit here (Decisions from review, "Where does a team member's long absence sit?").
- **The allocation states no membership need and opens no vacancy.** The only consensus before selection is the one to open the vacancy, after the team's budget check (Decisions from review, 5 December 2026).
- **The allocation plans no work.** Planning and matching work to commitments sit in Project management (domain map; `mgmt:catalog/contract/team-work-planning`, guarantee 5, "The plan allocates no responsibility", is the mirror).
- **In a departure, allocation decides.** This capability decides, by the team's consensus, who takes each of a departing member's responsibilities; the departure handover only lists the responsibilities and carries the decision out, and commitment matching waits for the new allocation (steward survey decision, Team Management 5).
- **A gap goes on only when reallocation has not closed it.** Gaps and unmatched work come back here; a responsibility no member takes on goes to Membership & hiring only after that (steward survey decisions, Team Management 5 and 6).
- **During an open complaint the team learns only that cover is needed.** Before reallocating, the team is told by Employment & separation only that a member's responsibilities need cover for a time; no complaint content reaches the allocation (steward survey decision, Team Management 11).

Not settled; each is an open question:

- An allocation that touches the CEO's or the CTO's named authority (open question 3).
- Return from a long absence (open question 5).

## Rules it depends on

No rule about allocation itself is written; none is needed beyond these.

- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, invariant, draft; worded for a Product Team, extended to the Management Team by its domain map): the team's agreement to an allocation.
- [The Management Team decides by consensus unless a decision is on the executive decision list](../policies/consensus-unless-on-the-executive-decision-list.md) (Management Team, draft).
- [The code of conduct and the conflict-of-interest rule are set in Governance](../policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md) (Management Team, draft): applies to the team's consensus on an allocation; what the rule requires is not recorded.
- Management domain map, Decisions from review, "Where does a team member's long absence sit?" and the hiring decisions of 5 December 2026. No catalog policy states them yet.

## Used by

- `mgmt:journey/mgmt-member-departure-handover`, "Handing over a departing Management Team member's responsibilities", stage 4, Reallocation of the departing member's responsibilities.
- `mgmt:journey/mgmt-member-hiring`, stage 1, Identification of the membership need, as a "consider" use only (open register mgmt-069). The journey has no founder-role case: a founder is not hired, and when a founder leaves the board appoints the successor CEO or CTO, with the team's hiring journey assisting (Board answer 1, open register mgmt2-011; the earlier note of a founder-role deviation, mgmt-026, is withdrawn).
- Also, in the graph, not taken through phase 5 for this capability: `mgmt:journey/mgmt-new-member-onboarding` (stage 2), `mgmt:journey/mgmt-member-long-absence-cover` (stages 2 and 5), `mgmt:journey/mgmt-responsibility-coverage-cycle` (stage 2), `mgmt:journey/mgmt-code-of-conduct-in-team` (stage 3).

## Specification

[`../specifications/responsibility-allocation.feature`](../specifications/responsibility-allocation.feature)

## Contract

[`../contracts/responsibility-allocation.md`](../contracts/responsibility-allocation.md) (draft)

## Personal data

Which member holds which responsibility, that a member accepted it, and the team's consensus on it are facts about members, held in Responsibilities & TMLUs in the team's own records. The allocation holds no reason for a departure or an absence. Nothing is stored in this repository.

## Open questions

1. *Settled (steward survey decision, Team Management 5):* this capability decides, by the team's consensus, who takes each of a departing member's responsibilities; the handover lists and carries out. The handover's graph description, which still includes "reallocating a departing or long-absent member's responsibilities", is to be reworded in the graph.
2. **What a responsibility is.** The glossary's *Allocation of responsibilities* ties members to "the team's subdomains"; the coverage review leaves open whether coverage is per subdomain, per role or per responsibility. The same open point holds here.
3. **Named authority.** Where an allocation touches the CEO's or CTO's named authority, the executive decision list applies; only one entry is named (journey `mgmt:journey/mgmt-responsibility-coverage-cycle`, stage 2, gap; Management domain map, open question 6).
4. *Settled (steward survey decisions, Team Management 5 and 6):* a responsibility no member accepts, once reallocation has not closed it, goes to Membership & hiring. Whether it passes from here directly or through the handover's and the coverage review's gap is a matter of the graph's typed edges, not of the outcome.
5. **Return from a long absence.** No capability names handing responsibilities back (`mgmt:journey/mgmt-member-long-absence-cover`, stage 5, gap).
6. *Settled (steward survey decision, Team Management 11):* during an investigation the team is told only that a member's responsibilities need cover for a time, with no complaint content, by Employment & separation; cover is then planned as for an absence. No context-map row carries that notice yet.
7. **The allocation and the TMLU.** Management Team members have TMLUs (Coaching & Advice 13; second confirmation cycle, Q-001, 10 December 2026); whether an allocation must be reflected in a TMLU is still open (`mgmt:catalog/contract/member-tmlu-agreement` leaves the order open too).
8. *Settled (steward survey decision, Team Management 1):* the consensus outcome is the team's decision record; there is no second recording act in Team decision recording.
9. **Role question, parked:** who holds the Management Team responsibilities steward role (Management domain map, open question 7).
