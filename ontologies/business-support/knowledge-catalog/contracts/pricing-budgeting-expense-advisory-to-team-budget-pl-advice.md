---
id: bss:catalog/contract/pricing-budgeting-expense-advisory-to-team-budget-pl-advice
status: accepted
steward: bss:role/pricing-and-budget-advisor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/pricing-budgeting-expense-advisory
  to: pt:subdomain/team-budget-pl
  carries: "expense, budget and funding advice"
  maps:
    - ontologies/business-support/domain-models/context-map.md
    - ontologies/product-team/domain-models/context-map.md
graph_nodes:
  - bss:subdomain/pricing-budgeting-expense-advisory
  - pt:subdomain/team-budget-pl
sources:
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/business-support/domain-models/domain-map.md
  - bss:catalog/capability/budget-planning-advice
  - bss:catalog/specification/budget-planning-advice
  - bss:catalog/policy/financial-advice-is-advisory
  - pt:catalog/capability/operating-budget-planning
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-010)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-053)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-055)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-089)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-3-OUTCOME.md (Q-130)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (bss3-032, P-19)
---

# Financial advice to a Product Team's budget: cross-domain contract

What a Product Team may expect when it asks Business Support for expense, budget or funding advice, and what it hands over to get it. Pricing advice has its own rows (Q-089).

## Context-map link realized

The two maps word the row identically:

- Business Support context map, section 4, "Product Teams": `| Pricing, budgeting & expense advisory | expense, budget and funding advice, with Team budget & P&L (pricing advice has its own rows; Q-089) | Two-way |` (`ontologies/business-support/domain-models/context-map.md`). This table does not name the Product Team subdomain.
- Product Team context map, section 4, "Business Support Team": `| Team budget & P&L | expense, budget and funding advice (pricing advice has its own rows; Q-089) | Two-way |` (`ontologies/product-team/domain-models/context-map.md`). This table does not name the Business Support subdomain.

The two ends are joined by the identical text and by the graph, which relates `bss:capability/budget-planning-advice` to `pt:subdomain/team-budget-pl`. At domain level the pattern is **Open host service** in both maps: "Financial Advisory → Product Teams ... The team decides; advice never becomes approval." (Business Support) and "Business Support → Finance ... Advice on pricing, expenses and budgets; the team decides." (Product Team; this wording leaves out "funding", see Open question 4).

**Narrowed 10 December 2026 (second confirmation cycle, Q-089):** pricing advice leaves this row. It gets its own two-way row to Pricing & subscriptions and, for a proposed product, a two-way row to New product & ontology proposals; this row becomes "expense, budget and funding advice" in both maps. The event `bss:event/pricing-advice/pricing-options-given` no longer names this contract: each pricing row has its own contract (third open register, bss3-032, 10 December 2026).

**The team's budget comparison** reaches Business Support's advisors only on this row, inside the team's own request: the team assembles its product results, forecast and recorded spend and shares them when it asks (Financial Advisory 7; second confirmation cycle, Q-130, which retires `pt.undecided.budget-comparison-handover-not-agreed`). The dispute row (Q-095) is not a second route.

Not this link: the separate row "Advice on the financial effect of a service credit or refund" runs to Customer success & accounts and needs its own contract.

**A team's request on this link** (decided 9 December 2026, open register bss-010): a team's request for advice, with the spend report the team itself shares, is carried by this two-way row. No team-triggered service from Financial Advisory is drawn as a link in any map, and no new row is added. No link is drawn between a team pricing limit and the operating budget or profit share (bss-055): only the notice of a change to the limit is drawn, as the row to Team budget & profit-share allocation.

## Owner

