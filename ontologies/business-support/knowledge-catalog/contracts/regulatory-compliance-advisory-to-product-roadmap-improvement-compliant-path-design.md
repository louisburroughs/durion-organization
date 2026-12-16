---
id: bss:catalog/contract/regulatory-compliance-advisory-to-product-roadmap-improvement-compliant-path-design
status: accepted
steward: bss:role/regulatory-advisor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/regulatory-compliance-advisory
  to: pt:subdomain/product-roadmap-improvement
  carries: "compliant-path design"
  maps:
    - ontologies/business-support/domain-models/context-map.md
    - ontologies/product-team/domain-models/context-map.md
graph_nodes:
  - bss:subdomain/regulatory-compliance-advisory
  - pt:subdomain/product-roadmap-improvement
  - bss:capability/compliant-path-design
sources:
  - ontologies/business-support/domain-models/context-map.md (design principle 2; section 4, Product Teams, "Regulatory & compliance advisory | compliant-path design | Two-way")
  - ontologies/product-team/domain-models/context-map.md (Business Support Team, "Product roadmap & improvement | compliant-path design | Two-way")
  - ontologies/business-support/domain-models/domain-map.md (Legal; stance; Decisions from review, legal advice from a third-party expert service)
  - bss:catalog/capability/compliant-path-design
  - bss:catalog/specification/compliant-path-design
  - bss:catalog/contract/compliant-path-design
  - bss:catalog/policy/legal-advice-from-third-party-expert-service
  - ontologies/business-support/knowledge-graph/graph.yaml (candidate capabilities and roles; none agreed)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-069)
---

# Compliant-path design (Product Teams): cross-domain contract

Compliant alternatives are designed, in Regulatory & compliance advisory (Business Support Team), with a Product Team whose preferred path is blocked by a legal constraint; the team brings its plan and chooses its path. A service the team requests, never an approval gate.

## Context-map link realized

| From | To | What flows | Why |
| --- | --- | --- | --- |
| Regulatory & compliance advisory | Product roadmap & improvement | compliant-path design | Two-way |

Shown in both teams' maps:

- [`ontologies/business-support/domain-models/context-map.md`](../../domain-models/context-map.md), section 4, Product Teams: "Regulatory & compliance advisory | compliant-path design | Two-way".
- [`ontologies/product-team/domain-models/context-map.md`](../../../product-team/domain-models/context-map.md), Business Support Team: "Product roadmap & improvement | compliant-path design | Two-way".

The two rows agree. Neither map gives a "why"; the Business Support map's design principle 2 ("Enable, don't gate") governs it. The graph names the Product Team's Go-to-market domain as the capability's "typical requester", which neither row names (open question 1).

## Owner

Regulatory & compliance advisory subdomain, Legal domain, Business Support Team. It owns the meaning of what is exposed: compliant alternatives, on the third-party expert service's judgement. The Product Team is its customer and owns its plan and its choice. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

Source capability: `bss:capability/compliant-path-design`. On the Product Team's side the graph records no receiving capability on this row; `pt:journey/compliant-path-redesign` uses the capability at stage 3. The receiving operation is `pt:operation/roadmap-prioritization/record-prioritization-proposal`, which consumes `bss:event/compliant-path-design/compliant-alternatives-given` as a conditional input ("when the team asked; advice, never a gate"); the team records its own choice of path in `record-agreed-roadmap`, and Legal never chooses it (fourth open register, pt4-069, 11 December 2026).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The compliant alternatives | One or more ways the team could do what it wants that the outside service judges compliant, each naming the constraints it meets, their jurisdictions and any open point | no. Open where a plan concerns a named customer or person | When the Regulatory advisor has worked them out with the outside service and the team (compliant-path design contract, guarantee 1) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The team's plan and what blocks it | What the team wants to do and the legal constraint that blocks it | no. Open as above | To start (compliant-path design contract, precondition 1) |
| *Proposed.* The jurisdictions involved | Which US states, and whether Canada, the plan touches | no | When known; where not, it stays an open point (guarantee 4) |

## Permitted interactions

Kind of interface: a service the team requests (context map, design principle 2). It is not a routine approval gate: no recorded decision makes it one.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Product roadmap & improvement (the Product Team) | Ask for compliant alternatives; work with the Regulatory advisor on them; choose its path, by its own consensus | Have its plan approved or refused here; have its work done here |
| Regulatory & compliance advisory | Design alternatives with the team on the outside service's judgement; name what is still open | Approve, refuse or choose the team's plan (role description, "without holding a veto"); relax a legal constraint; carry out the team's work |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Compliant-path design | Business Support | The service this row carries |
| *Proposed.* Compliant path | Business Support | Defined for a data protection impact check (privacy side). Whether it also names a legal alternative is open (open question 3) |
| Explanation (of legal constraints) | Business Support | Where the blocking constraint usually comes from |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The team has not said what it wants to do or what blocks it | `bss.not-ready.blocked-path-not-stated` | States the plan and the constraint, or asks for a legal constraint explanation first |
| The team asks for its plan to be approved or refused, or a path to be chosen for it | `bss.declined.path-choice-stays-with-team` | Chooses its path itself |
| The team asks for its work to be carried out | `bss.declined.compliant-path-carried-out-by-team` | Does the work itself |
| No compliant alternative is found | Code needed (the same code as `bss:catalog/contract/compliant-path-design`, error row "No compliant alternative is found"; not yet in errors.md) | Decides its path itself, with Legal's advice on record; legal obligations still bind (Marketing & Analytics Enablement 15) |
| *Proposed.* The outside service does not deliver | `bss.provider-unavailable.legal-expert-service-not-delivered` | Waits; what follows is open |

## Links

- Capability contracts on each side: Business Support: [`compliant-path-design`](compliant-path-design.md). Product Team: the roadmap prioritization operation `record-prioritization-proposal` consumes the alternatives (pt4-069); no Product Team capability contract is named on this row.
- Specifications: [`../specifications/compliant-path-design.feature`](../specifications/compliant-path-design.feature)
- Rules: [`../policies/legal-advice-from-third-party-expert-service.md`](../policies/legal-advice-from-third-party-expert-service.md)
- Decisions: Business Support domain map, Decisions from review, "Is legal advice given in-house or by an outside expert service?"

## Open questions

1. **Counterpart subdomain.** The rows name Product roadmap & improvement; the graph names Go-to-market as the typical requester; journeys (for example `bss:journey/method-application-help`) bring the question from Marketing or Business analytics. Whether this row serves every Product Team subdomain that asks, or others need their own rows, is not recorded. Needs agreement from `pt-product-development` and `pt-go-to-market`.
2. Whether the row also carries the explanation of legal constraints (legal constraint explanation contract, open question 2).
3. Whether "Compliant path" (privacy) and the legal alternatives are one thing for the team, and who brings them together.
4. *Closed for no compliant path found by Marketing & Analytics Enablement 15:* the team decides with Legal's advice on record. What follows when the team keeps to its blocked path stays open.
5. The Management Team also asks (journey trigger; `mgmt:journey/obligation-adoption`, stage 7): no row carries compliant-path design to it; the only row reads "obligations", two-way.
