---
id: pt:domain-model/review/product-launch
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Launching a product or major release to market

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/product-launch` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `pt-customer-experience-1`, `pt-go-to-market-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `pt-customer-experience-1` | What counts as help content being ready for a launch, and is approved help content a condition of the go decision at stage 4 of pt:journey/product-launch (a requires edge to product launch coordination) or only an input to it? | The outcome of the readiness scenario in this specification and of Product launch coordination's specification; whether stage 4 needs a new context-map row between Marketing and Customer onboarding & education |
| `pt-customer-experience-1` | Where does checking the accessibility of help content sit? No capability covers it (gap at stage 4 of pt:journey/help-content-update). | A capability's owner (a new capability or an extension of Accessibility design) and the approval scenario of this specification |
| `pt-go-to-market-1` | Who makes the launch decision (go or no-go): the Product marketer, the team by consensus, or another role? | The outcome of the specification of pt:capability/product-launch-coordination (who makes the launch go) and its tool design's approval point. |
| `pt-go-to-market-1` | What counts as ready for sales, support and education, and what follows when one area is not ready (wait, go without it, or return to the roadmap)? | The specification's outcome for an area that is not ready. |
| `pt-go-to-market-1` | The graph says this capability 'reviews the launch afterwards' and the journey outcome says the launch is reviewed, but stage 6 (Launch review) lists only Marketing effectiveness analysis and Improvement outcome review. Should Product launch coordination be on stage 6? | The stages of pt:journey/product-launch. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `pt-customer-experience-1` | pt:subdomain/marketing | pt:subdomain/customer-onboarding-education | The request to prepare help content for a launch or major release (pt:journey/release-education-readiness trigger; pt:journey/product-launch stage 4) |
| `pt-customer-experience-1` | pt:subdomain/customer-onboarding-education | pt:subdomain/marketing | The state of the help content for a release, for the launch readiness check (pt:journey/product-launch stage 4; pt:journey/release-education-readiness stage 4) |
| `pt-customer-experience-1` | pt:subdomain/devops | pt:subdomain/customer-onboarding-education | Notice of what a release changes (Release planning and rollback tells Customer support only) |
| `pt-customer-experience-1` | pt:subdomain/customer-onboarding-education | external party: customers | Approved user guides and help content (no Customers row for Customer onboarding & education in section 3) |
| `pt-customer-experience-1` | pt:subdomain/catalog-stewardship-change-control | pt:subdomain/customer-onboarding-education | The impact report of a change of meaning (whether the 'approved knowledge' row carries it is not recorded; also in change-impact-tracing contract open question 4) |
| `pt-go-to-market-1` | pt:subdomain/product-roadmap-improvement | pt:subdomain/marketing | What is released and when (the confirmed roadmap item scheduling a release for customers) |
| `pt-go-to-market-1` | pt:subdomain/marketing | pt:subdomain/customer-support | The request to prepare for a launch, and support's confirmation of readiness back |
| `pt-go-to-market-1` | pt:subdomain/marketing | pt:subdomain/customer-onboarding-education | The request to prepare guides and training for a launch, and education's confirmation of readiness back |
| `pt-go-to-market-1` | pt:subdomain/devops | pt:subdomain/marketing | What a release changes (the release plan's notice; today it goes to Customer support only, also without a row) |
| `pt-go-to-market-1` | pt:subdomain/marketing | pt:subdomain/product-roadmap-improvement | The launch review, for Improvement outcome review at stage 6 |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `pt-customer-experience-1` | Whether customer-facing help content and user guides must meet a digital accessibility standard, and which (for example under the ADA or Section 508 for customers that are federal agencies) | US federal; US states involved (not listed) | Regulator guidance (ada.gov, DOJ rules on web accessibility) and W3C WCAG |
| `pt-customer-experience-1` | Whether customer-facing help content must meet an accessibility standard in Canada | Canada federal (Accessible Canada Act) and provinces involved (for example Ontario AODA) | Government of Canada and provincial regulator guidance |
| `pt-go-to-market-1` | Which advertising and marketing-claim rules govern what a product launch says about the product (and about competitors). | US federal, then the US states of the customers (not listed); then Canada federal and provincial | Regulator guidance, e.g. the US Federal Trade Commission's advertising guidance; Canada's Competition Bureau (not on the allow-list; candidate) |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `pt-customer-experience-1` | Possible overlap with the parallel run pt-go-to-market-1: this run reports product-launch-coordination triggers user-guide-and-help-content-authoring (from pt:journey/release-education-readiness); if that run reports parallel_with for the same pair at stage 4 of pt:journey/product-launch, the two edges conflict and one must be chosen. Not resolved here. |
| `pt-customer-experience-1` | Error code pt.undecided.release-notice-handover-not-agreed is defined in errors.md for DevOps to Product roadmap & improvement but used by pt:catalog/contract/release-planning-and-rollback for DevOps to Customer support; this run added a separate code for DevOps to Customer onboarding & education rather than reuse a code whose meaning differs. Not resolved here. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `pt-customer-experience-1` | How approved help content reaches customers; no context-map row from Customer onboarding & education to Customers. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Whether notice of what a release changes reaches Customer onboarding & education from DevOps. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Boundary between User guide and help content authoring and Help content currency (which decides content must change, which rewrites it). | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Where describing the product in help content ends and publishing catalog content outside the team begins (guidelines rule 15). | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Whether help content passes Governance's disclosure gate; needs agreement from mgmt-strategy-governance. | ontologies/management/domain-models/domain-map.md |
| `pt-customer-experience-1` | What becomes of help content already published from a corrected or retired catalog entry. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Whether help content may show customer data or a person; personal-data flags assume not, unreviewed by Data Management & Security. | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | Whether the market launch may come before the release is deployed (journey 'Comes from: release deployment'; no rule). Needs agreement from pt-product-development. | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | Whether launch messages that leave the company pass Governance's disclosure gate (existing pt.undecided.product-marketing-disclosure-gate). Needs agreement from mgmt-strategy-governance. | ontologies/management/domain-models/domain-map.md |
| `pt-go-to-market-1` | Whether the market launch carries notice of the release to customers (gap on pt:journey/production-release stage 3; pt.undecided.release-notice-to-customers). | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | The Support specialist and the Education content author take part in stage 4 but have no graph edge to this capability; whether they should contribute to it. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
