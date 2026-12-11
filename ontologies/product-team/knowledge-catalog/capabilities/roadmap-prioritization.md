---
id: pt:catalog/capability/roadmap-prioritization
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/roadmap-prioritization]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/consensus-decision-making
  - mgmt:catalog/contract/strategy-to-product-roadmap-improvement-strategic-themes
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 3)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 6)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 7)
---

# Roadmap prioritization

Deciding and ordering the improvements to the product within its existing scope, as a collective team decision informed by strategy, feedback and analysis. In the journey "Setting the team's operating budget" it is used at stage 1, "Gathering of revenue expectations and planned spend", where the roadmap is one of the things the budget is gathered from.

This is a candidate capability (`props.status: candidate`, `basis: map` in the graph). Nothing in this entry is agreed until its steward approves it.

## Where it sits

Subdomain **Product roadmap & improvement**, in the Product Team's **Product Evolution** domain (`pt:subdomain/product-roadmap-improvement`). The domain map gives the subdomain "Improving the product within its existing scope, informed by strategy, feedback and analysis".

The graph relates the capability to five other subdomains:

- **Consensus decisions & escalation** (Product Team, Management domain): source of the team's consensus decision. Context-map row "Consensus decisions & escalation | Product roadmap & improvement | team decisions": "The roadmap is a collective decision".
- **Customer feedback & discovery** (Product Team, Customer Experience): source of feedback and needs. Context-map row "feedback & needs": "Feedback drives improvement".
- **Business analytics** (Product Team, Go-to-Market): source of usage insights. Context-map row "usage insights": "Usage shapes the roadmap".
- **Profit participation allocation** (Product Team, Finance): source of the R&D fund. Context-map row "R&D fund": "The profit share can fund R&D".
- **Strategy** (Management Team): source of strategic themes. Context-map row "Product roadmap & improvement | strategic themes | Into the Product Team"; the cross-domain contract is the Management Team's ([`strategy-to-product-roadmap-improvement-strategic-themes`](../../../management/knowledge-catalog/contracts/strategy-to-product-roadmap-improvement-strategic-themes.md)).

The graph does not relate the capability to **Team budget & P&L**, and no context-map row runs between Product roadmap & improvement and Team budget & P&L, although the budget journey uses the capability (open question 1).

## Roles

All roles are candidates from the graph. None is agreed.

- **Accountable:** Roadmap steward (`pt:role/roadmap-steward`): keeps the product roadmap and prepares its prioritization for the team's consensus decision, "without authority over members or the final decision" (graph description of the role).
- **Contributing:**
  - Customer insight steward (`pt:role/customer-insight-steward`): evidenced customer needs as input to the prioritization.
  - Business analyst (`pt:role/business-analyst`): usage and results analysis behind the prioritization options.
  - Profit participation steward (`pt:role/profit-participation-steward`): hand-over of the committed R&D fund available to the roadmap.
- **The decision itself** is the team's, by consensus (`pt:capability/consensus-decision-making`, where the Consensus facilitator, `pt:role/consensus-facilitator`, runs the process). No role decides the order.
- **In "Setting the team's operating budget", stage 1:** Roadmap steward, beside the Team finance steward, the Pricing steward and the Site reliability engineer.

## How it is done

Candidate, from the graph:

- **Mode:** AI-assisted.
- **Provider:** in-house.
- **Reason given in the graph:** "Ordering improvements is a consensus decision of the team's members; AI can gather feedback and analysis but cannot hold the decision."

*Proposed* (shape only): the work is described here in two parts, a **prioritization proposal** the Roadmap steward prepares (stage 6 of "Agreeing the product roadmap" is named "Prioritization proposal") and the **agreed roadmap**, which exists only once the team has reached consensus on the proposed order (stage 7 of the same journey).

## Starts when

Drawn from the triggers and stages of the journeys that use the capability (candidates):

