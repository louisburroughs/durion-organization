---
id: pt:catalog/contract/responsibility-allocation
status: accepted
steward: pt:role/tmlu-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/responsibility-allocation
graph_nodes: [pt:capability/responsibility-allocation]
sources:
  - pt:catalog/capability/responsibility-allocation
  - pt:catalog/specification/responsibility-allocation
  - pt:catalog/invariant/consensus-not-voting
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-32, mgmt3-041)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-039, pt4-040)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (R-06)
  - mgmt:catalog/contract/break-glass-access-custody
  - mgmt:catalog/contract/workplace-technology-support-to-pt-responsibilities-tmlus-emergency-access
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (mgmt5-008)
---

# Responsibility allocation: capability contract

Promises the team's members that each responsibility considered is held by a member who agreed to take it, and that every gap, overlap and responsibility held by one member only is surfaced to where it is dealt with. It sits in **Responsibilities & TMLUs** (Product Team, Management domain). In `pt:journey/member-hiring` (stage 1) it is where a gap in membership first becomes visible. It is also where the team asks for emergency ("break-glass") access to a registered critical account whose holder is unavailable; the team's consensus authorises the request and the Management Team's Workplace technology & support carries it out (fourth open register, pt4-039 and pt4-040; The Board, R-06 and R-32). The grouping of inputs and outputs below is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The team's responsibilities, set out | The responsibilities the team has to cover | The team's members (specification, scenario 1) | no | always |
| The members available to hold them | Who is in the team and what each already holds | Responsibilities & TMLUs; new members arrive from Membership & hiring (context map, "new members") | yes; held in the team's own records, in Responsibilities & TMLUs | always |
| Each member's agreement to take a responsibility | Agreement given or not given | The member concerned | yes; held in the team's own records | always |
| The registered critical account | Which critical account, registered with Workplace technology & support for emergency access, the request concerns (never its credentials) | Responsibilities & TMLUs; Product succession & continuity contributes by saying whether the account is a tracked key dependency (`pt:role/continuity-steward`, R-06) | no | for an emergency access request |
| That the account's holder is unavailable | That the member who holds the account under the allocation is absent or has left, and the cover plan needs the account | Responsibilities & TMLUs (the allocation) | yes | for an emergency access request |
| The team's authorisation | The team's consensus that the request is made, recorded in Team decision record by the Consensus facilitator (R-32; R-06) | Consensus decisions & escalation | no | before the use is approved |
| The record of the use | That emergency access was used and the account handed to an authorised holder, and that the access was reset. It arrives as event `mgmt:event/break-glass-access-custody/emergency-access-used` (the account id, the date of the use and that the account was handed to an authorised holder; never credentials, never the reason the holder was unavailable), on `mgmt:catalog/contract/workplace-technology-support-to-pt-responsibilities-tmlus-emergency-access`, taken in by `pt:operation/responsibility-allocation/record-emergency-access-use` (fifth open register, mgmt5-008; the operation is a Proposal) | Workplace technology & support, Management Team (two-way row, mgmt3-041; `mgmt:capability/break-glass-access-custody`) | yes | after the use |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Who does what | Which member holds which responsibility | Project management (context map, "who does what") | yes; the team's own record |
| A gap or an overlap | A responsibility no present member takes, or one held twice | Consensus decisions & escalation (context map, "commitments & gaps") | no for a gap; yes for an overlap |
| A responsibility held by one member only | A single-holder responsibility | Product succession & continuity, key dependency tracking (capability entry) | yes; the team's own record |
| The stewardship allocation | For each of the product's domains, the role that holds its stewardship, as a role id; never who holds the role | Catalog stewardship & change control (context map, "Stewardship of each domain allocated as a responsibility, by role"; [cross-domain contract](responsibilities-tmlus-to-catalog-stewardship-change-control-stewardship-allocation.md)) | no |
| A request for emergency access | The registered critical account and that its holder is unavailable; event `pt:event/responsibility-allocation/emergency-access-requested` (id confirmed by `mgmt-shared-operations`, pt4-039) | Workplace technology & support, Management Team, on the two-way row from Responsibilities & TMLUs (mgmt3-041; pt4-040), read by `mgmt:operation/break-glass-access-custody/request-emergency-access-use` | yes |

## Preconditions

1. The team allocates its own responsibilities: domain map, "What the team decides, and what is reserved" ("Allocate responsibilities"); specification, Background.
2. The team's responsibilities have been set out (specification, "Every responsibility is held by a member who agreed to take it"). Which capability sets them out is Open.
3. For an emergency access request: the account is registered as a critical account with Workplace technology & support, and the member who holds it under the allocation is absent or has left and the cover plan needs it (R-06; `mgmt:catalog/contract/break-glass-access-custody`).

## Guarantees

