---
id: pt:catalog/contract/authorized-venture-handover
status: accepted
steward: pt:role/venture-proposer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/authorized-venture-handover
graph_nodes: [pt:capability/authorized-venture-handover]
sources:
  - pt:catalog/capability/authorized-venture-handover
  - pt:catalog/specification/authorized-venture-handover
  - pt:catalog/contract/new-venture-proposal
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 13)
---

# Authorized venture handover: capability contract

Promises whoever takes up an authorized venture that they receive the proposal, the drafted ontology and what the proposing team learned; and promises the proposing team and the Management Team that nothing is handed over before authorization, that the hand-over assigns no intellectual property, and that the proposing team's own product stays with it. It sits in **New product & ontology proposals** (Product Team, Product Evolution). `mgmt:journey/new-venture-to-running-team` uses it at stage 6. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The venture decision | That the Management Team has authorized the venture | Product portfolio management (Management Team); held by the team under `pt:catalog/contract/new-venture-proposal`, guarantee 4 | no | always |
| Who takes up the venture | The first members formed for the new Product Team; *Proposed:* or another receiver (open question 2) | Product portfolio management (Management Team; domain map, Decisions from review). *Proposed:* Open: no context-map row carries it | yes (the identity of the first members); *Proposed:* held in Product portfolio management and, for employment, Human Resources (Management Team) | always |
| The venture proposal | The submitted proposal with its parts | New product & ontology proposals (`pt:capability/new-venture-proposal`) | no | always |
| The drafted ontology | The proposed ontology as modelled | Domain modeling & context mapping (graph: "home of the modeled proposed ontology that is handed over") | no | always |
| What the proposing team learned | Findings from preparing the proposal, by kind | The proposing team; Venture proposer (candidate role) | *Proposed:* Open (open question 4); no, it names no person | always |
| That the assignment of IP from outside Durion is executed | That intellectual property the venture needs from outside Durion has been assigned to Durion: approved in Product portfolio management and signed by a listed signatory (Strategy & Governance 13) | Product portfolio management (Management Team; `mgmt:capability/ip-ownership-and-assignment-approval`). No context-map row carries it (open question 3) | no | when the venture needs IP from outside Durion |
| What passes with the venture | What the proposing team and the Portfolio steward agree passes (`pt:journey/authorized-venture-handover`, stage 2) | Venture proposer and Portfolio steward (candidate roles) | *Proposed:* Open (members joining is undecided; open question 1) | *Proposed:* Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The handed-over venture material | The proposal, the drafted ontology and what the proposing team learned | Whoever takes up the venture. *Proposed:* Open: which subdomain of the new team (the journeys name its Domain modeling & context mapping and Team budget & P&L); no context-map row carries it | no, as *Proposed* |
| *Proposed.* That the venture has been handed over | The state of the hand-over | The proposing team; Product portfolio management. Open: whether the receiver acknowledges it (open question 5) | no |

## Preconditions

1. The Management Team has authorized the venture (scenario "An authorized venture is handed over to those who take it up", first Given; made true by `mgmt:capability/new-venture-authorization`).
2. A venture proposal was submitted and is held with its parts (`pt:catalog/contract/new-venture-proposal`, guarantees 1 and 4).
3. Whoever takes up the venture is known: for a new Product Team, its first members have been formed in Product portfolio management (same scenario, second Given; made true by `mgmt:capability/venture-establishment`). For any other receiver: Open (open question 2).
4. Where the venture needs intellectual property from outside Durion, its assignment to Durion has been executed (scenario "The hand-over waits for the assignment of IP from outside Durion"; Strategy & Governance 13).

## Guarantees

1. Those who take up the venture hold the venture proposal, the drafted ontology and what the proposing team learned ("An authorized venture is handed over to those who take it up").
2. Nothing is handed over as an authorized venture before the Management Team has authorized it ("A venture that is not authorized is not handed over").
3. The hand-over assigns no intellectual property; approving an IP assignment stays in Product portfolio management ("The hand-over assigns no intellectual property").
4. The proposing team's existing product and its mandate are not handed over ("The proposing team keeps its own product"; journey outcome: "the proposing team's product is unaffected").
5. The capability forms no team and commits no funding; *Proposed:* it moves no member. Forming the first members sits in Product portfolio management (domain map, Decisions from review; no scenario).
6. Nothing is handed over while an assignment of IP from outside Durion that the venture needs is not executed (precondition 4; scenario "The hand-over waits for the assignment of IP from outside Durion"; Strategy & Governance 13).

