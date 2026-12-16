---
id: pt:catalog/contract/product-continuity-planning
status: accepted
steward: pt:role/continuity-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/product-continuity-planning
graph_nodes: [pt:capability/product-continuity-planning]
sources:
  - pt:catalog/capability/product-continuity-planning
  - pt:catalog/specification/product-continuity-planning
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/policy/team-keeps-its-own-tmlu-records
  - pt:catalog/policy/team-manages-its-own-key-person-dependency
  - pt:catalog/contract/key-dependency-tracking
  - pt:catalog/contract/product-handover
  - mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team
  - mgmt:catalog/invariant/only-management-ends-employment
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 1)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 14)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 11)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-111)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 6 and 7)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (16)
  - ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3)
  - ontologies/management/domain-models/reviews/open-register-3/CONFIRMATIONS-3.md (K-03)
---

# Product continuity planning: capability contract

Promises the team that it has one continuity plan for its product, that no plan stands until the members have agreed it, and that the plan changes nobody's commitments. It promises the Management Team that the plan decides nothing reserved to it: no split, no recruiting of successors, no transfer and no cover. It sits in **Product succession & continuity** (Product Team, Product Evolution domain). It states no law. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Product health | The judgement of whether the product and its team remain sustainable | Product succession & continuity (Product health assessment), on the health that comes from Product roadmap & improvement (context-map row "product health") | no | *Proposed:* Open (open question 2) |
| *Proposed.* The agreed key dependency findings | What rests with a single holder, and its agreed remedy | Product succession & continuity (`pt:catalog/contract/key-dependency-tracking`, Outputs) | yes; held in Product succession & continuity | when findings exist |
| Operational continuity input | What running the product needs to keep going as people change | Site reliability engineer (contributing role). *Proposed:* No context-map row from SRE (open question 5) | no | *Proposed:* Open (open question 2) |
| The team's vendor arrangements | Which vendors the product depends on, and how the arrangements continue | Team purchasing coordinator (contributing role). *Proposed:* No context-map row from Purchasing & outside services (open question 5) | no | *Proposed:* Open (open question 2) |
| The vendor services the product depends on, and vendor failure notice | The vendor services Reliability monitoring publishes as those the product depends on, and notice that one of them has failed (Product Development 11) | Reliability monitoring, SRE (`pt:capability/reliability-monitoring`). The context-map row is still to be added (open question 5) | no | when a vendor failure notice arrives: the plan records it (guarantee 8; open register, pt-111) |
| Members' own intentions and circumstances | What each member has said of their own plans, as far as it bears on support of the product | The members themselves, in discussion (graph, reason for the mode) | yes; held in the team. *Proposed:* Open: what may be recorded (open question 3) | *Proposed:* Open (open question 3) |
| The Management Team's decision on a transfer, a split or a succession | That the product is to be transferred, the team split or successors recruited | Product portfolio management, Management Team. *Proposed:* The context-map row that carries succession decisions ends in New product & ontology proposals (open question 5) | no | when a decided action or a handover is planned |
| The members' agreement | That the members agree, or do not agree, the plan at its periodic review | The team's members, by consensus, recorded with Consensus decisions & escalation (Product Evolution 1) | no | at the periodic review; an update between reviews does not wait for it |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The proposed continuity plan | A draft plan, with the places where support of the product is not covered | Continuity steward; the members | *Proposed:* Open (open question 3) |
| The agreed continuity plan | How the product stays supported as the team and its members change | Product succession & continuity (kept there; read by Product handover and Succession case preparation) | *Proposed:* Open (open question 3) |
| A concern that the product cannot stay supported by the team's own means | A fact about the product, to be set out as a succession case | Product succession & continuity (Succession case preparation) | no |
| *Proposed.* The plan of a decided action | What the team must do after a succession decision, or for a handover | Work coordinator, Project management (`pt:journey/succession-decision`, stage 6; `pt:journey/product-transfer`, stage 1). No context-map row carries it (open question 5) | no |
| The transfer plan | For a decided transfer or split: what passes to the receivers, in what order and by when; part of the continuity plan (Product Evolution 14) | Product handover (same subdomain), whose confirmation requires it agreed | no |

## Preconditions

1. For a plan to stand at its periodic review: the Continuity steward has proposed it and the members have agreed it by consensus (specification, scenarios "A continuity plan stands once the members have agreed it" and "A plan the members have not agreed does not stand"; Product Evolution 1). Between reviews the Continuity steward brings the plan up to date alone (scenario "The Continuity steward updates the plan between reviews"; Product Evolution 1).
2. For the plan to cover a handover: the Management Team has decided the transfer or split (scenario "The plan is brought up to date for a transfer the Management Team has decided"). The transfer plan is then part of the continuity plan (Product Evolution 14).

Which inputs must be present before a plan is proposed is Open: no source makes any a condition (open question 2).

