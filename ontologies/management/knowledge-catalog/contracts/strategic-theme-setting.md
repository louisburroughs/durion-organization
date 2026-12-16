---
id: mgmt:catalog/contract/strategic-theme-setting
status: accepted
steward: mgmt:role/chief-executive-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/strategic-theme-setting
graph_nodes: [mgmt:capability/strategic-theme-setting]
sources:
  - mgmt:catalog/capability/strategic-theme-setting
  - mgmt:catalog/specification/strategic-theme-setting
  - mgmt:catalog/capability/consensus-decision-making
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 2)
---

# Strategic theme setting: capability contract

Promises those who follow the corporate strategy (Product portfolio management, Capital planning and the Product Teams) that what they receive as the corporate themes and goals has been agreed by the Management Team within the authority Governance grants, and that a draft is never passed on as the themes and goals.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Decision rights and approvals | The authority within which strategy is set: Management Team consensus; the themes are not in the board's reserved set (Strategy & Governance 1) | Governance | no | always |
| Investor feedback | What investors expect of the strategy; it binds only through an agreement, a board seat or a vote (Strategy & Governance 2) | Existing investor relations only | no | when there is any |
| Strategic account input | What large clients and key accounts say that bears on strategy | The key account's Product Team only (Strategy & Governance 2); *Proposed:* which Product Team subdomain sends it is for `pt-customer-experience` | no | when there is any |
| Alliances and joint plans | What strategic partners plan with Durion | External party: strategic partners, through an anti-corruption layer | no | when there is any |
| Market intelligence | What industry analysts and associations report | External party: industry analysts and associations, through an anti-corruption layer | no | when there is any |
| The Management Team's agreement | That the team has agreed the themes and goals, with the vision and mission folded into them, by consensus | Consensus decisions & escalation (Management Team) | no | always, before the themes and goals are set |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Strategic themes and goals | The corporate themes and goals the portfolio follows | Product portfolio management | no |
| Strategic priorities | The priorities capital follows | Capital planning | no |
| Strategic themes | The corporate themes, out to the team | Product Teams (Product roadmap & improvement, per the Product Team context map) | no |

Whether the three outputs are one fact worded three ways is open (entry, open question 5).

## Preconditions

1. Governance has granted the decision rights within which strategy is set (context map, Governance to Strategy; specification, "The themes and goals are set within the authority Governance grants").
2. Before themes and goals are set or passed on: the Management Team has agreed them by consensus (`mgmt:capability/consensus-decision-making`; domain map, Consensus decisions & escalation; specification, first scenario; Strategy & Governance 1). The board oversees and does not approve them.

## Guarantees

1. Themes and goals that are set pass to Product portfolio management as strategic themes and goals, to Capital planning as strategic priorities and to the Product Teams as strategic themes ("The corporate themes and goals are set and reach the portfolio, capital and the Product Teams").
2. Analysis, options and drafts are never given or passed on as the corporate themes and goals ("A draft is not the corporate themes and goals").
3. The themes and goals rest on the decision rights Governance grants ("The themes and goals are set within the authority Governance grants").
4. Drafting is informed by investor feedback, strategic partners, key accounts and market intelligence, and the choice remains the Management Team's ("The themes and goals are informed by investors, partners, key accounts and the market").
5. An input reaches theme setting only through the domain that owns the relationship: investors through Existing investor relations, a key account through its Product Team; an investor's expectation binds only through an agreement, a board seat or a vote ("Inputs reach theme setting only through the owning domain"; Strategy & Governance 2).
6. The vision and mission are set as part of the themes and goals, not separately (Strategy & Governance 2). No scenario beyond the first.

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Themes and goals are to be set or passed on and the Management Team has not agreed them | `mgmt.not-ready.themes-and-goals-not-agreed` | Nothing is set or passed on; the draft stays a draft (guarantee 2) | Take the draft to the team's consensus decision |
| *Proposed.* The Management Team does not reach consensus on the themes and goals | `mgmt.declined.consensus-not-reached` | No themes and goals stand on that attempt; the ones already set, if any, stay as they are. There is no weight test: after coaching the matter may go to the CEO or the CTO, and Governance's executive decision list says who answers (P-10, fourth open register; mgmt5-079) | Keep working on it; the Management Team's own deadlock route applies (domain map, Consensus decisions & escalation) |
| The current themes and goals are asked for and none has been set | `mgmt.not-found.themes-and-goals-not-set` | Nothing is returned as themes and goals; no draft is returned in their place | Wait, or ask that themes and goals be set. *Proposed:* Open: what a follower does meanwhile |
| *Proposed.* A theme or goal is changed or withdrawn while a case, an allocation or a plan rests on it | `mgmt.undecided.themes-changed-while-relied-on` | The changed themes and goals pass on as in guarantee 1. Open: what happens to what rested on the old ones | Stops and raises the open question |

