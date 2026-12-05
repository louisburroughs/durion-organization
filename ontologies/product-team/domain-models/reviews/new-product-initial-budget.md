---
id: pt:domain-model/review/new-product-initial-budget
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Funding and first budget for a newly authorized product

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/new-product-initial-budget` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-financial-advisory-1`, `bss-financial-advisory-pass2-bss`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-financial-advisory-1` | At stage 2 of pt:journey/new-product-initial-budget ('Clarification of the funding envelope'), what does Funding and phasing options do? The capability is defined for 'a plan that does not fit its budget', and a newly authorized product has no budget yet. Does it apply when the product's needs do not fit its funding envelope, or is another capability (budget and limit guidance, budget planning advice) meant at this stage? | The journey's stage 2 (which Business Support capability it uses) and the specification's outcome (a scenario for a plan set against a funding envelope). |
| `bss-financial-advisory-1` | How is a funding envelope made known to Pricing, budgeting & expense advisory and to the team: directly from Capital planning or the books, or only through Product portfolio management, as the context maps have it? | Whether this capability requires mgmt:capability/capital-allocation and mgmt:capability/funding-envelope-accounting (a requires edge, a precondition and a context-map row), and the stage's order. |
| `bss-financial-advisory-1` | How are products that are not yet profitable funded, and what are alternatives modelled against when there are no product results (Product Team domain map, open question 4)? | The specification's outcome for a newly authorized product: today the operation stops with an undecided error. |
| `bss-financial-advisory-1` | When an alternative needs more funding than the budget or envelope, or no alternative fits, what follows: a funding case to the Management Team (as the candidate journey bss:journey/plan-does-not-fit suggests), and by which route? | The specification's outcome (two exception scenarios) and a hand-over stage to Investment case management. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-financial-advisory-1` | mgmt:subdomain/capital-planning | bss:subdomain/pricing-budgeting-expense-advisory | The funding envelope of a product and team, needed to clarify it with the team (pt:journey/new-product-initial-budget, stage 2). The maps carry funding envelopes only to Product portfolio management. |
| `bss-financial-advisory-1` | mgmt:subdomain/accounting-financial-reporting | bss:subdomain/pricing-budgeting-expense-advisory | The funding envelope as recorded in the books and spending against it. The existing row carries 'team books & actuals' to Product economics & profit participation and does not name envelopes. |
| `bss-financial-advisory-1` | bss:subdomain/sourcing-purchasing | bss:subdomain/pricing-budgeting-expense-advisory | Lower-cost sourcing alternatives for the plan (graph: Sourcing advisor contributes). The only row between the two runs the other way ('team budgets'). |
| `bss-financial-advisory-1` | bss:subdomain/pricing-budgeting-expense-advisory | mgmt:subdomain/product-portfolio-management | A funding case for an alternative that needs more funding (bss:journey/plan-does-not-fit hands to Investment case management). No row carries it from Financial Advisory or from a team's Team budget & P&L. |
| `bss-financial-advisory-1` | pt:subdomain/new-product-ontology-proposals | bss:subdomain/pricing-budgeting-expense-advisory | The business model outline, if it is the plan handed over for a newly authorized product. Not recorded as an input; no row carries it. |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-financial-advisory-1` | Whether any accounting or tax rule bears on how a phased plan or a funding alternative is presented to a team. Nothing is stated about it in the files. | US federal and the states involved (not listed); then Canada | Accounting standard-setter or tax authority guidance (for example www.fasb.org, www.irs.gov; Canadian equivalents are not on the allow-list) |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-financial-advisory-1` | The Product Team graph has pt:journey/new-product-initial-budget use mgmt:capability/capital-allocation and mgmt:capability/funding-envelope-accounting directly at stage 2, with Business Support's advisor and the team; the Management, Business Support and Product Team context maps carry funding envelopes only from Capital planning to Product portfolio management, and funding to a Product Team only through Product portfolio management (ontologies/management/domain-models/context-map.md; ontologies/product-team/domain-models/context-map.md). Would change: a capability's precondition and a context-map row; goes to the steward (see for_steward, second question). |
| `bss-financial-advisory-1` | Already reported on the cross-domain contract and unchanged: the Business Support domain map says teams are not charged for advice; the Product Team entry pt:catalog/capability/operating-budget-planning says whether Business Support services are charged to a team's budget 'is not recorded'. Would change no stage or owner; the specification here follows the Business Support domain map (scenario 'The team is not charged for the alternatives'). |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-financial-advisory-1` | The cross-domain contract bss:catalog/contract/pricing-budgeting-expense-advisory-to-team-budget-pl-advice still marks its 'Funding advice' rows (Exposed, Required, Error behaviour) as Open; they can now be filled from bss:catalog/contract/funding-and-phasing-options. Not edited in this run. Budget planning advice's entry, contract and tool design also still say this capability has no catalog entry. | ontologies/business-support/domain-models/domain-map.md |
| `bss-financial-advisory-1` | Existing codes bss.undecided.no-product-results-baseline, bss.undecided.advice-for-other-teams and bss.undecided.delegated-limit-values are now also raised by bss:catalog/contract/funding-and-phasing-options; their 'raised by' column in errors.md needs the new contract added. | ontologies/business-support/domain-models/domain-map.md |
| `bss-financial-advisory-1` | A new policy was written, bss:catalog/policy/alternatives-when-a-plan-does-not-fit (application-policy), from the domain map's subdomain text and the operating model, section 09. The operating model states the rule for all transverse teams; whether one wider rule should replace it is for the steward. | ontologies/business-support/domain-models/domain-map.md |
| `bss-financial-advisory-1` | Whether pricing is one of the alternatives: the operating model lists 'funding, phasing, pricing or cost alternatives'; the domain map and the graph list funding, phasing and cost. | ontologies/business-support/domain-models/domain-map.md |
| `bss-financial-advisory-1` | Whether the business model outline is the plan handed to this capability for a newly authorized product. | ontologies/product-team/domain-models/domain-map.md |
| `bss-financial-advisory-1` | Which teams other than Product Teams may ask, whether and for how long the alternatives are recorded, the service level, and whether a plan can show a named member's pay (the same points are open on Budget planning advice). | ontologies/business-support/domain-models/domain-map.md |
| `bss-financial-advisory-1` | The capability's secondary mode (ai-led-human-approved) would add an approval before alternatives reach the team; nothing decides when it applies. The mode and role names are candidates. | ontologies/business-support/domain-models/domain-map.md |
| `bss-financial-advisory-1` | The event bss:event/funding-and-phasing-options/alternatives-set-out is emitted over the existing cross-domain contract; the Product Team side does not mirror it yet. Needs agreement from pt-finance. | ontologies/product-team/domain-models/domain-map.md |
| `bss-financial-advisory-1` | The other eight journeys that use the capability were not examined (bss:journey/plan-does-not-fit is its home journey). | ontologies/business-support/domain-models/domain-map.md |
| `bss-financial-advisory-pass2-bss` | The contract bss:catalog/contract/funding-and-phasing-options says the team 'is told' when no alternative fits (error behaviour, bss.undecided.no-fitting-alternative), but no operation in tools/operations/funding-and-phasing-options.yaml tells it: issue-alternatives only gives alternatives that were worked out. Found by bss-initial-budget-03. | ontologies/business-support/domain-models/domain-map.md |
| `bss-financial-advisory-pass2-bss` | No capability of pt:journey/new-product-initial-budget makes any of the three preconditions of bss:capability/funding-and-phasing-options true, and no operation or guarantee of the capability reads or clarifies a funding envelope, though the stage is named for that. This is the consequence of the first steward question already in the review notes, not a new one. Found by bss-initial-budget-01. | ontologies/business-support/domain-models/domain-map.md |
| `bss-financial-advisory-pass2-bss` | The roles of stage 2 are listed for the stage, not per capability, so the journey node cannot say that mgmt:role/portfolio-steward and mgmt:role/financial-controller act only in the Management capabilities; only the capability entry says so. Needs agreement from pt-finance. | ontologies/product-team/domain-models/domain-map.md |
| `bss-financial-advisory-pass2-bss` | No state model names the states of a request for alternatives (asked, proposed, issued, stopped on an undecided code). Found by bss-initial-budget-03. | ontologies/business-support/domain-models/domain-map.md |
| `bss-financial-advisory-pass2-bss` | What the first operating budget is drafted against when a new product's needs do not fit its funding envelope is not recorded: the team's own check in pt:capability/operating-budget-planning is defined against an existing budget. Needs agreement from pt-finance. | ontologies/product-team/domain-models/domain-map.md |
| `bss-financial-advisory-pass2-bss` | Not checked in this pass: the Management contracts capital-allocation and funding-envelope-accounting were only searched for an output to Financial Advisory or a team's budget (none found), not read in full; the capability's other eight journeys were not tested. | ontologies/business-support/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: passed
- `generate_catalog_index --check`: passed
- `validate_tools`: passed
- `generate_tools --check`: passed
