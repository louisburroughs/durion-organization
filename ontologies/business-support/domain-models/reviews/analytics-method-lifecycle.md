---
id: bss:domain-model/review/analytics-method-lifecycle
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Analytics method from identified need to retirement

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/analytics-method-lifecycle` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-marketing-analytics-enablement-1`, `bss-marketing-analytics-enablement-pass2-bss`, `pt-go-to-market-1`, `pt-go-to-market-pass2-pt`, `sourcing`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-marketing-analytics-enablement-1` | Must a drafted analytics method pass the data-use check (stage 3) before it may be published (stage 4), or is the check advice only? | The stages of bss:journey/analytics-method-lifecycle (whether stage 3 conditions stage 4) and the outcome of the analytics-data-use-guidance and analytics-method-library specifications (a scenario where an unchecked or failed method is not published). |
| `bss-marketing-analytics-enablement-pass2-bss` | Must privacy-sensitive data-use guidance (and the data-use check of a draft method) be approved by the Privacy officer, or is the Analytics methods steward's approval enough? Today the steward is the only drafter and the only approver, and the Privacy officer and Data steward named at stage 3 call no operation. Needs agreement from bss-data-management-security. | The outcome of the analytics-data-use-guidance specification (scenario 'New or privacy-sensitive guidance is not issued until it is approved': which role approves) and the roles of stage 3 of bss:journey/analytics-method-lifecycle. |
| `pt-go-to-market-1` | What does Channel performance analysis measure against when it prepares baselines (pt:journey/commercial-goal-setting stage 1), before the team has agreed any measures? The graph's mode reason says 'against agreed measures'. | The specification's outcome of pt:capability/channel-performance-analysis (whether baseline findings are recorded at all, and as what). |
| `pt-go-to-market-1` | Which customer and usage data may Analytics data preparation prepare, and may prepared data or findings name a customer who is a person (the gap at pt:journey/analysis-request stage 2 says it depends on each customer's state or province and contract)? | The specification's outcome of analytics data preparation and of every analysis capability that uses its data; today each stops on pt.undecided.customer-data-use-in-analysis. |
| `pt-go-to-market-pass2-pt` | When a published analytics method is revised or retired (stage 6 of bss:journey/analytics-method-lifecycle), must the team's prepared data and findings record which method and version they used, and is the team only told of a retirement or must its analysis in progress stop? | The specification's outcome of pt:capability/analytics-data-preparation, channel-performance-analysis and marketing-effectiveness-analysis (no scenario or error covers a revised or retired method), and stage 6 of the journey, which has no capability. Needs agreement from bss-marketing-analytics-enablement. |
| `sourcing` | Are Business Support's licence clearance record and the Technical Team's licence record one record or two, and which is authoritative? | A capability's owner and a specification outcome: one record would merge the two realizations (desk versus component sourcing record) and remove one capability's own record. |

## Proposal: how the capabilities would be delivered

From the Technical Team's Component sourcing agent. Categories only; no vendor or product. Not a decision.

| Application or service | Proposed | Capabilities | Reason |
| --- | --- | --- | --- |
| None | None | `pt:capability/customer-dispute-referral`, `pt:capability/account-health-monitoring` | None |
| None | None | `bss:capability/data-catalog-maintenance`, `bss:capability/data-classification` | None |
| None | None | `pt:capability/feedback-collection-and-consolidation`, `pt:capability/customer-need-synthesis`, `pt:capability/feedback-loop-closure`, `pt:capability/analytics-data-preparation`, `pt:capability/channel-performance-analysis`, `pt:capability/marketing-effectiveness-analysis` | None |
| None | None | `mgmt:capability/financial-fraud-investigation`, `pt:capability/product-p-l-review` | None |
| None | None | `mgmt:capability/supplier-claim-pursuit` | None |
| None | None | `pt:capability/r-d-fund-allocation`, `bss:capability/tmlu-review` | None |
| None | None | `pt:capability/improvement-outcome-review`, `pt:capability/roadmap-item-handoff`, `tech:capability/progress-tracking`, `mgmt:capability/mandatory-cross-team-change-coordination` | None |
| None | None | `bss:capability/licence-clearance-recording` | None |
| None | None | `tech:capability/component-intake` | None |
| None | None | `tech:capability/licence-clearance-record-keeping` | None |
| None | None | `mgmt:capability/health-and-safety-obligation-tracking` | None |
| None | None | `mgmt:capability/corporate-continuity-planning`, `mgmt:capability/certification-and-external-audits` | None |
| None | None | `bss:capability/reporting-standards-definition`, `tech:capability/adoption-documentation`, `mgmt:capability/fraud-prevention-strategy`, `tech:capability/observability-pattern-adoption`, `bss:capability/analytics-data-use-guidance` | None |
| None | None | `tech:capability/non-production-isolation` | None |
| None | None | `bss:capability/security-incident-response`, `bss:capability/breach-notification` | None |
| None | None | `pt:capability/architecture-and-framework-selection` | None |
| None | None | `pt:capability/backup-and-restore-operation`, `pt:capability/recovery-exercising` | None |
| None | None | `mgmt:capability/strategic-partnership-planning` | None |

| Capability | Proposed | Category | Reason | Must honour |
| --- | --- | --- | --- | --- |
| `pt:capability/customer-dispute-referral` | buy | customer relationship and contract management | The referral is a case raised from the customer contract register and handed to Disputes & claims. A bought sales and contract product with a referral step carries it. | Nothing passes to Disputes & claims until the Account executive makes the referral (guarantee 2).<br>A card chargeback is never referred; it stays with revenue collection (guarantee 3).<br>The referral decides nothing in the dispute (guarantee 4). |
| `bss:capability/data-catalog-maintenance` | buy | data catalog | A data catalog with automatic entry and after-the-fact sampling is a common product category. No existing group holds data governance records, so a new one is proposed. | The catalog takes over no product ontology (guarantee 2).<br>The catalog collects, hands over and grants access to nothing (guarantee 5).<br>Entries holding personal data are marked for the inventory (guarantee 3). |
| `pt:capability/feedback-collection-and-consolidation` | buy | customer feedback management | Merging feedback from several sources with its sources kept is what bought feedback and research repositories do. It sits beside customer analysis and discovery research. | Each item keeps where it came from and a repeated problem is held once (guarantees 1 and 2).<br>The body of feedback is never a stated need or a roadmap decision (guarantee 5). |
| `mgmt:capability/financial-fraud-investigation` | manual | investigation case record | The Financial controller leads each case and AI analyses transactions already held in the accounting records. The case record sits beside the fraud controls until its delivery routes are agreed. | An alert is not a finding; the facts are established by the investigation (guarantee 2).<br>Records are drawn on where they are kept and not moved (guarantee 3).<br>No hand-over is made over an assumed link (guarantee 7). |
| `mgmt:capability/supplier-claim-pursuit` | provider_handover | outside counsel hand-over | The graph's provider is third-party; outside counsel pursues the claim. The decision and the hand-over sit with the other dispute and claim matters. | The operations describe the decision, the hand-over and what comes back, not counsel's work. |
| `pt:capability/customer-need-synthesis` | buy | customer feedback management | Drafting needs from consolidated feedback with a confirmation step fits the same research repository. Its approval step must be configured before any need is released. | No drafted need reaches the roadmap until the Customer insight steward confirms it (guarantee 2).<br>A stated need orders nothing on the roadmap (guarantee 5). |
| `pt:capability/feedback-loop-closure` | buy | customer feedback management | Replies are drafted from the feedback the repository holds and sent once approved. Account customers are reached through the Customer success partner. | No reply is given until the Customer insight steward approves it (guarantee 2).<br>A reply rests only on the agreed roadmap (guarantee 3). |
| `pt:capability/r-d-fund-allocation` | build | team decision record | The commitment is part of the team's own profit participation decision, which sits in the team register Durion builds. Keeping it there avoids a second record of the split. | Nothing is committed before the team agrees the split by consensus (guarantees 2 and 3).<br>Neither Business Support nor the Management Team commits or changes it (guarantee 4).<br>Committing the fund changes no operating budget (guarantee 6). |
| `pt:capability/improvement-outcome-review` | buy | product roadmap and work planning | The judgement is fed back to roadmap prioritization, which is proposed in the team work planning application. An acceptance step is configured on the drafted conclusion. | A drafted conclusion is not the judgement until the Roadmap steward accepts it (guarantee 2).<br>A judgement changes no agreed roadmap by itself (guarantee 4). |
| `pt:capability/roadmap-item-handoff` | buy | product roadmap and work planning | Handing confirmed roadmap items to Project management is a step inside the same work planning product as prioritization and work planning. | Only confirmed items of the agreed roadmap are handed on (guarantees 2 and 3).<br>Handing off plans no work and changes no roadmap (guarantees 4 and 5). |
| `bss:capability/data-classification` | buy | data catalog | Classification proposals with steward approval are usually a function of the data catalog product. It shares the new data catalog group. | No proposal is relied on until the Data steward approves it (guarantee 1).<br>A classification sets no control and chooses no vendor (guarantees 3 and 4). |
| `bss:capability/tmlu-review` | manual | team decision record | The review is a conversation among people and AI only prepares evidence. Its held-and-result fact is recorded in the team register, as for the Product and Technical Teams. | Only the fact of the review and its result leave Responsibilities & TMLUs (guarantee 4).<br>No Business Support service holds the TMLU or the review (guarantee 6). |
| `tech:capability/progress-tracking` | buy | product roadmap and work planning | Gathering status from work systems and showing progress to members is a standard function of the work planning product the team already uses. | Status that cannot be gathered is shown as not known (guarantee 2).<br>Evidence for a member holds nothing of the TMLU's content (guarantee 4).<br>Tracking raises no shortfall and changes nothing it tracks (guarantee 5). |
| `bss:capability/licence-clearance-recording` | buy | service request and records | The advice reaches teams through the Business Support service request desk, which can keep it as a clearance record with retention and hold rules. Whether this and the Technical Team's record are one record is open. | Only the service's advice is recorded and no judgement is added (guarantee 3).<br>A record approves nothing and changes no other register (guarantee 4).<br>No record is disposed of under a legal hold or before its retention period (guarantee 5). |
| `tech:capability/component-intake` | buy | component registry | Intake is the entry step of the shared component registry where maintenance and release are already proposed as bought. | A component is in the reusable set only once the Component maintainer accepts it (guarantees 1 and 2).<br>Intake obliges no Product Team and runs nothing in a product (guarantee 4). |
| `tech:capability/licence-clearance-record-keeping` | build | component sourcing record | The record is kept against the component with its approved assessment, beside the build-or-buy and licence assessment record Durion builds. | Nothing is kept from a draft the Sourcing analyst has not approved (guarantee 2).<br>The record never stands in for a product's own record of what it ships (guarantee 4).<br>A record under a legal hold is not disposed of (guarantee 5). |
| `mgmt:capability/health-and-safety-obligation-tracking` | buy | compliance obligations and filings | Tracking published obligations and preparing filing content with an approval step fits the compliance obligations and filings application. | Nothing reaches an authority until the accountable role holder approves it (guarantee 3).<br>No obligation is applied to a place not identified (guarantee 5). |
| `pt:capability/product-p-l-review` | buy | budgeting and financial reporting | The reading is made on the figures the team budget application already holds. It adds a reading, not a figure. | No reading is made before the period is closed and explained (guarantee 3).<br>The reading changes no figure and decides nothing (guarantees 4 and 5). |
| `mgmt:capability/corporate-continuity-planning` | buy | risk and continuity management | Continuity plans with approval and review are commonly a module of risk management products, beside the enterprise risk register. | No draft stands as the plan before it is approved (guarantees 1 and 2).<br>No product's backup and recovery requirements are set in the plan (guarantee 4). |
| `mgmt:capability/mandatory-cross-team-change-coordination` | buy | product roadmap and work planning | Tracking each team's reported progress against a fixed date is a cross-team view of the work planning product. No approval of a team's plan may be configured. | A change binds no team until a person declares it (guarantee 1).<br>A team's plan is neither approved nor declined (guarantee 4).<br>No work of the change in a product is done here (guarantee 3). |
| `bss:capability/reporting-standards-definition` | buy | controlled-document publishing | A published standard with drafts kept apart from the last published version is what the publishing application does. | A draft is never among the published standards (guarantee 2).<br>Business Support produces no team's report or figures (guarantee 5). |
| `tech:capability/adoption-documentation` | buy | controlled-document publishing | Approved documentation offered to every team is controlled-document publishing with an approval step. | No draft reaches a team until the Innovation disseminator approves it (guarantee 2).<br>Documenting an item does not record it in the recommendation and adoption register (guarantee 5). |
| `tech:capability/non-production-isolation` | build | sandbox provisioning | The isolation rules are applied as part of provisioning the tools-development sandboxes, which Durion is proposed to build. | A sandbox reaches no production system and no Product Team sandbox (guarantees 1 and 2).<br>No connection is made on request (guarantee 4).<br>A found breach is recorded and the Sandbox steward knows of it (guarantee 5). |
| `pt:capability/account-health-monitoring` | buy | customer relationship and contract management | Health scoring and at-risk flags from usage and support signals are a standard function of customer success products. | A flag decides nothing for the customer (guarantee 3).<br>The account neither stops nor resumes service on billing (guarantee 4). |
| `mgmt:capability/fraud-prevention-strategy` | buy | controlled-document publishing | The strategy is a versioned document a person sets and revises, like the other rules Management publishes. | The strategy is set by a person; AI only analyses and drafts (guarantee 1).<br>A revision changes no control by itself (guarantee 3). |
| `bss:capability/breach-notification` | provider_handover | outside legal expertise hand-over | The graph's provider is third-party; outside legal expertise assesses the notice duties. The hand-over and the Privacy officer's decision are kept with the incident record. | The Privacy officer decides; the outside assessment is not the decision.<br>No notice is delivered while approval and delivery are undecided. |
| `bss:capability/security-incident-response` | buy | security incident management | Incident records with decisions, timeline and joint work with a Product Team's SRE are a common product category. No existing group holds security incidents, so a new one is proposed. | Every containment and recovery decision is the Security incident responder's (guarantee 2).<br>No break-glass access is granted from here (guarantee 5).<br>A cross-team incident is referred, not led (guarantee 4). |
| `pt:capability/architecture-and-framework-selection` | build | architecture decision records | Choices are recorded as architecture decision records linked to the business decision they implement, kept with the product ontology Durion builds. | Only an approved standard binds; departures go to Standards as an exception request (guarantees 2 and 3).<br>No AI agent records a choice by itself (guarantee 5). |
| `pt:capability/backup-and-restore-operation` | buy | production operations | Scheduled backups with recorded runs and gated restores are standard functions of production operations tooling. | No restore overwrites production before the Delivery engineer approves it (guarantee 2).<br>A backup under a legal hold is kept (guarantee 4). |
| `pt:capability/recovery-exercising` | buy | production operations | Rehearsals run on the same production operations tooling as backups and restores. The Technical Team supplies the practice and runs none. | A result stands only once the Site reliability engineer confirms it (guarantee 1).<br>A rehearsal that fails is recorded as a shortfall, never as met (guarantee 2). |
| `tech:capability/observability-pattern-adoption` | buy | controlled-document publishing | An approved practice is published once to every Product Team's SRE, which the publishing application does. Any tooling a team adopts is its own choice. | A practice is offered only once the Observability tooling engineer approves it (guarantee 1).<br>The Technical Team installs and runs nothing in a product (guarantee 4).<br>An offered practice binds no team (guarantee 5). |
| `bss:capability/analytics-data-use-guidance` | buy | controlled-document publishing | Guidance published with its source requirements sits with the analytics method library already proposed in the publishing application. | New or privacy-sensitive guidance is not issued until approved (guarantee 2).<br>Guidance never sets or waives a requirement and approves no analysis (guarantees 3 and 4). |
| `pt:capability/analytics-data-preparation` | buy | product analytics | Data is prepared for a framed question in the same analysis product as usage and customer analysis. | Nothing is prepared for a question no person has framed (guarantee 2).<br>Business Support prepares none of the team's data (guarantee 3). |
| `pt:capability/channel-performance-analysis` | buy | product analytics | Findings are produced from prepared data in the same analysis product. They are evidence for the team's channel choice. | No findings from data not prepared (guarantee 2).<br>Findings decide nothing (guarantee 4). |
| `pt:capability/marketing-effectiveness-analysis` | buy | product analytics | Insights against agreed measures are produced from prepared data in the same analysis product. | Nothing is measured against measures nobody agreed (guarantee 3).<br>Insights decide nothing (guarantee 5). |
| `mgmt:capability/certification-and-external-audits` | provider_handover | outside audit hand-over | The graph's provider is third-party; a certification body carries out the audit. Evidence and the body's outcome sit beside control testing in the risk register. | The operations describe the evidence, the hand-over and the hand-back, not the body's work. |
| `mgmt:capability/strategic-partnership-planning` | build | portfolio and strategy planning | Partner profiles and plans draw on market intelligence and the portfolio model, which sit in the planning workspace Durion builds. | A draft plan is never an agreed partnership (guarantee 2).<br>Nothing about Durion leaves for a partner without passing the disclosure gate (guarantee 4).<br>No sanctions or export match is decided here (guarantee 3). |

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
| `bss-marketing-analytics-enablement-pass2-bss` | Analytics data-use guidance subscribes to no event: Privacy requirements publication emits its 'requirements published' event only to pt:subdomain/knowledge-acquisition-practitioner-research, so a changed requirement reaches the guidance only through bss:journey/data-policy-change-update. | ontologies/business-support/domain-models/domain-map.md |
| `bss-marketing-analytics-enablement-pass2-bss` | A matter no published requirement covers is raised with Data Management & Security, but no context-map row carries it and bss:journey/analytics-method-lifecycle has no step to wait for the answer. | ontologies/business-support/domain-models/domain-map.md |
| `bss-marketing-analytics-enablement-pass2-bss` | No scenario in analytics-data-use-guidance.feature covers a draft method that fails the data-use check. | ontologies/business-support/domain-models/domain-map.md |
| `bss-marketing-analytics-enablement-pass2-bss` | The notice to teams at stage 4 of bss:journey/data-policy-change-update has no event or operation. | ontologies/business-support/domain-models/domain-map.md |
| `pt-go-to-market-1` | What the agreed measures for marketing goals are, and how positioning and materials (not only campaigns) are measured. | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | Which channels exist (direct, self-service, each marketing channel) and what channel performance holds. | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | Campaign and channel data from outside agencies and channels and from the billing service reaching Business analytics. | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | Which role holds 'the team reviews the findings' for channel analysis; the tool design names the Business analyst. | ontologies/management/domain-models/domain-map.md |
| `pt-go-to-market-1` | Whether a requester outside the team (the Management Team) may ask the team for an analysis question. | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | Realization of the three tool designs was left not_decided; the sourcing proposal is for the second pass. | ontologies/technical/domain-models/domain-map.md |
| `pt-go-to-market-pass2-pt` | pt:capability/usage-analysis and pt:capability/customer-analysis take the team-adopted analytics method as an input but have no governed_by edge to bss:policy/marketing-and-analytics-methods-and-training-only, unlike the three capabilities written in this run; an impact check misses them. Needs agreement from pt-customer-experience. | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-pass2-pt` | No Product Team operation emits the method need that starts stage 1; the data preparation tool design has no operation or event for it. | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-pass2-pt` | Stage 5 names the Customer insight steward, who owns none of the team's three capabilities, and not the Product marketer, who approves marketing effectiveness insights. | ontologies/management/domain-models/domain-map.md |
| `pt-go-to-market-pass2-pt` | The agreed measures that both analyses use come from pt:journey/commercial-goal-setting; no typed edge links either analysis to the capability that agrees them. | ontologies/product-team/domain-models/domain-map.md |
| `sourcing` | Two new groups are proposed (a data catalog and classification application; a security incident record); whether they stand alone or join an existing group is not decided. | ontologies/technical/domain-models/domain-map.md |
| `sourcing` | What crosses between the data catalog and the Shared semantic model registry, and whether one product could serve both. | ontologies/technical/domain-models/domain-map.md |
| `sourcing` | Whether progress tracking may gather status from work systems at all depends on employee-monitoring law in the states involved (not listed) and Canadian provinces; no source in the RAG. | ontologies/management/domain-models/domain-map.md |
| `sourcing` | Whether non-production isolation is applied automatically at provisioning or by a role holder each time (contract open question 6) affects how much of the sandbox build is automated. | ontologies/technical/domain-models/domain-map.md |
| `sourcing` | Mandatory cross-team change coordination is placed in the team work planning application as a cross-team view; if Management needs its own record of declared changes a separate group may be needed. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
