---
id: pt:catalog/capability/responsibility-allocation
status: accepted
steward: pt:role/tmlu-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/responsibility-allocation]
sources:
  - mgmt:rag/organizational-operating-model
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-039, pt4-040)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (R-06)
---

# Responsibility allocation

Allocating the team's responsibilities among its members and surfacing gaps, overlaps and responsibilities held by one member only. In the hiring journey, it is where a gap in the team's membership first becomes visible.

## Where it sits

Subdomain **Responsibilities & TMLUs**, in the Product Team's **Management** domain. The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to three other Product Team subdomains: Consensus decisions & escalation (destination of commitments and gaps), Project management (destination of who does what) and Product succession & continuity (destination of the responsibilities held by one member only, for its key dependency tracking).

## Roles

- **Accountable:** TMLU steward (`pt:role/tmlu-steward`).
- **Contributing:** Continuity steward (spreading of responsibilities held by one member only); Work coordinator (use of who does what in planned work); Consensus facilitator (runs the consensus on an allocation).
- **In the hiring journey, stage 1:** the Membership coordinator also takes part.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**, with secondary mode **AI-autonomous**; provider **in-house**. Reason given there: "AI can find gaps, overlaps and single-holder responsibilities unprompted, but members must agree who takes each responsibility."

## Starts when

The team's responsibilities, or the members available to hold them, change or are reviewed. In the hiring journey (stage 1) it starts when the team looks at whether its responsibilities are covered by its present members.

## Ends when

Each responsibility considered is held by a member who has agreed to take it, and any gap, overlap or responsibility held by one member only has been surfaced to where it is dealt with:

- a gap or overlap goes to the team's decisions (Consensus decisions & escalation);
- a responsibility held by one member only goes to key dependency tracking (Product succession & continuity);
- who does what goes to Project management.

In the hiring journey it ends when a gap that present members cannot cover has been stated as a membership need, which is approved by the membership role and not by a consensus decision of its own (5 December 2026; pt-124). In the Product Team that role is the Membership coordinator, a recorded deviation from the hiring shape (The Board, round 5b, 15 December 2026).

## Exceptions

- **A gap that no present member takes.** Allocation does not settle it. It goes to the team's decision; hiring is one possible answer, and the choice among answers (hire, select from the Technical Team, exchange, drop or reschedule work) is the team's.
- **Members do not agree who takes a responsibility.** It is a collective matter and goes to Consensus decision-making ([`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md)).
- **A member's long absence or departure.** Reallocation and cover planning sit in the same subdomain (domain map, Decisions from review, rows on resignation and long absence) and use this capability from other journeys.
- **A change that alters a member's commitments.** The member's TMLU is negotiated and reviewed in separate candidate capabilities (TMLU negotiation, TMLU review); this capability does not change a TMLU.
- **A critical account whose holder is unavailable.** The emergency ("break-glass") access request starts here: the TMLU steward asks, the team's consensus authorises it (recorded by the Consensus facilitator), the Continuity steward says whether the account is a tracked key dependency, and Workplace technology & support in the Management Team carries out the use (fourth open register, pt4-039 and pt4-040; The Board, R-06 and R-32, K-13). The request never authorises itself.

## Rules it depends on

- Allocating responsibilities is delegated to the Product Team: domain map, "What the team decides, and what is reserved" ("Allocate responsibilities"), and the same row of the operating model's Product Teams table. No separate rule entry is written for this; the brief's list of rule owners does not include one. See Open questions.
- [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md), where an allocation needs a collective decision.

## Used by

- `pt:journey/member-hiring`, "Hiring a team member", stage 1, Identification of the membership need.
- Other journeys in the graph, not taken through phase 5 yet, including: `pt:journey/new-member-integration` (stage 3), `pt:journey/tmlu-agreement` (1), `pt:journey/responsibility-reallocation` (1, 2), `pt:journey/long-absence-cover` (2), `pt:journey/member-resignation` (3), `pt:journey/member-exchange` (2), `pt:journey/member-removal` (5), `pt:journey/team-rebuild` (3), `pt:journey/work-planning-cycle` (3), `pt:journey/key-person-dependency-reduction` (2), `pt:journey/on-call-arrangement` (1). The full list is in [`../../domain-models/journey-map.md`](../../domain-models/journey-map.md).

## Specification

[`../specifications/responsibility-allocation.feature`](../specifications/responsibility-allocation.feature)

## Contract

[`../contracts/responsibility-allocation.md`](../contracts/responsibility-allocation.md) (draft)

## Personal data

Who holds which responsibility in a real team, and the content of any member's TMLU, are the team's own records. Neither is stored in this repository.

## Open questions

1. **How is an allocation agreed?** The graph's mode reason says "members must agree who takes each responsibility". No source says whether that is the member and the team by consensus, or the member alone within delegated authority, or how it relates to the TMLU.
2. **What makes a gap a membership need?** No recorded criterion separates a gap that present members should absorb from one that justifies a new member. The specification leaves the judgement to the team's consensus decision.
3. **Where is the allocation recorded?** The domain map says the team keeps its own TMLU records; it does not say whether the allocation of responsibilities is a separate record, or what its retention is.
4. **"Allocate responsibilities" as a rule entry.** The delegation is recorded in the domain map but has no catalog policy. Should it get one (for example `policies/team-allocates-its-own-responsibilities.md`), or be covered by a wider entry on what is delegated to the Product Team?
5. **AI-autonomous surfacing.** The secondary mode would have AI find gaps and single-holder responsibilities unprompted. What it may read to do so (TMLUs are confidential to the team) is undecided.
6. **Role question, parked:** who holds the TMLU steward role is a role question for the Management domain map's open questions.
