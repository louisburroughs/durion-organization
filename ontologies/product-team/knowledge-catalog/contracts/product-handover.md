---
id: pt:catalog/contract/product-handover
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: pt:capability/product-handover
graph_nodes: [pt:capability/product-handover]
sources:
  - pt:catalog/capability/product-handover
  - pt:catalog/specification/product-handover
  - pt:catalog/policy/team-keeps-its-own-tmlu-records
  - pt:catalog/policy/team-manages-its-own-key-person-dependency
  - mgmt:catalog/policy/first-members-and-rebuilding-in-portfolio
  - mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team
  - mgmt:catalog/invariant/only-management-ends-employment
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
---

# Product handover: capability contract

Promises whoever receives a product (a receiving team or successors, the cover the Management Team arranged, or the new members of a rebuilt team) that the product's ontology, knowledge and running procedures pass to them and that the handover is not confirmed until a person has confirmed they are ready. It promises the Management Team that nothing is handed over without its decision, its cover or its rebuild, and that the handover chooses no receiver. It sits in **Product succession & continuity** (Product Team, Product Evolution domain). The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The Management Team's decision on a transfer or split | That the product is to be transferred, or the team split, and to whom | Product portfolio management, Management Team. The context-map row that carries succession decisions ends in New product & ontology proposals (open question 2) | no | when a product is transferred |
| The cover arranged | That cover has been arranged for the product, and who the cover is | Product portfolio management, Management Team (context map, "Cover for a product whose team cannot run it") | yes; the identity of the people arranged as cover; held in Product portfolio management | when a product is handed to cover |
| That the team is being rebuilt, and the formed members who have joined | A fact about the team; the identity of each new member | Membership & hiring (the team's own; Team rebuild cooperation, New member onboarding). No context-map row carries it (open question 2) | yes; held in Membership & hiring | when a team is rebuilt |
| The product's ontology and knowledge | The approved catalog, the domain model and context map, and the evidence behind them | The Product Ontology domain (graph edge; Domain modeler, Catalog steward) | Open: practitioner research material may hold it (open question 7) | always |
| Operational knowledge and running procedures | What is needed to run the product | Site reliability engineer (contributing role) | no | always |
| The team's vendor arrangements | Which vendors the product depends on, and on what arrangements | Team purchasing coordinator (contributing role) | no | Open (open question 5) |
| The agreed key dependency findings | What rests with a single holder and so must be passed on by that holder | Product succession & continuity (Key dependency tracking) | yes; held in Product succession & continuity | when findings exist |
| That the receivers are ready | A person's confirmation | Open: the Continuity steward, the Portfolio steward or the receivers (open question 4) | no | to confirm the handover |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The handover material | What has been gathered to pass on, for people to check and complete | Continuity steward | Open (open question 7) |
| The product handed over | The product's ontology, knowledge and running procedures | The receivers: the receiving team or successors, the people arranged as cover, or the new members of the rebuilt team. No context-map row carries it (open question 2) | Open (open question 7) |
| That the handover is confirmed | A fact about the product | Product succession & continuity; Portfolio steward, Product portfolio management (`pt:journey/product-transfer`, stage 7). No context-map row carries it out (open question 2) | no |

## Preconditions

1. One of: the Management Team has decided to transfer the product or split the team; the Management Team has arranged cover for a product whose team cannot run it; or Product portfolio management is rebuilding the team and a formed member has joined (specification, all four scenarios; capability entry, Starts when).
2. The receivers are known (scenarios "A product is handed to the receiving team after the Management Team has decided the transfer" and "A product its team cannot run is handed to the cover the Management Team arranged").
3. To confirm the handover: a person has confirmed that the receivers are ready (scenario "A product is handed to the receiving team after the Management Team has decided the transfer"). What shows it is Open (open question 4).

## Guarantees

1. Nothing is handed over unless precondition 1 holds; the transfer remains a decision of the Management Team (scenario "Nothing is handed over without the Management Team's decision").
2. The product's ontology and knowledge, and the running procedures, pass to the receivers (scenarios "A product is handed to the receiving team after the Management Team has decided the transfer", "A product its team cannot run is handed to the cover the Management Team arranged" and "The members of a rebuilt team receive the product's knowledge").
3. The handover is confirmed only after a person has confirmed that the receivers are ready; no AI agent confirms it (scenario "A product is handed to the receiving team after the Management Team has decided the transfer"; rests on the capability's candidate mode).
4. It chooses no receiver: not the receiving team, not the cover, not a member of a rebuilt team (scenario "A product its team cannot run is handed to the cover the Management Team arranged"; capability entry, Exceptions).
5. It moves no member, sets no commitment and holds no TMLU, and ends nobody's employment (scenario "The members of a rebuilt team receive the product's knowledge").
6. It assigns no intellectual property and signs no contract (capability entry, Exceptions; no scenario).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A handover is asked for and the Management Team has not decided a transfer, arranged cover or begun a rebuild | `pt.not-ready.product-handover-not-decided` | Nothing is handed over (guarantee 1) | Bring a succession case to the Management Team (Succession case preparation), or wait for its decision |
| The capability is asked to decide the transfer or to choose who receives the product | `pt.not-permitted.matter-reserved-outside-team` (existing) | No receiver is chosen here (guarantee 4) | Take it to Product portfolio management (Management Team) |
| A handover is asked for and nobody is known to receive the product | `pt.not-ready.product-receivers-not-known` | Nothing is handed over (precondition 2) | Wait for the receiving team, the cover or the formed members to be named and, in a rebuild, to have joined |
| The handover is to be confirmed and no person has confirmed that the receivers are ready | `pt.not-ready.product-receivers-not-confirmed-ready` | The handover is not confirmed (guarantee 3) | Have a person confirm readiness, or go on handing over |
| A member is to move, a commitment to be set, employment to change, intellectual property to be assigned or a contract to be signed by the handover | `pt.not-permitted.not-part-of-product-handover` | None of it is done here (guarantees 5 and 6) | Take it to Membership & hiring, Responsibilities & TMLUs or the Management Team, where each sits |
| A handover is looked for and none exists for the product | `pt.not-found.product-handover-not-found` | Nothing is changed | Check whether a transfer was decided, cover arranged or a rebuild begun |
| It must be said whether the receivers are ready and no rule says what shows it or who confirms it | `pt.undecided.product-receivers-readiness` | Open | Stop and raise the open question (open question 4) |
| It must be said whether customer contracts, vendor arrangements, production access, budget or profit participation pass by the handover, or what personal data may pass | `pt.undecided.product-handover-scope` | Only the ontology, knowledge and running procedures pass | Stop and raise the open question (open questions 5 and 7) |
| The team's side is needed and the team has too few members to do the handover | `pt.undecided.team-side-without-members` (existing) | Open: no source says who hands over | Stop and raise the open question (open question 3) |

## Rules enforced

- `mgmt:catalog/policy/first-members-and-rebuilding-in-portfolio`: precondition 1 (rebuild) and guarantee 4.
- `mgmt:catalog/invariant/only-management-ends-employment`: guarantee 5.
- `pt:catalog/policy/team-keeps-its-own-tmlu-records`: guarantee 5.
- `mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team`: guarantee 6.
- Precondition 1 and guarantees 1 and 4 also rest on the Product Team domain map (Product succession & continuity: "The Management Team decides on splitting the team, recruiting successors, transferring the product") and on the decision that Product portfolio management arranges cover; no policy or invariant in a catalog states either yet.

## Related capabilities

Report only; proposed, not in a graph. Edges to capabilities of `mgmt:journey/product-team-rebuild` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/product-handover` | parallel_with | `pt:capability/new-member-onboarding` | Both at journey stage 4, Transfer of product knowledge; onboarding's graph edge to Product succession & continuity is "reliance on successors being brought up to speed" |
| `mgmt:capability/new-hire-intake` | precedes | `pt:capability/product-handover` | Journey stage 3 before stage 4. Precondition 1 (a formed member has joined) is met by intake's hand-back for a person hired, but also by a transfer, so not `requires` |
| `tech:capability/member-transfer-handover` | precedes | `pt:capability/product-handover` | Journey stage 3 before stage 4, for a member who joins by transfer; mere order |
| `pt:capability/product-handover` | precedes | `pt:capability/tmlu-negotiation` | Journey stage 4 before stage 5; guarantee 5 leaves commitments to TMLU negotiation. Mere order |

The edge `pt:capability/key-dependency-tracking` precedes `pt:capability/product-handover` is reported in the [key dependency tracking contract](key-dependency-tracking.md).

## Links

- Capability entry: [`../capabilities/product-handover.md`](../capabilities/product-handover.md)
- Specification: [`../specifications/product-handover.feature`](../specifications/product-handover.feature)
- Rules: [`first-members-and-rebuilding-in-portfolio`](../../../management/knowledge-catalog/policies/first-members-and-rebuilding-in-portfolio.md), [`only-management-ends-employment`](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md), [`ip-assignment-reserved-to-the-management-team`](../../../management/knowledge-catalog/policies/ip-assignment-reserved-to-the-management-team.md), [`../policies/team-keeps-its-own-tmlu-records.md`](../policies/team-keeps-its-own-tmlu-records.md), [`../policies/team-manages-its-own-key-person-dependency.md`](../policies/team-manages-its-own-key-person-dependency.md)
- Decisions: Product Team domain map, Decisions from review, "What is reserved to the Management Team in an emergency?" and "Who forms the first members of a new Product Team, or rebuilds a team that has lost most of its people?"; Management domain map, Decisions from review, "Which Management subdomain arranges cover for a product whose team cannot run it?"
- Cross-domain contracts it relies on: none written. The row "Cover for a product whose team cannot run it" (Product portfolio management to Product succession & continuity) exposes the Management Team's cover, so its contract is the Management Team's to write; none exists yet. No row carries what this capability hands over (open question 2). The Management Team's side of the rebuild is `mgmt:catalog/contract/product-team-rebuilding`.

## Open questions

1. Whether a rebuild is a case of this capability, or the passing of product knowledge to the new members is all New member onboarding: the graph's description names a transfer and cover only; `mgmt:journey/product-team-rebuild` uses both capabilities at stage 4.
2. No context-map row carries the succession decision to Product succession & continuity, the handed-over product to a receiving team or to cover, the confirmation to Product portfolio management, or the arrival of formed members from Membership & hiring.
3. Who hands over when most members have left (gap on stage 3 of `pt:journey/product-cover-handover`).
4. What shows that the receivers are ready, who confirms it, and whether the receivers must agree.
5. Whether customer contracts, vendor arrangements, production access, budget and profit participation pass by this capability (gaps on stages 4 and 6 of `pt:journey/product-transfer`).
6. What is handed back from cover and by whom, and what a handover to a buyer outside Durion may contain.
7. What personal data may pass with product knowledge and customer relationships, in particular to cover from outside the team. No legal point is stated here; US federal and state law (states not listed), Canadian law and the customer contracts would bear on it and no source is in the RAG.
8. Guarantee 6 has no scenario.
