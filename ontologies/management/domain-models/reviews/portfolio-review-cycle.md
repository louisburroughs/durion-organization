---
id: mgmt:domain-model/review/portfolio-review-cycle
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Reviewing the product portfolio

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/portfolio-review-cycle` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-risk-compliance-1`, `mgmt-strategy-governance-1`, `pt-finance-1`, `pt-product-evolution-1`, `tech-architecture-standards-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-risk-compliance-1` | In mgmt:journey/portfolio-review-cycle, do risk signals pass from the enterprise risk register to Product portfolio management (a new context-map row), or does the portfolio review rely only on what teams report to it directly? | Stage 2 of the journey (whether Enterprise risk capabilities belong in it) and whether investment case management and team failure determination require the register. |
| `mgmt-risk-compliance-1` | Where does revenue by customer for the concentration measure come from (billing records or the books), and is revenue concentration monitoring confirmed as a capability in Enterprise risk? | The capability's place and inputs (it is a proposal with no source of data), and so the specification's first scenario. |
| `mgmt-strategy-governance-1` | Is a current approved benchmark comparison a condition of updating an investment case in the portfolio review, or only an optional input? | The edge between company-benchmarking and investment-case-management (parallel_with or requires), and so the order inside stage 3 of mgmt:journey/portfolio-review-cycle. |
| `mgmt-strategy-governance-1` | Who approves a benchmark comparison: the CEO alone (as the graph's accountable role suggests) or the Management Team by consensus? | The outcome of the specification's first two scenarios and the approver in the tool design. |
| `pt-finance-1` | In the portfolio review, is the team's financial risk report collected from the team at stage 1, or read from the enterprise risk register at stage 2? No context-map row carries it to either Enterprise risk or Product portfolio management. | The stages of mgmt:journey/portfolio-review-cycle (whether stage 1 uses Financial risk reporting at all) and a new row in both teams' context maps. |
| `pt-finance-1` | Does a financial risk report stand on the Team finance steward's approval alone, or only once the team has agreed by consensus what it reports and how it responds? | The specification of Financial risk reporting (approval scenarios, precondition 2) and whether Consensus decision-making joins the stage. |
| `pt-product-evolution-1` | How does the team's health judgement reach the Management Team for the portfolio review: inside the product results report over the existing row from Product roadmap & improvement, as its own message from Product succession & continuity, or not at all (the Management Team judging health itself from results)? | Whether Product health assessment is a capability of stage 1 of mgmt:journey/portfolio-review-cycle (and of two other Management journeys), the fourth output of the contract, and whether a scenario and an event for handing the judgement over are written. |
| `pt-product-evolution-1` | Does the health judgement stand on the Continuity steward's word, or only once the team has agreed it by consensus? | Precondition 2 and the first two scenarios of the specification. |
| `pt-product-evolution-1` | Is Product health assessment agreed as a capability of Product succession & continuity? Its basis in the graph is a proposal; the domain map names product health only as a flow from Product roadmap & improvement. | The capability's existence and owner; stage 1 of five journeys. |
| `tech-architecture-standards-1` | How is a risk the Technical Team sees in a Product Team's own architecture decisions reported, given that each Product Team reports its own product risk? (Told to the Product Team only; reported to Enterprise risk beside the team's report; or not reported by the Technical Team at all.) | The specification's outcome (a scenario is missing) and what the capability contributes to stage 2 of mgmt:journey/portfolio-review-cycle, which reviews products; possibly the journey's stages. |
| `tech-architecture-standards-1` | Does Technical risk reporting belong in stage 2 of Business Support's security risk assessment, when security risk is Business Support's to report and no context-map row carries a technical risk report to Security policy & risk? | The stages of bss:journey/security-risk-assessment-cycle, or a new context-map row and outcome. |
| `tech-architecture-standards-1` | Which Technical Team role reports technical risk: the Reference architect (accountable in the Technical graph) or the Work coordinator (named in stage 1 of mgmt:journey/enterprise-risk-reporting-cycle)? | The capability's owner (accountable role). |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-risk-compliance-1` | mgmt:subdomain/enterprise-risk | mgmt:subdomain/product-portfolio-management | Risk signals from the register for the portfolio review (stage 2 to 3) and a team failure determination: the row runs from Product portfolio management to Enterprise risk only |
| `mgmt-risk-compliance-1` | mgmt:subdomain/revenue-collection-billing-operations | mgmt:subdomain/enterprise-risk | Revenue by customer for the concentration measure (or from Accounting & financial reporting): no row and no graph edge; the source is not recorded |
| `mgmt-risk-compliance-1` | pt:subdomain/team-budget-pl | mgmt:subdomain/enterprise-risk | A Product Team's financial risk report (gap in pt:journey/financial-risk-reporting stage 4) |
| `mgmt-risk-compliance-1` | mgmt:subdomain/procurement | mgmt:subdomain/enterprise-risk | Supplier risk for the vendors the corporation and every product depend on (graph edge only) |
| `mgmt-risk-compliance-1` | mgmt:subdomain/accounting-financial-reporting | mgmt:subdomain/enterprise-risk | Fraud risk recorded in the register (journey only; fraud-prevention journey stage 5) |
| `mgmt-strategy-governance-1` | mgmt:subdomain/accounting-financial-reporting | mgmt:subdomain/strategy | The corporation's own financial figures for comparison (graph edge only) |
| `mgmt-strategy-governance-1` | external party: source of information about other companies | mgmt:subdomain/strategy | Outside information about other companies' performance and practices; the only nearby row is 'Industry analysts & associations / Strategy / Market intelligence', which may or may not cover it |
| `pt-finance-1` | pt:subdomain/team-budget-pl | mgmt:subdomain/enterprise-risk | The team's financial risk report, for the enterprise risk register (graph edge; gap on stage 4 of pt:journey/financial-risk-reporting). |
| `pt-finance-1` | pt:subdomain/team-budget-pl | mgmt:subdomain/product-portfolio-management | The financial risk report collected at stage 1 of the portfolio review; the row to the Management Team from Product roadmap & improvement carries product results only. |
| `pt-finance-1` | mgmt:subdomain/product-portfolio-management | pt:subdomain/team-budget-pl | That a portfolio review is due and the team's financial risks are being collected (the journey's trigger). |
| `pt-finance-1` | bss:subdomain (Financial advisory: product P&L reporting) | pt:subdomain/team-budget-pl | The product P&L as an input: the row 'team P&L explained, profit participation' goes to Profit participation allocation. |
| `pt-finance-1` | pt:subdomain/consensus-decisions-escalation | pt:subdomain/team-budget-pl | The team's agreement on what it reports and how it responds (graph edge; crosses domains inside the Product Team with no row). |
| `pt-product-evolution-1` | pt:subdomain/product-succession-continuity | mgmt:subdomain/product-portfolio-management | The health judgement, collected at stage 1 of the portfolio review, the failing-team response and the succession decision (the only row to Product portfolio management starts in Product roadmap & improvement) |
| `pt-product-evolution-1` | pt:subdomain/customer-success-accounts | pt:subdomain/product-succession-continuity | Account health signals for the health assessment |
| `pt-product-evolution-1` | pt:subdomain/sre | pt:subdomain/product-succession-continuity | Reliability signals for the health assessment |
| `pt-product-evolution-1` | pt:subdomain/team-budget-pl | pt:subdomain/product-succession-continuity | The product P&L as a health signal |
| `tech-architecture-standards-1` | tech:subdomain/architecture-decision-practice-adrs | bss:subdomain/security-policy-risk | Technical risk as an input to the security risk assessment (bss:journey/security-risk-assessment-cycle stage 2 uses the capability) |
| `tech-architecture-standards-1` | pt:team | tech:subdomain/architecture-decision-practice-adrs | A Product Team's recorded architecture decisions, in which the Technical Team would see risk (no row brings decision records into the Technical Team) |
| `tech-architecture-standards-1` | mgmt:subdomain/enterprise-risk | tech:subdomain/architecture-decision-practice-adrs | The Management Team's assessment and decision on treatment, for follow-through in standards and reference architectures (the technical-risk row is one-way; tech:journey/technical-risk-reporting stage 4) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-risk-compliance-1` | A recognised structure for an enterprise risk taxonomy and register | none (framework) | www.coso.org (ERM); www.iso.org (ISO 31000); www.nist.gov (AI RMF for AI agent risk) |
| `mgmt-risk-compliance-1` | Whether a customer data loss without a security breach creates a notice duty to customers or a regulator | US states involved (not listed); Canada federal | State law via www.law.cornell.edu; www.ftc.gov; www.priv.gc.ca |
| `mgmt-risk-compliance-1` | Whether disclosure rules require a company to report dependence on major customers (only if Durion becomes subject to them) | US federal | www.law.cornell.edu (CFR); the securities regulator's site is not on this agent's allow-list, so a candidate for it |
| `mgmt-risk-compliance-1` | Whether a named customer account that is a person is personal data in a concentration measure | US states involved (not listed); Canada federal | cppa.ca.gov; www.priv.gc.ca; Business Support's privacy policy once written |
| `mgmt-strategy-governance-1` | What competitors may lawfully exchange or compare when benchmarking (for example prices, costs or pay), and how benchmarking information may be gathered | US federal (antitrust); the states involved, not listed; Canada (competition law) where it differs | US Federal Trade Commission and Department of Justice guidance; Competition Bureau Canada guidance (none in the RAG; candidate hosts for the research allow-list) |
| `mgmt-strategy-governance-1` | Whether outside information used for a comparison is licensed for that use | US; Canada | The terms of the information source (none recorded) |
| `pt-finance-1` | Whether a financial risk a Product Team reports can become something the corporation must disclose to investors or others | US (federal securities law; Delaware for the entity); Canada (federal and provincial securities law) | Regulator guidance; the corporate documents and investor agreements (not in the RAG) |
| `pt-product-evolution-1` | What an employer may record, share and keep of a judgement about whether a team of named employees remains sustainable | US federal and state (states not listed); Canada federal and provincial | Privacy or employment regulator guidance |
| `tech-architecture-standards-1` | What a recognised risk-management standard asks of how a risk is described and rated, so that a technical risk report fits the enterprise risk method once the Management Team sets one. | International standard, not a law (applies in the US and Canada alike) | ISO 31000 (www.iso.org, on the research allow-list); a research note in the Management RAG |
| `tech-architecture-standards-1` | What an architecture decision record is expected to hold about consequences and risk, so that risk can be found in it. | Practice, not a law | adr.github.io (on the research allow-list); a research note in the Technical RAG, which holds no source yet |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `mgmt-risk-compliance-1` | mgmt:catalog/contract/team-failure-determination takes risk signals as an input from Enterprise risk (journey stage 1), while the only context-map row between the two subdomains runs from Product portfolio management to Enterprise risk. Already recorded there (open question 4); this run adds mgmt.undecided.risk-signals-to-portfolio-not-agreed and passes nothing on an assumed link. Its answer would change a journey's stages or add a context-map row. |
| `mgmt-risk-compliance-1` | tech:journey/technical-risk-reporting stage 2 (gap): how a risk the Technical Team sees in a product's decisions is reported without taking over the Product Team's own report is not decided; the register contract records each as reported and does not choose. |
| `mgmt-strategy-governance-1` | The Business Support context map sends 'analytics methods, training' to the Management Team and the Management context map receives it in Strategy, while ontologies/management/domain-models/domain-map.md (open question 3) says the receiving subdomain is undecided. Not a contradiction between agents; it changes no stage, owner or outcome. Park in the Management domain map; needs agreement from bss-marketing-analytics-enablement. |
| `pt-finance-1` | The Product Team graph gives pt:capability/financial-risk-reporting the destination mgmt:subdomain/enterprise-risk, while neither ontologies/product-team/domain-models/context-map.md nor ontologies/management/domain-models/context-map.md has a row for financial risk from a Product Team (they carry delivery risk, AI-agent risk and a data-loss report). The Management map does carry 'Financial exposure' from Capital planning to Enterprise risk. Left open; the answer would change the journey's stages (see for_steward). |
| `pt-product-evolution-1` | Three Management journeys (mgmt:journey/portfolio-review-cycle, failing-team-response, product-succession-or-retirement) use pt:capability/product-health-assessment at stage 1, but neither team's context map has a row from Product succession & continuity to Product portfolio management; the only row carries product results from Product roadmap & improvement. Needs agreement from mgmt-strategy-governance. Would change a journey's stages. |
| `tech-architecture-standards-1` | The two context maps word the row differently: Technical 'technical risk'; Management 'Technical risk (security is Business Support's; each product runs and owns its own reliability)'. Whether the addition limits what crosses is not chosen; the specification's fourth scenario (security is not reported as technical risk) rests on the Management wording and the Technical scope decision. Would change a specification's outcome if the addition is not meant as a limit. |
| `tech-architecture-standards-1` | mgmt:journey/enterprise-risk-reporting-cycle stage 1 names tech:role/work-coordinator as the Technical Team's sender of risk reports; the Technical graph makes tech:role/reference-architect accountable for tech:capability/technical-risk-reporting. Would change the capability's owner (see for_steward). |
| `tech-architecture-standards-1` | bss:journey/security-risk-assessment-cycle stage 2 uses tech:capability/technical-risk-reporting, while the Management context map says security is Business Support's and no row runs between Architecture decision practice (ADRs) and Security policy & risk. Would change that journey's stages (see for_steward). |