## Guarantees

1. An agreed continuity plan shows how the product stays supported as the team and its members change (scenario "A continuity plan stands once the members have agreed it").
2. No plan stands at its periodic review until the members have agreed it by consensus; an earlier agreed plan stays as it was (scenario "A plan the members have not agreed does not stand"). An update the Continuity steward makes between reviews stands without waiting for consensus and is taken into the next periodic review (scenario "The Continuity steward updates the plan between reviews"; Product Evolution 1).
3. The plan decides nothing reserved to the Management Team: it splits no team, recruits no successors, transfers no product and arranges no cover. A concern the team cannot meet by its own means goes to Succession case preparation (scenario "The plan decides nothing that is reserved to the Management Team").
4. The plan changes no TMLU, reallocates no responsibility, hires and moves nobody and ends nobody's employment (the same scenario; capability entry, Exceptions).
5. A plan brought up to date for a decided transfer chooses no receiver (scenario "The plan is brought up to date for a transfer the Management Team has decided").
6. The plan is the team's own: it gives no company-wide view of continuity (capability entry, Exceptions; no scenario).
7. The transfer plan for a decided transfer or split is held in the continuity plan, not in Product handover (scenario "The plan is brought up to date for a transfer the Management Team has decided"; Product Evolution 14).
8. A vendor failure notice is recorded against the matching vendor dependency and the plan is marked as needing review. The Continuity steward updates the plan between reviews without waiting for consensus, and the next periodic review takes the change to the team's consensus. SRE's published vendor services are used to find the sections of the plan that depend on the vendor. Where the team leaves the vendor, the plan hands over to `pt:capability/team-vendor-exit-planning`; the team's consensus decides whether to start exit planning, and neither the budget nor the purchasing limits change (scenarios "A vendor failure notice is recorded against the matching vendor dependency" and "A vendor failure that leads the team to leave the vendor hands the plan to exit planning"; open register, pt-111, Board choice).

## Error behaviour

New codes are proposed in the notes for the team's `contracts/errors.md`. No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A plan is relied on, or a decided action is planned from it, and the members have not agreed it | `pt.not-ready.continuity-plan-not-agreed` | No plan stands; an earlier agreed plan is unchanged (guarantee 2) | Put the proposed plan to the members |
| The members do not agree the proposed plan, including at its periodic review | `pt.declined.continuity-plan-not-accepted` | The proposal does not stand; the earlier agreed plan stays as it was (guarantee 2) | Change the plan and propose it again; where the members still cannot agree, take the matter through the team's consensus-failure route in Consensus decisions & escalation: Business Support's consensus facilitation first, then the Consensus facilitator sends it to the Management Team, whose decision binds the team once the team and facilitation have both failed (K-03) (the plan is not a hiring decision); the team never sends it to the board of directors itself (third open register, escalation path E-0 to E-3, `open-register-3/REVISIT.md`) |
| The plan is asked to decide a split, the recruiting of successors, a transfer or cover | `pt.not-permitted.matter-reserved-outside-team` (existing) | Nothing is decided here (guarantee 3) | Set the matter out in Succession case preparation for the Management Team |
| The plan is asked to reallocate a responsibility, change a TMLU, hire or move a member | `pt.not-permitted.not-part-of-continuity-planning` | Nothing is changed here (guarantee 4) | Take it to Responsibilities & TMLUs or Membership & hiring |
| A handover is to be planned and the Management Team has not decided a transfer or split | `pt.not-ready.product-handover-not-decided` (existing) | No handover is planned (precondition 2) | Wait for the Management Team's decision, or bring a succession case |
| *Proposed.* A plan is looked for and none exists for the product | `pt.not-found.continuity-plan-not-found` | Nothing is changed | Have a plan proposed |
| *Proposed.* It must be said what a plan has to hold, how often it is brought up to date, or whether the product counts as successful, and no rule says | `pt.undecided.continuity-plan-content` | Open: nothing is fixed | Stop and raise the open question (open question 2) |
| *Proposed.* It must be said what may be recorded of a member's intentions and circumstances, or who may see it | `pt.undecided.member-intentions-in-continuity-plan` | Open: nothing about a named member is recorded on an assumed rule | Stop and raise the open question (open question 3) |
| *Proposed.* The team has too few members to hold the accountable role or agree a plan | `pt.undecided.team-side-without-members` (existing) | Open: no source says who plans | Stop and raise the open question (open question 6) |

## Rules enforced

- `mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team`: precondition 2 and guarantees 3 and 5.
- `pt:catalog/invariant/consensus-not-voting`: precondition 1 and guarantee 2, where the members' agreement is a consensus decision (open question 4).
- `pt:catalog/policy/team-keeps-its-own-tmlu-records` and `mgmt:catalog/invariant/only-management-ends-employment`: guarantee 4.
- `pt:catalog/policy/team-manages-its-own-key-person-dependency`: guarantee 6.
- Precondition 1 also rests on Product Evolution 1 (consensus at the periodic review); no rule in a catalog states that a continuity plan needs the members' agreement.

