---
id: pt:catalog/contract/capacity-and-cost-planning
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: pt:capability/capacity-and-cost-planning
graph_nodes: [pt:capability/capacity-and-cost-planning]
sources:
  - pt:catalog/capability/capacity-and-cost-planning
  - pt:catalog/specification/capacity-and-cost-planning
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/revenue-and-cost-forecasting
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 6)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 7)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 1)
---

# Capacity and cost planning: capability contract

Promises a Product Team that a capacity plan and the forecast of what the capacity costs are drafted from load and reliability measurements, stand only once the accountable role has approved them, and by themselves agree no budget, buy nothing and change no production capacity. Written for `pt:journey/operating-budget-setting`, stage 1 ("Gathering of revenue expectations and planned spend"); the capability's other four journeys were read for inputs and triggers only. The capability sits in **DevOps** (`pt:subdomain/devops`). It is a draft of a candidate capability; all roles named are candidates, and the grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Load and reliability measurements | How much load the running product carries and how reliably it carries it | SRE; Site reliability engineer (graph edges; same domain) | no: measurements of the product. Whether a measurement can identify a customer or a person is not recorded | always (spec scenario 1) |
| Usage trends | How customers' use of the product is changing | Business analytics (graph edge). Open: no context-map row carries it | no: the graph describes trends. Whether they can identify a customer or a person is not recorded | Open (open question 5) |
| The approval of the capacity plan | That the accountable role approves or declines the drafted plan and its cost forecast | Delivery engineer | no | always, before a draft is the plan |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The capacity plan | The infrastructure capacity planned to meet the expected production load, with the load forecast it rests on | DevOps; the Delivery engineer | no |
| The production and infrastructure cost forecast | The forecast cost of the planned capacity, that is, of running the product in production | Team budget & P&L (graph edge): Revenue and cost forecasting, which carries it into the forecast; it reaches the draft budget only through that forecast (Finance 6). Open: no context-map row carries it (open question 5) | no |
| The tracked cost of capacity | What the capacity has cost, read from the cloud and technology providers' own figures; reconciling it with the team's budget is Team budget & P&L's work, not this capability's (third open register, pt3-047, 10 December 2026) | DevOps; Team budget & P&L reconciles it with the budget | no |

## Preconditions

1. Load and reliability measurements are available from SRE (spec scenario "A capacity plan and its cost forecast are prepared from load measurements and approved"; graph edges to SRE and from the Site reliability engineer; made true by `pt:capability/reliability-monitoring`, which no catalog entry describes yet).
2. Before a draft is the plan: the Delivery engineer has approved it and its cost forecast. The plan stands on that approval; it needs no consensus of the team (scenario "A drafted capacity plan is not the plan until the Delivery engineer has approved it"; the candidate mode and its reason in the graph; Finance 7).

## Guarantees

1. An approved capacity plan states the capacity planned for the expected production load, the load forecast it rests on and the forecast of what that capacity costs; the production and infrastructure cost forecast goes to Revenue and cost forecasting, and reaches the draft budget only through the forecast (scenario "A capacity plan and its cost forecast are prepared from load measurements and approved"; graph description; Finance 6).
2. A draft is never given as the plan, and its cost is never given as the production and infrastructure cost forecast, before the Delivery engineer has approved it; a declined draft does not stand, and an earlier approved plan is unchanged by it (scenarios "A drafted capacity plan is not the plan until the Delivery engineer has approved it" and "A draft the Delivery engineer declines does not stand").
3. An approved plan agrees no budget, commits no spend, buys nothing and changes nothing in production: nothing in the plan commits spend until the agreed budget holds it, the team's operating budget and any change to it are agreed only by the team's consensus (Finance 7), capacity is bought through Product purchasing within the budget, and production capacity is adjusted in Production infrastructure operation (scenario "An approved capacity plan neither agrees the budget nor buys or changes capacity"; `pt:catalog/invariant/consensus-not-voting`; context-map row "spend within budget"; `pt:journey/capacity-and-cost-cycle`, stages 4 and 5).

4. The tracked cost of capacity is read from the providers' own figures in DevOps; this capability does not reconcile it with the budget, which is done in Team budget & P&L (third open register, pt3-047 `capacity-cost-tracking-source-undefined`, retired with this Proposal, 10 December 2026). *Draft; no specification scenario yet.*

It promises nothing about the periods a plan covers, what else it contains, or how close the forecast comes to the actual load or cost (open question 2).

## Error behaviour

