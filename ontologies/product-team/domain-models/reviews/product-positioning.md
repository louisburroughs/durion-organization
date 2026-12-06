---
id: pt:domain-model/review/product-positioning
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Positioning the product

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/product-positioning` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `pt-go-to-market-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `pt-go-to-market-1` | Do the corporate brand's usage rules bind a product brand shaped beside them, and if so how far? The Management Team's draft says no corporate rule is applied to product-brand material; the Product Team's drafts treat it as undecided. | The outcome of the specification of pt:capability/product-brand-management at stage 4 (a scenario on the corporate rules would be added), and those of product positioning, marketing materials and campaigns. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `pt-go-to-market-1` | mgmt:subdomain/brand-corporate-communications | pt:subdomain/marketing | The corporate brand and its usage rules, beside which the product brand is shaped (graph relation) |
| `pt-go-to-market-1` | pt:subdomain/marketing | mgmt:subdomain/brand-corporate-communications | A request for a change or new element in the corporate brand (mgmt:journey/corporate-brand-change trigger) |
| `pt-go-to-market-1` | pt:subdomain/marketing | bss:subdomain/intellectual-property-support | Notice of a new product brand as a possible Durion IP asset (bss:journey/ip-recording stage 1) |
| `pt-go-to-market-1` | mgmt:subdomain/brand-corporate-communications | pt:subdomain/marketing | A press enquiry about the product brand, referred by Media relations (mgmt:journey/media-enquiry stage 2); carries the journalist's identity |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `pt-go-to-market-1` | Clearance, use and registration of a product brand as a trademark, and what a team must check before adopting a name or mark. | US federal (trademark registration), then the US states involved (not listed); then Canada federal | Trademark office guidance (US Patent and Trademark Office; Canadian Intellectual Property Office); neither is on the allow-list (candidates) |
| `pt-go-to-market-1` | Advertising rules for claims made under a product brand. | US federal, then the states of the customers (not listed); then Canada | Regulator guidance, e.g. the US Federal Trade Commission |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `pt-go-to-market-1` | Corporate brand rules and product brands: mgmt:catalog/contract/brand-usage-rules raises mgmt.not-permitted.usage-rules-applied-to-product-brand (no corporate rule is applied to material under a product brand), while pt:catalog/contract/product-positioning, marketing-materials-production, campaign-management and now product-brand-management raise pt.undecided.corporate-brand-rules-for-product-marketing (how far the rules bind is undecided). Both rest on the same Management decision ('product brands stay with their Product Teams'). Would change a specification's outcome (product brand management, stage 4); for the steward. Files: ontologies/management/knowledge-catalog/contracts/brand-usage-rules.md, ontologies/product-team/knowledge-catalog/contracts/product-brand-management.md. |
| `pt-go-to-market-1` | Ownership words: the Management domain map says product brands 'stay with their Product Teams'; mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team says Durion's IP is owned in Product portfolio management. Not contradictory if 'stay with' means looking after the brand; changes no journey stage, owner or specification outcome; park in ontologies/management/domain-models/domain-map.md. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `pt-go-to-market-1` | Whether a new product brand must be notified to Intellectual property support for recording (gap on bss:journey/ip-recording stage 1). Needs agreement from bss-legal. | ontologies/business-support/domain-models/domain-map.md |
| `pt-go-to-market-1` | Whether material carrying the product brand passes Governance's disclosure gate (existing pt.undecided.product-marketing-disclosure-gate). | ontologies/management/domain-models/domain-map.md |
| `pt-go-to-market-1` | What a product brand consists of, and its boundary with the product's own design system in Product design & UX. Needs agreement from pt-product-development. | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | Where in the team a referred press enquiry about the product brand is answered, and on which link. | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | Whether a positioning (agreed or draft) is a condition of shaping the product brand. | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | Whether a product brand that is Durion IP is owned in Product portfolio management while the team looks after it ('product brands stay with their Product Teams' versus 'Durion's intellectual property is owned in Product portfolio management'). | ontologies/management/domain-models/domain-map.md |
| `pt-go-to-market-1` | Whether a Product Team may license its product brand; licensing Durion's IP is out of scope for now (IP policy point 5). | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
