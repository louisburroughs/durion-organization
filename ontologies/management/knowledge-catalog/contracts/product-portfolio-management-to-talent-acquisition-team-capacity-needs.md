---
id: mgmt:catalog/contract/product-portfolio-management-to-talent-acquisition-team-capacity-needs
status: accepted
steward: mgmt:role/portfolio-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/product-portfolio-management
  to: mgmt:subdomain/talent-acquisition
  carries: "Team capacity needs"
  maps:
    - ontologies/management/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/product-portfolio-management
  - mgmt:subdomain/talent-acquisition
  - mgmt:capability/venture-establishment
sources:
  - ontologies/management/domain-models/context-map.md (section 1, Product portfolio management to Talent acquisition; section 2, Strategy & Governance to Human Resources)
  - ontologies/management/domain-models/domain-map.md (Product portfolio management; Talent acquisition)
  - mgmt:catalog/capability/venture-establishment
  - mgmt:catalog/specification/venture-establishment
  - mgmt:catalog/contract/venture-establishment
  - mgmt:catalog/contract/workforce-planning
  - ontologies/management/knowledge-graph/graph.yaml (candidate capabilities and roles; none agreed)
---

# Team capacity needs: cross-domain contract

Product portfolio management tells Talent acquisition what capacity the portfolio's products and teams need, as roles, skills and timing and never as named people, so that hiring follows the product teams' plans.

## Context-map link realized

| From | To | What flows | Why |
| --- | --- | --- | --- |
| Product portfolio management | Talent acquisition | Team capacity needs | Hiring follows the product teams' plans |

Shown in one map only, [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md) (section 1): both ends are in the Management Team. Section 2 gives the pattern between the two domains: published language with an anti-corruption layer in Human Resources. "The portfolio asks for capacity (roles, skills, timing), never for named people. HR translates requests into its own hiring and team model, and no personal data flows back."

## Owner

Product portfolio management subdomain, Strategy & Governance domain, Management Team. It owns the meaning of a team capacity need. Talent acquisition (Human Resources domain) is its customer and translates the need into its own hiring and team model. A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capability written so far: `mgmt:capability/venture-establishment` (graph edge to Talent acquisition, "destination of team capacity needs"), for a venture being established. Which capability states the needs of an existing product is open (open question 1). Receiving capability: `mgmt:capability/workforce-planning` (its contract, input "Team capacity needs" and precondition 1). The event `mgmt:event/venture-establishment/team-capacity-needs-stated`, emitted by `hand-over-team-capacity-needs`, is consumed by `mgmt:operation/workforce-planning/propose-workforce-plan` (input "Team capacity needs", `required: always`), not by vacancy design: a capacity need never decides any team's hiring (Q-050, second confirmation cycle).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Team capacity needs of a venture being established | Roles, skills and timing | no | When the venture is established with its mandate and funding envelope (venture establishment contract, guarantees 1 and 4) |
| Team capacity needs of an existing product and team | Roles, skills and timing | no | *Proposed:* Open (open question 1) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Nothing is recorded as flowing back | "No personal data flows back" (context map, section 2) | no | *Proposed:* Open: whether Talent acquisition says when or whether a need can be met |

## Permitted interactions

Kind of interface: an agreed, published message between two domains of one team.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Product portfolio management | State a capacity need as roles, skills and timing | Name a person, or ask for a named person |
| Product portfolio management | | Take on or employ anyone: that sits in Human Resources (domain map) |
| Talent acquisition | Read the need and translate it into its own hiring and team model | Send personal data back |
| Talent acquisition | | Treat a need as a decision on any team's hiring: hiring decisions stay with the teams (domain map, Human Resources) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Team capacity needs | Management | Named in the context map; not defined beyond roles, skills and timing |
| Portfolio | Management | Always the product portfolio |
| *Proposed.* Published role | Management | Open: whether a need must be stated in published roles |
| Workforce plan | Management | What Talent acquisition draws up from the needs |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A capacity need names a person | `mgmt.not-permitted.named-person-in-capacity-needs` | Nothing is passed on; Product portfolio management restates the need as roles, skills and timing |
| Capacity needs are asked for a venture that is not authorized | `mgmt.not-ready.venture-not-authorized` | Talent acquisition waits; no need exists for a venture that is not authorized |
| Talent acquisition has not been given the needs it plans from | `mgmt.not-ready.workforce-plan-inputs-missing` (workforce planning's code) | Talent acquisition asks Product portfolio management for them |

## Links

- Capability contracts on each side: Product portfolio management: [`venture-establishment`](venture-establishment.md). Talent acquisition: [`workforce-planning`](workforce-planning.md) (written by Human Resources).
- Specifications: [`../specifications/venture-establishment.feature`](../specifications/venture-establishment.feature) ("Team capacity needs name roles, skills and timing, never a person")
- Rules: none in the catalog; the "never named people" statement is in the context map only.
- Decisions: Human Resources 15 (the workforce plan takes the portfolio's team capacity needs, not funding envelopes); Q-050, second confirmation cycle (the consumer is Workforce planning, not vacancy design).

## Open questions

1. Which capability states the capacity needs of an existing product and team: the investment case has a capacity element but is "the single message sent to capital planning", and the context map's next steps list a "capacity request" as a published message of its own ([investment case management](../capabilities/investment-case-management.md), open question 1). This contract covers what the row states and the one source capability written so far.
2. A person chosen as a first member, or for a team being rebuilt, is a named person. This link does not carry one. Settled in part (Strategy & Governance 12): a person chosen reaches Talent acquisition by a named hand-over; no context-map row carries it yet (venture establishment and Product Team rebuilding entries, open question 1).
3. Whether a need must be stated in published roles, and what "timing" covers.
4. *Answered for the venture case* (Q-050, round 3, confirmed by The Board in the second confirmation cycle): `mgmt-human-resources` agrees; the consumer is `mgmt:operation/workforce-planning/propose-workforce-plan`, not vacancy design. Open question 1 (which capability states the needs of an existing product) stays open.