Codes are proposed in the notes for the team's `contracts/errors.md`. No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A plan is to be drafted and no load and reliability measurements are available (precondition 1) | `pt.not-ready.load-measurements-not-available` | No plan is drafted; an earlier approved plan is unchanged | Have the measurements supplied from SRE, then start again |
| The plan or its cost forecast is asked for and only a draft exists that the Delivery engineer has not approved (precondition 2) | `pt.not-ready.capacity-plan-not-approved` | The draft is not given as the plan or as the cost forecast (guarantee 2) | Take the draft to the Delivery engineer |
| The Delivery engineer declines the drafted plan | `pt.declined.capacity-plan-not-accepted` | The draft does not stand; an earlier approved plan is unchanged (guarantee 2) | Change the draft and propose it again |
| A capacity plan or a cost forecast is looked for and none exists for the product | `pt.not-found.capacity-plan-not-found` | Nothing is returned as a plan or a cost forecast | Have one prepared |
| The caller asks for a plan or a cost forecast for a stated period or budget period | `pt.undecided.capacity-plan-periods-undefined` | Open: no rule says which periods a plan covers | Stop and raise the open question (open question 2) |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: guarantee 3 (a plan and its cost forecast are not an agreed budget).
- Finance 6 and 7 (Product Team `decisions-steward-survey.md`): guarantees 1 and 3 and precondition 2.
- Precondition 2 and guarantee 2 rest on the candidate mode in the graph, not on a catalog rule.
- "Purchases stay within the team budget" (context-map row) is not a catalog rule entry; it shows only in guarantee 3.

## Related capabilities

Edges within `pt:journey/operating-budget-setting` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/revenue-and-cost-forecasting` | requires | `pt:capability/capacity-and-cost-planning` | Both in stage 1. Precondition 2 of `pt:catalog/contract/revenue-and-cost-forecasting`: the forecast of production and infrastructure costs "is made true by" this capability |
| `pt:capability/capacity-and-cost-planning` | parallel_with | `pt:capability/revenue-expectation-forecasting` | Both in stage 1, "Gathering of revenue expectations and planned spend"; no source shows either using the other's output |
| `pt:capability/capacity-and-cost-planning` | parallel_with | `pt:capability/roadmap-prioritization` | Both in stage 1; no source shows either using the other's output |
| `pt:capability/capacity-and-cost-planning` | precedes | `pt:capability/commitment-and-capacity-matching` | Stage 1 before stage 2. Mere order |
| `pt:capability/capacity-and-cost-planning` | precedes | `bss:capability/team-usage-reporting` | Stage 1 before stage 2. Mere order |

Not reported: an edge to `pt:capability/operating-budget-planning` (stage 4). The stages are not adjacent, that contract names no cost forecast among its preconditions, and in this journey the cost forecast reaches the draft budget through the planned spend. `pt:journey/capacity-and-cost-cycle` puts the two in adjacent stages; it was not examined here.

## Links

- Capability entry: [`../capabilities/capacity-and-cost-planning.md`](../capabilities/capacity-and-cost-planning.md)
- Specification: [`../specifications/capacity-and-cost-planning.feature`](../specifications/capacity-and-cost-planning.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md)
- Decisions (domain map "Decisions from review" row, ADR or DDR): none recorded for this capability.
- Cross-domain contracts it relies on: none. No context-map row carries usage trends in or the cost forecast out, so no cross-domain contract could be written (open question 5).

## Open questions

Settled:

1. **What the Delivery engineer's approval commits.** Settled (Finance 7): the plan stands on the accountable role's approval; only the budget and any change to it are agreed by consensus, and nothing commits spend until the agreed budget holds it.

Parked:

2. **The periods a capacity plan covers and what it must contain**, including how much spare capacity it holds, and their relation to the budget period (not recorded either).
3. **Where the tracked cost of capacity comes from.** Settled (third open register, pt3-047, 10 December 2026, with `pt-finance`'s consent in round 3): DevOps reads the providers' own figures; reconciling them with the budget is Team budget & P&L's work (guarantee 4). `pt.undecided.capacity-cost-tracking-source-undefined` is retired.
4. **What happens to an approved plan when a new one is approved**, and how long plans are kept (Records management & retention sets the rules; no period is recorded).
5. **Hand-overs with no context-map row**: usage trends from Business analytics to DevOps; the production and infrastructure cost forecast from DevOps to Team budget & P&L. Needs agreement from `pt-go-to-market` and `pt-finance`.
6. **Whether automatic adjustment of capacity (autoscaling) is part of this capability** or of Production infrastructure operation.
7. **Practice from the Technical Team.** Settled (Delivery Practices & Tooling 1): the row to SRE and DevOps becomes "reliability and observability practices & tooling" and carries capacity-planning practice from Reliability & observability practices, offered for the team to use; the context-map row is not yet renamed.
