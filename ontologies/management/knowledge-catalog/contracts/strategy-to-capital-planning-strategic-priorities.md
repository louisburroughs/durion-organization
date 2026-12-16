---
id: mgmt:catalog/contract/strategy-to-capital-planning-strategic-priorities
status: accepted
steward: mgmt:role/chief-executive-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/strategy
  to: mgmt:subdomain/capital-planning
  carries: "Strategic priorities"
  maps:
    - ontologies/management/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/strategy
  - mgmt:subdomain/capital-planning
  - mgmt:capability/strategic-theme-setting
sources:
  - ontologies/management/domain-models/context-map.md (section 1, Strategy to Capital planning; section 2, Strategy & Governance to Finance & Investor Relations)
  - ontologies/management/domain-models/domain-map.md (Strategy; Capital planning)
  - mgmt:catalog/capability/strategic-theme-setting
  - mgmt:catalog/specification/strategic-theme-setting
  - mgmt:catalog/contract/strategic-theme-setting
  - ontologies/management/knowledge-graph/graph.yaml (candidate capabilities and roles; none agreed)
---

# Strategic priorities: cross-domain contract

Strategy makes the corporate strategic priorities known to Capital planning, so that capital follows them. It promises nothing about any one product's funding.

## Context-map link realized

| From | To | What flows | Why |
| --- | --- | --- | --- |
| Strategy | Capital planning | Strategic priorities | Capital follows the priorities |

Shown in one map only, [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md) (section 1): both ends are in the Management Team. Section 2 gives the pattern between the two domains as customer–supplier with an anti-corruption layer in Finance.

## Owner

Strategy subdomain, Strategy & Governance domain, Management Team. It owns the meaning of the priorities. Capital planning (Finance & Investor Relations domain) is its customer. A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capability: `mgmt:capability/strategic-theme-setting` (graph edge to Capital planning, "destination of strategic priorities"). Receiving capability: `mgmt:capability/capital-allocation` (graph edge to Strategy, "source of strategic priorities"); the event `mgmt:event/strategic-theme-setting/strategic-priorities-published`, emitted by `publish-themes-and-goals`, is consumed by `mgmt:operation/capital-allocation/propose-allocation` (named by `mgmt-finance-investor-relations`; Q-050, second confirmation cycle).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The strategic priorities | The priorities capital follows, drawn from the corporate themes and goals the Management Team has agreed | no | When themes and goals are set (strategic theme setting contract, guarantee 1) |

A draft is never exposed as priorities (strategic theme setting contract, guarantee 2). How "strategic priorities" relate to "strategic themes and goals" is open (open question 1).

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* Nothing is recorded as needed from Capital planning on this link | Open (open question 2) | no | Open |

## Permitted interactions

Kind of interface: an agreed message between two domains of one team. Finance translates what it receives into its own capital-allocation terms (context map, section 2).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Strategy | Pass the strategic priorities once the themes and goals are set | Pass a draft as priorities |
| Strategy | | Allocate capital or set a funding envelope: that sits in Capital planning (domain map) |
| Capital planning | Read the priorities and translate them into its own terms | Change the priorities, or treat its own financial terms as the corporate themes and goals |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| *Proposed.* Strategic priorities | none | Used in the context-map row and the graph; in no glossary (open question 1) |
| Corporate themes and goals | none | Domain map wording for what Strategy sets; in no glossary |
| Portfolio | Management | Always the product portfolio; financial holdings are "investments" or "capital" |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| Priorities are asked for and no themes and goals have been set | `mgmt.not-found.themes-and-goals-not-set` | Capital planning waits or asks that they be set; *Proposed:* what it does meanwhile is open |
| *Proposed.* Priorities change while an allocation rests on them | `mgmt.undecided.themes-changed-while-relied-on` | Stop and raise the open question |

## Links

- Capability contracts on each side: Strategy: [`strategic-theme-setting`](strategic-theme-setting.md). Capital planning: `mgmt:catalog/contract/capital-allocation` (written by Finance & Investor Relations).
- Specifications: [`../specifications/strategic-theme-setting.feature`](../specifications/strategic-theme-setting.feature)
- Rules: none in the catalog.
- Decisions: Management domain map, Decisions from review, "Where does product portfolio management sit?" (its link to capital planning is defined in the context map); Strategy & Governance 1 (how the themes and goals are agreed); Q-050, second confirmation cycle (the receiving operation).

## Open questions

1. Whether "strategic priorities" are the themes and goals themselves, an ordering of them, or a separate fact. The maps use both wordings and define neither.
2. Whether Strategy needs anything back from Capital planning on this link (for example the cash position as evidence for strategy). Nothing records it.
3. How Capital planning is told that priorities have changed, and how often they change, is not recorded.