It promises nothing about whether members of the proposing team join the venture, or about what the proposing team owes the venture afterwards (open questions 1 and 7).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A hand-over is asked for and the venture has not been authorized, or was declined | `pt.not-ready.venture-not-authorized` | Nothing is handed over (guarantee 2) | Wait for the venture decision; a declined venture is not handed over |
| *Proposed.* A hand-over is asked for and nobody is known to take up the venture | `pt.not-ready.venture-receiver-not-known` | Nothing is handed over | Wait for the first members to be formed in Product portfolio management (venture establishment) |
| *Proposed.* A hand-over is asked for and no proposal is held | `pt.not-found.venture-proposal-not-found` (New venture proposal's code) | Nothing is handed over | Check whether a proposal was submitted |
| *Proposed.* A hand-over is looked for and none exists for the venture | `pt.not-found.venture-handover-not-found` | Nothing is returned as a hand-over | Check whether the venture was authorized |
| A hand-over is asked for and an assignment of IP from outside Durion that the venture needs is not executed | `pt.not-ready.venture-ip-assignment-not-executed` | Nothing is handed over (guarantee 6) | Wait for the assignment to be approved in Product portfolio management and signed by a listed signatory, then ask again |
| The hand-over is to assign intellectual property or form the team, *Proposed:* or move a member | `pt.not-permitted.matter-reserved-outside-team` (existing code) | Nothing of the kind is done here (guarantees 3 and 5) | Take it to Product portfolio management |
| *Proposed.* A member of the proposing team is to pass to the venture with the hand-over | `pt.undecided.proposing-member-joining-venture` | Open: no member passes by this capability | Stops and raises the open question (open question 1) |
| *Proposed.* The venture is taken up by the proposing team itself or another existing team | `pt.undecided.venture-receiver-other-than-new-team` | Open | Stops and raises the open question (open question 2) |

## Rules enforced

No catalog policy or invariant exists for this capability. It upholds statements of the domain maps that have no catalog entry: the Management Team decides whether to authorize a new venture (precondition 1, guarantee 2); the first members of a new Product Team are formed in Product portfolio management (precondition 3, guarantee 5); assigning IP is reserved outside the team and approved in Product portfolio management (guarantee 3).

## Related capabilities

Edges to capabilities of `mgmt:journey/new-venture-to-running-team` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Authorized venture handover | requires | New venture authorization (`mgmt:capability/new-venture-authorization`) | Precondition 1: it starts "once the Management Team has authorized it" (graph description) |
| Authorized venture handover | requires | New venture proposal (`pt:capability/new-venture-proposal`) | Precondition 2 |
| Authorized venture handover | requires | Venture establishment (`mgmt:capability/venture-establishment`) | Precondition 3: the first members who take the venture up are formed there (stage 5; graph edge "formation of the first members who take it up"). Venture establishment is also used at stage 7, after the hand-over; the edge concerns stage 5 only |
| Authorized venture handover | requires | IP ownership and assignment approval (`mgmt:capability/ip-ownership-and-assignment-approval`) | Precondition 4: the hand-over waits for the executed assignment of IP from outside Durion (Strategy & Governance 13). Replaces the earlier `precedes` in the other direction (stage 3 before stage 4 of `pt:journey/authorized-venture-handover`); now in the graph |

## Links

- Capability entry: [`../capabilities/authorized-venture-handover.md`](../capabilities/authorized-venture-handover.md)
- Specification: [`../specifications/authorized-venture-handover.feature`](../specifications/authorized-venture-handover.feature)
- Rules: none in the catalog
- Decisions: Product Team domain map, Decisions from review, "Who forms the first members of a new Product Team, or rebuilds a team that has lost most of its people?"; Management domain map, Decisions from review, "Who approves IP assignments and owns Durion's intellectual property?"
- Cross-domain contracts it relies on: none exists for the hand-over. [`new-product-ontology-proposals-to-product-portfolio-management-proposals`](new-product-ontology-proposals-to-product-portfolio-management-proposals.md) brings the venture decision back; it does not carry the hand-over (its open question 6).

## Open questions

1. Whether members of the proposing team may join the new venture, and how.
2. Who takes up the venture when it is not a new Product Team.
3. No context-map row carries the hand-over to a new Product Team or to Product portfolio management, or the identity of the first members to the proposing team; so no cross-domain contract was written and the tool design has no event.
4. What "what the proposing team learned" holds and whether it may contain personal data.
5. Whether the receiver acknowledges the hand-over, and what shows it is complete.
6. The order of the hand-over and the IP assignment. *Partly settled (Strategy & Governance 13):* the hand-over waits for the assignment of IP from outside Durion; the order for IP Durion already owns is not stated.
7. What the proposing team still owes the venture afterwards.
8. Whether handing the modelled ontology to the new team belongs here or to Proposed ontology drafting.
