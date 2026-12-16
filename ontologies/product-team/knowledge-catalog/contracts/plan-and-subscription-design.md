---
id: pt:catalog/contract/plan-and-subscription-design
status: accepted
steward: pt:role/pricing-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/plan-and-subscription-design
graph_nodes: [pt:capability/plan-and-subscription-design]
sources:
  - pt:catalog/capability/plan-and-subscription-design
  - pt:catalog/specification/plan-and-subscription-design
  - pt:catalog/policy/prices-and-plans-within-the-team-pricing-limit
  - pt:catalog/policy/team-keeps-its-customer-contract-register
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/customer-contract-register
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 6)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 14)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-052)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-032)
  - ontologies/management/domain-models/reviews/open-register-2/register-product-team.md (pt2-035)
---

# Plan and subscription design: capability contract

Promises the team, and Sales & customer contracts which sells the plans, that each of the product's plans states what it includes and the service levels and guarantees it offers, that SRE has confirmed those service levels can be kept, and that a plan is the product's only once the team has agreed it by consensus. It states no law. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| What calls for new or revised plans | A new product, a market or cost change, findings or a launch | Pricing steward | no | always |
| Findings behind the tiers | Usage and customer analysis | Business analytics (Business analyst) | no; findings are about the customer base, not a named person | when available |
| The service levels promised to each customer | The promised levels in confirmed register entries | Sales & customer contracts (Customer contract register; context map row) | *Proposed:* Open: no where the customer is an organization | when customers hold promised levels |
| SRE's confirmation | The plan service level confirmation (open register 2 pt2-032, a **Proposal** of `pt-product-development` taken by consent): the drafted plan it refers to and, for each service level the plan offers, the level, whether SRE confirms it can be met, its basis (measured reliability with the period measured, or "the team's recorded target" where nothing is measured), approved or declined by the Site reliability engineer, and the date | SRE (Product Development; steward survey, Go-to-Market 6), given by `pt:capability/plan-service-level-confirmation` (open register pt-052). No SRE to Pricing & subscriptions row is drawn | no | before the team agrees the plan |
| The team's agreement | That the team has agreed the plans by consensus | Consensus decisions & escalation (team decision record) | no | for plans to stand |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The drafted plan definitions | Each plan, what it includes and the service levels and guarantees it offers | The team (Consensus decision-making); Pricing steward; SRE, for its confirmation | no |
| The product's plans | The plans the team has agreed (Product Team glossary, "Plans and prices") | Sales & customer contracts (context map: "plans & prices"); Pricing & subscriptions (Price setting; Agreed price and plan handover, which hands them over for configuration; label per open register 2 pt2-035) | no |

## Preconditions

1. New or revised plans are called for (entry, "Starts when"; scenario "A plan states what it includes and the service levels it offers").
2. Where customers hold promised service levels, their register entries are confirmed (`pt:capability/customer-contract-register`; scenario "Promised service levels are read from the contract register").
3. For the team to agree a plan: it has been confirmed in SRE that the service levels it offers can be kept ("A plan's service levels are confirmed in SRE before the team agrees it"; steward survey, Go-to-Market 6).

## Guarantees

1. Each plan definition states what the plan includes and the service levels and guarantees it offers ("A plan states what it includes and the service levels it offers").
2. A plan is the product's plan only once it has been confirmed in SRE that its service levels can be kept and the team has agreed it by consensus; a draft is not ("A drafted plan is not the product's plan until the team has agreed it"; "A plan's service levels are confirmed in SRE before the team agrees it"; "The team agrees its plans"; steward survey, Go-to-Market 6).
3. Promised service levels are read from the contract register; plan design keeps no record of its own of what was promised ("Promised service levels are read from the contract register").
4. *Proposed.* A plan definition is drafted with a person: an AI agent models tiers and drafts, and never defines a plan alone (rests on the candidate mode; no scenario).
5. *Proposed.* Plan design sets no price, promises nothing to a particular customer and changes nothing in the billing service (entry, "Ends when"; no scenario).
6. A changed or withdrawn plan leaves its existing customers on their terms until renewal ("A changed plan leaves existing customers on their terms until renewal"; steward survey, Go-to-Market 14).

## Error behaviour