**Pricing, budgeting & expense advisory**, Financial Advisory domain, Business Support Team, owns the meaning of the advice and so governs this contract. **Team budget & P&L** (Product Team, Finance) is its customer and owns the budget and every decision on it.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Budget advice | Whether a draft operating budget, or a planned change such as a hire, fits, reviewed against actual product results. For a hire, fit is checked against the team's own agreed operating budget, counting full cost (published base pay, employer taxes and benefits) for the rest of the budget period; there is no corporate approval (third open register, P-19) | no | When the team asks (specification, scenario "A planned hire is reviewed against the team's actual product results"). *Proposed:* Service level: Open |
| Offer of alternatives | That funding, phasing or cost alternatives are offered when the plan does not fit | no | With advice that the plan does not fit (scenario "A hire that does not fit leads to options, not a refusal") |
| Pricing advice | No longer on this link: its own rows to Pricing & subscriptions and New product & ontology proposals (second confirmation cycle, Q-089; capability contract `pricing-advice`) | no | Not on this link |
| Expense advice | How a planned or recurring expense affects the team's product economics and operating budget, including that it does not fit when it does not, with an offer of alternatives; without product results or a forecast, partial advice on the budget effect alone naming the missing inputs (capability contract `expense-advice`, guarantees 1, 4 and 7) | *Proposed:* no (expense-advice open question 6) | When the team asks, after a Business Support role has reviewed it (Financial Advisory 4). *Proposed:* Service level: Open |
| Funding advice (the alternatives themselves) | Funding, phasing or lower-cost alternatives for a plan that does not fit, as advice; without product results or a forecast, partial advice on the budget effect alone naming the missing inputs (capability contract `funding-and-phasing-options`; open register bss-053) | no | When the team asks. *Proposed:* Service level: Open |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Request for advice | That the team asks | no | To start; asking is the team's choice (Open question 1) |
| Draft operating budget | The team's draft budget or the change to it, with the planned hire in it for the hiring journey | no: a planned hire is a role, not a person. *Proposed:* Whether a draft shows any member's own pay is not recorded (parked) | With the request (specification, Background) |
| The expense, or the plan and the shortfall | What the team asks about: the planned or recurring expense, or what it plans and by how much it does not fit | *Proposed:* no (open questions on a member's pay in both capability contracts) | With the request (expense-advice and funding-and-phasing-options, precondition 2) |
| The team's product results, forecast and recorded spend | What the team assembles and shares with its request, when it has them; a missing input does not stop the request, and the advice names it as missing | no | With the request, when the team has them (Financial Advisory 5 and 7; Q-130) |

The team's product results, forecast and recorded spend cross this link only inside its own request; Financial Advisory reads nothing directly (Financial Advisory 7).

## Permitted interactions

Kind of interface: a **service** the team requests (open host service). It is not an approval gate (policy `financial-advice-is-advisory`; Product Team context map: "Everything here is a service the team requests").

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Team budget & P&L (Product Team) | Ask for advice; decide by consensus with or against it; choose among the alternatives offered | Go beyond the Management Team's limits or other non-negotiable financial constraints on the strength of the advice (policy, "What it does not change") |
| Pricing, budgeting & expense advisory (Business Support) | Review the draft against product results; say that a plan does not fit; offer alternatives | Approve, refuse or veto the team's budget or hire; charge the team for the advice; set pay |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Advice (as opposed to approval) | bss | Governs the whole link |
| Budget planning advice | bss | |
| Product results | bss | The Product Team context map also uses "product results" on its Management Team link (to Product portfolio decisions); the Product Team glossary does not define it. *Proposed:* One meaning or two: Open question 5 |
| Operating budget | pt | |
| Consensus | pt | How the team's decision on the advice is taken |

"Planned hire", "fits the budget", "funding" and "phasing" are used on this link and are in no glossary (parked).

## Error behaviour

Codes are defined in [`errors.md`](errors.md); raised by the capability contract.

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* The team asks without a draft operating budget | `bss.not-ready.draft-budget-missing` | Drafts the budget (Operating budget planning), then asks again |
| There are no actual product results or forecast to review against | None: not an error. Partial advice on the effect on the budget alone goes out, naming the missing inputs (Financial Advisory 5; funding and phasing options too, open register bss-053). It replaces `bss.undecided.no-product-results-baseline` on this link | The team reads the partial advice; its decision stays its own |
| The team asks about fit with the corporate personnel and budget procedures | None: not an error. The procedures say only what is decided (third open register, P-19): the hire is checked against the team's own agreed operating budget at full cost for the rest of the budget period, with no corporate approval. It replaces `bss.undecided.corporate-budget-procedures-not-defined`, which retires | Reads the advice; if the hire does not fit, the team does not open the vacancy (its own check binds) |
| *Proposed.* No expense has been stated | `bss.not-ready.expense-not-stated` | States the expense, then asks again |
| *Proposed.* No plan or shortfall has been stated | `bss.not-ready.plan-and-shortfall-not-stated` | States them, then asks again |

## Links

- Capability contracts on each side: [`budget-planning-advice.md`](budget-planning-advice.md) (Business Support); Product Team side: [`operating-budget-planning`](../../../product-team/knowledge-catalog/contracts/operating-budget-planning.md) (written by the Product Team; not checked here)
- Specifications: [`../specifications/budget-planning-advice.feature`](../specifications/budget-planning-advice.feature); [`operating-budget-planning.feature`](../../../product-team/knowledge-catalog/specifications/operating-budget-planning.feature)
- Rules: [`../policies/financial-advice-is-advisory.md`](../policies/financial-advice-is-advisory.md); [`consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md)
- Decisions: Business Support domain map, scope decision "Funding" ("An agreed percentage of total company profits. No charges to teams.") and "Decisions from review" (the Management Team sets the limits for outside buying, delegated signature and team pricing; Business Support publishes them in the service catalog)

## Open questions

For the steward:

1. Is the budget advice required before a hire, or optional? (capability entry, open question 2). Would change stage 2 of `pt:journey/member-hiring`.
2. Charging: the Business Support domain map and specification say teams are not charged; the Product Team entry `operating-budget-planning` (open question 8) says whether Business Support services are charged to a team's budget "is not recorded". Reported as a cross-team conflict, not resolved here.

Parked:

3. *Settled:* expense and funding advice have entries, specifications and contracts; their rows here are filled from them. Pricing advice has its own rows (Q-089).
4. The row carries "funding" advice; the Product Team's domain-coupling row does not mention it. Wording only.
5. "Product results": one meaning across the Business Support and Product Team maps, or two.
6. *Decided 10 December 2026 (second confirmation cycle, Q-089):* pricing advice has its own row to Pricing & subscriptions (and to New product & ontology proposals for a proposed product); this row narrows to expense, budget and funding advice.
7. The "Two-way" direction: only the request and the draft budget are shown going into Business Support. Whether the team's decision is reported back is not recorded.
8. Service level for the advice (service catalog; `bss-service-management`), and whether the advice is recorded and retained (Records management & retention).
