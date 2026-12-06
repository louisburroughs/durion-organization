---
id: pt:domain-model/review/roadmap-cycle
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Agreeing the product roadmap

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/roadmap-cycle` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `pt-customer-experience-1`, `pt-finance-1`, `pt-product-evolution-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `pt-customer-experience-1` | How are customers told what became of their feedback: through Customer success & accounts and Customer support only, or directly from Customer feedback & discovery (which would need an external-party row)? | The outcome of the scenario 'Customers are told what became of their feedback once the roadmap is agreed' for non-account customers, and possibly the roles and capabilities of Agreeing the product roadmap, stage 9, and Turning customer feedback into roadmap needs, stage 4. |
| `pt-finance-1` | Is committing the R&D fund to named R&D work a consensus decision of its own, or settled when the team agrees the split of the profit share? The graph's mode reason says 'consensus trade-off'; no domain-map sentence says so and pt:journey/profit-funded-marketing-and-r-d has no consensus stage. | A specification's outcome (r-d-fund-allocation scenarios 1 and 3) and possibly a consensus stage in pt:journey/profit-funded-marketing-and-r-d. |
| `pt-finance-1` | Is an innovation trial funded from the R&D share or from the operating budget (gap on stage 2 of pt:journey/local-innovation-sharing)? | A journey's stages: whether R&D fund allocation or Operating budget planning sits in stage 2 of pt:journey/local-innovation-sharing. |
| `pt-product-evolution-1` | How is the intended result of a roadmap item expressed, and is it stated in the roadmap item that Roadmap item handoff hands on (gap on stage 1 of pt:journey/improvement-outcome-review)? | The outcome of the improvement-outcome-review specification (what a conclusion is compared against; today scenario 1 only says it 'has been stated') and the content of a roadmap item in the roadmap-item-handoff specification and cross-domain contract; possibly stage 1 of pt:journey/improvement-outcome-review. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `pt-customer-experience-1` | pt:subdomain/product-roadmap-improvement | pt:subdomain/customer-feedback-discovery | The roadmap outcome reported back to customers (graph: Feedback loop closure, 'source of the roadmap outcome reported back to customers') |
| `pt-customer-experience-1` | pt:subdomain/customer-feedback-discovery | external party: customers | Replies telling customers who are not account customers what became of their feedback |
| `pt-customer-experience-1` | pt:subdomain/customer-feedback-discovery | pt:subdomain/new-product-ontology-proposals | A stated need that lies beyond the product's existing scope |
| `pt-finance-1` | pt:subdomain/product-roadmap-improvement | pt:subdomain/profit-participation-allocation | The named R&D work the fund is to be committed to (the Roadmap steward is named at stage 2 of pt:journey/profit-funded-marketing-and-r-d; the row 'R&D fund' runs the other way). |
| `pt-finance-1` | pt:subdomain/profit-participation-allocation | pt:subdomain/consensus-decisions-escalation | The proposed commitment of the R&D fund for the team's consensus, and the decision back (same gap as Profit share allocation's). |
| `pt-finance-1` | pt:subdomain/profit-participation-allocation | pt:subdomain/local-innovation | R&D fund for an innovation trial (pt:journey/local-innovation-sharing stage 2; pt:journey/profit-funded-marketing-and-r-d stage 2 uses Local innovation trials); no row connects the two. |
| `pt-product-evolution-1` | pt:subdomain/devops | pt:subdomain/product-roadmap-improvement | Notice that a roadmap improvement has been released to customers (graph relation of improvement-outcome-review: 'notice of when the release was deployed') |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `pt-customer-experience-1` | Whether any rule governs telling customers, by message, what became of the feedback they gave (consent to be contacted, opting out) | US federal and the states where customers are (not listed); then Canada, federal and provincial | communications and privacy statutes and regulator guidance; Business Support's published privacy requirements |
| `pt-customer-experience-1` | Whether a stated need or a reply may hold a customer contact's personal data, and for how long | US federal and states (not listed); Canada, federal and provincial | privacy statutes; Business Support's published privacy requirements and retention schedule |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `pt-customer-experience-1` | Whether reporting back to customers sits in Customer feedback & discovery (capability is a proposal; domain map wording does not mention it). | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | What a stated need must contain; whether the Roadmap steward's intake is a check or a receipt; what follows a disagreement between the two stewards. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | What a reply may say about timing, about feedback the round did not consider, and what follows for customers who have left or asked not to be contacted. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | How a stated need is revised or withdrawn, and how long stated needs and replies are kept. | ontologies/product-team/domain-models/domain-map.md |
| `pt-finance-1` | Whether unspent R&D funds carry over to a later period. | ontologies/product-team/domain-models/domain-map.md |
| `pt-finance-1` | Whether a commitment may exceed the agreed R&D portion, or be combined with operating budget for the same work. | ontologies/product-team/domain-models/domain-map.md |
| `pt-finance-1` | What 'named R&D work' is (roadmap item, innovation trial or other) and who names it. Needs agreement from pt-product-evolution. | ontologies/product-team/domain-models/domain-map.md |
| `pt-finance-1` | How a committed R&D fund is changed or withdrawn, for example when the roadmap drops the work. | ontologies/product-team/domain-models/domain-map.md |
| `pt-finance-1` | What the Team finance steward's 'budget fit of the committed R&D fund' contribution is, and whether it is a check with a result. | ontologies/product-team/domain-models/domain-map.md |
| `pt-finance-1` | Edge outside this journey: r-d-fund-allocation requires profit-share-allocation (precondition 1 rests on the agreed R&D portion); to be reported when pt:journey/profit-funded-marketing-and-r-d is run. | ontologies/product-team/domain-models/domain-map.md |
| `pt-finance-1` | Glossary: 'R&D portion' is used in the 'Split' entry without a row of its own; proposed above. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | Which evidence (usage, feedback, support signals) must be present before an outcome conclusion is drafted, and how long after release. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | Whether the context-map row 'feedback & needs' carries customer feedback on a released change, or only stated needs. Needs agreement from pt-customer-experience. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | Whether an outcome judgement informs product health (row 'product health' to Product succession & continuity); the graph does not relate the capability to it. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | Whether the team agrees an outcome judgement by consensus, or only the roadmap change it leads to (pt:journey/improvement-outcome-review stage 5 uses Team decision record). | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | What becomes of roadmap items already handed on, and of work planned from them, when the team agrees a new order. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | What follows when a drafted roadmap item cannot be made to say what the team meant; whether it returns to the team's consensus. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | Whether a scope question found while defining an item goes to Scope change initiation and the item is held meanwhile. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | Journeys pt:journey/product-scope-change (stage 6) and pt:journey/compliant-path-redesign (stage 5) use Roadmap item handoff to 'update the roadmap'; updating the roadmap is not in the capability's description and the roadmap changes only by consensus. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | Whether anything flows back from Project management on the 'roadmap items' row, and whether items are pushed or read. Needs agreement from pt-management. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | Whether post-release usage insights or customer feedback on a change can identify a customer or a person; personal-data flags assume not. Not reviewed by Data Management & Security. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | Who holds the Roadmap steward role (candidate). | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