- The team opens a roadmap round, or new strategy, feedback or results call for a fresh look (`pt:journey/roadmap-cycle`).
- Stated needs, discovery results, the outcome of an improvement review, a committed R&D fund, an imposed change or a blocked item reach the roadmap (the journeys under "Used by").
- A new budget period approaches, or the current budget no longer fits the product's plans, and the budget is gathered (`pt:journey/operating-budget-setting`, stage 1). Whether a fresh prioritization is made for the budget, or the roadmap already agreed is read, is not recorded (open question 1).

## Ends when

- The team has an agreed, ordered roadmap within the product's existing scope (outcome of `pt:journey/roadmap-cycle`), kept in Product roadmap & improvement. Its items go on to planning through a separate capability (`pt:capability/roadmap-item-handoff`).
- Or the team has not reached consensus on the proposed order: the proposal is not the roadmap, and the matter stays undecided ([Consensus, never voting](../invariants/consensus-not-voting.md), point 3).
- In "Setting the team's operating budget": the agreed roadmap has gone to Revenue and cost forecasting, through which it reaches the draft budget (Finance 6).

## Exceptions

- **No consensus on the proposed order.** The order is not the roadmap. Business Support can coach and advise the team; an unresolved issue goes to the Management Team (invariant, point 3). The route is decided (third open register, E-0 to E-3, 10 December 2026): Business Support's consensus facilitation, then the Consensus facilitator sends the matter to the Management Team, whose decision binds the team once the team and facilitation have both failed (K-03); the team never sends it to the board of directors itself. What counts as deadlock is not set beyond that (no test: any member may escalate once facilitation was tried, P-17, bss3-064). The gap on stage 7 of `pt:journey/roadmap-cycle` still states the old position.
- **An improvement goes beyond the product's existing scope.** It is not ordered here as an improvement: recognising and starting a scope change is a separate capability in the same subdomain (`pt:capability/scope-change-initiation`). Where the line falls is not defined (open question 3).
- **No strategic themes have been set.** The team carries on with its own roadmap; nothing waits on that link (Management Team's cross-domain contract, error row for `mgmt.not-found.themes-and-goals-not-set`).
- **Themes change while the roadmap rests on them.** Open in the Management Team's contract (`mgmt.undecided.themes-changed-while-relied-on`); the roadmap stays the team's.
- **A change the team did not choose (a mandatory cross-team change, a retired standard, an ending AI model).** Product engineering assesses it, and its report is a required input here; nothing is ordered for the change without it. A declared mandatory change then goes to Mandatory change planning, and any other to Roadmap item handoff with any binding date; an exception is sought only for an approved standard (decisions from the steward survey, Product Evolution 3). Which Product engineering capability makes the assessment is not named.
- **A blocking constraint.** The journey "Finding a compliant path for a blocked roadmap item" re-opens the prioritization; it is not examined in this draft.

## Rules it depends on

- [Consensus, never voting](../invariants/consensus-not-voting.md) (`pt`, invariant): the roadmap is a collective decision, so an order is the roadmap only by the team's consensus; no vote or tie-breaker settles it.

Recorded statements this capability rests on, for which no catalog rule entry exists and which this entry does not turn into rules:

- "The roadmap is a collective decision" (Product Team context map, row Consensus decisions & escalation to Product roadmap & improvement) and "The roadmap and proposals are collective decisions" (same map, domain coupling, Management to Product Evolution).
- "Improving the product within its existing scope" (domain map, Product roadmap & improvement); "Replace the product mandate with an entirely new product" is reserved outside the team (domain map, reserved column).
- Strategy may not use the strategic-themes link "to approve or decline a team's roadmap or any other team decision" (Management Team's cross-domain contract, Permitted interactions; a draft).

No rule is recorded for what the roadmap must contain, the period it covers, how often it is prioritized, or which inputs must be present before an order is proposed (open questions 2 and 4).

## Used by

Product Team journeys (from the graph):

| Journey | Stage |
| --- | --- |
| `pt:journey/operating-budget-setting`, Setting the team's operating budget | 1, Gathering of revenue expectations and planned spend |
| `pt:journey/roadmap-cycle`, Agreeing the product roadmap | 6, Prioritization proposal |
| `pt:journey/feedback-to-roadmap` | 3, Hand-over of needs to the roadmap |
| `pt:journey/customer-discovery-research` | 5, Delivery to design and roadmap |
| `pt:journey/profit-funded-marketing-and-r-d` | 2, Commitment of the R&D fund |
| `pt:journey/improvement-outcome-review`, Reviewing whether an improvement achieved its aim | 5, Feedback into the roadmap |
| `pt:journey/product-scope-change`, Changing the product's scope | 3, Check against the product mandate |
| `pt:journey/external-change-into-roadmap`, Taking an imposed change into the roadmap | 3, Re-prioritization of the roadmap |
| `pt:journey/compliant-path-redesign`, Finding a compliant path for a blocked roadmap item | 1, Identification of the blocking constraint |
| `pt:journey/authorized-venture-handover` | 5, Rebalancing of the proposing team's roadmap and responsibilities |

Other teams' journeys (from the Technical Team's graph; not examined for this draft): `tech:journey/innovation-adoption-by-a-team`, stage 2 ("Team's decision to adopt"), and a Technical Team journey whose stage 1 is "Gathering of teams' tooling needs".

This draft was written for the first row. The others were read for triggers and inputs only.

## Specification

[`../specifications/roadmap-prioritization.feature`](../specifications/roadmap-prioritization.feature)

## Contract

[`../contracts/roadmap-prioritization.md`](../contracts/roadmap-prioritization.md) (draft)

## Open questions

1. **What the roadmap supplies to the operating budget, and over which link.** *Partly settled (Finance 6):* the agreed roadmap reaches the draft budget through Revenue and cost forecasting, and Operating budget planning requires only the forecast; the context-map row is still to be added, and whether the forecast reads the agreed roadmap or a costed one is not stated. Earlier text: the budget journey lists "Product Evolution: roadmap prioritization" under "Comes from" and uses this capability at stage 1, but no context-map row runs from Product roadmap & improvement to Team budget & P&L, the graph gives the capability no edge to that subdomain, and nothing says whether the budget reads the agreed roadmap, a costed roadmap, or a fresh prioritization. Costing the roadmap's items is not in the capability's description. Needs agreement from `pt-finance`. For the steward.
2. **What a roadmap must contain and the period it covers**, and how that relates to the budget period (not recorded either: `operating-budget-planning`, open question 7).
3. **Where an improvement stops being within the existing scope.** How the scope is stated is not recorded (glossary, "Existing product scope"); the journey "Changing the product's scope" uses this capability for the "Check against the product mandate" and records the gap that the line between an improvement and a replacement of the product mandate is not defined.
4. **Which inputs must be present before an order is proposed.** The description says "informed by strategy, feedback and analysis"; no rule makes any of them a condition, and the themes are explicitly not waited for.
5. **Whether a strategic theme binds the roadmap** (Management Team's cross-domain contract, open question 3). That contract's open question 1 asks which Product Team capability receives the themes; from this side the graph names this capability ("source of strategic themes"). Needs agreement from `mgmt-strategy-governance`.
6. **How portfolio decisions, funding and capacity reach the prioritization.** The context map has the row "Product roadmap & improvement | product results ⇄ portfolio decisions, funding, capacity | Two-way" with the Management Team; the graph does not relate this capability to it (Product results reporting carries it). Whether they bind the order is not recorded.
7. **What becomes of the earlier agreed roadmap when a new order is agreed.** *Partly settled (Management 7):* a recorded roadmap decision is reopened only by a new consensus decision. No retention period is recorded for a roadmap.
8. **Whether a stated need or usage insight can identify a customer or a person.** Not recorded; this entry assumes needs and insights are stated by kind (*Proposed*), which Data Management & Security has not reviewed.
9. **The role "Roadmap steward" is a candidate.** Who holds it is a role question, parked in the Management domain map's open questions.
