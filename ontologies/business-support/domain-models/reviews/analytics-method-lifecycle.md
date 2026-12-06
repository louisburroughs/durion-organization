---
id: bss:domain-model/review/analytics-method-lifecycle
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Analytics method from identified need to retirement

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/analytics-method-lifecycle` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-marketing-analytics-enablement-1`, `pt-go-to-market-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-marketing-analytics-enablement-1` | Must a drafted analytics method pass the data-use check (stage 3) before it may be published (stage 4), or is the check advice only? | The stages of bss:journey/analytics-method-lifecycle (whether stage 3 conditions stage 4) and the outcome of the analytics-data-use-guidance and analytics-method-library specifications (a scenario where an unchecked or failed method is not published). |
| `pt-go-to-market-1` | What does Channel performance analysis measure against when it prepares baselines (pt:journey/commercial-goal-setting stage 1), before the team has agreed any measures? The graph's mode reason says 'against agreed measures'. | The specification's outcome of pt:capability/channel-performance-analysis (whether baseline findings are recorded at all, and as what). |
| `pt-go-to-market-1` | Which customer and usage data may Analytics data preparation prepare, and may prepared data or findings name a customer who is a person (the gap at pt:journey/analysis-request stage 2 says it depends on each customer's state or province and contract)? | The specification's outcome of analytics data preparation and of every analysis capability that uses its data; today each stops on pt.undecided.customer-data-use-in-analysis. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-marketing-analytics-enablement-1` | bss:subdomain/business-analytics-methods-training | pt:subdomain/business-analytics | Data-use guidance; the row 'analytics methods, training', Out to the team, may or may not carry it and has no cross-domain contract. |
| `bss-marketing-analytics-enablement-1` | bss:subdomain/privacy-data-protection | bss:subdomain/business-analytics-methods-training | Published privacy requirements; carried only by the domain coupling 'Data Management & Security → other domains', no subdomain row. |
| `bss-marketing-analytics-enablement-1` | bss:subdomain/data-governance-stewardship | bss:subdomain/business-analytics-methods-training | Data catalog and classification (graph relates_to 'source of data catalog and quality rules'); no subdomain row. |
| `bss-marketing-analytics-enablement-1` | bss:subdomain/business-analytics-methods-training | bss:domain/data-management-security | A matter no published requirement covers, raised for a requirement to be set. |
| `bss-marketing-analytics-enablement-1` | bss:subdomain/service-catalog-service-levels | bss:subdomain/business-analytics-methods-training | A team's data-use question taken in through Service request intake. |
| `pt-go-to-market-1` | bss:subdomain/privacy-data-protection | pt:subdomain/business-analytics | The privacy requirements for customer data used in analysis |
| `pt-go-to-market-1` | bss:subdomain/data-governance-stewardship | pt:subdomain/business-analytics | Governance of the data that may be used (graph relates_to) |
| `pt-go-to-market-1` | pt:subdomain/business-analytics | bss:subdomain/data-governance-stewardship | A data quality problem found while preparing data (bss:journey/data-quality-issue stage 1) |
| `pt-go-to-market-1` | mgmt:subdomain/revenue-collection-billing-operations | pt:subdomain/business-analytics | Billing and revenue data for the team's analysis (gap, pt:journey/commercial-results-reporting stage 1) |
| `pt-go-to-market-1` | pt:subdomain/business-analytics | bss:subdomain/business-analytics-methods-training | The method need a team's analysis reveals (bss:journey/analytics-method-lifecycle, comes from; the existing row runs into the team only) |
| `pt-go-to-market-1` | pt:subdomain/devops; pt:subdomain/customer-success-accounts; pt:subdomain/customer-support | pt:subdomain/business-analytics | Usage, account and support data for analysis (other domains of the team; no row) |
| `pt-go-to-market-1` | pt:subdomain/business-analytics | pt:subdomain/product-roadmap-improvement | Marketing effectiveness insights at a launch review (pt:journey/product-launch stage 6, Roadmap steward); the row carries usage insights only |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-marketing-analytics-enablement-1` | Whether and how using customer data collected for running a product, for the team's own analysis, is limited (purpose limitation, notice, de-identified or aggregated data), as enforced against unfair or deceptive practices | US federal (FTC Act, Section 5) | FTC guidance and enforcement statements (www.ftc.gov) |
| `bss-marketing-analytics-enablement-1` | Consumer privacy laws that limit the use of customer personal data for analytics, and their treatment of de-identified data | US states (which states is not recorded; open) | State statutes and regulator guidance; IAPP state law comparison (iapp.org) |
| `bss-marketing-analytics-enablement-1` | Whether using customers' personal information for analysis is a new purpose that needs consent | Canada federal (PIPEDA); provinces with their own private-sector law (Quebec, Alberta, British Columbia) where customers are there | Office of the Privacy Commissioner of Canada guidance; provincial statutes |
| `pt-go-to-market-1` | Which customer and usage data a product company may use for its own analytics, and whether findings may identify a person (consumer privacy and data-use limits) | US federal (FTC Act section 5) and the states where customers are (not listed); Canada (PIPEDA and provincial law) | Regulator guidance (FTC; Office of the Privacy Commissioner of Canada); state statutes |
| `pt-go-to-market-1` | Rules on tracking prospects and customers for measuring campaigns (online tracking, marketing consent) | US federal and the states involved (not listed); Canada (CASL, PIPEDA) | Regulator guidance (FTC; CRTC; Office of the Privacy Commissioner of Canada) |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-marketing-analytics-enablement-1` | Overlap within the Business Support Team: bss:catalog/contract/privacy-requirements-publication (guarantee 4) promises a team an explanation of a privacy requirement and help to meet it, while bss:capability/analytics-data-use-guidance explains how the same requirements bear on a team's analysis. The two files do not say where one ends and the other begins (ontologies/business-support/knowledge-catalog/contracts/privacy-requirements-publication.md vs this run's contract). Changes no journey stage, owner or specification outcome; park in ontologies/business-support/domain-models/domain-map.md. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-marketing-analytics-enablement-1` | Where Privacy requirements publication's explanation of a requirement ends and analytics data-use guidance begins for a team's analysis; needs agreement from bss-data-management-security. | ontologies/business-support/domain-models/domain-map.md |
| `bss-marketing-analytics-enablement-1` | What holds for teams between a published requirement change and the revised data-use guidance. | ontologies/business-support/domain-models/domain-map.md |
| `bss-marketing-analytics-enablement-1` | Which US states and Canadian provinces' customers are in scope for the use of customer data in analysis (gap in pt:journey/analysis-request, stage 2). | ontologies/business-support/domain-models/domain-map.md |
| `bss-marketing-analytics-enablement-1` | Whether the context-map row 'analytics methods, training' to Product Teams and the Management Team carries data-use guidance; no cross-domain contract for the Product Team row. | ontologies/business-support/domain-models/domain-map.md |
| `pt-go-to-market-1` | What the agreed measures for marketing goals are, and how positioning and materials (not only campaigns) are measured. | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | Which channels exist (direct, self-service, each marketing channel) and what channel performance holds. | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | Campaign and channel data from outside agencies and channels and from the billing service reaching Business analytics. | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | Which role holds 'the team reviews the findings' for channel analysis; the tool design names the Business analyst. | ontologies/management/domain-models/domain-map.md |
| `pt-go-to-market-1` | Whether a requester outside the team (the Management Team) may ask the team for an analysis question. | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | Realization of the three tool designs was left not_decided; the sourcing proposal is for the second pass. | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
