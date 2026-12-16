---
id: mgmt:catalog/contract/capital-planning-to-enterprise-risk-financial-exposure
status: accepted
steward: mgmt:role/treasurer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/capital-planning
  to: mgmt:subdomain/enterprise-risk
  carries: "Financial exposure; risk insight back"
  maps:
    - ontologies/management/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/capital-planning
  - mgmt:subdomain/enterprise-risk
  - mgmt:capability/cash-flow-and-treasury-management
sources:
  - ontologies/management/domain-models/context-map.md (section 1, Capital planning to Enterprise risk; section 2, All domains to Risk & Compliance, and Finance & Investor Relations inside the domain)
  - ontologies/management/domain-models/domain-map.md (Capital planning row)
  - mgmt:catalog/capability/cash-flow-and-treasury-management
  - mgmt:catalog/specification/cash-flow-and-treasury-management
  - ontologies/management/knowledge-graph/graph.yaml (capabilities and roles)
---

# Financial exposure: cross-domain contract

Capital planning makes known to Enterprise risk the funding gaps and commitments its cash forecast shows, in Finance's own terms, so that they are treated as risk. It promises nothing about how Enterprise risk rates or treats them.

## Context-map link realized

| From | To | What flows | Why |
| --- | --- | --- | --- |
| Capital planning | Enterprise risk (both ways) | Financial exposure; risk insight back | Funding gaps and commitments are risk; insight goes back to every reporter (decided 7 December 2026) |

Shown in one map only, [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md) (section 1): both ends are in the Management Team. Section 2 of the same map sets the pattern: "All domains to Risk & Compliance", with an anti-corruption layer in Risk & Compliance. Each domain reports in its own terms (the map's example for Finance is "a funding gap"), and Risk & Compliance translates the report into its risk taxonomy.

## Owner

Capital planning subdomain, Finance & Investor Relations domain, Management Team. It owns the meaning of the financial exposure it reports. Enterprise risk (Risk & Compliance domain) receives it and owns the risk taxonomy, the risk register and every decision on treatment. A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capability: `mgmt:capability/cash-flow-and-treasury-management` (graph: "destination of financial exposure"). Whether capital allocation and credit facility management report on the same link is Open (open question 2).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| A funding gap | What an approved cash forecast shows the corporation cannot fund. *Proposed:* Open: what it contains (open question 1) | no | When a role holder has approved the report of it (capability contract, guarantee 5); a shortfall above the risk appetite at once (Finance & Investor Relations 4; capability contract, guarantee 8). *Proposed:* Open: otherwise at each forecast or only when a gap appears |
| A commitment | A commitment of cash the approved forecast shows. *Proposed:* Open: what counts as one (open question 1) | no | When a role holder has approved the report of it (capability contract, guarantee 5). *Proposed:* Open: at each forecast or only when a gap appears |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* Nothing is recorded as needed from Enterprise risk on this link; risk insight comes back (row both ways), and what it contains and when is not recorded | Open (open question 3) | no | Open |

No fact about a named person or a named customer crosses this link.

## Permitted interactions

Kind of interface: a report from one domain to Risk & Compliance in the reporting domain's own terms, translated on arrival (context map, section 2).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Capital planning | Report funding gaps and commitments in its own terms | Be required to report in the risk taxonomy: "other domains never have to adopt it" (context map, section 2) |
| Capital planning | | Pass a forecast no role holder has approved as the basis of a report (capability contract, guarantee 5; precondition 3) |
| Enterprise risk | Translate the report into its risk taxonomy and treat it as risk | Change the cash forecast, a funding envelope or the capital allocation: those sit in Capital planning |
| Enterprise risk | | Pass the figures outside the company on this link: only information approved under the disclosure policy leaves the company (context map, section 2) |

Whether Enterprise risk may ask for a report, or for more detail than was reported, is Open (open question 3).

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Financial exposure | none | Used in the context-map row and the graph; in no glossary (reported for the Management glossary) |
| Funding gap | none | The context map's word; in no glossary (reported for the Management glossary) |
| Cash forecast | none | Owned by Capital planning; in no glossary (reported for the Management glossary) |
| Actuals | Management | The forecast is built from them; they do not cross this link |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| Exposure is asked for or to be reported and the cash forecast it rests on is not approved | `mgmt.not-ready.cash-forecast-not-approved` | Waits for the approved forecast |
| *Proposed.* What counts as financial exposure, or when it is reported, is needed and not defined | `mgmt.undecided.financial-exposure-content-not-defined` | Stops and raises the open question |

## Links

- Capability contracts on each side: Capital planning: [`cash-flow-and-treasury-management`](cash-flow-and-treasury-management.md). Enterprise risk: [`enterprise-risk-register`](enterprise-risk-register.md) (for `mgmt-risk-compliance` to confirm the consumer).
- Specifications: [`../specifications/cash-flow-and-treasury-management.feature`](../specifications/cash-flow-and-treasury-management.feature)
- Capability entry: [`../capabilities/cash-flow-and-treasury-management.md`](../capabilities/cash-flow-and-treasury-management.md)
- Rules: none in the catalog; the context-map row and pattern above.
- Decisions: the context-map row, decided 7 December 2026.

## Open questions

1. What financial exposure contains (which gaps and commitments, over what horizon) and when it is reported. Parked (Management domain map).
2. Whether capital allocation (a funding need the plan cannot cover) and credit facility management (a covenant at risk) report exposure on this link too. The graph ties only cash flow and treasury management to it (capital allocation entry, open question 10).
3. Whether Enterprise risk needs to ask for anything, and whether anything comes back (a treatment, a limit from the risk appetite). The row is two-way: risk insight comes back (decided 7 December 2026); what it contains is not recorded.
4. Which Enterprise risk capability receives the report is for `mgmt-risk-compliance` to confirm; this contract names none as agreed.