`pt.not-found.customer-contract-not-in-register`, `pt.not-ready.register-entry-not-confirmed` and `pt.undecided.register-entry-content` exist; `pt.not-ready.prices-and-plans-not-agreed` is defined with the Price setting contract; `pt.not-ready.plan-service-levels-not-confirmed` is new with the steward-survey decisions and is defined in `errors.md`; the other codes are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The product's plans are asked for, or are to be passed on, and the team has not agreed them | `pt.not-ready.prices-and-plans-not-agreed` | A draft is not given as the product's plans (guarantee 2) | Takes the draft to the team's consensus decision |
| *Proposed.* A plan definition is looked for and none is recorded | `pt.not-found.plan-definition-not-found` | Nothing is returned | Has one drafted |
| Promised service levels are needed and the register holds no entry | `pt.not-found.customer-contract-not-in-register` | Nothing is assumed about what was promised | Checks with the Account executive |
| Only a proposed register entry exists | `pt.not-ready.register-entry-not-confirmed` | Nothing is read from a proposed entry | Waits for the Account executive's confirmation |
| *Proposed.* It must be known what a plan definition, a service level or a guarantee must hold | `pt.undecided.plan-definition-content` | Nothing is assumed | Stops and raises the open question (entry, open question 1) |
| A plan is put to the team, or is to be published, and SRE has not confirmed that its service levels can be kept | `pt.not-ready.plan-service-levels-not-confirmed` | The plan is not the product's plan (guarantee 2) | Asks SRE for its confirmation |

## Rules enforced

- `pt:catalog/policy/prices-and-plans-within-the-team-pricing-limit` (point 1): the plans are the team's own.
- `pt:catalog/policy/team-keeps-its-customer-contract-register` (point 3): precondition 2 and guarantee 3.
- `pt:catalog/invariant/consensus-not-voting`: guarantee 2 (steward survey, Go-to-Market 6).
- Product Team steward-survey decisions, Go-to-Market 6 (precondition 3, guarantee 2) and 14 (guarantee 6). Not yet catalog rules.
- Guarantee 4 rests on the graph's mode (candidate).

## Related capabilities

Edges to capabilities of `pt:journey/price-and-plan-change`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Plan and subscription design | requires | Plan service level confirmation (`pt:capability/plan-service-level-confirmation`, SRE; candidate, added by open register pt-052) | Precondition 3: SRE confirms that a drafted plan's service levels can be kept before the team agrees it. `reliability-monitoring` stays as it is |
| Plan and subscription design | parallel_with | Customer contract register (`pt:capability/customer-contract-register`) | Both are stage 2: plan design reads the promised service levels while it designs; the reading is needed only where customers hold promised levels |
| Customer analysis (`pt:capability/customer-analysis`) | precedes | Plan and subscription design | Evidence is gathered (stage 1) before plans are designed (stage 2); no rule makes findings a condition |
| Usage analysis (`pt:capability/usage-analysis`) | precedes | Plan and subscription design | As above |
| Plan and subscription design | precedes | Consensus decision-making (`pt:capability/consensus-decision-making`) | The draft comes before the team's agreement (stages 2 and 5) |

The edge from Price setting (`requires`) is in that capability's contract. SRE's confirmation before the team agrees a plan (precondition 3) is given by `pt:capability/plan-service-level-confirmation` in SRE (open register pt-052); the `requires` edge is listed above and is for the Product Team graph.

## Links

- Capability entry: [`../capabilities/plan-and-subscription-design.md`](../capabilities/plan-and-subscription-design.md)
- Specification: [`../specifications/plan-and-subscription-design.feature`](../specifications/plan-and-subscription-design.feature)
- Rules: [`../policies/prices-and-plans-within-the-team-pricing-limit.md`](../policies/prices-and-plans-within-the-team-pricing-limit.md), [`../policies/team-keeps-its-customer-contract-register.md`](../policies/team-keeps-its-customer-contract-register.md), [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md)
- Decisions: Product Team domain map, Decisions from review, "Which Product Team subdomain keeps the record of service levels promised to customers?"; Product Team `decisions-steward-survey.md` (Go-to-Market 6 and 14); open register pt-052; open register 2 pt2-032 and pt2-035
- Cross-domain contracts it relies on: none. The row from Sales & customer contracts stays inside the Go-to-Market domain.

## Open questions

1. What a plan definition, a service level and a guarantee hold (entry, open question 1).
2. Settled (steward survey, Go-to-Market 6; open register pt-052, Board choice A): SRE confirms, through the new candidate `pt:capability/plan-service-level-confirmation`, and this capability `requires` it; the confirmation rests on the team's recorded targets where there are no measurements; no SRE to Pricing & subscriptions row is drawn. Settled (open register 2 pt2-032): what the confirmation records (see Inputs); Pricing & subscriptions reads the same fields, through the `requires` edge and no new row.
3. Settled (steward survey, Go-to-Market 6): every plan needs the team's consensus.
4. Settled (steward survey, Go-to-Market 14): existing subscribers keep their terms until renewal.
5. Law on what a plan's terms must state; no law is stated (entry, open question 7).