1. Each responsibility considered is held by a member who agreed to take it, and who does what is available for planning the team's work (scenario "Every responsibility is held by a member who agreed to take it").
2. A responsibility that no present member takes is brought to the team for a collective decision (scenario "A gap in membership is brought to the team's decision").
3. It never decides that the team needs a new member: the gap goes to the team's collective decision, and a membership need stated from it is approved by the Membership coordinator, not by a consensus decision of its own (same scenario; The Board, round 5b, 15 December 2026).
4. A responsibility held by one member only is surfaced for key dependency tracking (scenario "A responsibility held by one member only is surfaced").
5. An overlap is surfaced to the team (scenario "An overlap is surfaced to the team").
6. It never changes a member's TMLU (capability entry, Exceptions; no scenario, see Open questions).
7. A request for emergency access to a registered critical account is made by the TMLU steward (`pt:role/tmlu-steward`), never by an AI agent, and is never authorised by the person who asks: the team's consensus authorises it, recorded by the Consensus facilitator, who then approves the use in Workplace technology & support (two-person rule; The Board, R-06 and R-32; pt4-039). The request recovers nothing itself; a Workplace technology & support role carries out the use (K-13). No scenario.
8. *Proposed.* The record that emergency access was used is kept with the team's own records, as received. Recording it authorises nothing, recovers nothing, carries no credentials and never the reason the holder was unavailable, and reallocates no responsibility: that is a separate allocation by the team's consensus. The full record of the use stays in Workplace technology & support (fifth open register, mgmt5-008). No scenario.

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The responsibilities to allocate have not been set out | `pt.not-ready.responsibilities-not-set-out` | Nothing is allocated | Set the responsibilities out, then start again |
| Members do not agree who takes a responsibility | `pt.not-ready.allocation-not-agreed` | That responsibility is held by nobody new; the others stand | Take it to Consensus decision-making as a collective matter (capability entry, Exceptions) |

A gap that no present member takes is not an error: it is an output (guarantee 2).

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: shows as guarantee 3 and as the caller's next step when members do not agree.
- "Allocate responsibilities" is delegated to the team (domain map); it has no catalog rule entry (capability entry, open question 4). Shows as precondition 1.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/responsibility-allocation` | triggers | `pt:capability/consensus-decision-making` | A surfaced gap is brought to the team's decision with no separate request (specification, scenario 2; journey stage 1) |

`pt:capability/consensus-decision-making` requires this capability at stage 1; that edge is reported in its own contract.

The table covers `pt:journey/member-hiring` only. The graph also holds `pt:capability/responsibility-allocation` precedes `bss:capability/budget-planning-advice` and precedes `pt:capability/operating-budget-planning`; the reason for each is open.

## Links

- Capability entry: [`../capabilities/responsibility-allocation.md`](../capabilities/responsibility-allocation.md)
- Specification: [`../specifications/responsibility-allocation.feature`](../specifications/responsibility-allocation.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md)
- Decisions: Product Team domain map, "What the team decides, and what is reserved" ("Allocate responsibilities"); Decisions from review, rows on resignation and long absence (other journeys).
- Cross-domain contracts it relies on: none in this journey; all its links are inside the Product Team. For the emergency access request: [`workplace-technology-support-to-pt-responsibilities-tmlus-emergency-access`](../../../management/knowledge-catalog/contracts/workplace-technology-support-to-pt-responsibilities-tmlus-emergency-access.md) (mgmt3-041). For the stewardship allocation: [`responsibilities-tmlus-to-catalog-stewardship-change-control-stewardship-allocation`](responsibilities-tmlus-to-catalog-stewardship-change-control-stewardship-allocation.md).

## Open questions

1. How an allocation is agreed (the member and the team by consensus, or the member alone) is not recorded (capability entry, open question 1). The second error row depends on it.
2. What makes a gap a membership need: no criterion is recorded; the contract leaves it to the consensus decision.
3. Where the allocation is recorded, and for how long, is not stated.
4. Which capability sets the team's responsibilities out (precondition 2) is not named in any source.
5. Guarantee 6 has no scenario in the specification.
6. What AI may read to surface gaps unprompted (the candidate secondary mode) is undecided; TMLUs are confidential to the team.
7. Settled (fourth open register, pt4-039 and pt4-040; The Board, R-06, 11 December 2026): the break-glass request starts in Responsibilities & TMLUs, here, made by the TMLU steward. Open: whether a member who has resigned and is still at work counts as unavailable (`mgmt.undecided.emergency-access-for-a-departing-holder`, Management's), and guarantees 7 and 8 have no scenario. Settled (fifth open register, mgmt5-008): the use comes back as `mgmt:event/break-glass-access-custody/emergency-access-used` on the row's cross-domain contract; the consuming operation `record-emergency-access-use` is `pt-management`'s Proposal, and its caller (`pt:role/tmlu-steward`, as for the request) is named by analogy with R-06, not by a source.