## Related capabilities

Edges to capabilities of `pt:journey/product-transfer`, and the `triggers` edge from open register pt-111; all are in the graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/product-handover` | requires | `pt:capability/product-continuity-planning` | The handover's confirmation requires the agreed transfer plan, which is part of the continuity plan (Product Evolution 14). Replaces the earlier `parallel_with`; stage 1 of `pt:journey/product-transfer` then uses this capability only. Now in the graph |
| `pt:capability/product-continuity-planning` | precedes | `pt:capability/approved-knowledge-publishing` | Stage 1 before stage 2. Mere order |
| `pt:capability/product-continuity-planning` | precedes | `pt:capability/catalog-version-history` | Stage 1 before stage 2. Mere order |
| `pt:capability/product-continuity-planning` | triggers | `pt:capability/team-vendor-exit-planning` | Where the team leaves a vendor after a failure notice, the plan hands over to exit planning (guarantee 8; open register, pt-111); the exit starts only on the team's consensus. In the graph: `triggers` (The Board, 13 December 2026) |

Not reported: a `requires` edge to `mgmt:capability/product-succession-and-retirement` (precondition 2 rests on its decision, but that capability is the journey's trigger, not one of its stages), and an edge to `pt:capability/key-dependency-tracking` (an input, in another journey).

## Links

- Capability entry: [`../capabilities/product-continuity-planning.md`](../capabilities/product-continuity-planning.md)
- Specification: [`../specifications/product-continuity-planning.feature`](../specifications/product-continuity-planning.feature)
- Rules: [`product-succession-and-retirement-reserved-to-the-management-team`](../../../management/knowledge-catalog/policies/product-succession-and-retirement-reserved-to-the-management-team.md), [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md), [`../policies/team-keeps-its-own-tmlu-records.md`](../policies/team-keeps-its-own-tmlu-records.md), [`../policies/team-manages-its-own-key-person-dependency.md`](../policies/team-manages-its-own-key-person-dependency.md), [`only-management-ends-employment`](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md)
- Decisions: Product Team decisions from the steward survey, Product Evolution 1 and 14, Product Development 11; open register pt-111; third open register E-0 to E-3 (`open-register-3/REVISIT.md`) and K-03. Product Team domain map, Decisions from review, "Who holds the company-wide view of key-person dependency?", "What is reserved to the Management Team in an emergency?" and "Where does a team member's long absence sit?"
- Cross-domain contracts it relies on: none. The row "product health" runs inside the Product Evolution domain, where subdomains may share a model. The row "Cover for a product whose team cannot run it" exposes the Management Team's cover, so its contract is the Management Team's to write. No other row touches the capability (open question 5).

## Open questions

1. *Settled (Product Evolution 14):* the transfer plan is part of Product continuity planning. The graph still uses Product handover at stage 1 of `pt:journey/product-transfer`.
2. What a continuity plan holds, which inputs must be present, how often the periodic review takes place, and what "successful" means. (What the plan does with a vendor failure notice is settled: guarantee 8, open register pt-111; `pt.undecided.team-side-without-members` stays.)
3. What may be recorded of a member's own intentions and circumstances, who may see it and how long it is kept. No legal point is stated here; US federal and state law (states not listed) and Canadian law on employee personal information would bear on it and no source is in the RAG.
4. *Settled (Product Evolution 1; the consensus-failure route):* consensus is needed at the periodic review, not for the Continuity steward's updates between reviews. When the members cannot agree at a review, the earlier agreed plan stays and the matter follows the route every team decision follows when consensus fails. *As replaced by The Board on 10 December 2026 (third open register, E-0 to E-3, `open-register-3/REVISIT.md`, which supersedes Strategy & Governance 6 and 7, open register tech-066 and pt-116, and open register 2 pt2-039 on this point):* Business Support's consensus facilitation, then the Management Team's decision, sent and recorded by the team's Consensus facilitator; the decision binds the team except on a hiring decision; the board of directors weighs in only when the Management Team cannot reach consensus, and the team never sends a matter to the board of directors itself. `pt.undecided.continuity-plan-agreement` is no longer raised here (open register 2, confirmation 16, 10 December 2026).
5. No context-map row carries operational input from SRE, vendor arrangements from Purchasing & outside services, the cover plan from Responsibilities & TMLUs, the plan of a decided action to Project management, the succession decision into Product succession & continuity, or the report to the Management Team that the team cannot run its product.
6. Who plans when most members have left (gap on stage 1 of `mgmt:journey/product-cover-arrangement`).
7. Guarantee 6 has no scenario.
