---
id: mgmt:catalog/contract/strategy-to-product-roadmap-improvement-strategic-themes
status: accepted
steward: mgmt:role/chief-executive-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/strategy
  to: pt:subdomain/product-roadmap-improvement
  carries: "Strategic themes"
  maps:
    - ontologies/management/domain-models/context-map.md
    - ontologies/product-team/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/strategy
  - pt:subdomain/product-roadmap-improvement
  - mgmt:capability/strategic-theme-setting
sources:
  - ontologies/management/domain-models/context-map.md (section 3, Other Durion teams, Product Teams and Strategy)
  - ontologies/product-team/domain-models/context-map.md (Product roadmap & improvement, strategic themes)
  - ontologies/management/domain-models/domain-map.md (Strategy)
  - mgmt:catalog/capability/strategic-theme-setting
  - mgmt:catalog/specification/strategic-theme-setting
  - mgmt:catalog/contract/strategic-theme-setting
---

# Strategic themes to the Product Teams: cross-domain contract

Strategy makes the corporate strategic themes known to every Product Team. It promises nothing about any team's roadmap, which stays the team's.

## Context-map link realized

| Map | Row |
| --- | --- |
| [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md) (Other Durion teams) | Product Teams, Strategy: "Strategic themes", "Out to the team" |
| [`ontologies/product-team/domain-models/context-map.md`](../../../product-team/domain-models/context-map.md) | Product roadmap & improvement: "strategic themes", "Into the Product Team" |

The two maps agree. The Management map names the team, the Product Team map names the subdomain.

## Owner

Strategy subdomain, Strategy & Governance domain, Management Team. It owns the meaning of the themes. Each Product Team is its customer and translates the themes into its own ontology at the team boundary (Management context map, Other Durion teams). A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capability: `mgmt:capability/strategic-theme-setting`. Receiving capability in the Product Team: `pt:capability/roadmap-prioritization`, where the themes inform the prioritization and never approve it.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The strategic themes | The corporate themes the Management Team has agreed | no | When themes and goals are set (strategic theme setting contract, guarantee 1) |

A draft is never exposed as themes (strategic theme setting contract, guarantee 2). Whether the goals go out with the themes is open: the rows say "themes" only (open question 2).

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Nothing is recorded as needed from a Product Team on this link | The row runs one way, out to the team | no | Not applicable |

## Permitted interactions

Kind of interface: a published message. It is not an approval gate: interfaces to Product Teams are services or published constraints with help to meet them, never routine approval gates (context-map design rules).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Strategy | Publish the strategic themes to every Product Team once they are set | Publish a draft as themes |
| Strategy | | Use this link to approve or decline a team's roadmap or any other team decision |
| Product roadmap & improvement (Product Team) | Read the themes and translate them into the team's own ontology | Change the corporate themes. The link carries nothing back (open question 5) |

Whether a theme binds a team's roadmap is Open (open question 3).

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Strategic themes | Management | In the glossary; whether a theme binds a roadmap is not recorded |
| Portfolio | Management | Always the product portfolio |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| Themes are asked for and none has been set | `mgmt.not-found.themes-and-goals-not-set` | The team carries on with its own roadmap; nothing waits on this link |
| *Proposed.* Themes change while a team's roadmap rests on them | `mgmt.undecided.themes-changed-while-relied-on` | Raise the open question; the roadmap stays the team's |

## Links

- Capability contracts on each side: Strategy: [`strategic-theme-setting`](strategic-theme-setting.md). Product Team: [`roadmap-prioritization`](../../../product-team/knowledge-catalog/contracts/roadmap-prioritization.md).
- Specifications: [`../specifications/strategic-theme-setting.feature`](../specifications/strategic-theme-setting.feature)
- Rules: none in the catalog.
- Decisions: Strategy & Governance 1 (the themes are agreed by Management Team consensus; the board oversees) and Strategy & Governance 2 (a key account's input reaches Strategy through its Product Team).

## Open questions

1. *Settled:* Roadmap prioritization receives the themes (`pt-product-evolution`).
2. Whether the corporate goals go out to the Product Teams with the themes: the row to Product portfolio management says "themes and goals", the rows to the teams say "themes".
3. Whether a theme binds a Product Team's roadmap. Themes are not among the constraints a team must accept as they are (Management-approved standards, Business Support's security and privacy policies, legal and financial obligations).
4. Whether the Business Support and Technical Teams receive the themes: no row carries them, while the candidate journey `mgmt:journey/corporate-strategy-cycle` says "published to every team".
5. Settled in part (Strategy & Governance 2): a key account's input reaches Strategy through its Product Team; no row from a Product Team into Strategy is drawn yet.