## Found while applying the notes

- edge clash (tech-architecture-standards-1): tech:capability/technical-risk-reporting precedes mgmt:capability/enterprise-risk-register, but the graph holds triggers for the same pair; not added

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-risk-compliance-1` | The enterprise risk taxonomy is not defined; nothing can be translated until it is. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | What the review of the register afterwards tests, the limits the AI works within, and how an entry found wrong is corrected (the mode allows no separate review command). | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | The concentration thresholds and rules, how often the measure is made, and whether a measure names a customer. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | This run proposes the enterprise risk register as the Enterprise risk end of the financial exposure and product and delivery risk contracts (their open questions leave it to mgmt-risk-compliance). | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | The rows from Product Teams, Business Support and the Technical Team into Enterprise risk have no cross-domain contract; each is the reporting side's to write. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | Which Product Team role reports delivery risk and AI agent risk (domain map open question 7). | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Which companies are compared, on which measures, how often and from which sources. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Which Management subdomain uses Business Support's analytics methods and common metric definitions (existing open question 3); benchmarking assumes Strategy until decided. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Whether comparing pay or people practices with other companies belongs to company benchmarking in Strategy or to the pay benchmark in Talent acquisition. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Whether a benchmark comparison may be shown to Product Teams, the board or investors, and what happens to an approved comparison whose outside information is later found wrong. | ontologies/management/domain-models/domain-map.md |
| `pt-finance-1` | What counts as a financial risk, and when a risk-reporting point comes round (no threshold, list or period recorded). | ontologies/product-team/domain-models/domain-map.md |
| `pt-finance-1` | Whether the report carries the team's response as well as the risk. | ontologies/product-team/domain-models/domain-map.md |
| `pt-finance-1` | Whether a risk read from people costs may show a member's own pay; Data Management & Security has not reviewed the flags. | ontologies/business-support/domain-models/domain-map.md |
| `pt-finance-1` | Financial risk reporting is a proposal capability (basis: proposal): no domain-map statement or decision says a Product Team reports financial risk; the nearest decision covers AI-agent risk 'as it does other product risk'. | ontologies/product-team/domain-models/domain-map.md |
| `pt-finance-1` | A product with no P&L yet: a report read from budget and forecast alone (domain map open question 4). | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | Criteria for a sustainable or failing product and team (already domain map open question 5). | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | Which result indicators are computed, from which results and for which period. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | What a health judgement may say about named members, who may see it and for how long. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | No context-map row carries account health, reliability or the product P&L to Product succession & continuity. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | What follows when the Management Team's view of a product's health differs from the team's judgement. | ontologies/management/domain-models/domain-map.md |
| `pt-product-evolution-1` | Who holds the Continuity steward role. | ontologies/management/domain-models/domain-map.md |
| `tech-architecture-standards-1` | What a technical risk is, and the taxonomy and rating scale it is put in; the enterprise risk taxonomy is not defined. | ontologies/management/domain-models/domain-map.md |
| `tech-architecture-standards-1` | When technical risk is reported: on each risk, at each portfolio review, at each enterprise risk reporting period. | ontologies/management/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Whether reliability risk visible in architecture decisions, risk from a gap in the standards with no recorded decision, and model-provider risk are reported through this capability (needs agreement from tech-delivery-practices-tooling and tech-ai-agent-engineering). | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Whose recorded decisions the capability reads, and whether a report may name the people who took a decision. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | No policy was written: nothing in a domain map or decision states that technical risk must be reported, when or in what form. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Realization is left not_decided; the sourcing proposal was not made in this run. | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