## Rules enforced

No catalog policy or invariant exists for this capability. It upholds two statements of the maps that have no catalog entry: strategy is set within the authority Governance grants (precondition 1, guarantee 3), and consensus is the rule for the Management Team (precondition 2).

## Related capabilities

Edges inside `mgmt:journey/people-strategy-and-workforce-planning` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Investment case management (`mgmt:capability/investment-case-management`) | requires | Strategic theme setting | The portfolio carries out the strategy: Strategy is the "source of themes and goals" for the investment cases (graph edge; context map, Strategy to Product portfolio management) |
| Capital allocation (`mgmt:capability/capital-allocation`) | requires | Strategic theme setting | Capital follows the priorities: Strategy is the "source of strategic priorities" (graph edge; context map, Strategy to Capital planning) |
| People strategy (`mgmt:capability/people-strategy`) | requires | Strategic theme setting | Strategy is the "source of the corporate themes and goals the people strategy follows" (graph edge). No context-map row carries it (open question 2 below) |

Not reported as an edge: strategic theme setting's reliance on consensus decision making (`mgmt:capability/consensus-decision-making`, precondition 2). The decision is the Management Team's consensus (Strategy & Governance 1), and in this journey consensus decision making is used at stage 5 for the people strategy and workforce plan, not for the themes.

## Links

- Capability entry: [`../capabilities/strategic-theme-setting.md`](../capabilities/strategic-theme-setting.md)
- Specification: [`../specifications/strategic-theme-setting.feature`](../specifications/strategic-theme-setting.feature)
- Rules: none in the catalog; [`../capabilities/consensus-decision-making.md`](../capabilities/consensus-decision-making.md) for the team's decision
- Decisions: Management domain map, Decisions from review: "Are strategy and governance one subdomain?"; "How do the executives fit a Management Team that decides by consensus?"; "How are the Management Team's own deadlocks resolved?"
- Cross-domain contracts it relies on: [`strategy-to-capital-planning-strategic-priorities`](strategy-to-capital-planning-strategic-priorities.md), [`strategy-to-product-roadmap-improvement-strategic-themes`](strategy-to-product-roadmap-improvement-strategic-themes.md), [`existing-investor-relations-to-strategy-investor-feedback`](existing-investor-relations-to-strategy-investor-feedback.md). The hand-over to Product portfolio management stays inside Strategy & Governance (shared kernel); no cross-domain contract is needed.

## Open questions

1. *Settled* (Strategy & Governance 1): Management Team consensus; the board oversees and does not approve.
2. People strategy follows the themes and goals, and no context-map row runs from Strategy to Talent acquisition. Not invented here; reported as a hand-over with no row.
3. Investor feedback reaches Strategy from Existing investor relations, which is in another domain (Finance & Investor Relations). That side owns what is exposed, in [`existing-investor-relations-to-strategy-investor-feedback`](existing-investor-relations-to-strategy-investor-feedback.md).
4. The external parties' inputs have no contract: each connects through an anti-corruption layer, and the capabilities that receive them (for example `mgmt:capability/market-intelligence-gathering`) are not yet written.
5. Whether themes and goals are published to the Business Support and Technical Teams: the context map has a row for Product Teams only, while the candidate journey's outcome says "published to every team".
